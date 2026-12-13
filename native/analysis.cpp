#include "analysis.hpp"

#include "Luau/BuiltinDefinitions.h"
#include "Luau/Common.h"
#include "Luau/ExperimentalFlags.h"

#include <cstring>
#include <memory>

namespace oracle {
    Analysis::Analysis()
        : frontend(Luau::SolverMode::New, &files, &configuration), module(std::make_shared<Luau::TypeArena>()) {
        module.checkedInNewSolver = true;
        Luau::registerBuiltinGlobals(frontend, frontend.globals);
        Luau::freeze(frontend.globals.globalTypes);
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
