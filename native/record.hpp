#ifndef LUAU_ORACLE_NATIVE_RECORD
#define LUAU_ORACLE_NATIVE_RECORD

#include "analysis.hpp"

#include <ostream>
#include <string>

namespace oracle {
    struct Input {
        std::string name;
        std::string source;
        bool mutate;
    };

    void record(std::ostream &output, const Input &input, const Analysis &analysis);
}

#endif
