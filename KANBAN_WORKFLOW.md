# Kanban & Scrum Workflow - Retribusi Bau-Bau

> Panduan lengkap menggunakan GitHub Projects untuk project management

## 📊 Project Board Structure

### Main Project: **Retribusi Bau-Bau Development**
URL: https://github.com/users/muhdanfyan/projects/[PROJECT_NUMBER]

---

## 🎯 Kanban Board Setup

### Columns (Kolom)

| Column | Description | Automation |
|--------|-------------|------------|
| 📥 **Backlog** | Semua task yang belum diprioritaskan | New issues auto-add |
| 📝 **Todo** | Task siap dikerjakan (prioritized) | Manual move |
| 🔄 **In Progress** | Sedang dikerjakan | Auto when assigned |
| 👀 **Review** | Butuh code review | Auto PR created |
| ✅ **Done** | Selesai | Auto when closed/merged |

### Card Types

#### 🎫 **Issues** (Tasks/Bugs)
```bash
# Create new task
gh issue create \
  --repo muhdanfyan/retribusi-admin \
  --title "Add export PDF to billing" \
  --label "type:feature,priority:high" \
  --assignee muhdanfyan
```

#### 🔀 **Pull Requests**
```bash
# Create PR (auto linked to issue)
gh pr create \
  --title "feat: add PDF export to billing" \
  --body "Closes #123"
```

#### 📝 **Draft Issues** (Ideas)
- Untuk brainstorming
- Belum actionable
- Convert to issue nanti

---

## 🏃 Scrum Sprint Management

### Sprint Structure

**Duration:** 2 weeks (standard)

**Events:**
1. 📅 Sprint Planning (Monday week 1)
2. 🔄 Daily Standup (setiap hari)
3. 👀 Sprint Review (Friday week 2)
4. 🔍 Sprint Retrospective (Friday week 2)

### Create Sprint Milestone

```bash
# Sprint 1: Feb 3-14, 2026
gh milestone create \
  --repo muhdanfyan/retribusi-admin \
  --title "Sprint 1 - Feb 2026" \
  --description "Focus: Password features & User management" \
  --due-date "2026-02-14"

# Repeat for all repos
gh milestone create --repo muhdanfyan/retribusi-api --title "Sprint 1 - Feb 2026" --due-date "2026-02-14"
gh milestone create --repo muhdanfyan/retribusi-petugas --title "Sprint 1 - Feb 2026" --due-date "2026-02-14"
gh milestone create --repo muhdanfyan/retribusi-mobile --title "Sprint 1 - Feb 2026" --due-date "2026-02-14"
```

### Assign Issues to Sprint

```bash
# Add issue to sprint milestone
gh issue edit 123 \
  --repo muhdanfyan/retribusi-admin \
  --milestone "Sprint 1 - Feb 2026"
```

### Track Sprint Progress

```bash
# View sprint backlog
gh issue list \
  --repo muhdanfyan/retribusi-admin \
  --milestone "Sprint 1 - Feb 2026" \
  --state all

# View sprint burndown (web only)
# https://github.com/muhdanfyan/retribusi-admin/milestones
```

---

## 🏷️ Labels System

### Priority Labels
```bash
gh label create "priority:critical" --color "d73a4a" --description "Critical priority" -R muhdanfyan/retribusi-admin
gh label create "priority:high" --color "ff9800" --description "High priority" -R muhdanfyan/retribusi-admin
gh label create "priority:medium" --color "ffc107" --description "Medium priority" -R muhdanfyan/retribusi-admin
gh label create "priority:low" --color "4caf50" --description "Low priority" -R muhdanfyan/retribusi-admin
```

### Type Labels
```bash
gh label create "type:bug" --color "d73a4a" --description "Bug fix" -R muhdanfyan/retribusi-admin
gh label create "type:feature" --color "0e8a16" --description "New feature" -R muhdanfyan/retribusi-admin
gh label create "type:enhancement" --color "a2eeef" --description "Enhancement" -R muhdanfyan/retribusi-admin
gh label create "type:documentation" --color "0075ca" --description "Documentation" -R muhdanfyan/retribusi-admin
gh label create "type:refactor" --color "fbca04" --description "Code refactoring" -R muhdanfyan/retribusi-admin
```

### Repository Labels
```bash
gh label create "repo:api" --color "1d76db" --description "Backend API" -R muhdanfyan/retribusi-admin
gh label create "repo:admin" --color "1d76db" --description "Admin Dashboard" -R muhdanfyan/retribusi-admin
gh label create "repo:petugas" --color "1d76db" --description "Petugas Portal" -R muhdanfyan/retribusi-admin
gh label create "repo:mobile" --color "1d76db" --description "Mobile App" -R muhdanfyan/retribusi-admin
```

