# Tests « sortie comparée » : chaque tests/<nom>.in est donné en entrée à codadvent.bf,
# sa sortie doit être identique à l'octet près à tests/<nom>.out.
BEEF     ?= beef
# Valeur rangée dans la case par « , » en fin d'entrée : zero, eof (-1, soit 255) ou same (case inchangée)
EOF_MODE ?= zero
PROGRAM  := codadvent.bf
INPUTS   := $(sort $(wildcard tests/*.in))

.PHONY: run test trace

# make run < fichier
# Le « | cat » compte : quand sa sortie est un terminal, beef échappe chaque octet
# non ASCII en « [Invalid UTF-8] \xc3 » au lieu de l'écrire tel quel.
run:
	@$(BEEF) --store=$(EOF_MODE) $(PROGRAM) | cat

# make -s trace < fichier : état de la bande après chaque ligne exécutée
# (options : ./trace.sh -n 40 < fichier pour s'arrêter après 40 étapes)
trace:
	@./trace.sh $(PROGRAM)

test:
	@if [ -z "$(INPUTS)" ]; then echo "aucun test dans tests/"; exit 1; fi
	@failed=0; \
	for input in $(INPUTS); do \
	  expected="$${input%.in}.out"; \
	  if $(BEEF) --store=$(EOF_MODE) --input-file="$$input" $(PROGRAM) | cmp -s - "$$expected"; then \
	    echo "✓ $$input"; \
	  else \
	    echo "✗ $$input"; failed=1; \
	    $(BEEF) --store=$(EOF_MODE) --input-file="$$input" $(PROGRAM) | diff "$$expected" - | sed 's/^/    /'; \
	  fi; \
	done; \
	if [ $$failed -eq 0 ]; then echo "✅ All tests ran successfully"; else exit 1; fi
