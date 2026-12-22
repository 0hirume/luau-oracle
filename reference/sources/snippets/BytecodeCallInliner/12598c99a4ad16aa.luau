
        function treeInsertLike(root, key, flag)
            local y = nil
            local x = root
            while x do
                y = x
                local cmp = key - x.k
                if cmp < 0 then
                    x = x.left
                elseif cmp > 0 then
                    x = x.right
                else
                    return "found"
                end
            end
            local z = { k = key }
            if flag then
                z.tag = 1
            else
                z.tag = 2
            end
            if not y then
                return "root"
            else
                return "child"
            end
        end
    