# Gulab & Co Buyers Agents

Luxury editorial website for **Gulab & Co Buyers Agents** — Gold Coast & Australia wide.

**Live site:** [gulab-and-co.vercel.app](https://gulab-and-co.vercel.app)

## Pages

| Page | URL |
|------|-----|
| Home | `/` |
| About | `/about` |
| Services | `/services` |
| Process | `/process` |
| Contact | `/contact` |

## Download & run locally

```powershell
git clone https://github.com/YOUR_USERNAME/gulab-and-co.git
cd gulab-and-co
.\dev.ps1
```

Or without git: download the repo as ZIP from GitHub → **Code** → **Download ZIP**.

Preview opens at `http://localhost:3000`

## Brand

| Role | Hex |
|------|-----|
| Primary gold | `#C5A46D` |
| Dark | `#111111` |
| Accent | `#D6B98A` |

## Deploy to Vercel

```powershell
cd gulab-and-co
.\deploy-vercel.ps1
```

Or: `npx vercel deploy --prod --yes`

## Push to GitHub (share with others)

One-time setup:

```powershell
gh auth login
.\setup-github.ps1
```

This creates a **public** repo and pushes the full site so others can view, clone, and download it.

## Contact form

The discovery call form uses **Netlify Forms**. On Vercel, form submissions need [Netlify](https://www.netlify.com), [Formspree](https://formspree.io), or similar. Phone and email links work everywhere.

## Social media

Update URLs in `js/site-config.js`:

- Instagram: `@gulabandco_buyersagents`
- Facebook: `gulabandco.buyersagents`
- LinkedIn: `gulab-co-buyers-agents`

## Contact

- **Vinay Gandhi** — hello@gulabandco.com.au
- **Phone** — 0411 308 747
- **QLD Licence** — 4867542
