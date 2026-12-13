#include "Luau/Ast.h"
#include "Luau/BuiltinDefinitions.h"
#include "Luau/Common.h"
#include "Luau/ConfigResolver.h"
#include "Luau/ExperimentalFlags.h"
#include "Luau/FileResolver.h"
#include "Luau/Frontend.h"
#include "Luau/Lexer.h"
#include "Luau/Linter.h"
#include "Luau/Module.h"
#include "Luau/Parser.h"
#include "Luau/Type.h"

#include <cstdio>
#include <cstring>
#include <fstream>
#include <set>
#include <sstream>
#include <string>
#include <vector>

namespace {
    constexpr std::size_t MUTATIONS = 8;

    std::string position(const Luau::Position &value) {
        return std::to_string(value.line) + ":" + std::to_string(value.column);
    }

    std::string range(const Luau::Location &location) {
        return position(location.begin) + " " + position(location.end);
    }

    std::string escape(const std::string &text) {
        std::string result;

        for (const char character : text) {
            switch (character) {
            case '\\':
                result += "\\\\";
                break;

            case '\n':
                result += "\\n";
                break;

            case '\r':
                result += "\\r";
                break;

            default:
                result += character;
            }
        }

        return result;
    }

    const char *kind(Luau::AstNode *node) {
#define KIND(Type)                                                                                                     \
    if (node->is<Luau::Type>()) {                                                                                      \
        return #Type;                                                                                                  \
    }

        KIND(AstAttr)
        KIND(AstExprBinary)
        KIND(AstExprCall)
        KIND(AstExprConstantBool)
        KIND(AstExprConstantNil)
        KIND(AstExprConstantNumber)
        KIND(AstExprConstantString)
        KIND(AstExprError)
        KIND(AstExprFunction)
        KIND(AstExprGlobal)
        KIND(AstExprGroup)
        KIND(AstExprIfElse)
        KIND(AstExprIndexExpr)
        KIND(AstExprIndexName)
        KIND(AstExprInstantiate)
        KIND(AstExprInterpString)
        KIND(AstExprLocal)
        KIND(AstExprTable)
        KIND(AstExprTypeAssertion)
        KIND(AstExprUnary)
        KIND(AstExprVarargs)
        KIND(AstGenericType)
        KIND(AstGenericTypePack)
        KIND(AstStatAssign)
        KIND(AstStatBlock)
        KIND(AstStatBreak)
        KIND(AstStatClass)
        KIND(AstStatCompoundAssign)
        KIND(AstStatContinue)
        KIND(AstStatDeclareExternType)
        KIND(AstStatDeclareFunction)
        KIND(AstStatDeclareGlobal)
        KIND(AstStatError)
        KIND(AstStatExpr)
        KIND(AstStatFor)
        KIND(AstStatForIn)
        KIND(AstStatFunction)
        KIND(AstStatIf)
        KIND(AstStatLocal)
        KIND(AstStatLocalFunction)
        KIND(AstStatRepeat)
        KIND(AstStatReturn)
        KIND(AstStatTypeAlias)
        KIND(AstStatTypeFunction)
        KIND(AstStatWhile)
        KIND(AstTypeError)
        KIND(AstTypeFunction)
        KIND(AstTypeGroup)
        KIND(AstTypeIntersection)
        KIND(AstTypeOptional)
        KIND(AstTypePackExplicit)
        KIND(AstTypePackGeneric)
        KIND(AstTypePackVariadic)
        KIND(AstTypeReference)
        KIND(AstTypeSingletonBool)
        KIND(AstTypeSingletonString)
        KIND(AstTypeTable)
        KIND(AstTypeTypeof)
        KIND(AstTypeUnion)

#undef KIND

        return "AstUnknown";
    }

    const char *category(Luau::Lexeme::Type type) {
        using Lexeme = Luau::Lexeme;

        if (type >= Lexeme::Reserved_BEGIN && type < Lexeme::Reserved_END) {
            return "keyword";
        }

        switch (type) {
        case Lexeme::Name:
            return "name";

        case Lexeme::Number:
            return "number";

        case Lexeme::RawString:
        case Lexeme::QuotedString:
        case Lexeme::InterpStringBegin:
        case Lexeme::InterpStringMid:
        case Lexeme::InterpStringEnd:
        case Lexeme::InterpStringSimple:
        case Lexeme::BrokenString:
        case Lexeme::BrokenInterpDoubleBrace:
            return "string";

        case Lexeme::Comment:
        case Lexeme::BlockComment:
        case Lexeme::BrokenComment:
            return "comment";

        case Lexeme::Attribute:
        case Lexeme::AttributeOpen:
            return "attribute";

        case Lexeme::BrokenUnicode:
        case Lexeme::Error:
            return "error";

        default:
            return "symbol";
        }
    }

