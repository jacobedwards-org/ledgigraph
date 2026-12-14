NAME = ledgigraph
PREFIX = /usr/local
SRC != find src -type f

${NAME}: Makefile ./bin/shc ${SRC}
	./bin/shc -o ${NAME} ${SRC}

install:
	install -o root -g bin -m 0755 ${NAME} ${PREFIX}/bin/${NAME}

uninstall:
	rm -f ${PREFIX}/bin/${NAME}

clean:
	rm -f ${NAME}

.PHONY: install uninstall clean
