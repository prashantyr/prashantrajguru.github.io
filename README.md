# Prashant Rajguru Portfolio | Static Curated Edition

## What changed
- Replaced the API-dependent repository list with a static curated collection. No loading spinner, search box or sorting dropdown.
- Grouped seven selected engineering repositories by RAG, Document AI, LLMOps, Security, MCP and FinOps.
- Displayed **all six** delivery skills with original idea, enhancements, current implementation and exact repository links.
- Preserved professional career, impact, contact, dark/light mode and a redacted public resume.

## Manual upload to GitHub Pages
1. Extract this ZIP.
2. Open `prashantyr/prashantrajguru.github.io` in GitHub.
3. Upload **the extracted files and assets folder** into the repository root, replacing `index.html`, `script.js` and `styles.css`.
4. Commit to `main`; keep Pages set to `main` and `/ (root)`.
5. Open https://prashantyr.github.io/prashantrajguru.github.io/ and hard-refresh.

The site has **no runtime GitHub API dependency**. Project data is embedded in `script.js`; the readable catalog is `projects.json`.

## Privacy
The included PDF is a public copy with the phone number removed and email retained. Do not accidentally upload the original private PDF.

## Editing
Edit `projects.json` for planning. To update displayed cards, mirror those changes into the `DATA` object at the beginning of `script.js` (the static build deliberately does not fetch JSON at runtime).

## Caveat
Descriptions of skill enhancements reflect the prepared starter direction and previously reported commits. Verify individual repository code before claiming production readiness.

## Visual update
Premium editorial redesign: image-based hero, stronger typographic hierarchy, elevated cards, spacing, accessible reduced-motion styling and mobile layouts. Visual in this file was generated with Microsoft Copilot.

## Repository link behavior
All project and skill links navigate in the same tab to avoid blocked new-tab navigation in embedded browsers. If an enterprise browser still blocks GitHub, use the GitHub profile directly in a standard browser. The website cannot override browser security policy.

## Additional sections
Added a four-step delivery approach, architecture principles and education.

## December layout correction
Removed the decorative image frame entirely to avoid a blank asset box when GitHub Pages files are incomplete. Replaced it with a CSS-only editorial focus panel. Reduced hero height, section padding, card padding and category gaps across desktop and mobile. This version does not require the AI sculpture asset.
