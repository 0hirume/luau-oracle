#include "parse.hpp"

#include "Luau/Parser.h"
#include "format.hpp"

namespace oracle {
    Luau::ParseResult
    parse(const std::string &source, Luau::AstNameTable &names, Luau::Allocator &allocator, bool declarations) {
        Luau::ParseOptions options;
        options.allowDeclarationSyntax = declarations;
        options.captureComments = true;

        return Luau::Parser::parse(source.data(), source.size(), names, allocator, options);
    }

    void verdict(std::ostream &output, const std::string &source, const Luau::ParseResult &result) {
        if (result.errors.empty()) {
            output << "accepted\n";

            Luau::Allocator allocator;
            Luau::AstNameTable names(allocator);

            if (!parse(source, names, allocator, false).errors.empty()) {
                output << "requires allowDeclarationSyntax\n";
            }
        } else {
            const auto &error = result.errors.front();
            output << "rejected " << position(error.getLocation().begin) << " " << escape(error.getMessage()) << "\n";
        }
    }
}
