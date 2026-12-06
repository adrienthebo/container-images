ARG FEDORA_VERSION
ARG TAG
FROM trow.laurel.lagrange-automation.io/rustup-toolbox:$TAG AS rustup

RUN dnf install -y cmake

ARG BINSTALL_VERSION=1.29.0
RUN curl -fsSL https://github.com/cargo-bins/cargo-binstall/releases/download/v${BINSTALL_VERSION}/cargo-binstall-$(uname -m)-unknown-linux-musl.tgz \
	| tar -xz -C /cargo/bin cargo-binstall

ARG TARGETARCH
ENV CARGO_TARGET_DIR=/cargo-target

RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y bat
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y du-dust
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y fd-find
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y bandwhich
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y trippy
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y bottom
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y tealdeer
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y watchexec-cli
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y starship
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y kmon
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y systeroid
RUN --mount=type=cache,target=/cargo/registry,sharing=locked --mount=type=cache,target=/cargo/git,sharing=locked --mount=type=cache,target=/cargo-target,id=cargo-target-$TARGETARCH,sharing=locked \
	cargo binstall -y systeroid-tui

FROM registry.fedoraproject.org/fedora-toolbox:$FEDORA_VERSION AS fedora-toolbox

COPY --from=rustup /cargo/bin/bat /usr/local/bin/bat
COPY --from=rustup /cargo/bin/dust /usr/local/bin/dust
COPY --from=rustup /cargo/bin/fd /usr/local/bin/fd
COPY --from=rustup /cargo/bin/bandwhich /usr/local/bin/bandwhich
COPY --from=rustup /cargo/bin/trip /usr/local/bin/trip
COPY --from=rustup /cargo/bin/btm /usr/local/bin/btm
COPY --from=rustup /cargo/bin/tldr /usr/local/bin/tldr
COPY --from=rustup /cargo/bin/watchexec /usr/local/bin/watchexec
COPY --from=rustup /cargo/bin/starship /usr/local/bin/starship
COPY --from=rustup /cargo/bin/kmon /usr/local/bin/kmon
COPY --from=rustup /cargo/bin/systeroid /usr/local/bin/systeroid
COPY --from=rustup /cargo/bin/systeroid-tui /usr/local/bin/systeroid-tui

RUN dnf install -y \
	btop \
	btrfs-progs \
	dua-cli \
	ethtool \
	htop \
	lshw \
	neovim \
	parted \
	pciutils \
  usbutils \
	rsync \
  rclone \
	screen \
	sysstat \
	tmux \
	zsh \
	bind-utils \
  dmidecode \
  smartmontools \
	;

RUN mkdir -p /root/.config/bottom
COPY files/dot_config/bottom/bottom.toml /root/.config/bottom/bottom.toml

RUN dnf clean all
