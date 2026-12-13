#include "collector.hpp"

#include "format.hpp"

#include <cstring>
#include <unordered_map>

namespace oracle {
    namespace {
        const char *kind(const Luau::AstNode *node) {
            static const std::unordered_map<int, const char *> kinds{
                {Luau::AstAttr::ClassIndex(), "AstAttr"},
                {Luau::AstExprBinary::ClassIndex(), "AstExprBinary"},
                {Luau::AstExprCall::ClassIndex(), "AstExprCall"},
                {Luau::AstExprConstantBool::ClassIndex(), "AstExprConstantBool"},
                {Luau::AstExprConstantNil::ClassIndex(), "AstExprConstantNil"},
                {Luau::AstExprConstantNumber::ClassIndex(), "AstExprConstantNumber"},
                {Luau::AstExprConstantString::ClassIndex(), "AstExprConstantString"},
                {Luau::AstExprError::ClassIndex(), "AstExprError"},
                {Luau::AstExprFunction::ClassIndex(), "AstExprFunction"},
                {Luau::AstExprGlobal::ClassIndex(), "AstExprGlobal"},
                {Luau::AstExprGroup::ClassIndex(), "AstExprGroup"},
                {Luau::AstExprIfElse::ClassIndex(), "AstExprIfElse"},
                {Luau::AstExprIndexExpr::ClassIndex(), "AstExprIndexExpr"},
                {Luau::AstExprIndexName::ClassIndex(), "AstExprIndexName"},
                {Luau::AstExprInstantiate::ClassIndex(), "AstExprInstantiate"},
                {Luau::AstExprInterpString::ClassIndex(), "AstExprInterpString"},
                {Luau::AstExprLocal::ClassIndex(), "AstExprLocal"},
                {Luau::AstExprTable::ClassIndex(), "AstExprTable"},
                {Luau::AstExprTypeAssertion::ClassIndex(), "AstExprTypeAssertion"},
                {Luau::AstExprUnary::ClassIndex(), "AstExprUnary"},
                {Luau::AstExprVarargs::ClassIndex(), "AstExprVarargs"},
                {Luau::AstGenericType::ClassIndex(), "AstGenericType"},
                {Luau::AstGenericTypePack::ClassIndex(), "AstGenericTypePack"},
                {Luau::AstStatAssign::ClassIndex(), "AstStatAssign"},
                {Luau::AstStatBlock::ClassIndex(), "AstStatBlock"},
                {Luau::AstStatBreak::ClassIndex(), "AstStatBreak"},
                {Luau::AstStatClass::ClassIndex(), "AstStatClass"},
                {Luau::AstStatCompoundAssign::ClassIndex(), "AstStatCompoundAssign"},
                {Luau::AstStatContinue::ClassIndex(), "AstStatContinue"},
                {Luau::AstStatDeclareExternType::ClassIndex(), "AstStatDeclareExternType"},
                {Luau::AstStatDeclareFunction::ClassIndex(), "AstStatDeclareFunction"},
                {Luau::AstStatDeclareGlobal::ClassIndex(), "AstStatDeclareGlobal"},
                {Luau::AstStatError::ClassIndex(), "AstStatError"},
                {Luau::AstStatExpr::ClassIndex(), "AstStatExpr"},
                {Luau::AstStatFor::ClassIndex(), "AstStatFor"},
                {Luau::AstStatForIn::ClassIndex(), "AstStatForIn"},
                {Luau::AstStatFunction::ClassIndex(), "AstStatFunction"},
                {Luau::AstStatIf::ClassIndex(), "AstStatIf"},
                {Luau::AstStatLocal::ClassIndex(), "AstStatLocal"},
                {Luau::AstStatLocalFunction::ClassIndex(), "AstStatLocalFunction"},
                {Luau::AstStatRepeat::ClassIndex(), "AstStatRepeat"},
                {Luau::AstStatReturn::ClassIndex(), "AstStatReturn"},
                {Luau::AstStatTypeAlias::ClassIndex(), "AstStatTypeAlias"},
                {Luau::AstStatTypeFunction::ClassIndex(), "AstStatTypeFunction"},
                {Luau::AstStatWhile::ClassIndex(), "AstStatWhile"},
                {Luau::AstTypeError::ClassIndex(), "AstTypeError"},
                {Luau::AstTypeFunction::ClassIndex(), "AstTypeFunction"},
                {Luau::AstTypeGroup::ClassIndex(), "AstTypeGroup"},
                {Luau::AstTypeIntersection::ClassIndex(), "AstTypeIntersection"},
                {Luau::AstTypeOptional::ClassIndex(), "AstTypeOptional"},
                {Luau::AstTypePackExplicit::ClassIndex(), "AstTypePackExplicit"},
                {Luau::AstTypePackGeneric::ClassIndex(), "AstTypePackGeneric"},
                {Luau::AstTypePackVariadic::ClassIndex(), "AstTypePackVariadic"},
                {Luau::AstTypeReference::ClassIndex(), "AstTypeReference"},
                {Luau::AstTypeSingletonBool::ClassIndex(), "AstTypeSingletonBool"},
                {Luau::AstTypeSingletonString::ClassIndex(), "AstTypeSingletonString"},
                {Luau::AstTypeTable::ClassIndex(), "AstTypeTable"},
                {Luau::AstTypeTypeof::ClassIndex(), "AstTypeTypeof"},
                {Luau::AstTypeUnion::ClassIndex(), "AstTypeUnion"},
            };

            const auto found = kinds.find(node->classIndex);

            return found == kinds.end() ? "AstUnknown" : found->second;
        }
    }

