# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1 git-r3

DESCRIPTION="g-sorcery backend for PyPI packages"
HOMEPAGE="https://github.com/Miriup/gs-pypi"
EGIT_REPO_URI="https://github.com/Miriup/gs-pypi.git"
EGIT_BRANCH="refactoring"

LICENSE="GPL-2"
SLOT="0"

RDEPEND="
	>=app-portage/g-sorcery-9999[${PYTHON_USEDEP}]
	dev-python/fusepy[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
"

python_install_all() {
	distutils-r1_python_install_all

	doman docs/*.8

	# Install backend config file (CONFIG_PROTECT applies to /etc)
	insinto /etc/g-sorcery
	doins gs-pypi.json
}
