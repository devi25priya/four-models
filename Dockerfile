
FROM rocker/r-ver:4.4.2

WORKDIR /app

RUN R -e "install.packages(c('plumber','jsonlite','randomForest','rpart'), repos='https://cloud.r-project.org')"

COPY backend/ /app/backend/

WORKDIR /app/backend

ENV PORT=10000

EXPOSE 10000

CMD ["Rscript", "run_api.R"]
