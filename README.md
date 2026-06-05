# Gulab & Co Buyers Agents

Luxury editorial website for **Gulab & Co Buyers Agents** — Gold Coast & Australia wide.

**Live site:** Deploy via Netlify (see below)  
**Domain:** [www.gulabandco.com.au](https://www.gulabandco.com.au)

## Pages

| Page | File |
|------|------|
| Home | `index.html` |
| About | `about.html` |
| Services | `services.html` |
| Process | `process.html` |
| Contact | `contact.html` |
| Thank you | `thank-you.html` |

## Brand

| Role | Hex |
|------|-----|
| Primary gold | `#C5A46D` |
| Dark | `#111111` |
| Accent | `#D6B98A` |

## Contact Form

The discovery call form uses **Netlify Forms**. After deploy:

1. Log in to [Netlify](https://app.netlify.com)
2. Open your site → **Forms** → `discovery-call`
3. Set up email notifications to `hello@gulabandco.com.au`

Submissions redirect to `/thank-you.html`.

## Preview Locally

```bash
cd gulab-and-co
npx serve .
```

Open `http://localhost:3000`

> Note: Form submissions only work when deployed to Netlify.

## Deploy to Netlify

### Option A — Drag & drop
1. Zip the `gulab-and-co` folder
2. Go to [app.netlify.com/drop](https://app.netlify.com/drop)
3. Drop the zip file

### Option B — CLI
```bash
cd gulab-and-co
npx netlify-cli deploy --prod --dir=.
```

### Connect custom domain
1. Netlify → **Domain management** → Add `gulabandco.com.au`
2. Update DNS at your registrar (Netlify provides records)
3. Enable HTTPS (automatic)

## Social Media

Update URLs in `js/site-config.js` once accounts are created:

- Instagram: `@gulabandco_buyersagents`
- Facebook: `gulabandco.buyersagents`
- LinkedIn: `gulab-co-buyers-agents`

## Contact

- **Vinay Gandhi** — hello@gulabandco.com.au
- **Phone** — 0411 308 747
- **QLD Licence** — 4867542
