# Stack Profiles

Select the profile that matches the user's project. Use its conventions
throughout the plan, CLAUDE.md, and project-specific skills.

---

## WordPress Plugin

**When to use:** User says "plugin", "WordPress", "WP", or describes
functionality that lives inside a WordPress site.

### Tech conventions

| Concern | Convention |
|---------|-----------|
| Language | PHP 8.0+, strict_types where possible |
| Standards | PHPCS with WordPress-Extra ruleset |
| Admin UI | React via @wordpress/scripts, Gutenberg SlotFill |
| Frontend UI | Vanilla JS (no jQuery, no React) |
| Data storage | wp_options for settings, post meta for per-post data |
| API | WordPress REST API (register_rest_route) |
| Communication | fetch() via REST — never admin-ajax.php |
| Security | Nonce verification, current_user_can(), sanitize/escape everything |
| Encryption | Sodium (libsodium) — never OpenSSL |
| i18n | __(), _e(), wp_set_script_translations() |
| Build | @wordpress/scripts (wp-scripts build) |

### File structure template

```
plugin-name/
├── plugin-name.php              # Main file, hooks bootstrap
├── uninstall.php                # Cleanup on uninstall
├── composer.json                # PHPCS, autoloader
├── package.json                 # @wordpress/scripts
├── includes/
│   ├── class-plugin.php         # Singleton orchestrator
│   ├── class-settings.php       # Admin settings handler
│   ├── class-rest-api.php       # All REST endpoints
│   └── ...                      # Domain-specific classes
├── admin/
│   ├── class-admin-page.php     # React settings page loader
│   ├── js/                      # React source files
│   └── css/
├── public/
│   ├── class-frontend.php       # Enqueues scripts, injects markup
│   ├── js/                      # Vanilla JS
│   └── css/
├── build/                       # Compiled assets
└── languages/
```

### CLAUDE.md conventions for WordPress

```markdown
## Coding Standards
- PHPCS: WordPress-Extra ruleset — run before every commit
- Every PHP file: `defined('ABSPATH') || exit;`
- Classes: one per file, file named `class-{name}.php`
- Hooks: register in constructor or dedicated `init()` method

## Security Rules
- All REST inputs: sanitize_text_field(), absint(), wp_kses_post()
- All HTML output: esc_html(), esc_attr(), esc_url()
- Admin endpoints: validate X-WP-Nonce + current_user_can()
- API keys: encrypt with Sodium before storing

## Architecture Rules
- Admin UI: React via @wordpress/scripts
- Frontend: Vanilla JS, no frameworks
- Data: wp_options for global settings, post meta for per-post
- API: WordPress REST only, never admin-ajax
```

### Recommended project-specific skills

1. **Plugin conventions skill** — naming patterns, data model, option keys
2. **Domain-specific skill** — whatever makes the plugin unique (e.g.,
   AI provider integration, payment processing, content analysis)

---

## Next.js + Supabase

**When to use:** User says "Next.js", "Supabase", "React app", "web app",
"dashboard", or describes a standalone application with auth and database.

### Tech conventions

| Concern | Convention |
|---------|-----------|
| Framework | Next.js 14+ (App Router) |
| Language | TypeScript (strict mode) |
| Styling | Tailwind CSS |
| State | Zustand (lightweight) or React Context for small apps |
| Database | Supabase PostgreSQL |
| Auth | Supabase Auth (email/password, magic link, or OAuth) |
| API | Supabase client SDK + Server Actions or Route Handlers |
| Security | RLS policies on every table, service role key server-only |
| Real-time | Supabase Realtime (if needed) |
| Deployment | Vercel |

### File structure template

```
app-name/
├── app/
│   ├── layout.tsx               # Root layout
│   ├── page.tsx                 # Landing or redirect
│   ├── login/page.tsx           # Auth page
│   ├── (dashboard)/             # Route group with shared layout
│   │   ├── layout.tsx           # Sidebar + header
│   │   ├── page.tsx             # Main view
│   │   └── [feature]/page.tsx   # Feature pages
│   └── api/                     # Route Handlers (if needed)
├── components/
│   ├── ui/                      # Reusable primitives
│   └── [domain]/                # Feature-specific components
├── lib/
│   ├── supabase/
│   │   ├── client.ts            # Browser client
│   │   ├── server.ts            # Server client
│   │   └── middleware.ts        # Auth middleware
│   ├── store.ts                 # Zustand store(s)
│   └── utils.ts                 # Shared utilities
├── types/
│   └── database.types.ts        # Generated from Supabase
├── supabase/
│   └── migrations/              # SQL migration files
├── public/
└── tailwind.config.ts
```

### CLAUDE.md conventions for Next.js + Supabase

```markdown
## Architecture
- App Router (not Pages Router)
- Server Components by default, 'use client' only when needed
- TypeScript strict mode, no `any`

## Data Layer
- Supabase client for browser, createServerClient for server
- RLS on every table — no exceptions
- Service role key: server-side only, never exposed to client
- Generate types with `supabase gen types typescript`

## Components
- Functional components only, no class components
- Props interfaces defined inline or in types/
- CSS: Tailwind utility classes, CSS Grid for complex layouts

## State Management
- Zustand for global state (auth, UI preferences)
- React state for component-local state
- No prop drilling deeper than 2 levels — use context or store
```

### Recommended project-specific skills

1. **App conventions skill** — data model, store shape, naming patterns
2. **Domain-specific skill** — whatever makes the app unique (e.g.,
   time tracking logic, task management patterns, reporting engine)

---

## General Web App (Fallback)

**When to use:** Project doesn't fit neatly into the above profiles.

### Approach

1. Identify the closest profile above.
2. Extract the relevant conventions.
3. Adapt the file structure and CLAUDE.md patterns.
4. Ask the user to confirm the adapted conventions.

For example, a Django + React app would borrow the frontend patterns from
the Next.js profile and define its own backend conventions following
Django best practices.
