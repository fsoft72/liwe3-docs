import { defineConfig } from "cf/config";

/**
 * Cloudflare configuration for the documentation site.
 * It is an assets-only Worker: the files are the MkDocs output (`site/`),
 * passed to `cf deploy` by `deploy.sh`.
 */
export default defineConfig({
	worker: {
		name: "liwe3-docs",
		compatibilityDate: "2026-12-30",
		domains: ["liwe.org", "www.liwe.org"],
		assets: {
			// Serve the MkDocs 404.html for unknown paths
			notFoundHandling: "404-page",
		},
	},
});
