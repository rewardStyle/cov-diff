FROM public.ecr.aws/docker/library/golang:1.21@sha256:4746d26432a9117a5f58e95cb9f954ddf0de128e9d5816886514199316e4a2fb

WORKDIR /cov-diff
COPY . /cov-diff

RUN go mod download

RUN cd cmd/cov-diff && go install

CMD ["cov-diff"]
