IMAGE := codadvent-day03

.PHONY: test build shell clean

test: build
	docker run --rm $(IMAGE)

build:
	docker build --quiet -t $(IMAGE) -f Dockerfile .. >/dev/null

shell: build
	docker run --rm -it $(IMAGE) bash

clean:
	-docker rmi $(IMAGE)
