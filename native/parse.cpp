#include "parse.hpp"

#include "Luau/Parser.h"
#include "format.hpp"

namespace oracle {
    Luau::ParseResult parse(const std::string &source, Luau::AstNameTable &names, Luau::Allocator &allocator) {
        Luau::ParseOptions options;
        options.allowDeclarationSyntax = true;
        options.captureComments = true;

        return Luau::Parser::parse(source.data(), source.size(), names, allocator, options);
    }

    void verdict(std::ostream &output, const Luau::ParseResult &result) {
        if (result.errors.empty()) {
            output << "accepted\n";
        } else {
            const auto &error = result.errors.front();
            output << "rejected " << position(error.getLocation().begin) << " " << escape(error.getMessage()) << "\n";
        }
    }
}
