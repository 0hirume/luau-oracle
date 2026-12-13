#ifndef LUAU_ORACLE_NATIVE_MUTATIONS
#define LUAU_ORACLE_NATIVE_MUTATIONS

#include "record.hpp"
#include "tokens.hpp"

#include <ostream>
#include <vector>

namespace oracle {
    void mutate(std::ostream &output, const Input &input, const std::vector<Token> &tokens);
}

#endif