    struct Collector : Luau::AstVisitor {
        using Luau::AstVisitor::visit;

        std::vector<std::string> nodes;
        std::vector<std::string> bindings;
        std::set<std::string> names;
        std::vector<const Luau::AstStatDeclareExternType *> externals;
        std::vector<Luau::Location> regions;
        std::vector<Luau::Location> attributes;

        void name(const Luau::Location &location) {
            names.insert(range(location));
        }

        void generic(const Luau::Location &location, const char *text) {
            const auto begin = location.begin;

            name(Luau::Location(begin, Luau::Position(begin.line, begin.column + unsigned(std::strlen(text)))));
        }

        void generics(const Luau::AstArray<Luau::AstGenericType *> &types,
            const Luau::AstArray<Luau::AstGenericTypePack *> &packs) {
            for (const auto *type : types) {
                generic(type->location, type->name.value);
            }

            for (const auto *pack : packs) {
                generic(pack->location, pack->name.value);
            }
        }

        void attributed(const Luau::AstArray<Luau::AstAttr *> &list) {
            for (auto *attribute : list) {
                attributes.push_back(attribute->location);

                for (auto *argument : attribute->args) {
                    argument->visit(this);
                }
            }
        }

        void declare(const Luau::AstLocal *local, const char *role = "declare") {
            if (local) {
                bindings.push_back(std::string(role) + " " + range(local->location));

                if (std::strcmp(role, "declare") == 0) {
                    name(local->location);
                }
            }
        }

        bool visit(Luau::AstType *node) override {
            return visit(static_cast<Luau::AstNode *>(node));
        }

        bool visit(Luau::AstTypePack *node) override {
            return visit(static_cast<Luau::AstNode *>(node));
        }

        bool visit(Luau::AstNode *node) override {
            nodes.push_back(std::string(kind(node)) + " " + range(node->location));

            if (const auto *call = node->as<Luau::AstExprCall>()) {
                for (const auto &argument : call->typeArguments) {
                    if (argument.type) {
                        argument.type->visit(this);
                    } else if (argument.typePack) {
                        argument.typePack->visit(this);
                    }
                }
            } else if (const auto *local = node->as<Luau::AstExprLocal>()) {
                bindings.push_back("local " + range(local->location) + " " + range(local->local->location));
                name(local->location);
            } else if (const auto *global = node->as<Luau::AstExprGlobal>()) {
                bindings.push_back("global " + range(global->location));
                name(global->location);
            } else if (const auto *statement = node->as<Luau::AstStatLocal>()) {
                for (const auto *variable : statement->vars) {
                    declare(variable);
                }
            } else if (const auto *function = node->as<Luau::AstStatLocalFunction>()) {
                declare(function->name);
            } else if (const auto *function = node->as<Luau::AstExprFunction>()) {
                generics(function->generics, function->genericPacks);
                attributed(function->attributes);
                declare(function->self, "implicit");

                for (const auto *argument : function->args) {
                    declare(argument);
                }
            } else if (const auto *loop = node->as<Luau::AstStatFor>()) {
                declare(loop->var);
            } else if (const auto *loop = node->as<Luau::AstStatForIn>()) {
                for (const auto *variable : loop->vars) {
                    declare(variable);
                }
            } else if (const auto *branch = node->as<Luau::AstStatIf>()) {
                declare(branch->conditionLocal);
            } else if (const auto *loop = node->as<Luau::AstStatWhile>()) {
                declare(loop->conditionLocal);
            } else if (const auto *branch = node->as<Luau::AstExprIfElse>()) {
                declare(branch->conditionLocal);
            } else if (const auto *declaration = node->as<Luau::AstStatClass>()) {
                if (declaration->declModifier != Luau::AstStatClass::DeclModifier::None) {
                    declare(declaration->localName);
                }

                for (const auto &member : declaration->members) {
                    if (const auto *property = Luau::get_if<Luau::AstClassProperty>(&member)) {
                        name(property->nameLocation);
                    } else if (const auto *method = Luau::get_if<Luau::AstClassMethod>(&member)) {
                        name(method->nameLocation);
                    }
                }
            } else if (const auto *index = node->as<Luau::AstExprIndexName>()) {
                name(index->indexLocation);
            } else if (const auto *table = node->as<Luau::AstExprTable>()) {
                for (const auto &item : table->items) {
                    if (item.kind == Luau::AstExprTable::Item::Kind::Record && item.key) {
                        name(item.key->location);
                    }
                }
            } else if (const auto *alias = node->as<Luau::AstStatTypeAlias>()) {
                name(alias->nameLocation);
            } else if (const auto *function = node->as<Luau::AstStatTypeFunction>()) {
                name(function->nameLocation);
            } else if (const auto *global = node->as<Luau::AstStatDeclareGlobal>()) {
                name(global->nameLocation);
            } else if (const auto *function = node->as<Luau::AstStatDeclareFunction>()) {
                name(function->nameLocation);
                generics(function->generics, function->genericPacks);
                attributed(function->attributes);

                for (const auto &parameter : function->paramNames) {
                    name(parameter.second);
                }
            } else if (const auto *external = node->as<Luau::AstStatDeclareExternType>()) {
                externals.push_back(external);

                for (const auto &property : external->props) {
                    name(property.nameLocation);
                    regions.push_back(property.location);
                }

                if (external->indexer) {
                    external->indexer->indexType->visit(this);
                    external->indexer->resultType->visit(this);
                }
            } else if (const auto *reference = node->as<Luau::AstTypeReference>()) {
                if (reference->prefixLocation) {
                    name(*reference->prefixLocation);
                }

                name(reference->nameLocation);
            } else if (const auto *table = node->as<Luau::AstTypeTable>()) {
                for (const auto &property : table->props) {
                    name(property.location);
                }
            } else if (const auto *function = node->as<Luau::AstTypeFunction>()) {
                generics(function->generics, function->genericPacks);
                attributed(function->attributes);

                for (const auto &argument : function->argNames) {
                    if (argument) {
                        name(argument->second);
                    }
                }
            } else if (const auto *type = node->as<Luau::AstGenericType>()) {
                generic(type->location, type->name.value);
            } else if (const auto *pack = node->as<Luau::AstGenericTypePack>()) {
                generic(pack->location, pack->name.value);
            } else if (const auto *pack = node->as<Luau::AstTypePackGeneric>()) {
                generic(pack->location, pack->genericName.value);
            }

            return true;
        }
    };

