#ifndef LUAU_ORACLE_NATIVE_GLOBALS
#define LUAU_ORACLE_NATIVE_GLOBALS

#include "analysis.hpp"

#include <ostream>

namespace oracle {
    void globals(std::ostream &output, const Analysis &analysis);
}

#endif
