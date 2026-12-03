# Speed checklist

Apps lose users when they feel slow. This is the full list of speed work, grouped by where the fix lives. Pick from it at plan time (SKILL.md 3.6), check it at verify time (3.8) and in review (6.3, check 3). Role files hold the details; this file says when each item applies.

**How to use it**
- **Measure first.** Find the slowest step with a trace, Lighthouse or the network tab, fix that, and measure again. A fix without a before-and-after number is a guess (rule 1.5).
- **Free and simple first** (rule 1.2). The host's own CDN, compression and caching come before any new service. A Redis cache, a job queue or a load balancer is added only after a measurement shows the need, and each one at G2 or G3.
- **Tier A** applies to every app. **Tier B** applies when its "when" holds. For each Tier B item, the plan says yes or no in one line, with the reason.

## Tier A: every app

| # | Item | Rule | Details |
|---|---|---|---|
| 1 | Skeleton screens | A content area that takes over about 300 ms shows a skeleton with the final layout's shape and size (no jump when data lands). A spinner only for actions. Never a blank screen. | |
| 2 | No duplicate API calls | Reads go through a cache library that merges identical requests (TanStack Query, SWR, RTK Query). Writes disable the button while pending, and the server takes an idempotency key for payments and creates. | frontend 12-13, integration-api |
| 3 | Debounce search and autocomplete | About 250-300 ms debounce, a minimum of 2 characters, and the previous request aborted (`AbortController`) so an old answer never overwrites a new one. | |
| 4 | Pagination | Every list endpoint has a maximum page size; cursor pagination for feeds and large tables. | backend 5 |
| 5 | Modern images | WebP or AVIF at the displayed size, with `srcset`, `width` and `height`. Convert at build time (`sharp`, the framework's image component) rather than with a paid image service. | web-perf-a11y 3, 5 |
| 6 | Lazy-load images | `loading="lazy"` below the fold. Never on the hero (LCP) image, which gets `fetchpriority="high"`. | web-perf-a11y 3 |
| 7 | Compression | Brotli, or gzip where Brotli isn't available, for HTML, CSS, JS, JSON and SVG. Vercel, Netlify and Cloudflare do it already, so check the `content-encoding` header. On cPanel, turn it on in `.htaccess` (`mod_deflate`, or `mod_brotli` if the host has it). Don't recompress images. | |
| 8 | Browser caching | Hashed assets get `Cache-Control: public, max-age=31536000, immutable`; HTML gets a short cache or none; API GETs that rarely change get an `ETag`. | web-perf-a11y 7 |
| 9 | Static files from a CDN | Assets go through the host's CDN, or through Cloudflare's proxy on the owner's domain (cloud-iac). | |
| 10 | Timeouts on outbound calls | Every external API call has a timeout and a user-facing fallback message; retries only for safe calls, with backoff. | backend 7, integration-api 4 |
| 11 | Parallel independent requests | Start independent requests together (`Promise.all`, `asyncio.gather`), and never chain awaits that don't depend on each other. This applies on the server and in the browser. | frontend 9 |
| 12 | Only the needed columns | Name the columns; no `SELECT *` or full documents on list endpoints. Smaller rows mean faster queries and smaller responses. | |
| 13 | No N+1 queries | Joins or eager loading for lists, plus a test that counts queries per list endpoint. | database 9 |
| 14 | Indexes for the main queries | Every filter and sort in the main queries has an index; run `EXPLAIN` with realistic row counts. | database 1, 11 |
| 15 | Connection pooling | One client per process. On serverless, use the provider's pooler URL. | database 17 |
| 16 | Code splitting | Split by route (dynamic `import()`), and lazy-load heavy components such as editors, charts and maps. | frontend 10 |
| 17 | Third-party scripts late | Analytics, chat widgets and pixels load with `defer` or `async`, after load or after the first interaction, and each one has an owner and a reason. | frontend 10, web-perf-a11y 6 |
| 18 | Self-hosted fonts | `woff2` from the app's own domain, at most 2 families and 3 weights (or one variable font), subset, `font-display: swap` with matched fallback metrics; preload only the font above the fold. | web-perf-a11y 5 |
| 19 | No unneeded re-renders | Find them with the React DevTools Profiler first. Derive state instead of syncing it, keep state close to where it's used, and memo only what the profiler flags (or use React Compiler on React 19). | frontend 11, frontend stack notes |
| 20 | Unused dependencies removed | Before each release, run `knip` or `depcheck` (JS) or `deptry` (Python), then check bundle size against the budget. | web-perf-a11y 6 |
| 21 | Slow phones and networks | Verify the main flow with Chrome DevTools set to "Slow 4G" and 4x CPU slowdown, plus a Lighthouse mobile run. Test on a real low-end Android phone before launch. | web-perf-a11y 1 |
| 22 | Real-user speed | After launch, track Core Web Vitals from real users: the `web-vitals` library to the analytics tool, or Cloudflare Web Analytics (free). Watch p75, not the average. | web-perf-a11y 2 |

## Tier B: when the need is there

| # | Item | When | Rule and free default |
|---|---|---|---|
| 23 | Optimistic UI | Low-risk, reversible actions: like, toggle, reorder, rename. | Update the screen first, keep the previous state, and roll back with a message on failure. Never for payments, deletes with consequences, or anything another user sees at once (frontend 15). |
| 24 | Stream AI responses | Any model answer longer than a sentence. | Stream token by token with server-sent events, so the first words show in under about 1 s; a stop button; a timeout and a fallback (ai-llm 3). |
| 25 | Background job queue | Work over about 2 s, or that can fail and retry: email, image processing, exports, long AI calls. | Return at once with a status the UI can poll or stream. Start with platform cron or a jobs table; use Cloudflare Queues or a Redis queue only when those aren't enough (backend 8). |
| 26 | Virtualized long lists | More than about 200 rows on screen at once, with paging not a fit. | TanStack Virtual or `react-window`; keep row height stable. |
| 27 | Server or build-time rendering | Public pages, SEO, a slow first paint on phones. | Static (SSG) for pages that are the same for everyone; SSR for pages that are personal but must be fast or indexed; client rendering is fine behind a login (web-perf-a11y stack notes). |
| 28 | Cache hot data in Redis | A measured hot read that tolerates seconds or minutes of staleness: config, public listings, leaderboard, rate-limit counters. | First try HTTP caching and an in-process cache. Then use Redis (Upstash free tier) or Cloudflare KV, with a TTL on every key and invalidation on write. Never cache per-user private data under a shared key. Check the free-tier limits (uncertain) at G2. |
| 29 | Servers near the database | Always for a new deploy; check again when latency is high. | App functions and the database in the same region, chosen near most users. One extra region hop on each query adds up fast. |
| 30 | Trace slow backend requests | A slow endpoint that logs alone don't explain, or more than one service. | OpenTelemetry SDK with auto-instrumentation for HTTP and the database, sending to a free tier (Grafana Cloud, or Sentry performance tracing; check current limits), and sampling under load (sre). |
| 31 | Load balancing across instances | A self-run server (VPS, container) that one instance can't handle, or that needs no downtime. | Serverless hosts and PaaS (Vercel, Cloudflare Workers, Render) scale on their own: nothing to add. Otherwise, more instances behind the host's load balancer, with sessions out of memory (in cookies or the database) and a health check. Prove the need with load-testing first. |
| 32 | Speed budget in CI | A public product with real users. | Lighthouse CI or a bundle-size check fails the build when a budget from web-perf-a11y 6 breaks. |

## Plan and verify output

- **Plan (3.6):** a "Speed" line in the plan listing which Tier B items apply and why, and the test or measurement that proves each applied item.
- **Verify (3.8):** for UI, add the slow-phone pass (item 21) to the browser check, with the Lighthouse mobile score and LCP, INP and CLS. For APIs, give the p95 time of the main endpoints from the logs or a short load test.
- **Review (6.3):** speed findings cite the item number here, plus the measured cost when known ("item 13: N+1 on /orders, 41 queries per page").
