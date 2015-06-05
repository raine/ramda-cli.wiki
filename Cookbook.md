Feel free to contribute to this document with ramda-cli snippets that have helped you.

<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
## Recipes

- [Create a markdown formatted table of Ramda's functions](#create-a-markdown-formatted-table-of-ramdas-functions)
- [Merge JSON files into a single object](#merge-json-files-into-a-single-object)
- [Unwrap a list of objects into Line Delimited JSON](#unwrap-a-list-of-objects-into-line-delimited-json)
- [Read filenames from stdin as an object of `{filename: body}`](#read-filenames-from-stdin-as-an-object-of-filename-body)
- [Inspect MongoDB collection as a table](#inspect-mongodb-collection-as-a-table)
- [Create an `<img>` tag based on `identify` output](#create-an-img-tag-based-on-identify-output)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

#### Create a markdown formatted table of Ramda's functions

Output from ramda-cli can be piped to
[markdown-cli-table](https://github.com/raine/markdown-table-cli) to create a
Markdown formatted table.

```sh
npm install -g markdown-table-cli
curl -s https://raine.github.io/ramda-json-docs/latest.json | \
  R 'project <[ name sig category ]>' \
    'map evolve sig: (-> it and "`#it`"), name: -> "[`#it`](http://ramdajs.com/docs/##it)"' \
  | md-table
```

| name                                            | sig                                | category |
| ----------------------------------------------- | ---------------------------------- | -------- |
| [`add`](http://ramdajs.com/docs/#add)           | `Number -> Number -> Number`       | Math     |
| [`adjust`](http://ramdajs.com/docs/#adjust)     | `(a -> a) -> Number -> [a] -> [a]` | List     |
| [`always`](http://ramdajs.com/docs/#always)     | `a -> (* -> a)`                    | Function |
| [`aperture`](http://ramdajs.com/docs/#aperture) | `Number -> [a] -> [[a]]`           | List     |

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

#### Inspect MongoDB collection as a table

Install [`flat`](https://www.npmjs.com/package/flat) to `$HOME/node_modules`.
It's used to flatten a deep structure into a shallow object.

```sh
mongoexport -d test -c zips --jsonArray -q '{state: "NY"}' --sort '{pop: -1}' |\
  R 'map require \flat' -o table | less
```

> Data: http://media.mongodb.org/zips.json

The result looks something like this:

<img width="619" height="427" src="https://github.com/raine/ramda-cli/wiki/images/mongoexport.png" />

#### Create an `<img>` tag based on `identify` output

```sh
$ identify test.png
test.png PNG 594x472 594x472+0+0 8-bit sRGB 187KB 0.000u 0:00.009

$ img-tag test.png
<img src="test.png" width="594" height="472">
```

```sh
#!/usr/bin/env bash

identify "$1" | R -Rr \
  'match /(^.+?) .+\b(\d+)x(\d+)\b/' \
  'tail' \
  'zip-obj [\src, \width, \height]' \
  'h \img, _' \
  '.outer-HTML' \
  'replace "<\/img>", ""'
```

I use this to create img tags for retina images with dimensions of half the
size (for GitHub READMEs). For that you have to add this after the `zip-obj`
line.

```sh
'f=parse-int >> (/ 2); evolve width: f, height: f' \
```
