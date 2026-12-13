#ifndef LUAU_ORACLE_NATIVE_INPUT
#define LUAU_ORACLE_NATIVE_INPUT

#include <string>

namespace oracle {
    struct Input {
        std::string name;
        std::string source;
        bool mutate;
    };
}

#endif
