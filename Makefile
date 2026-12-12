# ─────────────────────────────────────────────────────────────────────────────
# Makefile — manuscript build, code tests, figure generation
# Usage:
#   make            # default target: run tests, regenerate figures, build PDF
#   make test       # pytest
#   make figures    # regenerate all figures from code/
#   make book       # build book/build/manuscript.pdf
#   make clean      # remove build artifacts (keeps figures/)
#   make distclean  # also remove generated figures
# ─────────────────────────────────────────────────────────────────────────────

PYTHON     ?= python
PYTEST     ?= pytest
PANDOC     ?= pandoc
PDF_ENGINE ?= xelatex

BOOK_DIR   := book
BUILD_DIR  := build
FIG_DIR    := figures
OUT_PDF    := $(BUILD_DIR)/manuscript.pdf

# Chapter order is explicit so the table of contents is stable.
# Add files here as you write them.
MD_SOURCES := \
	$(BOOK_DIR)/frontmatter/00_frontpage.md \
	$(BOOK_DIR)/frontmatter/01_preface.md \
	$(BOOK_DIR)/part0_getting_started/ch01_why_python.md \
	$(BOOK_DIR)/part0_getting_started/ch02_install_and_run.md \
	$(BOOK_DIR)/part1_core_python/ch03_variables_and_types.md \
	$(BOOK_DIR)/part1_core_python/ch04_floating_point.md \
	$(BOOK_DIR)/part1_core_python/ch05_strings.md \
	$(BOOK_DIR)/part1_core_python/ch06_sequences.md \
	$(BOOK_DIR)/part1_core_python/ch07_dicts.md \
	$(BOOK_DIR)/part1_core_python/ch08_control_flow.md \
	$(BOOK_DIR)/part1_core_python/ch09_functions.md \
	$(BOOK_DIR)/part1_core_python/ch10_errors.md \
	$(BOOK_DIR)/part1_core_python/ch11_modules.md \
	$(BOOK_DIR)/part1_core_python/ch12_files.md \
	$(BOOK_DIR)/part2_numerical_stack/ch13_numpy_arrays.md \
	$(BOOK_DIR)/part2_numerical_stack/ch14_vectorization.md \
	$(BOOK_DIR)/part2_numerical_stack/ch15_linalg.md \
	$(BOOK_DIR)/part2_numerical_stack/ch16_random.md \
	$(BOOK_DIR)/part2_numerical_stack/ch17_matplotlib.md \
	$(BOOK_DIR)/part2_numerical_stack/ch18_performance.md \
	$(BOOK_DIR)/part3_taste_numerical/ch19_linear_systems.md \
	$(BOOK_DIR)/part3_taste_numerical/ch20_root_finding.md \
	$(BOOK_DIR)/part3_taste_numerical/ch21_interpolation.md \
	$(BOOK_DIR)/part3_taste_numerical/ch22_integration.md \
	$(BOOK_DIR)/backmatter/appendix_a_string_methods.md \
	$(BOOK_DIR)/backmatter/appendix_b_matlab_cheatsheet.md \
	$(BOOK_DIR)/backmatter/appendix_c_numpy_scipy_ref.md \
	$(BOOK_DIR)/backmatter/appendix_d_exercises_solutions.md \
	$(BOOK_DIR)/backmatter/appendix_e_bibliography.md

.PHONY: all test figures book clean distclean

all: test book

# ── tests ────────────────────────────────────────────────────────────────────
test:
	$(PYTEST) -v

# ── figures ──────────────────────────────────────────────────────────────────
figures:
	mkdir -p $(FIG_DIR)
	$(PYTHON) $(BOOK_DIR)/book_scaffold.py
	@echo "Figures written to $(FIG_DIR)/"

# ── PDF build ────────────────────────────────────────────────────────────────
book: $(OUT_PDF)

$(OUT_PDF): $(MD_SOURCES) $(BOOK_DIR)/metadata.yaml
	@mkdir -p $(BUILD_DIR)
	$(PANDOC) \
		--from markdown+smart \
		--to pdf \
		--pdf-engine=$(PDF_ENGINE) \
		--metadata-file=$(BOOK_DIR)/metadata.yaml \
		--toc --toc-depth=2 \
		--number-sections \
		--top-level-division=chapter \
		-V documentclass=report \
		-V geometry:margin=2.5cm \
		-V fontsize=11pt \
		-V colorlinks=true \
		-V linkcolor=blue \
		-o $@ \
		$(MD_SOURCES)
	@echo "Built $@"

# ── cleanup ──────────────────────────────────────────────────────────────────
clean:
	rm -rf $(BUILD_DIR) .pytest_cache tests/__pycache__

distclean: clean
	rm -rf $(FIG_DIR)