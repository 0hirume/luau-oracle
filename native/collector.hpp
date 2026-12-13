#ifndef LUAU_ORACLE_NATIVE_COLLECTOR
#define LUAU_ORACLE_NATIVE_COLLECTOR

#include "Luau/Ast.h"
#include "tokens.hpp"

#include <set>
#include <string>
#include <vector>

namespace oracle {
    class Collector : public Luau::AstVisitor {
    public:
        using Luau::AstVisitor::visit;

        std::vector<std::string> nodes;
        std::vector<std::string> bindings;
        std::set<std::string> names;

        bool visit(Luau::AstType *node) override;

        bool visit(Luau::AstTypePack *node) override;

        bool visit(Luau::AstNode *node) override;

        void resolve(const std::vector<Token> &tokens);

    private:
        std::vector<const Luau::AstStatDeclareExternType *> externals;
        std::vector<Luau::Location> regions;
        std::vector<Luau::Location> attributes;

        void name(const Luau::Location &location);

        void generic(const Luau::Location &location, const char *text);

        void generics(
            const Luau::AstArray<Luau::AstGenericType *> &types, const Luau::AstArray<Luau::AstGenericTypePack *> &packs
        );

        void attributed(const Luau::AstArray<Luau::AstAttr *> &list);

        void declare(const Luau::AstLocal *local);

        void implicit(const Luau::AstLocal *local);
    };
}

#endif
