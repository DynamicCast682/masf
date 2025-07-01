FROM harbor.infra.asclavia.net/asclavia/dev/masf-builder AS builder

RUN mkdir /export_audio
# DON'T DELETE DON'T DELETE DON'T DELETE DON'T DELETE
RUN apt update
RUN apt install curl -y
RUN apt install ffmpeg -y
# DON'T DELETE DON'T DELETE DON'T DELETE DON'T DELETE

COPY ./configs/default.xml /usr/local/freeswitch/conf/dialplan/default.xml
RUN sed -i 's/8c28ee97051a4520ad4ea3590f246364/esl-server.esl-server.svc.cluster.local:8040/g' /usr/local/freeswitch/conf/dialplan/default.xml
RUN sed -i 's/471ee6cc6d0c4ac097e12a9bf316d576/esl-server.esl-server.svc.cluster.local:8051/g' /usr/local/freeswitch/conf/dialplan/default.xml

COPY ./configs/xml_curl.conf.xml /usr/local/freeswitch/conf/autoload_configs/xml_curl.conf.xml
RUN sed -i 's/9248dd69b4b547cf9f0788d597dc0871/telephony-api.telephony-api.svc.cluster.local:9846/g' /usr/local/freeswitch/conf/autoload_configs/xml_curl.conf.xml

RUN sed -i 's/8080/3265/g' /usr/local/freeswitch/conf/autoload_configs/xml_rpc.conf.xml
COPY ./configs/acl.conf.xml /usr/local/freeswitch/conf/autoload_configs/acl.conf.xml
CMD ["/usr/local/freeswitch/bin/freeswitch"]
