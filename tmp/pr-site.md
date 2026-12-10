Brine 0.5.1 shipped and both sites still said 0.5.0, because the version was typed into the code and only changed on a rebuild and redeploy.

Now each site's Cloudflare Worker writes the latest GitHub release into every element marked `data-brine-version` (the site's hero and footer, the docs header badge) as pages are served. It reads the version from the `releases/latest` redirect, which has no low rate limit per IP the way the API does, and keeps it for five minutes. Images, demos, `_astro` bundles and Markdown pages are served as before. If GitHub can't be reached, pages keep the version they were built with, and builds now read the same value with a fallback.

Also:
- Docs sentences that named "the current version" no longer do.
- The hero pill says "New in 0.5", since WebAssembly wasn't new in 0.5.1.
- The changelog gets 0.5.1. It's still written by hand.

Tested with `wrangler dev`: pages built with 0.0.0 are served as 0.5.1, keep their `_headers` (nosniff, referrer policy), and drop the built ETag so a cached page can't keep an old version. 404s stay 404, trailing-slash redirects still work, and assets still get their ETags and cache headers. `check:links`: 5309 links, 0 problems.

Created with Claude Opus 5.5 in Claude Code.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
