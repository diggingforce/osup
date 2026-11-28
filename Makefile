PREFIX ?= $(HOME)/.local
BINDIR = $(PREFIX)/bin
DESKTOPDIR = $(PREFIX)/share/applications
BASHDIR = $(PREFIX)/share/bash-completion/completions
ZSHDIR = $(PREFIX)/share/zsh/site-functions
FISHDIR = $(PREFIX)/share/fish/vendor_completions.d

.PHONY: all install link uninstall

all:
	@echo "Run 'make install' or 'make link' to set up osup"

install:
	install -Dm755 osup $(DESTDIR)$(BINDIR)/osup
	mkdir -p $(DESTDIR)$(DESKTOPDIR)
	rm -f $(DESTDIR)$(DESKTOPDIR)/osup.desktop
	sed 's|^Exec=osup|Exec=$(BINDIR)/osup|' osup.desktop > $(DESTDIR)$(DESKTOPDIR)/osup.desktop
	chmod 644 $(DESTDIR)$(DESKTOPDIR)/osup.desktop
	install -Dm644 completions/osup.bash $(DESTDIR)$(BASHDIR)/osup
	install -Dm644 completions/_osup $(DESTDIR)$(ZSHDIR)/_osup
	install -Dm644 completions/osup.fish $(DESTDIR)$(FISHDIR)/osup.fish
	@echo "Installed to $(DESTDIR)$(PREFIX)"

link:
	mkdir -p $(BINDIR) $(DESKTOPDIR) $(BASHDIR) $(ZSHDIR) $(FISHDIR)
	ln -sf $(CURDIR)/osup $(BINDIR)/osup
	ln -sf $(CURDIR)/osup.desktop $(DESKTOPDIR)/osup.desktop
	ln -sf $(CURDIR)/completions/osup.bash $(BASHDIR)/osup
	ln -sf $(CURDIR)/completions/_osup $(ZSHDIR)/_osup
	ln -sf $(CURDIR)/completions/osup.fish $(FISHDIR)/osup.fish
	@echo "Linked to $(PREFIX)"

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/osup
	rm -f $(DESTDIR)$(DESKTOPDIR)/osup.desktop
	rm -f $(DESTDIR)$(BASHDIR)/osup
	rm -f $(DESTDIR)$(ZSHDIR)/_osup
	rm -f $(DESTDIR)$(FISHDIR)/osup.fish
	@echo "Uninstalled from $(DESTDIR)$(PREFIX)"
