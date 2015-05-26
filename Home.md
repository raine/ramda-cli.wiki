## Ramda vs. LiveScript

| Ramda                     | LiveScript          |
|---------------------------|---------------------|
| `nth(0)`                  | `(.0)`              |
| `prop('name')`            | `(.name)`           |
| `add(1)`                  | `(+ 1)`             |
| `add(__, '!')`            | `(+ '!')`           |
| `pipe(length, gt(__, 2))` | `(.length > 2)`     |
| `isNil`                   | `(~= null)`         |
| `complement(isNil)`       | `(!~= null)`        |
| `match(/foo/)`            | `(is /foo/)`        |
| `replace('a', '')`        | `(- 'a')`           |
| `join(',')`               | `(* ',')`           |
| `split(',')`              | `(/ ',')`           |
| `to-upper`                | `(.to-upper-case!)` |
| `compose(g, f)`           | `g << f`, `g . f`   |
| `pipe(f, g)`              | `f >> g`            |