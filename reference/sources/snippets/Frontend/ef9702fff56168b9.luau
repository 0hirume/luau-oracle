
        --!strict
        local M = require(game.ModuleA)

        local version: string = M.version
        local answer: number = M.answer
        local nextValue: number = M.inc(answer)

        return version, nextValue
    