    bool Collector::visit(Luau::AstType *node) {
        return visit(static_cast<Luau::AstNode *>(node));
    }

    bool Collector::visit(Luau::AstTypePack *node) {
        return visit(static_cast<Luau::AstNode *>(node));
    }

    bool Collector::visit(Luau::AstNode *node) {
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
            implicit(function->self);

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
                if (const auto *property = member.get_if<Luau::AstClassProperty>()) {
                    name(property->nameLocation);
                } else if (const auto *method = member.get_if<Luau::AstClassMethod>()) {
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

    void Collector::resolve(const std::vector<Token> &tokens) {
        std::vector<const Token *> identifiers;

        for (const auto &token : tokens) {
            if (token.name) {
                identifiers.push_back(&token);
            }
        }

        for (const auto *identifier : identifiers) {
            for (const auto &region : regions) {
                if (region.encloses(identifier->location)) {
                    name(identifier->location);
                }
            }
        }

        for (const auto &attribute : attributes) {
            for (const auto *identifier : identifiers) {
                if (attribute.encloses(identifier->location)) {
                    name(identifier->location);
                    break;
                }
            }
        }

        for (const auto *external : externals) {
            std::vector<const char *> expected{external->name.value};

            if (external->superName) {
                expected.push_back(external->superName->value);
            }

            std::size_t next = 0;

            for (const auto *identifier : identifiers) {
                if (next < expected.size() && external->location.encloses(identifier->location) &&
                    std::strcmp(identifier->name, expected[next]) == 0) {
                    name(identifier->location);
                    ++next;
                }
            }
        }
    }

    void Collector::name(const Luau::Location &location) {
        names.insert(range(location));
    }

    void Collector::generic(const Luau::Location &location, const char *text) {
        const auto begin = location.begin;

        name(Luau::Location(begin, Luau::Position(begin.line, begin.column + unsigned(std::strlen(text)))));
    }

    void Collector::generics(
        const Luau::AstArray<Luau::AstGenericType *> &types, const Luau::AstArray<Luau::AstGenericTypePack *> &packs
    ) {
        for (const auto *type : types) {
            generic(type->location, type->name.value);
        }

        for (const auto *pack : packs) {
            generic(pack->location, pack->name.value);
        }
    }

    void Collector::attributed(const Luau::AstArray<Luau::AstAttr *> &list) {
        for (auto *attribute : list) {
            attributes.push_back(attribute->location);

            for (auto *argument : attribute->args) {
                argument->visit(this);
            }
        }
    }

    void Collector::declare(const Luau::AstLocal *local) {
        if (local) {
            bindings.push_back("declare " + range(local->location));
            name(local->location);
        }
    }

    void Collector::implicit(const Luau::AstLocal *local) {
        if (local) {
            bindings.push_back("implicit " + range(local->location));
        }
    }
}