### Status Labels
```bash
gh label create "status:blocked" --color "b60205" --description "Blocked" -R muhdanfyan/retribusi-admin
gh label create "status:ready" --color "0e8a16" --description "Ready to work" -R muhdanfyan/retribusi-admin
gh label create "status:wip" --color "fbca04" --description "Work in progress" -R muhdanfyan/retribusi-admin
```

---

## 📝 Issue Templates

### Feature Request Template

Create: `.github/ISSUE_TEMPLATE/feature_request.md`

```markdown
---
name: Feature Request
about: Suggest a new feature
title: '[FEATURE] '
labels: 'type:feature'
---

## Description
Brief description of the feature

## Problem Statement
What problem does this solve?

## Proposed Solution
How should this work?

## Acceptance Criteria
- [ ] Criteria 1
- [ ] Criteria 2

## Estimation
- Story Points: 
- Time Estimate: 

## Related Issues
- Related to #
- Depends on #
```

### Bug Report Template

Create: `.github/ISSUE_TEMPLATE/bug_report.md`

```markdown
---
name: Bug Report
about: Report a bug
title: '[BUG] '
labels: 'type:bug,priority:high'
---

## Bug Description
What's the issue?

## Steps to Reproduce
1. Step 1
2. Step 2
3. See error

## Expected Behavior
What should happen?

## Actual Behavior
What actually happens?

## Screenshots
If applicable

## Environment
- Browser:
- OS:
- Version:

## Additional Context
Any other info
```

---

## 🔄 Workflow Examples

### Daily Developer Workflow

```bash
# 1. Check today's tasks
gh issue list --assignee @me --state open

# 2. Start working on issue #123
gh issue edit 123 --add-label "status:wip"

# 3. Create feature branch
git checkout -b feature/issue-123-pdf-export

# 4. Make changes & commit
git add .
git commit -m "feat: add PDF export functionality (#123)"

# 5. Push and create PR
git push origin feature/issue-123-pdf-export
gh pr create --title "feat: PDF export for billing (#123)" --body "Closes #123"

# 6. After review & merge, issue auto-closes and moves to Done!
```

### Sprint Planning Workflow

```bash
# 1. List all backlog items
gh issue list --label "📥 Backlog" --repo muhdanfyan/retribusi-admin

# 2. Create new sprint milestone
gh milestone create --title "Sprint 2 - Feb 2026" --due-date "2026-02-28"

# 3. Assign issues to sprint
gh issue edit 125 --milestone "Sprint 2 - Feb 2026"
gh issue edit 126 --milestone "Sprint 2 - Feb 2026"

# 4. Set priorities
gh issue edit 125 --add-label "priority:high"
gh issue edit 126 --add-label "priority:medium"

# 5. Assign to team members
gh issue edit 125 --assignee muhdanfyan
```

---

## 📊 Reporting & Metrics

### View Sprint Progress

```bash
# Issues in current sprint
gh issue list --milestone "Sprint 1 - Feb 2026" --state all

# Open vs Closed ratio
gh issue list --milestone "Sprint 1 - Feb 2026" --state open | wc -l
gh issue list --milestone "Sprint 1 - Feb 2026" --state closed | wc -l
```

### View Team Activity

```bash
# Recent activity
gh issue list --state all --limit 20

# PRs this week
gh pr list --state all --search "created:>2026-02-01"
```

### Burndown Chart

Access via web:
```
https://github.com/muhdanfyan/retribusi-admin/milestones/[MILESTONE_NUMBER]
```

---

## 🎯 Best Practices

### ✅ DO:
- Move cards promptly as status changes
- Use descriptive issue titles
- Add acceptance criteria to all features
- Link PRs to issues using "Closes #123"
- Update sprint progress daily
- Review board in daily standup

### ❌ DON'T:
- Leave cards in wrong columns
- Create issues without labels
- Skip sprint retrospectives
- Forget to assign issues
- Mix personal tasks with project tasks

---

## 🔗 Quick Links

| Resource | URL |
|----------|-----|
| Project Board | https://github.com/users/muhdanfyan/projects |
| All Issues | https://github.com/search?q=user:muhdanfyan+type:issue |
| All PRs | https://github.com/search?q=user:muhdanfyan+type:pr |
| Milestones | https://github.com/muhdanfyan/retribusi-admin/milestones |

---

## 📞 Support

For questions about workflow:
- GitHub Projects Docs: https://docs.github.com/en/issues/planning-and-tracking-with-projects
- Scrum Guide: https://scrumguides.org

---

**Last Updated:** 2 February 2026
**Maintained by:** Muhdan Fyan Syah Sofian
