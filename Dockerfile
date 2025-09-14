
FROM node:22-alpine as base
    WORKDIR /app

    # build deps for kuzu
    RUN apk add --no-cache \
        libc6-compat \
        git \
        build-base \
        cmake \
        python3


    COPY src ./src
    COPY package*.json ./
    COPY nest-cli.json ./
    COPY tsconfig*.json ./
    COPY webpack.config.js ./

    # build kuzu from source
    ENV npm_config_build_from_source=true
    
    # kuzu builds on install if the "npm_config_build_from_source" flag is set
    RUN npm install
    RUN ls -la node_modules/kuzu/
    RUN ls -la node_modules/kuzu/prebuilds/
    COPY tsconfig*.json ./
    RUN npm run build

    CMD ["node", "dist/main.js"]

    