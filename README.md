# Lylo NKF escort chit filler

Open `index.html` in a browser (works offline, nothing is uploaded). Paste the month's rows from the sheet, tick the dates, set times/drivers/remarks, download the filled NKF chit.

- `src/app.html` is the page source. `./build.sh` bundles it with `vendor/pdf-lib.min.js` and `assets/nkf-blank-chit.pdf` into the single-file `index.html`.
- Only Contract rows are kept (clawback and Reimbursement are dropped). The first trip of a date is Arrived, the second is Departed.
- The driver name is read from column W, so paste from column A through at least column W.
- Limit for now: 16 dates per chit (4 pages x 4 rows).

## Website (GitHub Pages)

`.github/workflows/pages.yml` rebuilds `index.html` with `./build.sh` and publishes it to GitHub Pages on every push to `main` (and the current default branch `claude/dreamy-babbage-jsr33j`) (or run it by hand from the Actions tab).

One-time setup: in the repo go to **Settings → Pages → Build and deployment → Source** and pick **GitHub Actions**. The site is then at `https://<username>.github.io/nkf-automation/`.
