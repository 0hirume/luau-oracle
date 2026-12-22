#ifndef LUAU_ORACLE_NATIVE_PARSE
#define LUAU_ORACLE_NATIVE_PARSE

#include "Luau/Allocator.h"
#include "Luau/Lexer.h"
#include "Luau/ParseResult.h"

#include <ostream>
#include <string>

namespace oracle {
    Luau::ParseResult
    parse(const std::string &source, Luau::AstNameTable &names, Luau::Allocator &allocator, bool declarations);

    void verdict(std::ostream &output, const std::string &source, const Luau::ParseResult &result);
}

#endif