    struct Analysis {
        Luau::NullFileResolver files;
        Luau::NullConfigResolver configuration;
        Luau::Frontend frontend;
        Luau::Module module;

        Analysis()
            : frontend(Luau::SolverMode::New, &files, &configuration), module(std::make_shared<Luau::TypeArena>()) {
            module.checkedInNewSolver = true;
            Luau::registerBuiltinGlobals(frontend, frontend.globals);
            Luau::freeze(frontend.globals.globalTypes);
        }
    };

    std::vector<std::size_t> lines(const std::string &source) {
        std::vector<std::size_t> starts{0};

        for (std::size_t index = 0; index < source.size(); ++index) {
            if (source[index] == '\n') {
                starts.push_back(index + 1);
            }
        }

        return starts;
    }

    std::size_t offset(const std::vector<std::size_t> &starts, const Luau::Position &value) {
        return starts[value.line] + value.column;
    }

    Luau::ParseResult parse(const std::string &source, Luau::AstNameTable &names, Luau::Allocator &allocator) {
        Luau::ParseOptions options;
        options.allowDeclarationSyntax = true;
        options.captureComments = true;

        return Luau::Parser::parse(source.data(), source.size(), names, allocator, options);
    }

    void verdict(std::ostream &output, const Luau::ParseResult &result) {
        if (result.errors.empty()) {
            output << "accepted\n";
        } else {
            const auto &error = result.errors.front();
            output << "rejected " << position(error.getLocation().begin) << " " << escape(error.getMessage()) << "\n";
        }
    }

