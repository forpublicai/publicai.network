# Welcome to Public AI

This GitHub hosts the website for the Public AI Network. The site itself is deployed using a local fork of jekyll/minima, lightly customized to allow things like custom navbar links. To edit the main front page, go to [https://github.com/forpublicai/publicai.network/blob/main/index.md](https://github.com/forpublicai/publicai.network/blob/main/index.md).

## Building and testing locally

```sh
bundle install
bundle exec jekyll serve      # preview at http://localhost:4000
bundle exec rake test         # production build + link check + regression tests
```

`rake test` is what CI (`.github/workflows/ci.yml`) runs on every pull request. It builds the
site with `JEKYLL_ENV=production`, runs [html-proofer](https://github.com/gjtorikian/html-proofer)
over internal links, images and scripts, then runs the tests in `test/`.
