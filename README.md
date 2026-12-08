# Prashant Rajguru portfolio

A polished, responsive, no-build static portfolio based on the supplied resume. Includes resume download, project filters, theme toggle, career history, and contact links.

## Preview locally on macOS

```bash
cd site
python3 -m http.server 8000
```
Open http://localhost:8000.

## Publish for free using GitHub Pages

1. Sign in to GitHub as `prashantyr` and create a **public** repository named `portfolio` (or another name).
2. Upload **the contents of this `site` directory** to the repository root, including `index.html`, `styles.css`, `script.js`, and `assets/`.
3. In the repository, go to **Settings > Pages**. Under **Build and deployment**, select **Deploy from a branch**, choose `main` and `/ (root)`, then save.
4. After GitHub Pages publishes, visit `https://prashantyr.github.io/portfolio/` (if the repo is named `portfolio`). If the repo is named `prashantyr.github.io`, visit `https://prashantyr.github.io/` instead.
5. Optional: add a custom domain in Pages settings and configure DNS with your domain registrar.

GitHub Pages is public. The PDF includes personal contact details. Remove anything you do not want public before publishing.

## Customize

- Edit `index.html` for biography, achievements, experience, and contact details.
- Edit the `projects` array in `script.js` to add, remove or revise project cards.
- Project cards currently link to the GitHub repository listing, not unverified individual repository URLs. Replace each card's link with a verified repo URL when ready.
- Replace `assets/Prashant_Rajguru_Resume.pdf` to update the downloadable resume.
- Edit `styles.css` to change colors and layouts.

## Notes

- Metrics and accomplishments are taken from the supplied resume and have not been independently verified.
- The resume includes overlapping dates in its earlier roles; the site does not silently correct them.
- No backend, API key, database, tracking, or contact form is required. GitHub Pages is suitable for this static site.
- For a custom domain, social sharing preview image, or live GitHub API synchronization, additional configuration can be added later.
