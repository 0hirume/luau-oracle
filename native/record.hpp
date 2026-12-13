#ifndef LUAU_ORACLE_NATIVE_RECORD
#define LUAU_ORACLE_NATIVE_RECORD

#include "analysis.hpp"
#include "input.hpp"

#include <ostream>

namespace oracle {
    void record(std::ostream &output, const Input &input, Analysis &analysis);
}

#endif
