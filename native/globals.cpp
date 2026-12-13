#include "globals.hpp"

#include "Luau/Type.h"

#include <set>
#include <string>
#include <utility>

namespace oracle {
    void globals(std::ostream &output, const Analysis &analysis) {
        std::set<std::string> lines;
        const auto &scope = analysis.frontend.globals.globalScope;

        for (const auto &[symbol, binding] : scope->bindings) {
            const std::string name = symbol.c_str();
            lines.insert("value " + name);

            if (const auto *table = Luau::get<Luau::TableType>(Luau::follow(binding.typeId))) {
                for (const auto &[member, property] : table->props) {
                    std::string line = "member ";
                    line += name;
                    line += '.';
                    line += member;
                    lines.insert(std::move(line));
                }
            }
        }

        for (const auto &[name, type] : scope->exportedTypeBindings) {
            lines.insert("type " + name);
        }

        for (const auto &line : lines) {
            output << line << "\n";
        }
    }
}
