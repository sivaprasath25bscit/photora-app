# Prompt 25: Photora AI Legal Awareness Assistant & Login Page

> **Disclaimer:** Educational and informational demo only — not formal legal advice. Local authentication runs purely in your browser (`localStorage`) with no external backend or live OAuth keys.

## Overview

Built a standalone, mobile-friendly, blue-and-white web application in [`web-app/`](../../web-app/) requiring **zero build tools or external dependencies**. Open `web-app/index.html` directly in any browser on desktop or mobile.

## Features Implemented

### 1. Clean Blue & White Login Experience
- **Email & Password Login** with inline validation and password visibility toggle (`Show / Hide`)
- **Create Account (Sign Up)** view with full name, email, password, confirm password validation, and duplicate-email check
- **Forgot Password** interactive reset flow with email validation and reset confirmation
- **Google Login** option with clean account selector dialog *(clearly labeled as local browser demo sign-in — no fake credentials or live OAuth secret)*
- Persistent browser session (`localStorage`) and **Logout** support

### 2. Photora AI Legal Awareness Assistant
- Answers Indian photography legal questions in **simple, plain language** using a rich offline scoring engine powered by all topics from **Prompts 1–24**
- Covers: public rules, basic legal rights, street photography, privacy, malls & private security, railways & metro, airports, police interactions, public events, consent & model releases, copyright (**Sec. 17, 22, 57**), safe social media sharing, protecting personal photos (**3-2-1 rule**), public vs. private, drones (**Drone Rules, 2021 / Digital Sky**), government buildings (**Official Secrets Act**), online misuse & **cybercrime.gov.in**, dispute handling (**C.A.L.M.**), children's privacy (**POCSO / JJ Act / DPDP Sec. 9**), video/audio recording, and real-life scenarios
- **Quick-topic chips**, **starter questions**, **copy response button**, **clear chat**, and **per-user saved chat history**
- Built-in **Quick Quiz** tab (interactive MCQ mode with instant explanations & score tracking)
- Persistent educational **disclaimer banner**
- **Mobile-first responsive layout** (collapsible topics drawer on narrow screens)

## File Structure

```text
web-app/
├── index.html      # Semantic markup for Login/Auth screens, AI Assistant, and Quick Quiz
├── styles.css      # Clean blue-and-white Material-inspired responsive design system
├── knowledge.js    # Structured plain-language Q&A knowledge base + interactive MCQs
└── app.js          # Auth logic (localStorage), chat engine, copy/history, and quiz controller
```

## How to Run

1. Open `web-app/index.html` directly in Chrome, Edge, Safari, or Firefox.
2. Sign in with **Create Account** or **Continue with Google (Demo)**.
3. Ask any question like *"Can mall security delete my photos?"*, *"Who owns copyright for a paid shoot?"*, or *"Can I fly a drone near an airport?"*.

---

*Prompt 25 of 25 — Photora App documentation series.*
