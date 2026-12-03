# TypeScript

- Run with `strict` on; do not loosen it per file. [tsconfig: strict](https://www.typescriptlang.org/tsconfig/#strict)
- Model states as a discriminated union (a shared literal field such as `kind`) and narrow on it, so impossible states do not type-check. [TypeScript Handbook: Narrowing](https://www.typescriptlang.org/docs/handbook/2/narrowing.html)
- Narrow instead of casting. No `any`, no `as X` to silence the checker. Use `typeof`, `in`, `instanceof`, a user-defined type predicate or a discriminated union. [TypeScript Handbook: Narrowing](https://www.typescriptlang.org/docs/handbook/2/narrowing.html)
- Parse unknown input once at the edge with a schema (zod `safeParse`), reject invalid input there, and pass the inferred type inward. The schema is the source; the type is `z.infer` of it.
- One schema or type per domain shape. No second hand-written type for something a model already describes. Raw third-party shapes stay private to the client file that parses them and return the domain model.
- Pure functions (parsing, grouping, rules) live in a `lib` folder with no IO and no framework imports, and each has a unit test.
- Handlers (routes, IPC, controllers) validate and call one service method. Services hold the business logic with typed params. Data access builds each query in one method.
- Do not use deprecated helpers when a replacement exists.
- Pages and screens read data through services, read the language once, and compose components.
- Monorepo: `packages/` holds what several apps reuse; `apps/` holds app-specific logic only. Imports go one way.
