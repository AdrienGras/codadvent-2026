DB := ../upstream/workshops.db
SQLITE := sqlite3 -readonly

.PHONY: run test schema shell

run:
	$(SQLITE) -header -column $(DB) < requete.sql

test:
	./tests/check.sh $(DB) requete.sql

schema:
	$(SQLITE) $(DB) .schema

shell:
	$(SQLITE) -header -column $(DB)
