# Tests « sortie comparée » : chaque tests/<nom>.in est donné en entrée à codadvent.b98,
# sa sortie doit être identique à l'octet près à tests/<nom>.out.
CFUNGE  ?= cfunge
PROGRAM := codadvent.b98
INPUTS  := $(sort $(wildcard tests/*.in))
# Niveau de trace de make trace : 5 = une ligne par instruction, 9 = idem + contenu de la pile
LEVEL   ?= 9

.PHONY: run test trace

# make run < fichier
run:
	@$(CFUNGE) $(PROGRAM)

# make -s trace < fichier : chaque instruction exécutée (position, caractère) et la pile
# (sur une grosse entrée, c'est très long : | head -n 200 ou | less)
trace:
	@$(CFUNGE) -t $(LEVEL) $(PROGRAM) 2>&1

test:
	@if [ -z "$(INPUTS)" ]; then echo "aucun test dans tests/"; exit 1; fi
	@failed=0; \
	for input in $(INPUTS); do \
	  expected="$${input%.in}.out"; \
	  if $(CFUNGE) $(PROGRAM) < "$$input" | cmp -s - "$$expected"; then \
	    echo "✓ $$input"; \
	  else \
	    echo "✗ $$input"; failed=1; \
	    $(CFUNGE) $(PROGRAM) < "$$input" | diff "$$expected" - | sed 's/^/    /'; \
	  fi; \
	done; \
	if [ $$failed -eq 0 ]; then echo "✅ All tests ran successfully"; else exit 1; fi
