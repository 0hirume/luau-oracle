#ifndef LUAU_ORACLE_NATIVE_ANALYSIS
#define LUAU_ORACLE_NATIVE_ANALYSIS

#include "Luau/Config.h"
#include "Luau/ConfigResolver.h"
#include "Luau/FileResolver.h"
#include "Luau/Frontend.h"
#include "Luau/LinterConfig.h"
#include "input.hpp"

#include <optional>
#include <string>
#include <vector>

namespace oracle {
    struct Sources : Luau::FileResolver {
        std::string source;

        std::optional<Luau::SourceCode> readSource(const Luau::ModuleName &name) override;
    };

    struct Configuration : Luau::ConfigResolver {
        Luau::Config config;

        Configuration();

        const Luau::Config &getConfig(const Luau::ModuleName &name, const Luau::TypeCheckLimits &limits) const override;
    };

    struct Analysis {
        Sources files;
        Configuration configuration;
        Luau::Frontend frontend;

        Analysis();

        std::vector<Luau::LintWarning> lint(const Input &input);
    };

    void configure();
}

#endif
