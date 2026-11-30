# DeveloperPortfolio — Vedant Bhardwaj

A Beginner Developer Ecosystem Portfolio built for the CSE103 (CS Fundamentals
& Career Pathways Lab) capstone assignment. It brings together everything
learned during the semester — Linux commands and system documentation, shell
scripting, Git and GitHub workflows, REST API interaction, Markdown
documentation, a professional resume, and a structured learning roadmap —
into one public GitHub repository.

**Student:** Vedant Bhardwaj — B.Tech CSE (AI & ML), Section E, Batch 2026–30,
K.R. Mangalam University, Gurugram
**GitHub:** https://github.com/VedantBhardwaj129
**LinkedIn:** https://www.linkedin.com/in/vedant-bhardwaj-a10591432

## Repository structure

```
DeveloperPortfolio/
├── Linux/            Q1 — System profile and Linux command outputs
├── ShellScripts/     Q2 — Bash automation scripts (sysinfo.sh, backup.sh)
├── API/              Q3 — API response JSON and summary
├── Portfolio/        Q4 — Resume PDF and learning roadmap
├── Screenshots/      Supporting screenshots for all sections
├── README.md         Project overview (this file)
└── index.html        Portfolio website (GitHub Pages)
```

## The four sections

### 1. Linux — System Profile & Command Outputs (`Linux/`)
- `system_profile.md` — hardware specifications of my MacBook Air (Apple M5
  chip, 16 GB RAM, 1 TB SSD) as a Markdown table, plus a step-by-step binary
  number conversion (decimal 75 → binary, binary 110101 → decimal).
- `commands_output.txt` — real outputs of `ls -la ~`, `ps aux | head -10`,
  `df -h` and `free -h`, captured on the Linux VM used to run the commands.

### 2. Shell Scripts — Automation (`ShellScripts/`)
- `sysinfo.sh` — prints a formatted system information report (name, roll
  number, date, CPU, memory, top 3 processes by CPU). Run it with
  `./ShellScripts/sysinfo.sh`; its output is saved in `sysinfo_output.txt`.
- `backup.sh` — backs up a folder into a timestamped `.tar.gz` archive in
  `~/DeveloperPortfolio_Backups/` and logs the result. Run it with
  `./ShellScripts/backup.sh <folder>`.

### 3. API — GitHub & JSONPlaceholder (`API/`)
- `github_profile.json` — real GitHub API response for `VedantBhardwaj129`.
- `sample_posts.json` — real JSONPlaceholder response (100 sample posts).
- `api_summary.md` — what a REST API is, what HTTP 200 and 404 mean, and
  the `jq` filter used to extract fields from the profile JSON.

### 4. Portfolio — Resume & Learning Roadmap (`Portfolio/`)
- `resume.pdf` — one-page technical resume.
- `learning_roadmap.md` — semester-wise learning roadmap (Semester 1 to
  Semester 6), with AI & ML as the chosen specialisation track.
- `index.html` (repository root) — portfolio website deployed with GitHub
  Pages, with About, Skills, Projects and Contact sections.

## How to use

```bash
git clone https://github.com/VedantBhardwaj129/DeveloperPortfolio.git
cd DeveloperPortfolio
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

## Links

- GitHub profile: https://github.com/VedantBhardwaj129
- LinkedIn: https://www.linkedin.com/in/vedant-bhardwaj-a10591432
- Live portfolio site (GitHub Pages): https://vedantbhardwaj129.github.io/DeveloperPortfolio
