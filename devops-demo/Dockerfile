# Use a small, common base
FROM ubuntu:22.04

LABEL maintainer="your-name <you@example.com>"
LABEL description="DevOps demo image with basic Linux commands & tools"

ENV DEBIAN_FRONTEND=noninteractive
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    wget \
    git \
    iproute2 \
    net-tools \
    procps \
    sudo \
    vim \
    less \
    lsb-release \
    gnupg \
 && rm -rf /var/lib/apt/lists/*

ARG USER=devopsuser
ARG UID=1000
RUN useradd -m -u ${UID} -s /bin/bash ${USER} \
 && echo "${USER} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USER} \
 && chmod 0440 /etc/sudoers.d/${USER}

COPY demo.sh /home/${USER}/demo.sh
RUN chmod +x /home/${USER}/demo.sh \
 && chown ${USER}:${USER} /home/${USER}/demo.sh

WORKDIR /home/${USER}
USER ${USER}
CMD ["./demo.sh"]
