#include "record.hpp"

#include "Luau/Linter.h"
#include "collector.hpp"
#include "format.hpp"
#include "mutations.hpp"
#include "parse.hpp"
#include "tokens.hpp"

namespace oracle {
    void record(std::ostream &output, const Input &input, const Analysis &analysis) {
        Luau::Allocator allocator;
        Luau::AstNameTable names(allocator);
        const auto result = parse(input.source, names, allocator);

        output << "input " << input.name << "\n";
        verdict(output, result);

        if (!result.errors.empty()) {
            output << "end\n";

            return;
        }

        Collector collector;
        result.root->visit(&collector);

        for (const auto &node : collector.nodes) {
            output << "node " << node << "\n";
        }

        const auto tokens = tokenize(input.source, names);

        for (const auto &token : tokens) {
            output << "token " << token.category << " " << range(token.location) << "\n";
        }

        collector.resolve(tokens);

        for (const auto &binding : collector.bindings) {
            output << "binding " << binding << "\n";
        }

        for (const auto &location : collector.names) {
            output << "name " << location << "\n";
        }

        Luau::LintOptions options;
        options.warningMask = ~0ull;
        options.disableWarning(Luau::LintWarning::Code_DeprecatedApi);
        options.disableWarning(Luau::LintWarning::Code_TableOperations);

        for (const auto &warning : Luau::lint(
                 result.root,
                 names,
                 analysis.frontend.globals.globalScope,
                 &analysis.module,
                 result.hotcomments,
                 options
             )) {
            output << "lint " << Luau::LintWarning::getName(warning.code) << " " << range(warning.location) << "\n";
        }

        output << "end\n";

        if (input.mutate) {
            mutate(output, input, tokens);
        }
    }
}
