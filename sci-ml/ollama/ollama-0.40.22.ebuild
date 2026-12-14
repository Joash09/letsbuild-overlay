# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd unpacker

DESCRIPTION="Get up and running with large language models"
HOMEPAGE="https://ollama.com/"
SRC_URI="https://github.com/ollama/ollama/releases/download/v${PV}/ollama-linux-amd64.tar.zst"

LICENSE=""
SLOT="0"
KEYWORDS="~amd64"

S="${WORKDIR}"

DEPEND=""
RDEPEND="acct-user/ollama"
BDEPEND="app-arch/zstd"

src_install() {
	dobin bin/ollama
	insinto /usr/lib
	doins -r lib/ollama

	systemd_dounit "${FILESDIR}/ollama.service"
}
