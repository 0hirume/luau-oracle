#ifndef LUAU_ORACLE_NATIVE_ANALYSIS
#define LUAU_ORACLE_NATIVE_ANALYSIS

#include "Luau/ConfigResolver.h"
#include "Luau/FileResolver.h"
#include "Luau/Frontend.h"
#include "Luau/Module.h"

namespace oracle {
    struct Analysis {
        Luau::NullFileResolver files;
        Luau::NullConfigResolver configuration;
        Luau::Frontend frontend;
        Luau::Module module;

        Analysis();
    };

    void configure();
}

#endif
