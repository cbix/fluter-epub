META   := metadata.yml
ISSUES := $(patsubst issues/%/,%,$(wildcard issues/*/))
EPUBS  := $(addprefix epub/fluter-,$(addsuffix .epub,$(ISSUES)))

.PHONY: all clean
all: $(EPUBS)

epub/fluter-%.epub: issues/%/content issues/%/metadata.yml $(META)
	@mkdir -p $(@D)
	pandoc -f html -o $@ --metadata-file $(META) --metadata-file issues/$*/metadata.yml --toc $$(tr '\n' ' ' < issues/$*/content)

clean:
	rm -rf epub
