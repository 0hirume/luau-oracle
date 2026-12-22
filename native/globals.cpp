#include "globals.hpp"

#include <set>
#include <string>

namespace oracle {
    void globals(std::ostream &output, const Analysis &analysis) {
        std::set<std::string> lines;
        const auto &scope = analysis.frontend.globals.globalScope;

        for (const auto &[symbol, binding] : scope->bindings) {
            lines.insert(std::string("value ") + symbol.c_str());
        }

        for (const auto &[name, type] : scope->exportedTypeBindings) {
            lines.insert("type " + name);
        }

        for (const auto &line : lines) {
            output << line << "\n";
        }
    }
}
