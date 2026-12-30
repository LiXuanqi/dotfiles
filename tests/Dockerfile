ARG BASE=ubuntu:24.04
FROM ${BASE}

ARG BUILDARCH
RUN if command -v pacman >/dev/null; then \
        # The x86 pacman downloader's syscall filter fails under ARM emulation.
        set --; \
        if [ "$BUILDARCH" = arm64 ]; then set -- --disable-sandbox-syscalls; fi; \
        pacman -Syu "$@" --noconfirm --needed git python zsh curl; \
    else \
        apt-get update && apt-get install -y --no-install-recommends \
            ca-certificates curl git python3 zsh shellcheck; \
    fi

ARG MISE_VERSION=2026.12.14
RUN case "$(uname -m)" in x86_64) arch=x64 ;; aarch64) arch=arm64 ;; esac && \
    curl -fsSL "https://github.com/jdx/mise/releases/download/v$MISE_VERSION/mise-v$MISE_VERSION-linux-$arch.tar.gz" -o /tmp/mise.tar.gz && \
    tar -xzf /tmp/mise.tar.gz -C /usr/local --strip-components=1 mise/bin/mise && \
    mise --version

WORKDIR /repo
ENTRYPOINT ["python3", "tests/run.py"]
