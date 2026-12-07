# Emojicode 1.0 beta 2 tourne dans Docker (voir Dockerfile) : l'image est construite au premier besoin.
#   make test               tests testtube (test.emojic), puis, s'il y en a, les tests « sortie comparée » :
#                           build/main tests/<nom>.in doit afficher exactement tests/<nom>.out
#   make run                lance main.emojic
#   make run INPUT=fichier  idem, avec le fichier en argument (monté en lecture seule dans le conteneur)
IMAGE   := codadvent-emojicode:1.0-beta.2
DOCKER  := docker run --rm -i -u $$(id -u):$$(id -g) -v "$(CURDIR)":/src -w /src
SOURCES := $(wildcard *.emojic)
INPUTS  := $(sort $(wildcard tests/*.in))

.PHONY: image run test clean

image:
	@docker image inspect $(IMAGE) >/dev/null 2>&1 || docker build -t $(IMAGE) .

build/%: $(SOURCES) | image
	@mkdir -p build
	@$(DOCKER) $(IMAGE) emojicodec -o $@ $*.emojic

# Le fichier est monté dans /data : on vérifie d'abord qu'il existe, sinon Docker créerait
# à sa place un dossier vide (appartenant à root) sur la machine hôte.
run: build/main
	@$(if $(INPUT),test -f "$(INPUT)" || { echo "make run : fichier introuvable : $(INPUT)" >&2; exit 1; })
	@$(DOCKER) $(if $(INPUT),-v "$(abspath $(INPUT))":"/data/$(notdir $(INPUT))":ro) $(IMAGE) build/main $(if $(INPUT),"/data/$(notdir $(INPUT))")

test: build/test build/main
	@$(DOCKER) $(IMAGE) build/test
	@failed=0; \
	for input in $(INPUTS); do \
	  expected="$${input%.in}.out"; \
	  if $(DOCKER) $(IMAGE) build/main "$$input" | cmp -s - "$$expected"; then \
	    echo "✓ $$input"; \
	  else \
	    echo "✗ $$input"; failed=1; \
	    $(DOCKER) $(IMAGE) build/main "$$input" | diff "$$expected" - | sed 's/^/    /'; \
	  fi; \
	done; \
	if [ $$failed -eq 0 ]; then echo "✅ All tests ran successfully"; else exit 1; fi

clean:
	$(RM) -r ./build ./*.o
