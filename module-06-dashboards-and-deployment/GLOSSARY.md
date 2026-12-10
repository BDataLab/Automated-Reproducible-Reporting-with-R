# Module 6 glossary

| Word | Plain meaning |
|---|---|
| **dashboard** | A page of cards (numbers, charts, tables) that you read at a glance |
| **`format: dashboard`** | The YAML line that turns a Quarto file into a dashboard |
| **row / column** | A `## Row` heading starts a row of cards; `### Column` starts a stack of cards |
| **card** | One box on the dashboard: a chart, a table or some text. A chunk makes one card |
| **value box** | A card with one big number, a title and an icon |
| **tabset** | A group of cards shown as tabs. `{.tabset}` on a row or column |
| **page** | A level-1 heading (`# Details`). Pages are shown by name at the top of the dashboard |
| **`nav-buttons`** | Buttons at the top of a dashboard that link to other pages |
| **`results: asis`** | A chunk option: what the code prints is read as Markdown |
| **website project** | A folder with a `_quarto.yml` (`type: website`): Quarto builds all its pages and links them |
| **`output-dir`** | The folder where the finished pages are saved (here `docs/`) |
| **navbar** | The menu at the top of the pages of a website |
| **relative link** | A link from one file to another by position (`reports/a.pdf`). It works anywhere |
| **absolute link** | A link with the full path on your computer (`C:/Users/...`). It breaks on the web |
| **static site** | A site made only of files. No server program runs |
| **hosting** | A computer on the internet that gives your files to visitors |
| **GitHub Pages** | Free hosting for a folder of a GitHub repository |
| **Netlify Drop** | Free hosting: drag a folder onto a web page |
| **`.nojekyll`** | An empty file that tells GitHub Pages to publish a folder as it is |
| **broken link** | A link to a file that does not exist |
| **exit status** | The number a script gives back when it ends: 0 = fine, 1 = something is wrong |
