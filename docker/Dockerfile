FROM ubuntu:26.04 AS build

ENV DEBIAN_FRONTEND=noninteractive

# whatever
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
	python3 \
	python3-pip \
    python3-venv

RUN python3 -m venv /opt/transgram-venv
ENV PATH="/opt/transgram-venv/bin:$PATH"
RUN pip install xgboost numpy scikit-learn pandas

WORKDIR /build
RUN git clone https://github.com/yutingsdu/TransGram.git

WORKDIR /build/TransGram
RUN make release

# install test
WORKDIR /build/TransGram/sample_test
RUN bash run_me.sh
RUN test -s transgram_outdir/TransGram.gtf

# main
FROM ubuntu:26.04 

RUN apt-get update && apt-get install -y \
	python3 \
	python3-pip \
    python3-venv

COPY --from=build /build/TransGram/TransGram /usr/local/bin/TransGram
COPY --from=build /opt/transgram-venv /opt/transgram-venv

ENV PATH="/opt/transgram-venv/bin:/usr/local/bin:$PATH"

COPY scripts/docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
