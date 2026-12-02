# Base image for Acquacotta: the runtime it runs on, with none of its code or
# Python packages. Published as quay.io/crunchtools/acquacotta-base;
# crunchtools/acquacotta builds FROM it and installs its locked dependencies,
# its Apache config and its systemd units itself, so a change to any of them
# never waits on a release here.
#
# Build: podman build -t quay.io/crunchtools/acquacotta-base .

FROM quay.io/crunchtools/ubi10-core:latest

LABEL maintainer="fatherlinux"
LABEL description="Acquacotta Base - Python 3.12, Apache httpd, systemd"
LABEL version="2.38.0"

# Python for gunicorn and the app, httpd as the reverse proxy in front of it,
# systemd as PID 1 to supervise both.
RUN dnf install -y python3.12 python3.12-pip httpd procps-ng systemd && dnf clean all

WORKDIR /app

# Plain HTTP on port 80: TLS ends at the external reverse proxy.
RUN rm -f /etc/httpd/conf.d/ssl.conf /etc/httpd/conf.d/welcome.conf

RUN systemctl enable httpd

EXPOSE 80

ENTRYPOINT ["/sbin/init"]
