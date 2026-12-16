module.exports = async ({ core }) => {
  const env = process.env;
  const status = (result, success) => ({
    success,
    failure: 'Failed',
    cancelled: 'Cancelled',
    skipped: 'Skipped'
  })[result] || 'Unavailable';
  const [owner, repository] = env.GITHUB_REPOSITORY.split('/');
  const pagesUrl = env.PAGES_URL
    ? `${env.PAGES_URL.replace(/\/+$/, '')}/`
    : `https://${owner}.github.io/${repository}/`;
  const pdfUrl = pagesUrl && env.PRIMARY_PDF ? new URL(env.PRIMARY_PDF, pagesUrl).href : '';
  const superseded = env.PAGES_RESULT === 'success' && env.PAGES_SUPERSEDED === 'true';
  const published = env.RELEASE_RESULT === 'success' && env.PAGES_RESULT === 'success' && !superseded;
  const releaseStatus = env.RELEASE_URL && env.RELEASE_RESULT === 'failure'
    ? 'Published, verification failed'
    : status(env.RELEASE_RESULT, 'Published');
  const pagesStatus = superseded ? 'Superseded by a newer version'
    : env.PAGES_URL && env.PAGES_RESULT === 'failure' ? 'Deployed, verification failed'
    : status(env.PAGES_RESULT, 'Deployed');
  const rows = [
    ['Version', env.VERSION],
    ['Version resolution', status(env.VERSION_RESULT, 'Resolved')],
    ['PDF build', status(env.BUILD_RESULT, 'Built')],
    ['GitHub Release', releaseStatus],
    ['Release URL', env.RELEASE_URL],
    ['GitHub Pages', pagesStatus],
    ['Primary format', env.PRIMARY_FORMAT],
    [env.PAGES_URL ? 'Pages URL' : 'Pages target', pagesUrl],
    ['Direct PDF', pdfUrl]
  ];
  const heading = published ? 'Résumé published successfully' : 'Résumé publishing results';
  const value = input => (input || 'Unavailable').replace(/[|\r\n]/g, ' ');
  const summary = [`### ${heading}`, '', '| Property | Value |', '|---|---|',
    ...rows.map(([key, result]) => `| ${key} | ${value(result)} |`), ''].join('\n');
  core.info(summary);
  await core.summary.addRaw(summary).write();
};
