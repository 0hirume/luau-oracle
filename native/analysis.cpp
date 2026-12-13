#include "analysis.hpp"

#include "Luau/BuiltinDefinitions.h"
#include "Luau/Common.h"
#include "Luau/ExperimentalFlags.h"

#include <algorithm>
#include <cstring>

namespace oracle {
    std::optional<Luau::SourceCode> Sources::readSource(const Luau::ModuleName &name) {
        return Luau::SourceCode{source, Luau::SourceCode::Module};
    }

    Configuration::Configuration() {
        config.parseOptions.allowDeclarationSyntax = true;
    }

    const Luau::Config &
    Configuration::getConfig(const Luau::ModuleName &name, const Luau::TypeCheckLimits &limits) const {
        return config;
    }

    Analysis::Analysis() : frontend(Luau::SolverMode::New, &files, &configuration) {
        Luau::registerBuiltinGlobals(frontend, frontend.globals);
        Luau::freeze(frontend.globals.globalTypes);
    }

    std::vector<Luau::LintWarning> Analysis::lint(const Input &input) {
        files.source = input.source;

        Luau::FrontendOptions options;
        options.runLintChecks = true;

        auto lints = frontend.check(input.name, options).lintResult;
        frontend.clear();

        auto &warnings = lints.warnings;
        warnings.insert(warnings.end(), lints.errors.begin(), lints.errors.end());

        std::stable_sort(warnings.begin(), warnings.end(), [](const auto &left, const auto &right) {
            return left.location.begin < right.location.begin;
        });

        return warnings;
    }

    void configure() {
        for (auto *flag = Luau::FValue<bool>::list; flag; flag = flag->next) {
            if (std::strncmp(flag->name, "Luau", 4) == 0 && !Luau::isAnalysisFlagExperimental(flag->name)) {
                flag->value = true;
            }

            if (std::strcmp(flag->name, "DebugLuauUserDefinedClasses") == 0) {
                flag->value = true;
            }
        }
    }
}
