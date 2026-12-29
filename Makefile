# Makefile for Note project
# Compiles Typst notes into PDFs

.PHONY: all clean mathematics optimization probability statistics check-math-build ml deep-learning deepseek guides watch help

# Default target: build all notes
all: mathematics ml deepseek guides

# Build all Mathematics notes
mathematics: optimization probability statistics
	@echo "Building Mathematics notes..."
	@mkdir -p build/Mathematics/Analysis
	@for file in notes/Mathematics/Analysis/*.typ; do \
		[ -f "$$file" ] && typst compile --root . "$$file" "build/Mathematics/Analysis/$$(basename $$file .typ).pdf" || true; \
	done
	@echo "Mathematics notes built successfully!"

# Required inputs catch accidental deletions; the glob also picks up new notes.
probability: topic = Probability
probability: notes/Mathematics/Probability/Convergence_and_Limit_Theorems.typ
statistics: topic = Statistics
statistics: notes/Mathematics/Statistics/Estimation_Theory.typ \
            notes/Mathematics/Statistics/Likelihood.typ \
            notes/Mathematics/Statistics/Asymptotic_Statistics.typ
probability statistics:
	@set -e; \
	out=build/Mathematics/$(topic); mkdir -p "$$out"; \
	for file in notes/Mathematics/$(topic)/*.typ; do \
		typst compile --root . "$$file" "$$out/$$(basename "$$file" .typ).pdf"; \
	done
	@echo "$(topic) notes built successfully!"

# A bad first input must not be masked by a later successful compilation.
check-math-build:
	@set -eu; \
	tmp=$$(mktemp -d); trap 'rm -rf "$$tmp"' EXIT; \
	cp Makefile "$$tmp"; cd "$$tmp"; \
	for topic in Probability Statistics; do \
		dir=notes/Mathematics/$$topic; mkdir -p "$$dir"; \
		for name in Convergence_and_Limit_Theorems Estimation_Theory Likelihood Asymptotic_Statistics; do \
			echo OK > "$$dir/$$name.typ"; \
		done; \
	done; \
	mkdir -p notes/Mathematics/Optimization; echo OK > notes/Mathematics/Optimization/Lagrangian_Duality.typ; \
	$(MAKE) -s mathematics; \
	check_failure() { \
		for goal in mathematics all; do \
			if $(MAKE) -s "$$goal" > log 2>&1 || ! grep -Fq "$$1" log || grep -Fq 'Mathematics notes built successfully' log; then \
				cat log; echo "Expected $$goal to reject $$1"; exit 1; \
			fi; \
		done; \
	}; \
	for topic in Probability Statistics; do \
		dir=notes/Mathematics/$$topic; \
		echo '#invalidFixture' > "$$dir/AAA.typ"; \
		check_failure invalidFixture; rm "$$dir/AAA.typ"; \
		case $$topic in Probability) name=Convergence_and_Limit_Theorems;; Statistics) name=Likelihood;; esac; \
		mv "$$dir/$$name.typ" saved; check_failure "$$name.typ"; mv saved "$$dir/$$name.typ"; \
	done
	@echo "Missing-source and compilation failure checks passed."

# Build the Lagrangian-duality note.
# This target is strict so a broken optimization foundation fails the build.
optimization:
	@set -e; \
	mkdir -p build/Mathematics/Optimization; \
	typst compile --root . notes/Mathematics/Optimization/Lagrangian_Duality.typ build/Mathematics/Optimization/Lagrangian_Duality.pdf
	@echo "Optimization notes built successfully!"

# Build all Machine Learning notes
ml: deep-learning
	@echo "Building Machine Learning notes..."
	@mkdir -p build/Machine_Learning/Supervised
	@for file in notes/Machine_Learning/Supervised/*.typ; do \
		[ -f "$$file" ] && typst compile --root . "$$file" "build/Machine_Learning/Supervised/$$(basename $$file .typ).pdf" || true; \
	done
	@echo "Machine Learning notes built successfully!"

# Build the general Deep Learning notes
# This target is strict so a broken foundation note fails the build.
deep-learning:
	@set -e; \
	mkdir -p build/Machine_Learning/Deep_Learning; \
	for file in notes/Machine_Learning/Deep_Learning/*.typ; do \
		if [ -f "$$file" ]; then \
			typst compile --root . "$$file" "build/Machine_Learning/Deep_Learning/$$(basename "$$file" .typ).pdf"; \
		fi; \
	done
	@echo "Deep Learning notes built successfully!"

# Build the DeepSeek collection
# This target is strict so a broken collection document fails the build.
deepseek:
	@set -e; \
	mkdir -p build/Machine_Learning/DeepSeek; \
	for file in notes/Machine_Learning/DeepSeek/*.typ; do \
		if [ -f "$$file" ]; then \
			typst compile --root . "$$file" "build/Machine_Learning/DeepSeek/$$(basename "$$file" .typ).pdf"; \
		fi; \
	done
	@echo "DeepSeek collection built successfully!"

# Build guides
guides:
	@echo "Building guides..."
	@mkdir -p build/guides
	@for file in guides/*.typ; do \
		[ -f "$$file" ] && typst compile --root . "$$file" "build/guides/$$(basename $$file .typ).pdf" || true; \
	done
	@echo "Guides built successfully!"

# Watch for changes and rebuild (requires typst watch)
watch:
	@echo "Watching for changes... (Press Ctrl+C to stop)"
	@echo "Watching Likelihood only. Use 'typst watch --root . <file>' for other notes."
	@mkdir -p build/Mathematics/Statistics
	@typst watch --root . notes/Mathematics/Statistics/Likelihood.typ build/Mathematics/Statistics/Likelihood.pdf

# Clean all build artifacts
clean:
	@echo "Cleaning build directory..."
	@rm -rf build/
	@echo "Build directory cleaned!"

# Show help
help:
	@echo "Available targets:"
	@echo "  all         - Build all notes (default)"
	@echo "  mathematics - Build only Mathematics notes"
	@echo "  optimization - Build the Lagrangian-duality note"
	@echo "  probability - Build probability notes"
	@echo "  statistics  - Build statistics notes"
	@echo "  check-math-build - Test compilation failure propagation in isolation"
	@echo "  ml          - Build Machine Learning notes, including Deep Learning foundations"
	@echo "  deep-learning - Build only general Deep Learning notes"
	@echo "  deepseek    - Build the DeepSeek note collection"
	@echo "  guides      - Build only guides"
	@echo "  watch       - Watch for changes and rebuild"
	@echo "  clean       - Remove all build artifacts"
	@echo "  help        - Show this help message"
