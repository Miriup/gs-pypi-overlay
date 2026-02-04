# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1 pypi

DESCRIPTION="Simple ctypes bindings for FUSE"
HOMEPAGE="
	https://github.com/fusepy/fusepy
	https://pypi.org/project/fusepy/
"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND="
	>=sys-fs/fuse-2.6:0
"
