# Wiki info

## Sidebar
For generating the sidebar we use [github-wiki-sidebar](https://www.npmjs.com/package/github-wiki-sidebar).

To use this you need to install this package globally with:
```shell
npm install github-wiki-sidebar -g
```

To update the sidebar use:
```shell
github-wiki-sidebar --silent
```

To inspect or modify the options of the tool see `options.json`

## Generating PDF

To generate a PDF from the wiki we use [pandoc](https://pandoc.org/)

It is required to install it. [See pandoc docs for more info](https://pandoc.org/installing.html)

When you have pandoc you can generate a PDF with:
```shell
sh ./pandoc/convert.bash
```