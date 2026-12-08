# Prashant Rajguru portfolio

Static GitHub Pages website for `prashantyr/prashantrajguru.github.io`.

## Deploy an update

Upload the **contents** of this package into the existing repository root, replacing `index.html`, `styles.css`, `script.js` and the resume in `assets/`. Commit to `main`. Existing GitHub Pages settings (`main` and `/ (root)`) remain unchanged.

Published project site: https://prashantyr.github.io/prashantrajguru.github.io/

## GitHub projects

`script.js` fetches public non-fork repositories from `https://api.github.com/users/prashantyr/repos?per_page=100&type=owner&sort=updated` in the visitor's browser. Each card links to the actual `html_url` from GitHub, not the repositories listing. Search, language filters, sorting, stars and updated dates are supported. Repositories are live, so newly published public repositories appear without editing the site, subject to GitHub API availability and rate limits. If API access fails, a GitHub profile fallback is displayed. If more than 100 repositories exist, pagination will need to be added.

## Resume

The public PDF is named `Prashant Rajguru - FDE Director & Principal Resume.pdf`. The telephone number has been redacted from the PDF, while the email address is retained. Do not upload the original private resume in place of this redacted version.

## Recommended next upgrades

- Curate a small featured-project section with verified demos, architecture diagrams and screenshots.
- Add real certification/award evidence and publication links.
- Add a professional headshot and an Open Graph social sharing image.
- Configure a custom domain if desired.
- Add privacy-conscious analytics and a contact form with spam controls if needed.

No build step or paid hosting required.
