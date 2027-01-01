// Static assets only. Pass dist explicitly to cf.
export default {
  worker: {
    name: "pg-bee-rush",
    compatibilityDate: "2026-11-10",
    workersDev: true,
    assets: {
      notFoundHandling: "single-page-application"
    }
  }
};
