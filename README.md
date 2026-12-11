## clifton.io

The HTML / resources for the https://clifton.io landing page

This project uses [Jekyll](https://jekyllrb.com/) with a slightly customized
version of the default [minima](https://github.com/jekyll/minima) theme.

### Setup

Check out the [Quickstart](https://jekyllrb.com/docs/) guide on the Jekyll docs website.

I personally use Windows 10 and WSL2 for running this project on my machine (everything works great).

Once the pre-requisites are downloaded you can clone this repo and get started:
```sh
git clone git@github.com:bsclifton/clifton.io.git
cd clifton.io
bundle install
```

You can start serving the content so you can view it live. This will do
live reloads and you can browse by visiting http://localhost:4000
```sh
bundle exec jekyll serve
```

### Deploying

Partially automated. Only really usable by Brian.
Will eventually be wired up to GitHub actions.

```
./upload.sh
scp ./install.sh brian@clifton.io:~/
ssh brian@clifton.io
./install.sh
```

### Attribution

The account icons on the Contact me page (`assets/icons/`) are brand logos, used only to link to
my profiles on those sites. They belong to their respective trademark owners.

- **YouTube, GitHub, X, eBay:** from [Simple Icons](https://simpleicons.org/) v16.40.0
  ([CC0 1.0](https://github.com/simple-icons/simple-icons/blob/develop/LICENSE.md)), colored per
  each brand's guidelines. The single-color eBay mark is split into its four letters with eBay's
  logo colors.
- **LinkedIn:** from the social icon set in the [minima](https://github.com/jekyll/minima) Jekyll
  theme ([MIT](https://github.com/jekyll/minima/blob/master/LICENSE.txt)), in LinkedIn blue.
- **Email (envelope):** drawn for this site; no attribution needed.
