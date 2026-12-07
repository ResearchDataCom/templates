# Avoid problems on systems where the SHELL variable might be
# inherited from the environment.
SHELL = /bin/sh

# Explicitly clear and then set the suffixes used in implicit rules.
.SUFFIXES:
# .SUFFIXES: .c .o

# Search a colon-separated list of directories for one of the given
# programs, returning the first match.
pathsearch = \
$(or \
	$(firstword \
		$(foreach a, $(2), \
			$(wildcard $(addsuffix /$(a), $(subst :, , $(1)))))), \
	$(3))

# Search the Python virtual environment and the executable search path
# for the programs in the listed order, returning the first match.
venvsearch = \
$(if $(call pathsearch,.venv/bin,$(1)), \
	. .venv/bin/activate; $(1), \
	$(call pathsearch,$(PATH),$(1),exit 1; echo $(1)))

# Develop using the latest available supported version of Python.
PYTHON = \
$(call pathsearch,$(PATH),python3.15 python3.14 python3.13,exit 1; echo python3)
PYTHON_VERSION = \
$(shell $(PYTHON) -c "import sys;print('{}.{}'.format(*sys.version_info[:2]))")

# Use these tools from the development environment, if available.
PRE_COMMIT  = $(call venvsearch,pre-commit)
SPHINXBUILD = $(call venvsearch,sphinx-build)
SPHINXINTL  = $(call venvsearch,sphinx-intl)
TOMLQ       = $(call venvsearch,tomlq)


# Get the Python egg name.  This kludge assumes package names are
# always in kebab-case, but the Right Way requires understanding of
# pip's or setuptools' internals.
EGG_NAME = $(shell $(TOMLQ) -r '.project.name|split("-")|join("_")' pyproject.toml)

# Prepare these translations of the documentation.
TRANSLATIONS =

# Configure Flask-Migrate to generate a database schema revision
# automatically by default.

# Configure Sphinx, optionally from an environment variable.
SPHINXOPTS ?=


# When adding an alias for a build artifact, add it to this list; cf.
# https://www.gnu.org/software/make/manual/html_node/Phony-Targets.html.
# Sort the list alphabetically.
.PHONY: \
	all \
	clean \
	docs \
	docsclean \
	flask \
	gettext \
	html \
	locale \
	locales \
	setup \
	venv \

# Set the default target when running `make`.
all: html


# Create the development environment.
venv .venv:
	$(PYTHON) -m venv .venv
	. .venv/bin/activate; python -m pip install -U pip-with-requires-python
	. .venv/bin/activate; python -m pip install -U pip setuptools
	touch .venv

# Set up the development environment.
setup $(EGG_NAME).egg-info: pyproject.toml .venv
	. .venv/bin/activate; python -m pip install -e .[dev]
	touch $(EGG_NAME).egg-info
	-rm -f .egg-info


# Route these targets to Sphinx using its "make mode" option.
gettext html: | $(EGG_NAME).egg-info
	$(SPHINXBUILD) -M $@ docs build $(SPHINXOPTS) $(O)

# Prepare or update message catalogs for translation.
locale locales: $(addprefix docs/_locales/, $(TRANSLATIONS))
docs/_locales/%: gettext | $(EGG_NAME).egg-info
	$(SPHINXINTL) -c docs/conf.py update -p build -l $*


# Build the documentation.
docs: | $(EGG_NAME).egg-info
# Create missing remote-tracking branches.
	LOCAL_BRANCHES=$$(git branch \
		| grep -E -v '^..(HEAD|gh-pages|main|master|releases?(/.*)?)$$' \
		| cut -c 3-); \
	REMOTE_BRANCHES=$$(git branch -r \
		| grep -E -v '^.*/(HEAD|gh-pages|main|master|releases?(/.*)?)$$' \
		| cut -c 3-); \
	for rb in $$REMOTE_BRANCHES; do \
		lb=`echo $$rb | sed -e 's|[^/]*/||'`; \
		echo "$$LOCAL_BRANCHES" | grep ^$$lb\$$ > /dev/null \
		|| git branch $$lb $$rb; \
	done
# Generate the index.

	mkdir -p build/docs
	: > build/versions.txt
	VERSIONS=$$(git tag --sort=-v:refname); \
	for v in $$VERSIONS; do \
		git cat-file -e refs/tags/$$v:docs/conf.py 2>/dev/null || continue; \
		TRANSLATIONS=$$( \
			echo en; \
			git ls-tree -r --name-only refs/tags/$$v docs/_locales \
			| xargs -r -n 1 basename \
			| grep -v '^.gitignore$$' \
		); \
		echo { \"$$v\": $$(echo "$$TRANSLATIONS" | jq -cRn '[inputs]') } \
		>> build/versions.txt; \
	done
	LATEST_VERSION=$$(head -1 build/versions.txt | jq -r 'keys[0]'); \
	sed -e s/LATEST_VERSION/$$LATEST_VERSION/ \
		docs/.index.html > build/docs/index.html
	cat build/versions.txt | jq -s add > build/versions.json
# Copy the repository to a temporary directory.  Stash the Sphinx
# configuration from the real work tree for later use.
	$(eval TMP := $(shell mktemp -d))
	git clone --mirror . $(TMP)/.git
	mkdir -p $(TMP)/build/docs
	cp build/versions.json docs/conf.py docs/_templates/versions.html \
		$(TMP)/build
# Build the documentation for each translation of each version.
	# Build the documentation for each translation of each version.
	set -eux; \
	. .venv/bin/activate; \
	cd $(TMP); \
	for v in $$(jq -r 'keys[]' build/versions.json); do \
		env GIT_WORK_TREE=$(TMP) git checkout -f refs/tags/$$v; \
		mkdir -p docs/_templates; \
		cp build/conf.py docs/conf.py; \
		cp build/versions.html docs/_templates/versions.html; \
		for l in $$(jq -r --arg v $$v '.[$$v][]' build/versions.json); do \
			rm -rf build/html build/doctrees; \
			if env CURRENT_VERSION=$$v CURRENT_LANGUAGE=$$l \
				sphinx-build -M html docs build -D language=$$l; then \
				mkdir -p build/docs/$$v; \
				mv build/html build/docs/$$v/$$l; \
			else \
				echo "SKIPPING $$v/$$l: sphinx-build failed"; \
			fi; \
		done; \
	done
	(cd $(TMP)/build; tar cf - docs) | (cd build; tar xf -)
# Clean up.
	rm -rf $(TMP)

docsclean:
	rm -rf docs/apidocs build/{docs,gettext,html} build/versions*


# Remove build artifacts and reset the development environment.
clean: docsclean
	rm -rf build* .coverage cov_* .pytest_cache .venv* $(PRE_COMMIT_HOOKS)
	find . -type d -name __pycache__ -print | xargs rm -rf
	find . -type d -name \*.egg-info -print | xargs rm -rf

# This could remove packages other that the ones listed, so keep any
# confirmation prompts (requires local administrator rights).
