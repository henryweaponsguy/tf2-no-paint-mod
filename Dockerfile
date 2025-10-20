FROM debian:latest

RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-venv \
    unzip \
    zip \
    && rm -rf /var/lib/apt/lists/*


WORKDIR /tfmod


RUN python3 -m venv venv

RUN ./venv/bin/pip install --no-cache-dir \
    vpk

ENV PATH="/tfmod/venv/bin:$PATH"


COPY remove_paint.sh /tfmod


CMD ["tail", "-f", "/dev/null"]
