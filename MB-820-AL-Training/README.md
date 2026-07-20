# MB-820: AL Development Hands-On Labs

**Dynamics 365 Business Central (SaaS) — Beginner AL Development Training**

This repository contains the hands-on lab exercises for the **MB-820: Dynamics 365 Business Central Developer** training. It is designed for delegates who are **completely new to AL development** and works against a **Business Central SaaS cloud sandbox** (no Docker / on-premises installation required).

---

## What You Will Build

Across the five labs you will build a small but complete **"Training Course Management" extension** for Business Central:

| Lab | Title | What You Will Learn | Estimated Time |
|-----|-------|--------------------|----------------|
| 0 | [Environment Setup](docs/00-Environment-Setup.md) | Connect VS Code to your Business Central SaaS sandbox, download symbols, publish your first app | 30 min |
| 00 | [AL Fundamentals](Labs/Lab-00-AL-Fundamentals.md) | **Start here if you are new to development:** what AL is, object types, object IDs, fields, data types, properties, triggers vs procedures, basic syntax | 60 min |
| 1 | [Your First AL Project](Labs/Lab-01-Your-First-AL-Project.md) | `AL Go!`, `app.json`, `launch.json`, page extensions, publishing with F5, debugging | 45 min |
| 2 | [Tables and Pages](Labs/Lab-02-Tables-and-Pages.md) | Create a custom **Course** table with fields, keys and triggers, plus Card and List pages | 90 min |
| 3 | [Table and Page Extensions](Labs/Lab-03-Table-and-Page-Extensions.md) | Extend the standard **Customer** table and pages without modifying Microsoft code | 60 min |
| 4 | [Codeunits and Events](Labs/Lab-04-Codeunits-and-Events.md) | Write reusable business logic in a codeunit and react to events with an event subscriber | 75 min |
| 5 | [Enums, Reports and Publishing Checklist](Labs/Lab-05-Enums-Reports-and-Publishing.md) | Create an extensible enum, build a processing-only report with a request page, and apply the go-live checklist | 60 min |

---

## Repository Structure

```
MB-820-AL-Training/
├── README.md                        ← You are here
├── .gitignore
├── docs/
│   └── 00-Environment-Setup.md      ← Lab 0: connect VS Code to the SaaS sandbox
├── Labs/                            ← Step-by-step lab guides (start here)
│   ├── Lab-00-AL-Fundamentals.md    ← Absolute-beginner module: objects, fields, data types, properties
│   ├── Lab-01-Your-First-AL-Project.md
│   ├── Lab-02-Tables-and-Pages.md
│   ├── Lab-03-Table-and-Page-Extensions.md
│   ├── Lab-04-Codeunits-and-Events.md
│   └── Lab-05-Enums-Reports-and-Publishing.md
└── Solutions/
    └── ALTrainingApp/               ← Completed reference solution (open in VS Code)
        ├── app.json
        ├── .vscode/
        │   └── launch.json
        └── src/
            ├── Lab01/               ← Hello World page extension
            ├── Lab02/               ← Course table + Card & List pages
            ├── Lab03/               ← Customer table & page extensions
            ├── Lab04/               ← Course Management codeunit + event subscriber
            └── Lab05/               ← Course Level enum, enum extension, Course Summary report
```

> **Tip for delegates:** Try to type the code yourself by following the lab guides in the `Labs/` folder. Use the `Solutions/` folder only to check your work if you get stuck — you will learn much faster that way.

---

## Getting Started

1. **Get your sandbox credentials** — these are distributed by the training provider (365 Talent Portal) before the training starts. You will receive a Business Central URL, a user name and a password.
2. **Complete Lab 0** — follow [docs/00-Environment-Setup.md](docs/00-Environment-Setup.md) to install VS Code + the AL Language extension and connect to the sandbox.
3. **Work through Lab 00 (AL Fundamentals) first, then Labs 1–5 in order** — each lab builds on the objects created in the previous one.
4. **(Optional) Open the finished solution** — open the `Solutions/ALTrainingApp` folder in VS Code, update `launch.json` with your sandbox name, and press **F5**.

### Clone or download

```bash
git clone <repository-url>
```

Or use **Code → Download ZIP** on the GitHub page if you do not use Git.

---

## Object ID Ranges Used

| Range | Usage |
|-------|-------|
| 50100–50149 | All training objects (defined in `app.json` → `idRanges`) |

---

## Support During the Training

If you run into technical issues (VS Code, sandbox access, publishing errors), contact:

- **Rajnikant Parmar** — rajnikant@atisunya.co
- **CC:** umesh@atisunya.co, atul@atisunya.co

Include a screenshot of the error and the lab number you are working on.

---

*Version 1.0 — AtiSunya Private Limited (https://atisunya.co) — July 2026*
