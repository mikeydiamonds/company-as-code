#!/usr/bin/env bash
set -e

# Root directory
ROOT="company_os"

# Helper function to create directories and placeholder markdown files
make_spec() {
  mkdir -p "$1"
  touch "$1/spec.md"
}

make_role() {
  mkdir -p "$1"
  shift
  for role in "$@"; do
    touch "$1/$role.md"
  done
}

# Create root and company file
mkdir -p "$ROOT"
touch "$ROOT/company.md"

# ==== Departments ====
DEPT_DIR="$ROOT/departments"
mkdir -p "$DEPT_DIR"

# Leadership
make_spec "$DEPT_DIR/leadership"
mkdir -p "$DEPT_DIR/leadership/roles"
for role in ceo chief_of_staff; do
  touch "$DEPT_DIR/leadership/roles/$role.md"
done

# Product
make_spec "$DEPT_DIR/product"
mkdir -p "$DEPT_DIR/product/roles"
for role in product_manager product_designer; do
  touch "$DEPT_DIR/product/roles/$role.md"
done

# Engineering
make_spec "$DEPT_DIR/engineering"
mkdir -p "$DEPT_DIR/engineering/roles"
for role in engineering_manager frontend_engineer backend_engineer devops_engineer qa_engineer security_engineer; do
  touch "$DEPT_DIR/engineering/roles/$role.md"
done

# Marketing
make_spec "$DEPT_DIR/marketing"
mkdir -p "$DEPT_DIR/marketing/roles"
for role in marketing_manager growth_marketer content_marketer; do
  touch "$DEPT_DIR/marketing/roles/$role.md"
done

# Sales
make_spec "$DEPT_DIR/sales"
mkdir -p "$DEPT_DIR/sales/roles"
for role in sales_manager account_executive sales_development_representative; do
  touch "$DEPT_DIR/sales/roles/$role.md"
done

# Customer Success
make_spec "$DEPT_DIR/customer_success"
mkdir -p "$DEPT_DIR/customer_success/roles"
for role in customer_success_manager support_engineer; do
  touch "$DEPT_DIR/customer_success/roles/$role.md"
done

# Finance
make_spec "$DEPT_DIR/finance"
mkdir -p "$DEPT_DIR/finance/roles"
touch "$DEPT_DIR/finance/roles/finance_manager.md"

# People Ops
make_spec "$DEPT_DIR/people_ops"
mkdir -p "$DEPT_DIR/people_ops/roles"
for role in people_ops_manager recruiter; do
  touch "$DEPT_DIR/people_ops/roles/$role.md"
done

# IT Ops
make_spec "$DEPT_DIR/it_ops"
mkdir -p "$DEPT_DIR/it_ops/roles"
touch "$DEPT_DIR/it_ops/roles/it_administrator.md"

# Legal
make_spec "$DEPT_DIR/legal"
mkdir -p "$DEPT_DIR/legal/roles"
touch "$DEPT_DIR/legal/roles/legal_counsel.md"

# ==== Projects ====
PROJECTS_DIR="$ROOT/projects"
mkdir -p "$PROJECTS_DIR"

# s73h project
mkdir -p "$PROJECTS_DIR/s73h/meeting_notes" "$PROJECTS_DIR/s73h/source" "$PROJECTS_DIR/s73h/artifacts"
touch "$PROJECTS_DIR/s73h/spec.md"
touch "$PROJECTS_DIR/s73h/meeting_notes/2025-10-21_kickoff_call.md"
touch "$PROJECTS_DIR/s73h/meeting_notes/2025-10-28_design_review.md"
touch "$PROJECTS_DIR/s73h/source/crm_integration_requirements.md"
touch "$PROJECTS_DIR/s73h/source/vendor_selection_comparison.md"
touch "$PROJECTS_DIR/s73h/artifacts/crm_ui_launch_announcement.md"
touch "$PROJECTS_DIR/s73h/artifacts/crm_api_release_notes.md"
touch "$PROJECTS_DIR/s73h/artifacts/crm_training_video_script.md"

# a9f2 project
mkdir -p "$PROJECTS_DIR/a9f2/meeting_notes" "$PROJECTS_DIR/a9f2/source" "$PROJECTS_DIR/a9f2/artifacts"
touch "$PROJECTS_DIR/a9f2/spec.md"
touch "$PROJECTS_DIR/a9f2/meeting_notes/2025-09-10_pricing_strategy.md"
touch "$PROJECTS_DIR/a9f2/meeting_notes/2025-09-15_exec_alignment.md"
touch "$PROJECTS_DIR/a9f2/source/competitive_analysis.md"
touch "$PROJECTS_DIR/a9f2/source/customer_feedback_summary.md"
touch "$PROJECTS_DIR/a9f2/artifacts/pricing_page_copy.md"
touch "$PROJECTS_DIR/a9f2/artifacts/internal_sales_enablement_deck.md"

echo "✅ Company OS directory structure created successfully under '$ROOT'"
