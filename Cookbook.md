Feel free to contribute to this document with ramda-cli snippets that have helped you.

#### Create a markdown formatted table of Ramda's functions

```sh
npm install -g markdown-table-cli
curl -s https://raine.github.io/ramda-json-docs/latest.json | \
  R 'project <[ name sig category ]>' \
    'map evolve sig: (-> it and "`#it`"), name: -> "[`#it`](http://ramdajs.com/docs/##it)"' \
  | md-table
```

| name                                                                | sig                                                                                                     | category |
| ------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- | -------- |
| [`add`](http://ramdajs.com/docs/#add)                               | `Number -> Number -> Number`                                                                            | Math     |
| [`adjust`](http://ramdajs.com/docs/#adjust)                         | `(a -> a) -> Number -> [a] -> [a]`                                                                      | List     |
| [`always`](http://ramdajs.com/docs/#always)                         | `a -> (* -> a)`                                                                                         | Function |
| [`aperture`](http://ramdajs.com/docs/#aperture)                     | `Number -> [a] -> [[a]]`                                                                                | List     |
| [`apply`](http://ramdajs.com/docs/#apply)                           | `(*... -> a) -> [*] -> a`                                                                               | Function |
| [`arity`](http://ramdajs.com/docs/#arity)                           | `(Number, (* -> *)) -> (* -> *)`                                                                        | Function |
| [`assoc`](http://ramdajs.com/docs/#assoc)                           | `String -> a -> {k: v} -> {k: v}`                                                                       | Object   |

#### Merge JSON files into a single object

```sh
cat *.json | R --slurp merge-all
```
