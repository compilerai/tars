BOOST_JOBS ?= $(shell nproc)

all: install_boost install_borland

boost_1_79_0.tar.bz2:
	cat boost_1_79_0.tar.bz2.1 boost_1_79_0.tar.bz2.2 | tee $@ >/dev/null

install_boost: boost_1_79_0.tar.bz2
	# uninstall system boost
	apt-get purge -y libboost-all-dev || true
	# install our boost
	tar xf boost_1_79_0.tar.bz2 && cd boost_1_79_0 \
                              && ./bootstrap.sh --prefix=/usr/local \
                              && ./b2 -j$(BOOST_JOBS) install -sZSTD_INCLUDE="/usr/include" -sZSTD_LIBPATH="/usr/lib/x86_64-linux-gnu" --with-system --with-iostreams --with-serialization --with-filesystem --with-atomic
	# rm temp files
	rm -rf boost_1_79_0
	rm boost_1_79_0.tar.bz2

install_borland: borlandC_5_02.tgz
	mkdir -p /opt
	tar -xzf $^ -C /opt

.PHONY: distclean
distclean: clean_boost

clean_boost:
	rm -f boost_1_79_0.tar.bz2
