#include "mutations.hpp"

#include "parse.hpp"

#include <algorithm>
#include <cstddef>
#include <string>

namespace oracle {
    namespace {
        constexpr std::size_t MUTATIONS = 8;

        std::vector<std::size_t> lines(const std::string &source) {
            std::vector<std::size_t> starts{0};

            for (std::size_t index = 0; index < source.size(); ++index) {
                if (source[index] == '\n') {
                    starts.push_back(index + 1);
                }
            }

            return starts;
        }

        std::size_t offset(const std::vector<std::size_t> &starts, const Luau::Position &value) {
            return starts[value.line] + value.column;
        }
    }

    void mutate(std::ostream &output, const Input &input, const std::vector<Token> &tokens) {
        std::vector<Luau::Location> code;

        for (const auto &token : tokens) {
            if (token.type != Luau::Lexeme::Comment && token.type != Luau::Lexeme::BlockComment) {
                code.push_back(token.location);
            }
        }

        if (code.empty()) {
            return;
        }

        const auto &source = input.source;
        const auto starts = lines(source);
        const auto count = std::min(MUTATIONS, code.size());

        for (std::size_t step = 0; step < count; ++step) {
            const auto index = (2 * step + 1) * code.size() / (2 * count);
            const auto begin = offset(starts, code[index].begin);
            const auto end = offset(starts, code[index].end);

            for (const bool duplicate : {false, true}) {
                const char *operation = duplicate ? "duplicate" : "delete";
                std::string mutated(source, 0, duplicate ? end : begin);

                if (duplicate) {
                    mutated.append(source, begin, end - begin);
                }

                mutated.append(source, end);

                Luau::Allocator allocator;
                Luau::AstNameTable names(allocator);

                output << "input " << input.name << "#" << operation << "-" << index << "\n";
                output << "mutation " << input.name << " " << operation << " " << begin << " " << end << "\n";
                verdict(output, mutated, parse(mutated, names, allocator, true));
                output << "end\n";
            }
        }
    }
}
