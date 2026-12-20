# Repository Collaboration & Branch Workflow Guide

Welcome to the repository! To keep our codebase stable and organized, this repository uses **GitHub Rulesets** to manage how changes are submitted, reviewed, and merged.

Please follow the branch rules and workflow outlined below before pushing any code.

---

## 1. Branch Structure & Permissions

| Branch Name | Role & Rules | How to Contribute |
| :--- | :--- | :--- |
| **`feature`** *(Default Branch)* | **Protected Collaborative Branch** — Direct pushes (`git push origin feature`) are blocked for collaborators. | Submit changes via a **Pull Request (PR)** targeting `feature`. Requires **at least 1 approval** from the repository admin before merging. |
| **`main`** & **`dev`** | **Admin-Only Branches** — Restricted solely to the repository admin. Collaborators cannot push or merge changes into these branches. | Do not push directly or target PRs to `main` or `dev` unless explicitly instructed by the admin. |
| **Working Sub-Branches** *(e.g., `firstname-task-name`)* | **Open** — Collaborators can freely create, push, and update their own working branches. | Branch off from `feature` using your **first name followed by a hyphen and the task name** (e.g., `alex-login-ui`). |

> **Important Naming Rule:** Do **not** name your branch starting with `feature/` (e.g., `feature/login`). Because our main collaborative branch is named `feature`, Git will reject any branch prefixed with `feature/` due to a branch reference conflict. Always use the `firstname-task-name` format instead.

---

## 2. Step-by-Step Contribution Workflow

Because direct pushes to `feature` are blocked, follow these steps for every task:

### Step 1: Sync the `feature` Branch
Switch to the `feature` branch locally and pull the latest updates:
```bash
git checkout feature
git pull origin feature
```

### Step 2: Create a New Working Branch
Create and switch to a new branch from `feature` using your **first name and task name** separated by a hyphen:
```bash
git checkout -b alex-task-name
```
*(Replace `alex-task-name` with your actual first name and short task description, such as `rahul-fix-navbar` or `priya-add-api`.)*

### Step 3: Make Your Changes & Commit
Write your code, stage your files, and commit them with a clear message:
```bash
git add .
git commit -m "Add: brief description of your changes"
```

### Step 4: Push Your Working Branch to GitHub
Push your **new working branch** (not `feature`, `dev`, or `main`) to GitHub:
```bash
git push -u origin alex-task-name
```

### Step 5: Open a Pull Request (PR)
1. Go to the repository on GitHub.
2. Click the **"Compare & pull request"** banner (or open the **Pull requests** tab and click **New pull request**).
3. Confirm that the **base** (target) branch is set to **`feature`** and the **compare** branch is your **`alex-task-name`** branch.
4. Fill out the Pull Request template checklist and click **Create pull request**.

### Step 6: Review, Approval & Merge
1. The repository admin will review your Pull Request.
2. If changes are requested, push additional commits to your same `alex-task-name` branch—the PR will update automatically. *(Note: Pushing new commits may dismiss previous approvals and require a quick re-review).*
3. Once the admin **Approves** the PR, the merge button will unlock and your changes can be merged into `feature`.

---

## 3. Troubleshooting Common Errors

* **`remote: error: GH013: Repository rule violations found`**
  * **Cause:** You attempted to run `git push` directly to `feature`, `dev`, or `main`.
  * **Fix:** Move your commits onto a new working branch (`git checkout -b alex-task-name`), push that branch instead, and open a Pull Request targeting `feature`.
* **`error: cannot lock ref 'refs/heads/feature/...'`**
  * **Cause:** You tried to create a branch starting with `feature/`.
  * **Fix:** Rename your branch to follow the `firstname-task-name` format (`git branch -m alex-task-name`).

---
