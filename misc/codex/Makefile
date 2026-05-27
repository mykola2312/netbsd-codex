# $NetBSD$

DISTNAME=	codex-0.131.0
CATEGORIES=	misc devel
MASTER_SITES=	${MASTER_SITE_GITHUB:=openai/}
GITHUB_TAG=	rust-v${PKGVERSION_NOREV}
DIST_SUBDIR=	${PKGBASE}
DISTFILES=	${DEFAULT_DISTFILES}

MAINTAINER=	pkgsrc-users@NetBSD.org
HOMEPAGE=	https://github.com/openai/codex
COMMENT=	Lightweight coding agent that runs in your terminal
LICENSE=	apache-2.0

BROKEN_ON_PLATFORM+=	NetBSD-i386
NOT_PAX_MPROTECT_SAFE+=	bin/codex

WRKSRC=			${WRKDIR}/codex-${GITHUB_TAG}
CARGO_WRKSRC=		${WRKSRC}/codex-rs
CARGO_ARGS=		build --release --bin codex ${DEFAULT_CARGO_ARGS}

# bindgen needs libclang and the V8 build expects LLVM binutils.
TOOL_DEPENDS+=		clang-[0-9]*:../../lang/clang
TOOL_DEPENDS+=		llvm-[0-9]*:../../lang/llvm
TOOL_DEPENDS+=		ninja-build-[0-9]*:../../devel/ninja-build
DEPENDS+=		bash-[0-9]*:../../shells/bash
DEPENDS+=		ripgrep-[0-9]*:../../textproc/ripgrep

USE_LANGUAGES=		c c++
USE_TOOLS+=		bash:run gmake pax pkg-config
PYTHON_FOR_BUILD_ONLY=	tool
PYTHON_VERSIONS_ACCEPTED=	311

MAKE_ENV+=		OPENSSL_DIR=${BUILDLINK_PREFIX.openssl:Q}
MAKE_ENV+=		OPENSSL_NO_VENDOR=1
MAKE_ENV+=		V8_FROM_SOURCE=1
MAKE_ENV+=		CLANG_BASE_PATH=${PREFIX:Q}
MAKE_ENV+=		CXXSTDLIB=c++
MAKE_ENV+=		NUM_JOBS=20
MAKE_ENV+=		NINJA=${PREFIX}/bin/ninja
BINARY_ALIAS+=		python3=${TOOL_PYTHONBIN}
RUSTFLAGS+=		-C link-arg=-L${PREFIX}/lib
RUSTFLAGS+=		-C link-arg=${COMPILER_RPATH_FLAG}${PREFIX}/lib
RUSTFLAGS+=		-C link-arg=${COMPILER_RPATH_FLAG}${BUILDLINK_PREFIX.openssl}/lib

INSTALLATION_DIRS+=	bin
INSTALLATION_DIRS+=	share/bash-completion/completions
INSTALLATION_DIRS+=	share/fish/vendor_completions.d
INSTALLATION_DIRS+=	share/zsh/site-functions

.include "cargo-git-depends.mk"
.include "cargo-depends.mk"

V8_GN_ARGS=		use_custom_libcxx=false				\
			use_custom_libcxx_for_host=false		\
			extra_cppflags="-D_NETBSD_SOURCE=1"		\
			extra_cxxflags="-stdlib=libc++ -isystem${PREFIX}/include/c++/v1" \
			extra_ldflags="-L${PREFIX}/lib -Wl,-R${PREFIX}/lib -stdlib=libc++" \
			lld_path="${PREFIX}/bin"
MAKE_ENV+=		GN_ARGS=${V8_GN_ARGS:Q}

