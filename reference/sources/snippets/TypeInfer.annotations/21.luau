
                --!nonstrict
                local t = {}
                function t:f<T...>() end
                t:f<<IDoNotExist...>>()
            