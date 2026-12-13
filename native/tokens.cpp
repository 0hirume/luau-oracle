#include "tokens.hpp"

namespace oracle {
    namespace {
        std::string_view category(Luau::Lexeme::Type type) {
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
    }

    std::vector<Token> tokenize(const std::string &source, Luau::AstNameTable &names) {
        Luau::Lexer lexer(source.data(), source.size(), names);
        lexer.setSkipComments(false);

        std::vector<Token> tokens;

        for (const auto *lexeme = &lexer.next(); lexeme->type != Luau::Lexeme::Eof; lexeme = &lexer.next()) {
            const bool named = lexeme->type == Luau::Lexeme::Name;
            tokens.push_back({category(lexeme->type), lexeme->location, named ? lexeme->name : nullptr});
        }

        return tokens;
    }
}
