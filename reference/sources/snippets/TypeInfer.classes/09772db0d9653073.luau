
@checked declare function require(target: any): any
declare function sqrt(n: number): number
declare function tostring<T>(value: T): string

declare class: {
    isa: @checked (o: unknown, c: class) -> boolean,
    classof: @checked (o: unknown) -> class?
}
