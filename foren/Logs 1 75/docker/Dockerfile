FROM ubuntu:22.04
RUN apt-get update && rm -rf /var/lib/apt/lists/*
RUN groupadd -r ctf && useradd -r -g ctf ctf
COPY quest.sh launch.sh ynetd /home/ctf/
RUN chown -R root:ctf /home/ctf && chmod 750 /home/ctf/*
USER ctf
EXPOSE 8998
CMD /home/ctf/ynetd -p 8998 /home/ctf/launch.sh