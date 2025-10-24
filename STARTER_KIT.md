# 🧠 Company OS as Code — Starter Kit v0.2

**Purpose:**
A practical, git-committable foundation for a company that runs like software.
Humans write intent, AI executes it.
Everything else—visibility, progress, coordination—falls out naturally.

---

## 1. 🗂 Directory Structure

```
/company_os
  company.md

  /departments
    /leadership
      spec.md
      /roles
        ceo.md
        chief_of_staff.md

    /product
      spec.md
      /roles
        product_manager.md
        product_designer.md

    /engineering
      spec.md
      /roles
        engineering_manager.md
        frontend_engineer.md
        backend_engineer.md
        devops_engineer.md
        qa_engineer.md
        security_engineer.md

    /marketing
      spec.md
      /roles
        marketing_manager.md
        growth_marketer.md
        content_marketer.md

    /sales
      spec.md
      /roles
        sales_manager.md
        account_executive.md
        sales_development_representative.md

    /customer_success
      spec.md
      /roles
        customer_success_manager.md
        support_engineer.md

    /finance
      spec.md
      /roles
        finance_manager.md

    /people_ops
      spec.md
      /roles
        people_ops_manager.md
        recruiter.md

    /it_ops
      spec.md
      /roles
        it_administrator.md

    /legal
      spec.md
      /roles
        legal_counsel.md

  /projects
    /s73h
      spec.md
      /meeting_notes
        2025-10-21_kickoff_call.md
        2025-10-28_design_review.md
      /source
        crm_integration_requirements.md
        vendor_selection_comparison.md
      /artifacts
        crm_ui_launch_announcement.md
        crm_api_release_notes.md
        crm_training_video_script.md

    /a9f2
      spec.md
      /meeting_notes
        2025-09-10_pricing_strategy.md
        2025-09-15_exec_alignment.md
      /source
        competitive_analysis.md
        customer_feedback_summary.md
      /artifacts
        pricing_page_copy.md
        internal_sales_enablement_deck.md
```

---

## 2. 🧩 The Meta-Spec (Kernel)

The **Meta-Spec** defines the rules of the operating system: how to write, name, and validate every spec in the company.

### **meta-spec.md**

````md
# Meta-Spec (The Kernel)
**Version:** 0.2  
**Status:** Active  
**Purpose:** Define how the company expresses, executes, and evolves intent through specs.

---

## Spec Types
- company
- department
- role
- project

Each spec is a single Markdown file with a YAML header and structured sections.

---

## Base YAML Header (applies to all specs)
```yaml
id:              # unique identifier
type:            # company | department | role | project
title:           # human-readable name
version:         # semver or 0.x while evolving
status:          # draft | active | paused | archived
owner:           # role id(s) responsible
created_at:      # YYYY-MM-DD
updated_at:      # YYYY-MM-DD
tags:            # list of keywords
````

---

## Type-Specific Fields

### Company

```yaml
principles: [short truths that guide work]
departments: [ENGINEERING, PRODUCT, MARKETING, SALES, ...]
```

### Department

```yaml
roles: [role_id, ...]
dependencies: [COMPANY]
mission: short description
metrics:
  - name: uptime
    unit: percent
    target: 99.9
```

### Role

```yaml
department: ENGINEERING
reports_to: engineering_manager
purpose: one-sentence role summary
responsibilities: [ ... ]
artifacts: [code, docs, campaigns, etc.]
success_metrics:
  - name: metric_name
    unit: unit
    target: value
dependencies: [ENGINEERING]
```

### Project

```yaml
priority: p0 | p1 | p2 | p3
owner: product_manager
sponsors: [sales_manager, marketing_manager]
contributors: [frontend_engineer, backend_engineer, qa_engineer]
dependencies: [PRODUCT, ENGINEERING]
intent: "what outcome we want"
scope:
  in: [ ... ]
  out: [ ... ]
deliverables:
  - name: crm_ui
    type: code | docs | campaign | asset
acceptance_criteria: [ ... ]
milestones:
  - name: discovery_complete
    date: YYYY-MM-DD
directories:
  meeting_notes: /meeting_notes/
  source: /source/
  artifacts: /artifacts/
