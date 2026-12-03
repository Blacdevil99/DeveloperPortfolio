# DeveloperPortfolio

Harshit Vats · B.Tech CSE (AI & ML) · K.R. Mangalam University · Batch 2026–2030

This CSE103 capstone brings together Linux system documentation, Bash automation, REST API practice, and a professional developer portfolio.

| Question | Lab | Files |
| --- | --- | --- |
| Q1 · CO1 | Linux commands and system documentation | [System profile and binary conversion](Linux/system_profile.md) · [Capture commands](Linux/collect_evidence.sh) |
| Q2 · CO2 | Bash automation | [System report](ShellScripts/sysinfo.sh) · [Folder backup](ShellScripts/backup.sh) |
| Q3 · CO3 | GitHub and REST APIs | [API summary and commands](API/api_summary.md) · [Python analysis](API/analyze_api.py) |
| Q4 · CO4 | Professional portfolio | [Resume](Portfolio/resume.pdf) · [Learning roadmap](Portfolio/learning_roadmap.md) · [Portfolio page](index.html) |

[GitHub profile](https://github.com/Blacdevil99) · [Screenshot checklist](Screenshots/README.md)

## Run the lab demonstrations

Run from the repository root in Ubuntu or WSL. Q3 uses `curl`, `jq`, and Python 3.

```bash
./Linux/collect_evidence.sh
./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh "$PWD"
python3 API/analyze_api.py
git log --oneline
```

Review the generated Linux output and screenshots for personal information before committing them to a public repository. `ls -la ~` can show personal file names and `ps aux` can show command arguments. The system profile reports Linux-visible storage. If your VM exposes virtual disks, confirm the physical disk type on your host before adding an SSD/HDD label.

## Submission status

Capture `Linux/commands_output.txt`, finish the workstation profile table, and generate `ShellScripts/sysinfo_output.txt` on the workstation used for the live demonstration. Add the current screenshots listed in `Screenshots/`, then push to the public `DeveloperPortfolio` repository and enable GitHub Pages from `main` → `/ (root)`.
