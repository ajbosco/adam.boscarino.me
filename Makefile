PORT := 1337

.PHONY: run
run:
	@echo "==> Running site"
	@hugo server --port=$(PORT) --bind=0.0.0.0

# Redraw the Year in Review share cards from data/years.yaml. Needs Google Chrome.
.PHONY: cards
cards:
	@./scripts/cards.sh
