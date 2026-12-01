# SEO setup — mdborhanuddin.netlify.app

Goal: when someone searches **"Md Borhan Uddin"** (and variations like "Borhan Uddin
Flutter", "Md Borhan Uddin Flutter developer"), this portfolio shows up at or near the top.

Status: **section 2.1–2.4 applied (Dec 2, 2026). Sections 3–4 are yours to do.**

---

## 0. Honest expectations

- **"Md Borhan Uddin Flutter" / "Borhan Uddin Flutter developer"** — very achievable,
  usually within 1–4 weeks of Google indexing the site.
- **"Md Borhan Uddin" alone** — achievable but not guaranteed. It is a common name, so
  other people (and their LinkedIn/Facebook profiles) compete for it. The steps in
  sections 3 and 4 (Search Console + links from your own profiles) are what move this.
- Google decides ranking; no setting can force position #1. These steps give the site
  every signal Google uses to connect your name to this page.

---

## 1. The Flutter Web problem (why this matters)

Flutter Web draws the page on a `<canvas>`. Google can run the JavaScript, but it
**cannot read text drawn on a canvas** — so today Google sees almost nothing except what
is in `web/index.html` (title + one description line). Your name, projects and
experience are invisible to search engines.

Fix: put real, readable content in `web/index.html` itself — the same content visitors
see, shown as plain HTML while the app loads and then replaced by the Flutter app. This
is standard and allowed, because it matches the visible page (it is not hidden
keyword-stuffing, which Google penalises).

---

## 2. Code changes (to apply after approval)

All in `web/` — no changes to the Dart code or design.

### 2.1 `web/index.html` — head tags

| Tag | Proposed value |
|---|---|
| `<title>` | `Md Borhan Uddin — Flutter Developer (Android, iOS, Web)` |
| meta description | `Md Borhan Uddin is a Flutter developer in Cumilla, Bangladesh with 3.5+ years building Android, iOS and Flutter Web apps — 7 live in the stores, including apps with 10K+ downloads.` |
| `<link rel="canonical">` | `https://mdborhanuddin.netlify.app/` |
| `meta name="author"` | `Md Borhan Uddin` |
| `meta name="robots"` | `index, follow` |
| Open Graph (`og:title`, `og:description`, `og:url`, `og:type=profile`, `og:image`) | for good previews when the link is shared on LinkedIn, WhatsApp, Facebook |
| Twitter card (`summary_large_image`) | same, for X/Twitter |

### 2.2 `web/index.html` — structured data (JSON-LD)

A `Person` schema telling Google exactly who this page is about and which profiles are
the same person (`sameAs`). This is the strongest signal for name searches.

```json
{
  "@context": "https://schema.org",
  "@type": "Person",
  "name": "Md Borhan Uddin",
  "alternateName": ["Borhan Uddin", "Md. Borhan Uddin"],
  "jobTitle": "Flutter Developer",
  "url": "https://mdborhanuddin.netlify.app/",
  "image": "https://mdborhanuddin.netlify.app/assets/assets/borhan.jpg",
  "address": { "@type": "PostalAddress", "addressLocality": "Cumilla", "addressCountry": "BD" },
  "alumniOf": "Bangladesh Army International University of Science & Technology (BAIUST)",
  "worksFor": { "@type": "Organization", "name": "DevxHub Ltd." },
  "knowsAbout": ["Flutter", "Dart", "Android", "iOS", "Flutter Web", "Firebase", "BLoC", "Riverpod"],
  "sameAs": [
    "https://github.com/Borhan-BAIUST",
    "https://www.linkedin.com/in/mdborhan/",
    "https://pub.dev/packages/flutter_zoom_image"
  ]
}
```

(Phone number and email are deliberately left out of the structured data.)

### 2.3 `web/index.html` — readable page content

Replace the current `MD BORHAN UDDIN — LOADING` boot text with a real HTML version of
the page, styled in the site's paper/ink colours, removed when Flutter's first frame
appears (the existing `flutter-first-frame` listener already does this):

- `<h1>Md Borhan Uddin</h1>` + "Flutter Developer — Android, iOS, Web"
- the intro paragraph
- a list of projects (name, domain, one line each)
- experience (roles + companies), education
- links: GitHub, LinkedIn, pub.dev, CV, email

### 2.4 New files

- `web/robots.txt` — allow everything, point to the sitemap.
- `web/sitemap.xml` — one URL (`https://mdborhanuddin.netlify.app/`).
- `web/og-image.png` — 1200×630 share image (name, title, photo, site colours).
- Google Search Console verification file (`googleXXXX.html`) — Google gives you this
  in step 3.

### 2.5 Optional (Dart side, small)

- Turn on Flutter's accessibility semantics so the app also exposes its text to the
  DOM. Helps screen readers and gives search engines a second readable copy. Small
  performance cost; can be skipped since 2.3 already covers search.

---

## 3. Things you do (I can't do these — they need your Google login)

1. **Google Search Console** — https://search.google.com/search-console
   - Add property → **URL prefix** → `https://mdborhanuddin.netlify.app/`
   - Verify with the **HTML file** method → download the file → send it to me; it goes
     in `web/` and ships with the next deploy → click Verify.
   - **Sitemaps** → submit `sitemap.xml`.
   - **URL Inspection** → paste the site URL → **Request indexing**.
2. **Bing Webmaster Tools** — https://www.bing.com/webmasters → "Import from Google
   Search Console" (one click once step 1 is done). Also covers DuckDuckGo and Yahoo.

---

## 4. Links from your own profiles (big impact for name searches)

Google trusts a page more when your established profiles point to it. Add
`https://mdborhanuddin.netlify.app` to:

- [ ] **LinkedIn** → Edit intro → Website (and the "Contact info" section)
- [ ] **GitHub** profile → Edit profile → Website; also a profile README
      (`Borhan-BAIUST/Borhan-BAIUST` repo) with a link
- [ ] **pub.dev / flutter_zoom_image** README — "Author: Md Borhan Uddin" with the link
      (if the company is fine with it)
- [ ] Facebook / X / Stack Overflow / Medium / dev.to profiles, wherever you have one
- [ ] Email signature and CV PDF (add the URL to the CV header)

---

## 5. Custom domain (optional, recommended)

A domain like **mdborhanuddin.com** or **borhanuddin.dev** (~$10–15/year) helps:
an exact-name domain is a relevant signal and looks more credible on a CV. If you buy
one, do it **before** step 3, so Search Console and all profile links use the final
address from the start (switching later means redoing them).

---

## 6. After launch — checks

- Search `site:mdborhanuddin.netlify.app` on Google — shows once it's indexed.
- Rich Results Test (https://search.google.com/test/rich-results) — confirms the
  `Person` structured data is read.
- Share the link in a LinkedIn message to yourself — confirms the preview image and
  title.
- Search Console → **Performance** after 1–2 weeks — shows which searches find you.

---

## Order of work

1. Decide: keep `mdborhanuddin.netlify.app` or buy a custom domain (section 5).
2. Approve section 2 → I apply it, rebuild, you upload the zip to Netlify.
3. You do section 3 (Search Console) — send me the verification file.
4. You update your profiles (section 4).
5. Wait 1–4 weeks; check with section 6.
