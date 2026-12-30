EAPI=9

DESCRIPTION="One-click solution to convert video that you own into a free and patent-unencumbered format that can be played everywhere."
HOMEPAGE="https://www.makemkv.com/"

OSS_PV="2.1.1"
SRC_URI="https://download.makemkv.com/download/${PN}-bin-${PV}.tar.gz
         https://download.makemkv.com/download/${PN}-oss-${OSS_PV}.tar.gz"

S="${WORKDIR}/${PN}-oss-${OSS_PV}"
LICENSE=""
SLOT="0"
KEYWORDS="x86 amd64"
IUSE="+fdk +qt6"

QA_PRESTRIPPED="usr/bin/makemkvcon"

RDEPEND="
	sys-libs/glibc
	dev-libs/openssl:0=
	sys-libs/zlib
	dev-libs/expat
	fdk? ( media-video/ffmpeg:=[fdk] )
	qt6? (
		dev-qt/qtbase:6[dbus,gui,widgets]
	)
	!qt6? (
		dev-qt/qtcore:5
		dev-qt/qtgui:5
		dev-qt/qtwidgets:5
	)
"
DEPEND="${RDEPEND}"
BDEPEND=""
PATCHES="${FILESDIR}/${P}-qt6.patch
		 ${FILESDIR}/${P}-ffmpeg9-fix.patch
		 ${FILESDIR}/${P}-undefined-version.patch
		 ${FILESDIR}/${P}-QA-extern.patch"

src_compile() {
  emake ENABLE_DEBUG=yes
}

src_install() {
  default

  # Install makemkv-bin
  cd "${WORKDIR}/${PN}-bin-${PV}" || die
  dobin bin/$(usex amd64 amd64 i386)/makemkvcon
  insinto /usr/share/MakeMKV
  doins src/share/*
}
