# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd

DESCRIPTION="ClickHouse® is a high-performance, column-oriented SQL database management system (DBMS) for online analytical processing (OLAP)."
HOMEPAGE="https://clickhouse.com"
SRC_URI="https://packages.clickhouse.com/tgz/stable/clickhouse-server-${PV}-amd64.tgz"
S="${WORKDIR}/clickhouse-server-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

DEPEND=""
RDEPEND="
	acct-user/clickhouse
"
BDEPEND="
"

src_install() {
	dobin usr/bin/clickhouse

	dosym clickhouse /usr/bin/clickhouse-server
	dosym clickhouse /usr/bin/clickhouse-keeper
	dosym clickhouse /usr/bin/clickhouse-keeper-client
	dosym clickhouse /usr/bin/clickhouse-keeper-converter

	insinto /etc/clickhouse-server
	doins etc/clickhouse-server/*.xml

	insinto /etc/clickhouse-keeper
	doins etc/clickhouse-keeper/*.xml

	newinitd etc/init.d/clickhouse-server clickhouse-server

	systemd_dounit lib/systemd/system/clickhouse-server.service
	systemd_dounit lib/systemd/system/clickhouse-keeper.service

	dodoc usr/share/doc/clickhouse-server/*

	keepdir /etc/clickhouse-keeper
	keepdir /var/lib/clickhouse
	keepdir /var/log/clickhouse-keeper
}

pkg_postinst() {

	chown clickhouse:clickhouse /etc/clickhouse-keeper
	chmod 0755 /etc/clickhouse-keeper

	chown clickhouse:clickhouse /var/lib/clickhouse
	chmod 0700 /var/lib/clickhouse

	chown clickhouse:clickhouse /var/log/clickhouse-keeper
	chmod 0770 /var/log/clickhouse-keeper

}
