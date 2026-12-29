FROM kong/inso:13.3.0

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && apt-get clean

WORKDIR /work
COPY insomnia.yaml /work/insomnia.yaml

ENTRYPOINT ["inso", "run", "collection", "API tests", "--workingDir", "/work/insomnia.yaml", "--ci"]
