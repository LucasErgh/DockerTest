
FROM ubuntu:latest

COPY . /app/
WORKDIR /app/build

RUN apt-get update && \
    apt-get -y upgrade && \
    apt-get install -y libx11-dev && \
    apt-get install -y xorg-dev && \
    apt-get install -y git && \
    apt-get install -y g++ && \
    apt-get install -y cmake && \
    apt-get install -y ninja-build && \
    cmake -G Ninja ..

CMD ["ninja", "run"]
