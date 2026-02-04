# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1 git-r3

DESCRIPTION="Framework for automated ebuild generators"
HOMEPAGE="https://github.com/Miriup/g-sorcery"
EGIT_REPO_URI="https://github.com/Miriup/g-sorcery.git"

LICENSE="GPL-2"
SLOT="0"
IUSE="bson"

RDEPEND="
	sys-apps/portage[${PYTHON_USEDEP}]
	bson? ( dev-python/pymongo[${PYTHON_USEDEP}] )
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
"

python_install_all() {
	distutils-r1_python_install_all

	doman docs/*.8

	# Install global config file (CONFIG_PROTECT applies to /etc)
	insinto /etc/g-sorcery
	doins g-sorcery.cfg

	# Create database directory owned by portage
	keepdir /var/lib/g-sorcery
	fowners portage:portage /var/lib/g-sorcery
	fperms 0755 /var/lib/g-sorcery
}
