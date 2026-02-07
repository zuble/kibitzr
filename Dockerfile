FROM debian:sid

ENV DEBIAN_FRONTEND=noninteractive

RUN apt -qqy update                     \
    && apt -y install                   \
       libffi-dev                       \
       firefox-esr                      \
       git                              \
       jq                               \
       python3                          \
       python3-lazy-object-proxy        \
       python3-lxml                     \
       python3-yaml                     \
       python3-pip                      \
       curl                             \
       # pipx                             \
    && curl -L https://github.com/mozilla/geckodriver/releases/download/v0.36.0/geckodriver-v0.36.0-linux64.tar.gz | tar zxf -  \
    && mv geckodriver /usr/local/bin/   \
    && apt-get clean                    \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*


# RUN curl -fsSL https://pixi.sh/install.sh | sh
# RUN which pixi

# RUN pipx ensurepath

COPY . /kibitzr/
RUN ls /kibitzr
RUN cd /kibitzr

RUN pip3 install --break-system-packages -e '.[locked]'
# RUN /root/.pixi/bin install
# RUN pipx install

WORKDIR /root/

# ENV PYTHONUNBUFFERED=true

# ENTRYPOINT ["pixi run --manifest-path '/kibitzr/pyproject.toml' kibitzr"]
