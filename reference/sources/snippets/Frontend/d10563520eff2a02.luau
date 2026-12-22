
        --!strict
        type Element = { key: (number | string)?, props: any?, ref: any, type: any }
        type NodeArray = { (NodeArray | boolean | number | string | Element | { [string]: (NodeArray | boolean | number | string | Element)?, UNIQUE_TAG: any? })? }
        export type Node = string | number | boolean | Element | NodeArray | { [string]: (NodeArray | boolean | number | string | Element)?, UNIQUE_TAG: any? }
        export type BaseProps = { tag: string?, children: Node? }
        export type ExtraProps = { size: number? }
        local function View(props: BaseProps & ExtraProps)
            return nil
        end
        return View
    