SUBST_CLASSES+=		bash-path
SUBST_STAGE.bash-path=	post-patch
SUBST_MESSAGE.bash-path=	Fixing bash path references.
SUBST_FILES.bash-path=						\
	${CARGO_WRKSRC}/cli/src/debug_sandbox/pid_tracker.rs		\
	${CARGO_WRKSRC}/core/src/command_canonicalization.rs		\
	${CARGO_WRKSRC}/core/src/command_canonicalization_tests.rs	\
	${CARGO_WRKSRC}/core/src/context/environment_context_tests.rs	\
	${CARGO_WRKSRC}/core/src/exec_policy.rs			\
	${CARGO_WRKSRC}/core/src/exec_policy_tests.rs		\
	${CARGO_WRKSRC}/core/src/exec_tests.rs			\
	${CARGO_WRKSRC}/core/src/shell.rs			\
	${CARGO_WRKSRC}/core/src/shell_snapshot_tests.rs	\
	${CARGO_WRKSRC}/core/src/shell_tests.rs		\
	${CARGO_WRKSRC}/core/src/tools/handlers/shell_tests.rs	\
	${CARGO_WRKSRC}/core/src/tools/handlers/unified_exec_tests.rs	\
	${CARGO_WRKSRC}/core/src/tools/runtimes/mod.rs		\
	${CARGO_WRKSRC}/core/src/tools/runtimes/mod_tests.rs	\
	${CARGO_WRKSRC}/core/tests/suite/exec.rs		\
	${CARGO_WRKSRC}/core/tests/suite/unified_exec.rs	\
	${CARGO_WRKSRC}/core/tests/suite/user_notification.rs	\
	${CARGO_WRKSRC}/exec-server/tests/file_system.rs	\
	${CARGO_WRKSRC}/shell-command/src/parse_command.rs	\
	${CARGO_WRKSRC}/shell-escalation/src/unix/escalate_server.rs	\
	${CARGO_WRKSRC}/tui/src/exec_command.rs
SUBST_SED.bash-path=	-e 's|/bin/bash|${PREFIX}&|g'

