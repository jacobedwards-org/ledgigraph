NAME = ledgigraph
PREFIX = /usr/local
SRC != find src -type f

${NAME}: Makefile ./bin/shc ${SRC}
	./bin/shc -D PREFIX=${PREFIX} -o ${NAME} ${SRC}

install:
	install -o root -g bin -m 0755 ${NAME} ${PREFIX}/bin/${NAME}
	rm -rf ${PREFIX}/share/${NAME}
	cp -r data ${PREFIX}/share/${NAME}

uninstall:
	rm -f ${PREFIX}/bin/${NAME}
	rm -rf ${PREFIX}/share/${NAME}

clean:
	rm -f ${NAME}

.PHONY: install uninstall clean
