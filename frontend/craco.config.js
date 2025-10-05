// craco.config.js
module.exports = {
  devServer: (devServerConfig) => {
    // Remove deprecated options if CRA adds them
    delete devServerConfig.onBeforeSetupMiddleware;
    delete devServerConfig.onAfterSetupMiddleware;

    // Use the supported hook
    devServerConfig.setupMiddlewares = (middlewares, devServer) => {
      // Example: keep your proxy or custom middleware tweaks here if needed.
      // (We don't add anything custom; just ensure CRA uses the modern API.)
      return middlewares;
    };

    return devServerConfig;
  },
};
