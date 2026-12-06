META := metadata.yml

issues/%/content.in: issues/%/content
	$(file >$@,$^)

clean:
	rm -rf epub

epub/fluter-%.epub: issues/%/content issues/%/metadata.yml $(META)
	pandoc -f html -o $@ --metadata-file $(META) --metadata-file issues/$*/metadata.yml --toc $$(tr '\n' ' ' < issues/$*/content)
