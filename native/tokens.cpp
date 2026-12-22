#include "tokens.hpp"

#include <stdexcept>
#include <unordered_map>

namespace oracle {
    std::string kind(Luau::Lexeme::Type type) {
        using Lexeme = Luau::Lexeme;

        static const std::unordered_map<int, const char *> kinds{
            {Lexeme::Equal, "Equal"},
            {Lexeme::LessEqual, "LessEqual"},
            {Lexeme::GreaterEqual, "GreaterEqual"},
            {Lexeme::NotEqual, "NotEqual"},
            {Lexeme::Dot2, "Dot2"},
            {Lexeme::Dot3, "Dot3"},
            {Lexeme::SkinnyArrow, "SkinnyArrow"},
            {Lexeme::DoubleColon, "DoubleColon"},
            {Lexeme::FloorDiv, "FloorDiv"},
            {Lexeme::InterpStringBegin, "InterpStringBegin"},
            {Lexeme::InterpStringMid, "InterpStringMid"},
            {Lexeme::InterpStringEnd, "InterpStringEnd"},
            {Lexeme::InterpStringSimple, "InterpStringSimple"},
            {Lexeme::AddAssign, "AddAssign"},
            {Lexeme::SubAssign, "SubAssign"},
            {Lexeme::MulAssign, "MulAssign"},
            {Lexeme::DivAssign, "DivAssign"},
            {Lexeme::FloorDivAssign, "FloorDivAssign"},
            {Lexeme::ModAssign, "ModAssign"},
            {Lexeme::PowAssign, "PowAssign"},
            {Lexeme::ConcatAssign, "ConcatAssign"},
            {Lexeme::RawString, "RawString"},
            {Lexeme::QuotedString, "QuotedString"},
            {Lexeme::Number, "Number"},
            {Lexeme::Name, "Name"},
            {Lexeme::Comment, "Comment"},
            {Lexeme::BlockComment, "BlockComment"},
            {Lexeme::Attribute, "Attribute"},
            {Lexeme::AttributeOpen, "AttributeOpen"},
            {Lexeme::BrokenString, "BrokenString"},
            {Lexeme::BrokenComment, "BrokenComment"},
            {Lexeme::BrokenUnicode, "BrokenUnicode"},
            {Lexeme::BrokenInterpDoubleBrace, "BrokenInterpDoubleBrace"},
            {Lexeme::Error, "Error"},
            {Lexeme::ReservedAnd, "ReservedAnd"},
            {Lexeme::ReservedBreak, "ReservedBreak"},
            {Lexeme::ReservedDo, "ReservedDo"},
            {Lexeme::ReservedElse, "ReservedElse"},
            {Lexeme::ReservedElseif, "ReservedElseif"},
            {Lexeme::ReservedEnd, "ReservedEnd"},
            {Lexeme::ReservedFalse, "ReservedFalse"},
            {Lexeme::ReservedFor, "ReservedFor"},
            {Lexeme::ReservedFunction, "ReservedFunction"},
            {Lexeme::ReservedIf, "ReservedIf"},
            {Lexeme::ReservedIn, "ReservedIn"},
            {Lexeme::ReservedLocal, "ReservedLocal"},
            {Lexeme::ReservedNil, "ReservedNil"},
            {Lexeme::ReservedNot, "ReservedNot"},
            {Lexeme::ReservedOr, "ReservedOr"},
            {Lexeme::ReservedRepeat, "ReservedRepeat"},
            {Lexeme::ReservedReturn, "ReservedReturn"},
            {Lexeme::ReservedThen, "ReservedThen"},
            {Lexeme::ReservedTrue, "ReservedTrue"},
            {Lexeme::ReservedUntil, "ReservedUntil"},
            {Lexeme::ReservedWhile, "ReservedWhile"},
        };

        if (type > Lexeme::Eof && type < Lexeme::Char_END) {
            return {static_cast<char>(type)};
        }

        const auto found = kinds.find(type);

        if (found == kinds.end()) {
            throw std::runtime_error("unknown token type " + std::to_string(type));
        }

        return found->second;
    }

    std::vector<Token> tokenize(const std::string &source, Luau::AstNameTable &names) {
        Luau::Lexer lexer(source.data(), source.size(), names);
        lexer.setSkipComments(false);

        std::vector<Token> tokens;

        for (const auto *lexeme = &lexer.next(); lexeme->type != Luau::Lexeme::Eof; lexeme = &lexer.next()) {
            const bool named = lexeme->type == Luau::Lexeme::Name;
            tokens.push_back({lexeme->type, lexeme->location, named ? lexeme->name : nullptr});
        }

        return tokens;
    }
}
