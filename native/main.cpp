#include "analysis.hpp"
#include "globals.hpp"
#include "record.hpp"

#include <cstdio>
#include <exception>
#include <filesystem>
#include <fstream>
#include <sstream>
#include <stdexcept>
#include <string>
#include <string_view>
#include <utility>

namespace {
    std::ofstream create(const char *path) {
        std::ofstream output(path, std::ios::binary);

        if (!output) {
            throw std::runtime_error(std::string("cannot create ") + path);
        }

        return output;
    }

    void finish(std::ofstream &output, const char *path) {
        output.close();

        if (!output) {
            throw std::runtime_error(std::string("cannot write ") + path);
        }
    }

    oracle::Input input(const std::filesystem::path &root, const std::string &line) {
        const std::string_view entry(line);
        const auto separator = entry.find('\t');

        if (separator == std::string_view::npos) {
            throw std::runtime_error("manifest line has no mode: " + line);
        }

        const auto mode = entry.substr(separator + 1);

        if (mode != "mutate" && mode != "keep") {
            throw std::runtime_error("manifest line has an unknown mode: " + line);
        }

        std::string name(entry.substr(0, separator));
        std::ifstream file(root / name, std::ios::binary);

        if (!file) {
            throw std::runtime_error("cannot read " + name);
        }

        std::ostringstream buffer;
        buffer << file.rdbuf();

        return {std::move(name), buffer.str(), mode == "mutate"};
    }

    int run(int argc, char **argv) {
        oracle::configure();

        if (argc == 3 && std::string_view(argv[1]) == "globals") {
            const oracle::Analysis analysis;
            auto output = create(argv[2]);
            oracle::globals(output, analysis);
            finish(output, argv[2]);

            return 0;
        }

        if (argc != 4) {
            std::fprintf(stderr, "usage: %s <sources> <manifest> <output> | %s globals <output>\n", argv[0], argv[0]);

            return 2;
        }

        const std::filesystem::path root = argv[1];
        std::ifstream manifest(argv[2], std::ios::binary);

        if (!manifest) {
            throw std::runtime_error(std::string("cannot read ") + argv[2]);
        }

        auto output = create(argv[3]);
        const oracle::Analysis analysis;
        std::string line;

        while (std::getline(manifest, line)) {
            if (!line.empty() && line.back() == '\r') {
                line.pop_back();
            }

            oracle::record(output, input(root, line), analysis);
        }

        finish(output, argv[3]);

        return 0;
    }
}

int main(int argc, char **argv) {
    try {
        return run(argc, argv);
    } catch (const std::exception &error) {
        std::fprintf(stderr, "%s\n", error.what());

        return 1;
    }
}
