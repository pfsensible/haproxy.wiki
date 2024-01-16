SOURCES := $(shell find ../haproxy/plugins/modules -name '*.py')
MD_FILES := $(notdir $(SOURCES:.py=.md))

all: $(MD_FILES)

%.md: ../haproxy/plugins/modules/%.py
	ANSIBLE_COLLECTIONS_PATH=../.. ansible-doc pfsensible.haproxy.$(basename $@) | sed -e '1s/.*/# pfsensible.haproxy.$(basename $@)\n```/' -e '$$a```' > $@
