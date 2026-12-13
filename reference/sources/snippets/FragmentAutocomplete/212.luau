
type Success = {Code: "Success", Success: true, Data: any}
type Lock = {Code: "Locked", Success: false, Lock: string}
type Error = {Code: "Error", Success: false, Message: string}

local value = {} :: Success | Lock | Error

if value.Code == "@1" then

end
