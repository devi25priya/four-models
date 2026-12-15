
FROM rocker/r-ver:4.4.2

WORKDIR /app

RUN Rscript -e "install.packages('plumber', repos='https://cloud.r-project.org', dependencies=TRUE)" && \
    Rscript -e "install.packages(c('jsonlite','randomForest','rpart'), repos='https://cloud.r-project.org', dependencies=TRUE)" && \
    Rscript -e "stopifnot(requireNamespace('plumber', quietly=TRUE))"

COPY backend/ /app/backend/

WORKDIR /app/backend

ENV PORT=10000

EXPOSE 10000

CMD ["Rscript", "run_api.R"]
