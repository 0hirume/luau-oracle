#ifndef LUAU_ORACLE_NATIVE_FORMAT
#define LUAU_ORACLE_NATIVE_FORMAT

#include "Luau/Location.h"

#include <string>

namespace oracle {
    std::string position(const Luau::Position &value);

    std::string range(const Luau::Location &location);

    std::string escape(const std::string &text);
}

#endif
