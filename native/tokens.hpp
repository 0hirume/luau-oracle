#ifndef LUAU_ORACLE_NATIVE_TOKENS
#define LUAU_ORACLE_NATIVE_TOKENS

#include "Luau/Lexer.h"
#include "Luau/Location.h"

#include <string>
#include <vector>

namespace oracle {
    struct Token {
        Luau::Lexeme::Type type;
        Luau::Location location;
        const char *name;
    };

    std::string kind(Luau::Lexeme::Type type);

    std::vector<Token> tokenize(const std::string &source, Luau::AstNameTable &names);
}

#endif
