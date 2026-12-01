# Md Borhan Uddin — Portfolio (Flutter Web)

An editorial, type-led portfolio built with Flutter Web: a fixed index rail, a ruled
"index of work" whose rows open in place, and no stock hero images or entrance animations.

## Run locally

```bash
cd borhan_portfolio
flutter create . --platforms web   # generates favicon, icons and manifest; keeps lib/ and web/index.html
flutter pub get
flutter run -d chrome
```

## Edit content

Everything you might change (projects, links, experience, skills, facts) is in
`lib/data.dart`. Replace `assets/MD_Borhan_Uddin_Resume.pdf` to update the CV download.

## Structure

```
lib/
  main.dart            app entry
  theme.dart           palette, type scale, breakpoints
  data.dart            all content
  home_page.dart       layout, scroll-spy navigation
  sections/            rail, intro, work index, experience, toolkit, open source, contact
  widgets/common.dart  links, section heads, bullets, clock, tags
```

## Deploy

**Firebase Hosting**

```bash
flutter build web --release
firebase init hosting      # public directory: build/web, single-page app: yes
firebase deploy
```

**GitHub Pages** (repo named `<username>.github.io` serves from the root)

```bash
flutter build web --release --base-href "/"
# push the contents of build/web to the gh-pages branch, or use a GitHub Actions workflow
```

For a project repo such as `github.com/Borhan-BAIUST/portfolio`, use `--base-href "/portfolio/"`.
