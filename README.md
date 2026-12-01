<div align="center">

# Operating Systems Project

### Linux System Administration, Automation, and Development Environment

<p>
<img src="https://img.shields.io/badge/Ubuntu-Linux-E95420?style=for-the-badge&logo=ubuntu&logoColor=white"/>
<img src="https://img.shields.io/badge/Bash-Scripting-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white"/>
<img src="https://img.shields.io/badge/Git-Version%20Control-F05032?style=for-the-badge&logo=git&logoColor=white"/>
<img src="https://img.shields.io/badge/GitHub-Hosting-181717?style=for-the-badge&logo=github&logoColor=white"/>
</p>
<p>
<img src="https://img.shields.io/badge/Course-Operating%20Systems-blue?style=flat-square"/>
<img src="https://img.shields.io/badge/Team-2%20Students-informational?style=flat-square"/>
<img src="https://img.shields.io/badge/Status-In%20Development-yellow?style=flat-square"/>
</p>

<p>
<img src="https://skillicons.dev/icons?i=linux,ubuntu,bash,git,github" height="40"/>
<img src="https://skillicons.dev/icons?i=python,c,cpp,java" height="40"/>
</p>

A two-student academic project focused on Linux system administration, Bash scripting, programming environments, and version control using Git and GitHub.

