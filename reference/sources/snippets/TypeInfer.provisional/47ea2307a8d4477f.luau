
        function f(a:{fn:()->(T,U...)}): ()
            if type(a) == 'boolean' then
                local a1:boolean=a
            elseif a.fn() then
                local a2:{fn:()->(T,U...)}=a
            end
        end
    