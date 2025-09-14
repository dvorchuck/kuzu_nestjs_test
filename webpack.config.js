module.exports = function (options) {
    return {
        ...options,
        externals: [],
        target: 'node',
        entry: './src/main.ts',
        resolve: {
            ...options.resolve,

        },
        module: {
            ...options.module,
            rules: [
                ...options.module.rules,
                {
                    test: /\.node$/,
                    use: "node-loader",
                },
                {
                    test: /\.js$/,
                    exclude: /node_modules/,
                },
            ]
        }
    };
};