[Overview](#project-overview) · [Team](#team-members) · [Tech](#technologies-and-tools) · [Structure](#project-structure) · [Setup](#environment-setup) · [Git Workflow](#git-workflow-and-collaboration) · [Deliverables](#deliverables)

</div>

---

## 📖 Project Overview

This project develops practical command-line skills in Ubuntu Linux. It consists of two mandatory subprojects covering Linux administration and automation, as well as programming environment configuration and version control.

The project demonstrates practical use of Linux commands, Bash scripts, multiple programming languages, and collaborative software development.

## 👥 Team Members

| Role | Name | Student ID |
|---|---|---|
| Project Manager | Mahmoud Elaidi | 224101559 |
| Developer | Ahmed Hatem | 224101514 |

> **Course:** Operating Systems  
> **Team Size:** 2 Students  
> **Operating System:** Ubuntu Linux

---

## 🛠️ Technologies and Tools

| Category | Tools |
|---|---|
| **Operating System** | <img src="https://img.shields.io/badge/Ubuntu-Linux-E95420?style=flat-square&logo=ubuntu&logoColor=white"/> |
| **Shell Scripting** | <img src="https://img.shields.io/badge/Bash-Scripting-4EAA25?style=flat-square&logo=gnubash&logoColor=white"/> |
| **Version Control** | <img src="https://img.shields.io/badge/Git-VCS-F05032?style=flat-square&logo=git&logoColor=white"/> |
| **Repository Hosting** | <img src="https://img.shields.io/badge/GitHub-Hosting-181717?style=flat-square&logo=github&logoColor=white"/> |
| **Languages** | <img src="https://img.shields.io/badge/Python-3-3776AB?style=flat-square&logo=python&logoColor=white"/> <img src="https://img.shields.io/badge/C-GCC-A8B9CC?style=flat-square&logo=c&logoColor=white"/> <img src="https://img.shields.io/badge/C++-G++-00599C?style=flat-square&logo=cplusplus&logoColor=white"/> <img src="https://img.shields.io/badge/Java-JDK-ED8B00?style=flat-square&logo=openjdk&logoColor=white"/> <img src="https://img.shields.io/badge/Bash-Shell-4EAA25?style=flat-square&logo=gnubash&logoColor=white"/> |
| **Compiler Toolchain** | GCC / G++ |
| **Java Toolchain** | JDK |
| **Development Environment** | Antigravity |

---

## 🗂️ Project Structure

The project is divided into two mandatory subprojects.

### Subproject 1: Linux Command-Line Management and Automation

This subproject focuses on practical Linux administration and Bash automation.

<details open>
<summary><b>Planned tasks (click to expand or collapse)</b></summary>
<br>

1. Directory and File Management
   - Creating directories and files.
   - Copying, moving, renaming, and removing files.
   - Working with absolute and relative paths.

2. Searching and Text Processing
   - Using `find` and `grep`.
   - Processing text with `head`, `tail`, `sort`, `uniq`, and `wc`.
   - Using command pipelines and redirection.

3. Permissions and User/Group Management
   - Managing permissions using `chmod`.
   - Understanding owner, group, and others permissions.
   - Displaying user and group information.

4. System Information Report
   - Collecting system information using Linux commands.
   - Reporting disk usage, memory, processes, and system details.

5. Automated Backup
   - Creating date-based backups.
   - Restoring selected files.
   - Handling missing directories and operation failures.

6. Advanced Bash Script
   - Developing a menu-driven administration script.
   - Using variables, input, conditions, loops, functions, and arguments.
   - Handling errors and exit statuses.

</details>

### Subproject 2: Programming Environment and Version Control

This subproject demonstrates executing different programming languages from the Ubuntu terminal and managing source code with Git and GitHub.

**Programming Languages:**

| Language | Example Source File |
|---|---|
| Python | `main.py` |
| C | `main.c` |
| C++ | `main.cpp` |
| Java | `Main.java` |
| Bash | `main.sh` |

**Version Control Tasks:**

- Configure Git username and email.
- Initialize and manage a local repository.
- Track modifications and inspect differences.
- Create meaningful commits.
- Connect the local repository to GitHub.
- Demonstrate cloning, pushing, and pulling.
- Create and switch between branches.
- Merge branches.
- Create, resolve, and document a merge conflict.

---

## 📁 Repository Organization

```text
Operating-Systems-Project/
│
├── README.md
│
├── Subproject-1-Linux/
│   ├── scripts/
│   ├── test_data/
│   └── reports/
│
├── Subproject-2-Programming/
│   ├── Python/
│   ├── C/
│   ├── Cpp/
│   ├── Java/
│   └── Bash/
│
├── Git-Demonstration/
│   ├── branching.md
│   └── conflict-resolution.md
│
├── Evidence/
│
└── Documentation/
    └── final-report.md
```

---

## ⚙️ Environment Setup

The project is developed and tested using Ubuntu Linux, either on a physical machine or within a virtual machine.

**Required tools:**

- [x] Ubuntu Linux
- [x] Git
- [x] Python 3
- [x] GCC
- [x] G++
- [x] Java Development Kit (JDK)

### Example Execution Commands

<details>
<summary><b>🐍 Python</b></summary>

```bash
python3 main.py
```
</details>

<details>
<summary><b>🇨 C</b></summary>

```bash
gcc main.c -o main
./main
```
</details>

<details>
<summary><b>➕ C++</b></summary>

```bash
g++ main.cpp -o main
./main
```
</details>

<details>
<summary><b>☕ Java</b></summary>

```bash
javac Main.java
java Main
```
</details>

<details>
<summary><b>🐚 Bash</b></summary>

```bash
bash main.sh
```
</details>

---

## 🔀 Git Workflow and Collaboration

This repository follows a branch-based collaboration workflow.

### Branch Strategy

| Branch | Purpose |
|---|---|
| `main` | Main stable project branch |
| `feature/...` | New functionality |
| `fix/...` | Bug fixes |

### Development Workflow

```mermaid
flowchart LR
    A[Pull main] --> B[Create feature branch]
    B --> C[Implement and test]
    C --> D[Stage and commit]
    D --> E[Push to GitHub]
    E --> F[Open Pull Request]
    F --> G[Review and merge]
```

1. Pull the latest changes from `main`.
2. Create a dedicated feature branch.
3. Implement and test the assigned task.
4. Stage and commit changes.
5. Push the branch to GitHub.
6. Open a Pull Request.
7. Review and merge approved changes.

<details>
<summary><b>Common Git Commands</b></summary>

```bash
# Check repository status
git status

# Create a new branch
git switch -c feature/example

# Stage changes
git add .

# Commit changes
git commit -m "Describe your changes"

# Push the branch
git push -u origin feature/example

# Update the main branch
git switch main
git pull origin main

# View commit history
git log --oneline
```
</details>

---

## 📸 Evidence

> **Note:** These screenshots were captured in an online Linux terminal (WebVM, Debian in the browser), not in the team's Ubuntu virtual machine. Screenshots 03 and 04 should be re-run and replaced from the Ubuntu VM.

### Subproject 1: Bash scripts

| # | Script | Command | What it shows |
|---|---|---|---|
| 01 | Directory and file management | `bash 01_directory_management.sh` | Creates a directory tree, copies, moves, renames, and removes files. |
| 02 | Searching and text processing | `bash 02_search_text_processing.sh` | Uses `find`, `grep`, `head`, `tail`, `sort`, `uniq`, and `wc`. |
| 03 | Permissions and user/group | `bash 03_permissions_user_group.sh` | `chmod` and `id` steps run. The `sudo` steps fail because the online terminal has no `sudo`. |
| 04 | System information report | `bash 04_system_information.sh` | System report. Some values (disk, memory, processes) are limited by the small online VM. |
| 05 | Automated backup | `bash 05_backup_automation.sh` | Backup, failure on a missing folder, delete, and selective restore. |
| 06 | Menu-driven script | `printf '9\n5\n0\n' \| bash 06_menu_driven.sh` | Invalid choice, runs the backup option, then exits. The command line is scrolled off in this capture. |

![01](Evidence/evidence_01_directory_management.png)
![02](Evidence/evidence_02_search_text_processing.png)
![03](Evidence/evidence_03_permissions_user_group.png)
![04](Evidence/evidence_04_system_information.png)
![05](Evidence/evidence_05_backup_automation.png)
![06](Evidence/evidence_06_menu_driven.png)

### Subproject 2: Programs

Input used: `Mahmoud`, `80`, `90`, `70`.

| # | Program | Command |
|---|---|---|
| 07 | Python | `python3 main.py` |
| 08 | C | `gcc main.c -o main_c && ./main_c` |
| 09 | C++ | `g++ main.cpp -o main_cpp && ./main_cpp` |

![07](Evidence/evidence_07_python_main_py.png)
![08](Evidence/evidence_08_c_main_c.png)
![09](Evidence/evidence_09_cpp_main_cpp.png)

Java (`Main.java`) was not run: the online terminal has no JDK.

### AI-use declaration

> **TODO (team to complete):** declare any AI tool use here, as the assignment requires.

---

## 📦 Deliverables

The final submission will include:

- [ ] At least six Bash scripts.
- [ ] Working example programs in Python, C, C++, Java, and Bash.
- [ ] Git local repository and GitHub remote repository.
- [ ] Evidence of commits, status, differences, and commit history.
- [ ] Evidence of push, pull, and clone operations.
- [ ] Branching, merging, and merge conflict resolution.
- [ ] Final project report.
- [ ] Screenshots and practical demonstration.

---

## 🤖 AI Tools and Academic Integrity

> [!IMPORTANT]
> AI tools may be used as learning and development assistants for explanations, debugging, syntax checking, and code readability improvements.
>
> All AI-assisted contributions must be disclosed in accordance with the course requirements.
>
> Every team member is responsible for understanding, testing, verifying, and being able to explain the submitted work.
>
> AI-generated content must not be submitted as work that the students independently completed or do not understand.

---

## 🚧 Project Status

**Status:** 🟡 In Development

This repository will be updated throughout the project as tasks are implemented, tested, documented, and reviewed.

---

<div align="center">

*Operating Systems — Academic Project*  
*Two-Student Development Team*

</div>
