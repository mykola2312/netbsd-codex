# $NetBSD$

RULES_RUST_REV=		b56cbaa8465e74127f1ea216f813cd377295ad81
RUST_SDKS_REV=		e2d1d1d230c6fc9df171ccb181423f957bb3c1f0
NUCLEO_REV=		4253de9faabb4e5c6d81d946a5e35a90f87347ee
RATATUI_REV=		9b2ad1298408c45918ee9f8241a6f95498cdbed2
CROSSTERM_REV=		87db8bfa6dc99427fd3b071681b07fc31c6ce995
TUNGSTENITE_REV=	9200079d3b54a1ff51072e24d81fd354f085156f
TOKIO_TUNGSTENITE_REV=	132f5b39c862e3a970f731d709608b3e6276d5f6

DISTFILES+=		${RULES_RUST_REV}
SITES.${RULES_RUST_REV}=		\
	-https://codeload.github.com/dzbarsky/rules_rust/tar.gz/${RULES_RUST_REV}
DISTFILES+=		${RUST_SDKS_REV}
SITES.${RUST_SDKS_REV}=		\
	-https://codeload.github.com/juberti-oai/rust-sdks/tar.gz/${RUST_SDKS_REV}
DISTFILES+=		${NUCLEO_REV}
SITES.${NUCLEO_REV}=			\
	-https://codeload.github.com/helix-editor/nucleo/tar.gz/${NUCLEO_REV}
DISTFILES+=		${RATATUI_REV}
SITES.${RATATUI_REV}=			\
	-https://codeload.github.com/nornagon/ratatui/tar.gz/${RATATUI_REV}
DISTFILES+=		${CROSSTERM_REV}
SITES.${CROSSTERM_REV}=		\
	-https://codeload.github.com/nornagon/crossterm/tar.gz/${CROSSTERM_REV}
DISTFILES+=		${TUNGSTENITE_REV}
SITES.${TUNGSTENITE_REV}=		\
	-https://codeload.github.com/openai-oss-forks/tungstenite-rs/tar.gz/${TUNGSTENITE_REV}
DISTFILES+=		${TOKIO_TUNGSTENITE_REV}
SITES.${TOKIO_TUNGSTENITE_REV}=	\
	-https://codeload.github.com/openai-oss-forks/tokio-tungstenite/tar.gz/${TOKIO_TUNGSTENITE_REV}

RULES_RUST_DIR=			${WRKDIR}/rules_rust-${RULES_RUST_REV}
RUST_SDKS_DIR=			${WRKDIR}/rust-sdks-${RUST_SDKS_REV}
NUCLEO_DIR=			${WRKDIR}/nucleo-${NUCLEO_REV}
RATATUI_DIR=			${WRKDIR}/ratatui-${RATATUI_REV}
CROSSTERM_DIR=			${WRKDIR}/crossterm-${CROSSTERM_REV}
TUNGSTENITE_DIR=		${WRKDIR}/tungstenite-rs-${TUNGSTENITE_REV}
TOKIO_TUNGSTENITE_DIR=		${WRKDIR}/tokio-tungstenite-${TOKIO_TUNGSTENITE_REV}
