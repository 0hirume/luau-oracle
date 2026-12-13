#ifndef LUAU_ORACLE_NATIVE_TOKENS
#define LUAU_ORACLE_NATIVE_TOKENS

#include "Luau/Lexer.h"
#include "Luau/Location.h"

#include <string>
#include <string_view>
#include <vector>

namespace oracle {
    struct Token {
        std::string_view category;
        Luau::Location location;
        const char *name;
    };

    std::vector<Token> tokenize(const std::string &source, Luau::AstNameTable &names);
}

#endif
