FROM public.ecr.aws/amazonlinux/amazonlinux:2023-minimal

ARG PG_VERSION=16

RUN dnf install -y \
        postgresql${PG_VERSION} \
        awscli-2 \
    && dnf clean all \
    && rm -rf /var/cache/dnf

RUN useradd --no-create-home --shell /bin/false backupuser

USER backupuser

ENTRYPOINT ["/bin/sh", "-c"]