SUBST_CLASSES+=		python-path
SUBST_STAGE.python-path=	post-patch
SUBST_MESSAGE.python-path=	Fixing python path references.
SUBST_FILES.python-path=						\
	${CARGO_WRKSRC}/app-server/tests/suite/v2/command_exec.rs	\
	${CARGO_WRKSRC}/app-server/tests/suite/v2/hooks_list.rs	\
	${CARGO_WRKSRC}/app-server/tests/suite/v2/thread_resume.rs	\
	${CARGO_WRKSRC}/app-server/tests/suite/v2/thread_shell_command.rs	\
	${CARGO_WRKSRC}/app-server/tests/suite/v2/turn_interrupt.rs	\
	${CARGO_WRKSRC}/app-server/tests/suite/v2/turn_start.rs	\
	${CARGO_WRKSRC}/app-server/tests/suite/v2/turn_start_zsh_fork.rs	\
	${CARGO_WRKSRC}/config/src/config_requirements.rs	\
	${CARGO_WRKSRC}/config/src/hooks_tests.rs		\
	${CARGO_WRKSRC}/core-skills/src/invocation_utils.rs	\
	${CARGO_WRKSRC}/core-skills/src/invocation_utils_tests.rs	\
	${CARGO_WRKSRC}/core/src/command_canonicalization_tests.rs	\
	${CARGO_WRKSRC}/core/src/config/config_loader_tests.rs	\
	${CARGO_WRKSRC}/core/src/exec_policy.rs			\
	${CARGO_WRKSRC}/core/src/exec_policy_tests.rs		\
	${CARGO_WRKSRC}/core/src/mcp_tool_call_tests.rs	\
	${CARGO_WRKSRC}/core/src/session/tests.rs		\
	${CARGO_WRKSRC}/core/tests/suite/approvals.rs		\
	${CARGO_WRKSRC}/core/tests/suite/compact.rs		\
	${CARGO_WRKSRC}/core/tests/suite/compact_remote_parity.rs	\
	${CARGO_WRKSRC}/core/tests/suite/exec.rs		\
	${CARGO_WRKSRC}/core/tests/suite/hooks.rs		\
	${CARGO_WRKSRC}/core/tests/suite/hooks_mcp.rs		\
	${CARGO_WRKSRC}/core/tests/suite/openai_file_mcp.rs	\
	${CARGO_WRKSRC}/core/tests/suite/tools.rs		\
	${CARGO_WRKSRC}/core/tests/suite/unified_exec.rs	\
	${CARGO_WRKSRC}/exec-server/tests/exec_process.rs	\
	${CARGO_WRKSRC}/exec/tests/suite/sandbox.rs		\
	${CARGO_WRKSRC}/execpolicy/tests/basic.rs		\
	${CARGO_WRKSRC}/external-agent-migration/src/lib.rs	\
	${CARGO_WRKSRC}/hooks/src/engine/mod_tests.rs		\
	${CARGO_WRKSRC}/hooks/src/events/compact.rs		\
	${CARGO_WRKSRC}/hooks/src/events/post_tool_use.rs	\
	${CARGO_WRKSRC}/linux-sandbox/tests/suite/landlock.rs	\
	${CARGO_WRKSRC}/linux-sandbox/tests/suite/managed_proxy.rs	\
	${CARGO_WRKSRC}/shell-command/src/bash.rs		\
	${CARGO_WRKSRC}/shell-command/src/command_safety/is_safe_command.rs	\
	${CARGO_WRKSRC}/tui/src/app/tests.rs			\
	${CARGO_WRKSRC}/tui/src/chatwidget/tests/app_server.rs	\
	${CARGO_WRKSRC}/tui/src/chatwidget/tests/approval_requests.rs	\
	${CARGO_WRKSRC}/tui/src/chatwidget/tests/exec_flow.rs	\
	${CARGO_WRKSRC}/tui/src/debug_config.rs			\
	${CARGO_WRKSRC}/tui/src/exec_command.rs		\
	${CARGO_WRKSRC}/tui/src/render/highlight.rs		\
	${CARGO_WRKSRC}/utils/pty/src/tests.rs
SUBST_SED.python-path=	-e 's|python3|${PYTHONBIN}|g'

SUBST_CLASSES+=		cargo-git
SUBST_STAGE.cargo-git=	post-patch
SUBST_MESSAGE.cargo-git=	Replacing Cargo git dependencies with local paths.
SUBST_FILES.cargo-git=	${CARGO_WRKSRC}/Cargo.toml		\
			${CARGO_WRKSRC}/realtime-webrtc/Cargo.toml
SUBST_SED.cargo-git=							\
	-e 's|nucleo = { git = "https://github.com/helix-editor/nucleo.git", rev = "${NUCLEO_REV}" }|nucleo = { path = "../../nucleo-${NUCLEO_REV}" }|' \
	-e 's|runfiles = { git = "https://github.com/dzbarsky/rules_rust", rev = "${RULES_RUST_REV}" }|runfiles = { path = "../../rules_rust-${RULES_RUST_REV}/rust/runfiles" }|' \
	-e 's|crossterm = { git = "https://github.com/nornagon/crossterm", rev = "${CROSSTERM_REV}" }|crossterm = { path = "../../crossterm-${CROSSTERM_REV}" }|' \
	-e 's|ratatui = { git = "https://github.com/nornagon/ratatui", rev = "${RATATUI_REV}" }|ratatui = { path = "../../ratatui-${RATATUI_REV}" }|' \
	-e 's|tokio-tungstenite = { git = "https://github.com/openai-oss-forks/tokio-tungstenite", rev = "${TOKIO_TUNGSTENITE_REV}" }|tokio-tungstenite = { path = "../../tokio-tungstenite-${TOKIO_TUNGSTENITE_REV}" }|' \
	-e 's|tungstenite = { git = "https://github.com/openai-oss-forks/tungstenite-rs", rev = "${TUNGSTENITE_REV}" }|tungstenite = { path = "../../tungstenite-rs-${TUNGSTENITE_REV}" }|' \
	-e 's|libwebrtc = { version = "0.3.26", git = "https://github.com/juberti-oai/rust-sdks.git", rev = "${RUST_SDKS_REV}" }|libwebrtc = { path = "../../../rust-sdks-${RUST_SDKS_REV}/libwebrtc" }|'

