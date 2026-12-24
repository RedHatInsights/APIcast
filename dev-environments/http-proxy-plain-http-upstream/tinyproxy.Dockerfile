FROM alpine:3@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

LABEL summary="Forward proxy based on tinyproxy for development purposes" \
      description="Forward proxy based on tinyproxy for development purposes" \
      io.k8s.description="Forward proxy based on tinyproxy for development purposes" \
      io.k8s.display-name="Forward Proxy (Tinyproxy)" \
      io.openshift.tags="tinyproxy, proxy" \
      maintainer="3scale-engineering@redhat.com"

RUN apk --no-cache add tinyproxy
ENTRYPOINT ["/usr/bin/tinyproxy"]
CMD ["-d"]
