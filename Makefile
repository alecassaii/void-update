PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
SCRIPT = src/void-update
TARGET = void-update

.PHONY: all check install uninstall

all: check

# Controlla la sintassi POSIX sh prima dell'installazione
check:
	sh -n $(SCRIPT)

install: check
	install -d $(DESTDIR)$(BINDIR)
	install -m 755 $(SCRIPT) $(DESTDIR)$(BINDIR)/$(TARGET)

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/$(TARGET)