SUBST_CLASSES+=		tokio-tungstenite-path
SUBST_STAGE.tokio-tungstenite-path=	post-patch
SUBST_MESSAGE.tokio-tungstenite-path=	Replacing nested tungstenite git dependency with a local path.
SUBST_FILES.tokio-tungstenite-path=	${WRKDIR}/tokio-tungstenite-${TOKIO_TUNGSTENITE_REV}/Cargo.toml
SUBST_SED.tokio-tungstenite-path=					\
	-e 's|git = "https://github.com/openai-oss-forks/tungstenite-rs"|path = "../tungstenite-rs-${TUNGSTENITE_REV}"|' \
	-e '/^rev = "${TUNGSTENITE_REV}"$$/d'

post-extract:
.for gitdist in ${RULES_RUST_REV} ${RUST_SDKS_REV} ${NUCLEO_REV} \
	${RATATUI_REV} ${CROSSTERM_REV} ${TUNGSTENITE_REV} \
	${TOKIO_TUNGSTENITE_REV}
	${RUN}tar -xzf ${WRKDIR}/${gitdist} -C ${WRKDIR}
.endfor
	${RUN}${LN} -sf ${CARGO_VENDOR_DIR:Q} ${WRKSRC}/cargo-crates

pre-configure:
	${RUN}${SH} ${FILESDIR}/setup-cargo-git-sources.sh \
		${WRKDIR:Q} \
		${CARGO_WRKSRC:Q} \
		${RULES_RUST_DIR:Q} \
		${RUST_SDKS_DIR:Q} \
		${NUCLEO_DIR:Q} \
		${RATATUI_DIR:Q} \
		${CROSSTERM_DIR:Q} \
		${TUNGSTENITE_DIR:Q} \
		${TOKIO_TUNGSTENITE_DIR:Q}
	${RUN}cd ${CARGO_WRKSRC} && \
		${SETENV} ${MAKE_ENV} CARGO_HOME=${WRKDIR:Q} ${CARGO} update --offline

post-build:
	${RUN}${MKDIR} ${WRKDIR}/completions
.for sh in bash fish zsh
	${RUN}${CARGO_WRKSRC}/target/release/codex completion ${sh} > \
		${WRKDIR}/completions/codex.${sh}
.endfor

do-install:
	${INSTALL_PROGRAM} ${CARGO_WRKSRC}/target/release/codex \
		${DESTDIR}${PREFIX}/bin
	${INSTALL_DATA} ${WRKDIR}/completions/codex.bash \
		${DESTDIR}${PREFIX}/share/bash-completion/completions/codex
	${INSTALL_DATA} ${WRKDIR}/completions/codex.fish \
		${DESTDIR}${PREFIX}/share/fish/vendor_completions.d/codex.fish
	${INSTALL_DATA} ${WRKDIR}/completions/codex.zsh \
		${DESTDIR}${PREFIX}/share/zsh/site-functions/_codex

.include "../../archivers/zstd/buildlink3.mk"
.include "../../audio/alsa-lib/buildlink3.mk"
.include "../../devel/glib2/buildlink3.mk"
.include "../../lang/python/tool.mk"
.include "../../lang/rust/cargo.mk"
.include "../../security/openssl/buildlink3.mk"
.include "../../sysutils/dbus/buildlink3.mk"
.include "../../textproc/oniguruma/buildlink3.mk"
.include "../../mk/bsd.pkg.mk"