```

---

## Language Rules

1. **Declarative:** Write what success looks like, not how to achieve it.
   * ✅ “Increase demo-to-close rate to 35%.”
   * ❌ “Try to improve close rate by running more ads.”
2. **Concrete:** Every claim must be verifiable.
3. **Compact:** Aim for clarity over completeness.
4. **Neutral:** No personal names, only roles and ids.
5. **Consistent:** Use present tense; treat specs as active instructions.

---

## File Naming

* Departments: PascalCase (e.g., `/departments/Engineering/spec.md`)
* Roles: `lower_snake_case.md`
* Projects: `/projects/<4-char base36>/`
* Dates: ISO format (`YYYY-MM-DD`)

````

---

## 3. 🧱 Spec Templates

### **company.md**
```md
---
id: COMPANY
type: company
title: Company Spec
version: 0.2
status: active
created_at: 2018-10-06
updated_at: 2025-10-22
owner: [ceo, chief_of_staff]
principles:
  - Clarity over consensus.
  - Ship small, learn fast.
  - Measure outcomes, not activity.
departments: [LEADERSHIP, PRODUCT, ENGINEERING, MARKETING, SALES, CUSTOMER_SUCCESS]
---
## Intent
Define the constants and principles that guide every department and project.
````

### **department/spec.md**

```md
---
id: ENGINEERING
type: department
title: Engineering Department
version: 0.2
status: active
created_at: 2024-01-02
updated_at: 2025-10-22
owner: engineering_manager
roles: [engineering_manager, frontend_engineer, backend_engineer, devops_engineer, qa_engineer, security_engineer]
dependencies: [COMPANY]
mission: Build, secure, and run the product with speed and reliability.
metrics:
  - name: uptime
    unit: percent
    target: 99.9
---
## Responsibilities
- Architecture, implementation, CI/CD, and reliability.
```

### **role.md**

```md
---
id: frontend_engineer
type: role
title: Frontend Engineer
version: 0.2
status: active
created_at: 2025-02-22
updated_at: 2025-10-22
department: ENGINEERING
reports_to: engineering_manager
purpose: Build fast, accessible user interfaces that meet product specs.
responsibilities:
  - Implement UI components and tests.
  - Maintain performance and accessibility standards.
outputs: [code, tests, docs]
success_metrics:
  - name: core_web_vitals
    unit: score
    target: "Good on LCP, CLS, INP"
dependencies: [ENGINEERING]
---
## Definition of Done
Code passes QA, meets acceptance criteria, and performance budgets are met.
```

### **project/spec.md**

```md
---
id: s73h
type: project
title: Custom CRM Implementation
version: 0.2
status: active
created_at: 2025-09-19
updated_at: 2025-10-22
priority: p1
owner: product_manager
sponsors: [sales_manager, marketing_manager, customer_success_manager]
contributors: [engineering_manager, frontend_engineer, backend_engineer, qa_engineer]
dependencies: [PRODUCT, ENGINEERING]
intent: Deliver a CRM tailored for Sales, Marketing, and Customer Success.
scope:
  in: [Opportunity management, Lead tracking, Attribution reporting]
  out: [Billing, Payments]
deliverables:
  - name: crm_ui
    type: code
  - name: crm_api
    type: code
  - name: crm_docs
    type: docs
acceptance_criteria:
  - "Sales can create or update opportunities in under 3 clicks."
  - "Marketing sees first- and last-touch attribution per lead."
milestones:
  - name: discovery_complete
    date: 2025-11-05
directories:
  meeting_notes: /meeting_notes/
  source: /source/
  artifacts: /artifacts/
---
## Notes
Link recordings, summaries, and outputs in their respective subfolders.
```

---

## 4. 📚 Folder Purpose Recap

| Folder                       | Purpose                                                     |
| ---------------------------- | ----------------------------------------------------------- |
| `/company_os`                | The company’s source of truth (the OS).                     |
| `/departments/`              | Each department’s charter, dependencies, and metrics.       |
| `/roles/`                    | Every unique role definition.                               |
| `/projects/`                 | Active initiatives linking roles, departments, and outputs. |
| `/projects/*/meeting_notes/` | AI or human meeting notes, transcripts, and decisions.      |
| `/projects/*/source/`        | Research, designs, reference docs, and raw materials.       |
| `/projects/*/artifacts/`     | Final deliverables—the outputs of work.                     |

---

## 5. ⚙️ Why This Design Works

* **Readable by both humans and AI** — Markdown for simplicity, YAML for structure.
* **Versioned in Git** — every change is traceable.
* **Organized by reality** — roles, departments, and projects mirror how work actually happens.
* **Extensible** — each role can become an AI agent, each project a runtime environment.

Together, this creates a **self-documenting, self-reporting company** — a living system where humans define intent and AI executes the rest.
