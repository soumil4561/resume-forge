module.exports = async ({ github, context, core }) => {
  const manual = context.eventName === 'workflow_dispatch';
  const version = manual ? process.env.VERSION : context.ref.slice('refs/tags/'.length);
  core.setOutput('version', version);
  if (!manual) return;

  const pattern = /^v\d+\.\d+\.\d+(-[a-zA-Z0-9.-]+)?(\+[a-zA-Z0-9.-]+)?$/;
  if (!pattern.test(version) || version.includes('..') || version.endsWith('.') || version.endsWith('.lock')) {
    throw new Error('Enter a version like v1.0.1 or v1.0.1-alpha.');
  }

  const ref = `tags/${version}`;
  try {
    await github.rest.git.createRef({
      ...context.repo,
      ref: `refs/${ref}`,
      sha: context.sha
    });
  } catch (error) {
    if (![409, 422].includes(error.status)) throw error;
    // A retry can reuse a tag only at the original commit.
    const { data } = await github.rest.git.getRef({ ...context.repo, ref });
    if (data.object.sha !== context.sha) {
      throw new Error(`${version} already points to another commit.`);
    }
  }
};
