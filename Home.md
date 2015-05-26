## Ramda vs. LiveScript

| Ramda                     | LiveScript        |
|---------------------------|-------------------|
| `add(1)`                  | `(+ 1)`           |
| `pipe(length, gt(__, 2))` | `(.length > 2)`   |
| `isNil`                   | `(~= null)`       |
| `complement(isNil)`       | `(!~= null)`      |
| `compose(g, f)`           | `g << f`, `g . f` |
| `pipe(f, g)`              | `f >> g`          |
