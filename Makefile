NAME = ledgigraph
VERSION != git describe --dirty --always

PREFIX = /usr/local
SRC = src/ledgigraph

# Disabling SC2086 `$var -> "$var"` because I use it intentionally.
SHC = ./bin/shc
SHELLCHECK = shellcheck -s sh -e SC2086 -x

${NAME}: check

${NAME}: Makefile ${SHC} ${SRC}
	${SHC} -i -D PREFIX=${PREFIX} -D VERSION=${VERSION} -o ${NAME} ${SRC}

check:
	${SHELLCHECK} ${SRC}

install: ${NAME}
	install -o root -g bin -m 0755 ${NAME} ${PREFIX}/bin/${NAME}
	rm -rf ${PREFIX}/share/${NAME}
	cp -r data ${PREFIX}/share/${NAME}

uninstall:
	rm -f ${PREFIX}/bin/${NAME}
	rm -rf ${PREFIX}/share/${NAME}

clean:
	rm -f ${NAME}

.PHONY: check install uninstall clean
