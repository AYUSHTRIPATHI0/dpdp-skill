# DPDP Audit Skill — by Sitekraft.dev

A free, lightweight, open-source developer skill for **Claude Code**, **Antigravity**, and **Cursor** that scans any website or web app codebase for **India DPDP Act (2023)** compliance gaps.

> **Live Website Check:** Want to scan your deployed site too? Try the **[Free DPDP Checker on Sitekraft.dev](https://sitekraft.dev/dpdp)**.

---

## What It Checks

1. **Missing Privacy Policy (Section 5)** — Verifies privacy notice routes (`/privacy`, `/privacy-policy`), footer links, and required disclosures.
2. **No Consent Banner (Section 6)** — Checks for consent banners and whether analytics/trackers (`gtag`, `fbq`, `posthog`, `mixpanel`, etc.) load only after explicit consent.
3. **Forms Without Consent (Section 6(1))** — Audits `<form>` elements collecting personal data for unchecked consent checkboxes and privacy policy links.
4. **No Data Deletion Route (Section 12)** — Looks for self-serve account/data deletion pages or API endpoints (`/delete-account`, `DELETE /api/user`, etc.).
5. **No Grievance Contact (Section 13)** — Checks for Grievance Officer / DPO details and dedicated contact emails (`grievance@`, `privacy@`, `dpo@`).

Outputs a clean Markdown **checklist with exact `file:line` locations and framework-specific fix suggestions**.

---

## Installation

### Antigravity
Copy this folder into your project's `.agents/skills/` or global `~/.gemini/config/skills/` directory:
```bash
mkdir -p .agents/skills/dpdp-audit
cp SKILL.md .agents/skills/dpdp-audit/SKILL.md
cp -r scripts .agents/skills/dpdp-audit/
```

### Claude Code
Copy `SKILL.md` (and optional `scripts/`) into `.claude/skills/dpdp-audit/` (project) or `~/.claude/skills/dpdp-audit/` (global):
```bash
mkdir -p .claude/skills/dpdp-audit
cp SKILL.md .claude/skills/dpdp-audit/SKILL.md
cp -r scripts .claude/skills/dpdp-audit/
```

### Cursor
Copy the `.mdc` rule into your project's `.cursor/rules/` directory:
```bash
mkdir -p .cursor/rules
cp .cursor/rules/dpdp-audit.mdc /path/to/your-project/.cursor/rules/
```

---

## Usage

Ask your AI coding assistant:
> *"Run a DPDP audit on this codebase."*
> *"Scan this project for DPDP Act compliance gaps."*

You can also run the zero-dependency pre-scanner directly in your terminal:
```bash
chmod +x scripts/dpdp-scan.sh
./scripts/dpdp-scan.sh /path/to/your-project
```

---

## Example Output

```markdown
## DPDP Act Compliance Checklist

**Scanned:** `my-nextjs-app`
**Tooling:** Sitekraft.dev DPDP Developer Skill

| # | Check | Status | File Location(s) |
|---|-------|--------|------------------|
| 1 | Privacy Policy | PASS | `app/privacy/page.tsx:1` |
| 2 | Consent Banner | FAIL | `app/layout.tsx:24` (GA4 loads without consent) |
| 3 | Forms Have Consent | FAIL | `components/ContactForm.tsx:18` |
| 4 | Data Deletion Route | FAIL | `Not found` |
| 5 | Grievance Contact | PARTIAL | `app/privacy/page.tsx:42` (no Grievance Officer email) |
```

---

## License

MIT License — free to use, fork, and share. Built by **[Sitekraft.dev](https://sitekraft.dev)**.
