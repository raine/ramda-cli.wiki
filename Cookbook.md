Feel free to contribute to this document with ramda-cli snippets that have helped you.

<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
## Recipes

- [Create a markdown formatted table of Ramda's functions](#create-a-markdown-formatted-table-of-ramdas-functions)
- [Merge JSON files into a single object](#merge-json-files-into-a-single-object)
- [Unwrap a list of objects into Line Delimited JSON](#unwrap-a-list-of-objects-into-line-delimited-json)
- [Read filenames from stdin as an object of `{filename: body}`](#read-filenames-from-stdin-as-an-object-of-filename-body)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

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

#### Merge JSON files into a single object

```sh
cat *.json | R --slurp merge-all
```

#### Unwrap a list of objects into Line Delimited JSON

```sh
cat data.json | R --unslurp --compact identity
```

#### Read filenames from stdin as an object of `{filename: body}`

```sh
find . -name '*.txt' | R -r --slurp 'map -> (it): read-file it' merge-all
```
