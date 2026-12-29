# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit fortran-2 autotools

DESCRIPTION="Guile-based library for scientific simulations"
HOMEPAGE="http://ab-initio.mit.edu/libctl/"
SRC_URI="https://github.com/NanoComp/libctl/tarball/69e88c25be3e629d7121f7b5639cc1b66ea71ec7 -> libctl-4.7.2-69e88c2.tar.gz"

SLOT="0"
LICENSE="GPL-2"
KEYWORDS="*"
IUSE="doc examples static-libs"

DEPEND="
	dev-scheme/guile
	sci-libs/nlopt"
RDEPEND="${DEPEND}"

S="${WORKDIR}/NanoComp-libctl-69e88c2"

src_install() {

	use doc && dohtml doc/*
	if use examples; then
		insinto /usr/share/doc/${PF}/examples
		doins "${AUTOTOOLS_BUILD_DIR}"/examples/{*.c,*.h,example.scm,Makefile}
		doins "${S}"/examples/{README,example.c,run.ctl}
	fi
}