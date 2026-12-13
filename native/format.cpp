#include "format.hpp"

namespace oracle {
    std::string position(const Luau::Position &value) {
        std::string result = std::to_string(value.line);
        result += ':';
        result += std::to_string(value.column);

        return result;
    }

    std::string range(const Luau::Location &location) {
        std::string result = position(location.begin);
        result += ' ';
        result += position(location.end);

        return result;
    }

    std::string escape(const std::string &text) {
        std::string result;
        result.reserve(text.size());

        for (const char character : text) {
            switch (character) {
            case '\\':
                result += "\\\\";
                break;

            case '\n':
                result += "\\n";
                break;

            case '\r':
                result += "\\r";
                break;

            default:
                result += character;
            }
        }

        return result;
    }
}
