#!/usr/bin/env bash
# Runs PaperOrchestra from the local .venv: checks the .env and materials, then writes the paper.
# Usage: ./run.sh <materials_dir> [template=cvpr2025] [plotting=false]
# <materials_dir> must contain idea_sparse.md and experimental_log.md. Output goes to paper_output_<date>/.
set -euo pipefail
cd "$(dirname "$0")"

materials="${1:?Usage: ./run.sh <materials_dir> [template=cvpr2025] [plotting=false]}"
template="templates/${2:-cvpr2025}"
plotting="${3:-false}"

[ -x .venv/bin/python ] || { echo "Missing .venv: python3.12 -m venv .venv && .venv/bin/pip install -r requirements.txt"; exit 1; }
grep -qE '^(GEMINI_API_KEY|VERTEX_AI_PROJECT|OPENAI_API_KEY)=.+' .env 2>/dev/null || { echo "Missing API key in .env (e.g. GEMINI_API_KEY=...)"; exit 1; }
[ -d "$template" ] || { echo "Template not found: $template (options: $(ls templates | tr '\n' ' '))"; exit 1; }
for f in idea_sparse.md experimental_log.md; do
  [ -f "$materials/$f" ] || { echo "Missing $materials/$f"; exit 1; }
done

out="paper_output_$(date +%Y%m%d_%H%M%S)"
PYTHONUNBUFFERED=1 .venv/bin/python paper_writing_cli.py \
  --raw_materials_dir "$materials" \
  --latex_template_dir "$template" \
  --output_dir "$out" \
  --use_plotting "$plotting" 2>&1 | tee "$out.log"
echo "Done: $out/ (log in $out.log)"
