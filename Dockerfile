
FROM ubuntu:latest

RUN apt-get update && apt-get install -y cmake ninja-build 

WORKDIR /build

CMD ["cmake -G Ninja ..", "ninja run"]

