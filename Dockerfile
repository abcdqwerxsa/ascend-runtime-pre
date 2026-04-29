FROM cr.openfuyao.cn/openfuyao/npu-container-toolkit:latest

RUN rm -rf /var/lib/ascend-docker-runtime

COPY usr/local/Ascend/Ascend-Docker-Runtime/ /var/lib/ascend-docker-runtime/