    void record(std::ostream &output, const std::string &name, const std::string &source, bool mutate,
        Analysis &analysis) {
        Luau::Allocator allocator;
        Luau::AstNameTable names(allocator);
        const auto result = parse(source, names, allocator);

        output << "input " << name << "\n";
        verdict(output, result);

        if (!result.errors.empty()) {
            output << "end\n";
            return;
        }

        Collector collector;
        result.root->visit(&collector);

        for (const auto &node : collector.nodes) {
            output << "node " << node << "\n";
        }

        Luau::Lexer lexer(source.data(), source.size(), names);
        lexer.setSkipComments(false);

        std::vector<Luau::Location> tokens;
        std::vector<std::pair<Luau::Location, std::string>> identifiers;

        for (;;) {
            const auto &lexeme = lexer.next();

            if (lexeme.type == Luau::Lexeme::Eof) {
                break;
            }

            if (lexeme.type == Luau::Lexeme::Name) {
                identifiers.emplace_back(lexeme.location, lexeme.name);
            }

            const char *group = category(lexeme.type);
            output << "token " << group << " " << range(lexeme.location) << "\n";

            if (std::strcmp(group, "comment") != 0) {
                tokens.push_back(lexeme.location);
            }
        }

        for (const auto &[location, text] : identifiers) {
            for (const auto &region : collector.regions) {
                if (region.encloses(location)) {
                    collector.name(location);
                }
            }
        }

        for (const auto &attribute : collector.attributes) {
            for (const auto &[location, text] : identifiers) {
                if (attribute.encloses(location)) {
                    collector.name(location);
                    break;
                }
            }
        }

        for (const auto *external : collector.externals) {
            std::vector<std::string> expected{external->name.value};

            if (external->superName) {
                expected.emplace_back(external->superName->value);
            }

            std::size_t next = 0;

            for (const auto &[location, text] : identifiers) {
                if (next < expected.size() && external->location.encloses(location) && text == expected[next]) {
                    collector.name(location);
                    ++next;
                }
            }
        }

        for (const auto &binding : collector.bindings) {
            output << "binding " << binding << "\n";
        }

        for (const auto &location : collector.names) {
            output << "name " << location << "\n";
        }

        Luau::LintOptions options;
        options.warningMask = ~0ull;
        options.disableWarning(Luau::LintWarning::Code_DeprecatedApi);
        options.disableWarning(Luau::LintWarning::Code_TableOperations);

        for (const auto &warning : Luau::lint(result.root, names, analysis.frontend.globals.globalScope, &analysis.module,
                 result.hotcomments, options)) {
            output << "lint " << Luau::LintWarning::getName(warning.code) << " " << range(warning.location) << "\n";
        }

        output << "end\n";

        if (!mutate || tokens.empty()) {
            return;
        }

        const auto starts = lines(source);
        const auto count = std::min(MUTATIONS, tokens.size());

        for (std::size_t step = 0; step < count; ++step) {
            const auto index = (2 * step + 1) * tokens.size() / (2 * count);
            const auto begin = offset(starts, tokens[index].begin);
            const auto end = offset(starts, tokens[index].end);

            for (const char *operation : {"delete", "duplicate"}) {
                const auto mutated = std::strcmp(operation, "delete") == 0
                                         ? source.substr(0, begin) + source.substr(end)
                                         : source.substr(0, end) + source.substr(begin, end - begin) + source.substr(end);

                Luau::Allocator mutationAllocator;
                Luau::AstNameTable mutationNames(mutationAllocator);

                output << "input " << name << "#" << operation << "-" << index << "\n";
                output << "mutation " << name << " " << operation << " " << begin << " " << end << "\n";
                verdict(output, parse(mutated, mutationNames, mutationAllocator));
                output << "end\n";
            }
        }
    }

    void globals(std::ostream &output, Analysis &analysis) {
        std::set<std::string> lines;
        const auto &scope = analysis.frontend.globals.globalScope;

        for (const auto &[symbol, binding] : scope->bindings) {
            const std::string name = symbol.c_str();
            lines.insert("value " + name);

            if (const auto *table = Luau::get<Luau::TableType>(Luau::follow(binding.typeId))) {
                for (const auto &[member, property] : table->props) {
                    lines.insert("member " + name + "." + member);
                }
            }
        }

        for (const auto &[name, type] : scope->exportedTypeBindings) {
            lines.insert("type " + name);
        }

        for (const auto &line : lines) {
            output << line << "\n";
        }
    }

    void configure() {
        for (auto *flag = Luau::FValue<bool>::list; flag; flag = flag->next) {
            if (std::strncmp(flag->name, "Luau", 4) == 0 && !Luau::isAnalysisFlagExperimental(flag->name)) {
                flag->value = true;
            }

            if (std::strcmp(flag->name, "DebugLuauUserDefinedClasses") == 0) {
                flag->value = true;
            }
        }
    }
}

int main(int argc, char **argv) {
    configure();

    if (argc == 3 && std::strcmp(argv[1], "globals") == 0) {
        Analysis analysis;
        std::ofstream output(argv[2], std::ios::binary);
        globals(output, analysis);
        return output ? 0 : 1;
    }

    if (argc != 4) {
        std::fprintf(stderr, "usage: %s <sources> <manifest> <output> | %s globals <output>\n", argv[0], argv[0]);
        return 2;
    }

    const std::string root = argv[1];
    std::ifstream manifest(argv[2], std::ios::binary);
    std::ofstream output(argv[3], std::ios::binary);

    if (!manifest || !output) {
        std::fprintf(stderr, "cannot open manifest or output\n");
        return 1;
    }

    Analysis analysis;
    std::string line;

    while (std::getline(manifest, line)) {
        if (!line.empty() && line.back() == '\r') {
            line.pop_back();
        }

        const auto separator = line.find('\t');

        if (separator == std::string::npos) {
            continue;
        }

        const auto name = line.substr(0, separator);
        const bool mutate = line.substr(separator + 1) == "mutate";

        std::ifstream file(root + "/" + name, std::ios::binary);

        if (!file) {
            std::fprintf(stderr, "cannot read %s\n", name.c_str());
            return 1;
        }

        std::stringstream buffer;
        buffer << file.rdbuf();
        record(output, name, buffer.str(), mutate, analysis);
    }

    return 0;
}
