---
name: Top 10 University PhD-Level Full Stack Engineering
description: Top 10 uni PhD — React/Next.js, Node/Python, PostgreSQL/MongoDB/Redis, Docker, CI/CD, security, architecture, testing, mobile
type: feedback
---

# PhD-Level Full Stack Engineering — Ultimate Reference

Complete reference for senior/staff-level full-stack engineering. Every section covers internals, patterns, gotchas, and production-grade knowledge.

---

## 1. FRONTEND

### 1.1 React — Deep Internals

#### Fiber Architecture
- React Fiber is a complete rewrite of the reconciler (React 16+). Each element becomes a **Fiber node** — a JS object with: `type`, `key`, `stateNode`, `child`, `sibling`, `return`, `pendingProps`, `memoizedProps`, `memoizedState`, `updateQueue`, `effectTag`, `lanes`
- Fiber enables **incremental rendering**: work is split into units. The scheduler yields to the browser between units (via `requestIdleCallback` / `MessageChannel`)
- Two trees: **current** (what's on screen) and **workInProgress** (being built). On commit, they swap (double buffering)
- Three phases: (1) **Render/Reconciliation** — walk Fiber tree, create workInProgress, compute diffs (interruptible). (2) **Commit** — apply DOM mutations (synchronous, non-interruptible). (3) **Passive effects** — `useEffect` callbacks run asynchronously after paint

#### Reconciliation Algorithm
- **Diffing heuristic**: O(n) instead of O(n³). Two assumptions: (1) Different element types produce different trees. (2) `key` prop identifies stable elements across renders
- Same type → reuse Fiber, update props. Different type → tear down subtree, mount new
- List diffing: without keys, React matches by index (inserts at end OK, inserts at beginning = re-render everything). With keys, React maps old keys to Fibers, reorders efficiently
- **Key gotcha**: Using `index` as key breaks state when list is reordered/filtered. Using `Math.random()` as key remounts every render (performance disaster)

#### Virtual DOM Diffing Details
- React diffs props shallowly. For DOM elements, it applies only changed attributes via `setAttribute`/`removeAttribute`/`style` patching
- Text nodes: compared by value, updated via `textContent`
- Event delegation: React attaches a single event listener at the root (`#root`), uses synthetic events with event pooling (removed in React 17+). Events bubble through React tree (not DOM tree) via Fiber's `return` pointers

#### Hooks Internals
- Hooks are stored as a **linked list** on the Fiber's `memoizedState`. Each hook is a node: `{ memoizedState, baseState, baseQueue, queue, next }`
- **Rules of Hooks** exist because hooks rely on call order matching linked list position. Conditionally calling hooks breaks the list alignment

**useState**:
- Creates an update queue. `setState(newVal)` enqueues an update. On next render, React processes the queue to compute new state
- `setState(prev => prev + 1)` — functional updates are batched and applied sequentially
- **Batching**: React 18+ auto-batches ALL state updates (including setTimeout, promises, native events). Pre-18 only batched in React event handlers
- State identity: `setState(sameValue)` bails out early (Object.is comparison) — no re-render

**useEffect**:
- Runs **after paint** (async). Equivalent to `componentDidMount` + `componentDidUpdate` + `componentWillUnmount`
- Dependency array: React uses `Object.is` for each dep. Empty array = mount only. No array = every render
- Cleanup runs before next effect and on unmount. Cleanup captures the closure from its render (stale closure by design)
- **useLayoutEffect**: Runs synchronously after DOM mutations, before paint. Use for DOM measurements, scroll position, preventing flicker. Blocks paint — use sparingly
- **useInsertionEffect** (React 18): Runs before DOM mutations. For CSS-in-JS libraries to inject styles before layout

**useRef**:
- Returns `{ current: initialValue }`. Persists across renders without causing re-renders
- DOM ref: React sets `ref.current` during commit phase (after DOM mutation, before effects)
- **Callback refs**: `ref={(node) => { ... }}`. Called with DOM node on mount, `null` on unmount. More flexible than object refs
- `useImperativeHandle(ref, () => ({ focus, scrollTo }))`: Customizes what parent sees via ref (with `forwardRef`)

**useMemo / useCallback**:
- `useMemo(() => expensive(), [deps])` — caches computed value. Recomputes when deps change
- `useCallback(fn, [deps])` — caches function identity. Sugar for `useMemo(() => fn, [deps])`
- **When to use**: (1) Expensive computations. (2) Referential equality for `React.memo` children. (3) Dependencies of other hooks
- **When NOT to use**: Trivial computations (memoization overhead > computation cost), values not used as deps/props

**useReducer**:
- Alternative to useState for complex state logic. `const [state, dispatch] = useReducer(reducer, initialState)`
- Dispatch identity is stable across renders (no need to wrap in useCallback)
- Useful for: state machines, complex transitions, passing dispatch to deep children

**useSyncExternalStore**:
- For subscribing to external stores (Redux, Zustand, browser APIs). Guarantees no tearing in concurrent mode
- `useSyncExternalStore(subscribe, getSnapshot, getServerSnapshot?)`

#### Concurrent Features (React 18+)

**Suspense**:
- Declares a loading boundary. When a child "suspends" (throws a Promise), Suspense shows fallback
- Suspense for data fetching: works with frameworks that implement the Suspense protocol (throw a promise, resolve to retry render)
- Suspense for lazy loading: `React.lazy(() => import('./Component'))` returns a lazy component that suspends until loaded
- Nested Suspense: outer catches if inner hasn't mounted yet. "Reveal order" controlled by `SuspenseList` (experimental)

**startTransition / useTransition**:
- Marks state updates as non-urgent. React can interrupt transition renders to handle urgent updates (typing, clicking)
- `const [isPending, startTransition] = useTransition()` — isPending = true while transition is in progress
- Under the hood: transition updates are assigned a lower **lane** priority in the Fiber scheduler

**useDeferredValue**:
- `const deferredValue = useDeferredValue(value)` — returns a "stale" version of value during urgent renders
- Useful for: search-as-you-type where results list can lag behind input
- Conceptually similar to debouncing but integrated with React's scheduler

**Lanes Model**:
- Replaced the "expiration time" model. Each update is assigned a lane (bit flag). Multiple lanes can be processed together
- SyncLane (highest priority) → InputContinuousLane → DefaultLane → TransitionLane → IdleLane
- Enables React to "skip" low-priority work and handle high-priority updates first

#### Server Components (RSC)

**Architecture**:
- Server Components render on the server, produce a **serializable** output (RSC payload, not HTML)
- RSC payload format: streaming JSON-like protocol. Each line is a chunk: `0:["$","div",null,{"children":...}]`
- Client components are referenced by module ID in the payload. Browser loads and hydrates only client bundles
- **Zero bundle size** for server components — imports (date-fns, marked, etc.) stay on server

**Rules**:
- Server Components: No hooks, no event handlers, no browser APIs. CAN: async/await, direct DB access, fs access, env vars
- Client Components: `"use client"` directive. Full React features. Cannot import Server Components directly (pass as children/props)
- Shared Components: No `"use client"`, no server-only features. Can be used in both

**Streaming**:
- RSC streams chunks progressively. Suspense boundaries define streaming points
- Browser processes chunks as they arrive, rendering content incrementally
- `loading.tsx` in Next.js creates automatic Suspense boundaries per route segment

#### Error Boundaries
- Class component with `static getDerivedStateFromError(error)` and/or `componentDidCatch(error, errorInfo)`
- Catches errors in: render, lifecycle methods, constructors of descendants
- Does NOT catch: event handlers, async code (setTimeout), SSR, errors in the boundary itself
- React 19: `onCaughtError` and `onUncaughtError` on `createRoot` for global error handling
- Pattern: Wrap routes, wrap individual widgets, provide "retry" via key reset

#### Portals
- `createPortal(children, domNode)` — renders children into a different DOM node
- Events still bubble through React tree (not DOM tree). Parent can catch events from portal children
- Use cases: modals, tooltips, dropdowns that need to escape overflow:hidden or z-index stacking

#### Refs Forwarding
- `forwardRef((props, ref) => <input ref={ref} />)` — passes ref through component
- React 19: `ref` is a regular prop (no need for forwardRef). forwardRef becomes unnecessary
- Pattern: `useImperativeHandle` to expose limited API: `{ focus(), scrollIntoView(), reset() }`

#### Context Performance
- Context value change re-renders ALL consumers (even if they only use part of the value)
- **Optimization strategies**: (1) Split contexts (separate frequently-changing from stable). (2) Memoize context value with useMemo. (3) Use selector pattern (Zustand/Jotai instead). (4) Wrap consumer in React.memo with custom comparison
- Context does NOT replace state management for frequently updating global state (causes cascading re-renders)

#### Render Optimization
- **React.memo**: HOC that skips re-render if props haven't changed (shallow comparison). Custom comparator: `React.memo(Component, arePropsEqual)`
- **Key-based reset**: Change key to force remount (reset form state, restart animation)
- **State colocation**: Move state as close to where it's used as possible (prevents unnecessary parent re-renders)
- **Children as props**: `<Layout>{children}</Layout>` — children don't re-render when Layout re-renders (they're already created)
- **Lifting content up**: Move JSX creation above the component that changes state. Pass as props
- **Compiler (React Forget)**: Automatic memoization. Analyzes component code and inserts useMemo/useCallback automatically. Coming in React 19+

---

### 1.2 Next.js — App Router (14/15)

#### App Router Architecture
- File-system based routing in `app/` directory
- **Layouts** (`layout.tsx`): Persist across navigations, don't re-render. Wrap child segments. Root layout is mandatory (has `<html>` and `<body>`)
- **Pages** (`page.tsx`): Unique UI for a route. Makes route publicly accessible
- **Loading** (`loading.tsx`): Instant loading state via Suspense. Wraps page in Suspense boundary
- **Error** (`error.tsx`): Error boundary. Must be `"use client"`. Receives `error` and `reset` props
- **Not Found** (`not-found.tsx`): Rendered when `notFound()` is called or route doesn't exist
- **Route Groups** (`(group)/`): Organize without affecting URL. Multiple root layouts possible
- **Parallel Routes** (`@slot/`): Render multiple pages simultaneously in same layout. Used for modals, dashboards
- **Intercepting Routes** (`(.)/`, `(..)/`, `(..)(..)/`, `(...)/`): Intercept navigation to show route in different context (modal on soft nav, full page on hard nav)

#### Server Actions
- `"use server"` directive on async functions. Can be defined in Server Components or separate files
- Called from client via form `action` prop or `startTransition`
- Under the hood: creates a POST endpoint. Request body contains serialized arguments
- **Revalidation**: Call `revalidatePath()` or `revalidateTag()` inside Server Action
- **Progressive enhancement**: Forms work without JS (submit as POST). With JS, response streams back
- **Security**: Server Actions have unique, unguessable endpoints. Always validate input server-side (user can call any exposed action)

#### Rendering Strategies

**SSR (Server-Side Rendering)**:
- `dynamic = 'force-dynamic'` or using `cookies()`/`headers()`/`searchParams` opts into dynamic rendering
- HTML generated per request. Streaming SSR with Suspense sends shell immediately

**SSG (Static Site Generation)**:
- Default for routes with no dynamic data. Generated at build time
- `generateStaticParams()` for dynamic routes: pre-renders specific params at build

**ISR (Incremental Static Regeneration)**:
- `revalidate = 60` in fetch or route config. Serves stale page, regenerates in background
- On-demand: `revalidatePath('/path')` or `revalidateTag('tag')` triggered by webhook/action

**Streaming**:
- `loading.tsx` or manual `<Suspense>` boundaries. Server sends HTML progressively
- Enables TTFB optimization: send shell immediately, stream data-dependent sections

#### Caching (Next.js 15)

**Request Memoization**:
- `fetch` calls with same URL/options in a single render are deduped (React cache)
- Only during server render. Automatic for fetch, manual for DB calls via `React.cache()`

**Data Cache**:
- `fetch` responses cached in server-side persistent store
- `fetch(url, { next: { revalidate: 3600 } })` — time-based. `fetch(url, { next: { tags: ['posts'] } })` — tag-based
- `fetch(url, { cache: 'no-store' })` — opt out of cache
- Next.js 15: fetch is NOT cached by default (changed from 14)

**Full Route Cache**:
- Static routes are rendered at build and cached (HTML + RSC payload)
- Invalidated when data cache is invalidated via `revalidatePath`/`revalidateTag`

**Router Cache (Client-side)**:
- Prefetched route segments stored in browser memory
- Next.js 15: Default is 0 seconds for dynamic pages (no cache), 5 minutes for static
- `router.refresh()` clears router cache for current route

#### Middleware
- `middleware.ts` at project root. Runs before every request (Edge Runtime)
- Use cases: auth redirect, geo-routing, A/B testing, rewriting URLs, setting headers
- `NextResponse.next()` to continue, `.redirect()` to redirect, `.rewrite()` to rewrite
- **Limitations**: No Node.js APIs (fs, crypto full), runs in Edge Runtime (V8 isolates, not Node)
- `matcher` config to limit which paths trigger middleware

#### Route Handlers
- `app/api/route.ts` — export `GET`, `POST`, `PUT`, `PATCH`, `DELETE`, `HEAD`, `OPTIONS`
- Receive `Request` object, return `Response` or `NextResponse`
- Can stream: `new Response(readableStream)` for SSE or large payloads
- Static by default (cached at build). Dynamic if using `Request` object, headers, cookies, or dynamic config

#### Image Optimization
- `<Image>` component: automatic resizing, WebP/AVIF conversion, lazy loading, blur placeholder
- `sizes` prop critical for responsive: tells browser which size to request. Without it, downloads full-width
- `priority` prop: preloads image (use for LCP image). Disables lazy loading
- Remote images: configure `remotePatterns` in `next.config.js` for security
- `placeholder="blur"` with `blurDataURL` for static imports (auto-generated) or remote (manual base64)

#### Font Optimization
- `next/font/google` and `next/font/local`: Downloads fonts at build time, self-hosts (no external requests)
- `variable` prop creates CSS variable: `const inter = Inter({ variable: '--font-inter' })`
- Eliminates layout shift (CLS) from font loading via `size-adjust` CSS descriptor

#### Metadata API
- `export const metadata: Metadata = { title, description, openGraph, twitter, robots, ... }`
- `export function generateMetadata({ params, searchParams })` — dynamic metadata
- Template: `{ title: { template: '%s | MySite', default: 'MySite' } }` — child pages fill `%s`
- Automatic: `<head>` management, deduplication, ordering

#### Output Modes
- `output: 'standalone'` — Produces minimal Node.js server. Perfect for Docker (copies only needed files)
- `output: 'export'` — Static HTML export. No server features (no SSR, no API routes, no rewrites)

---

### 1.3 State Management

#### Zustand
- Minimal flux-like store. No providers, no boilerplate
```ts
const useStore = create<State & Actions>((set, get) => ({
  count: 0,
  increment: () => set((state) => ({ count: state.count + 1 })),
  asyncAction: async () => {
    const data = await fetch('/api');
    set({ data: await data.json() });
  },
}));
```

**Middleware**:
- `persist` — localStorage/sessionStorage/AsyncStorage. Handles hydration mismatch (SSR)
- `immer` — Write mutable-looking code: `set(produce(state => { state.nested.value = 1 }))`
- `devtools` — Redux DevTools integration. Name actions: `set({...}, false, 'increment')`
- `subscribeWithSelector` — Subscribe to slices: `useStore.subscribe(s => s.count, console.log)`
- Middleware is composable: `create(devtools(persist(immer((set) => ({...})))))`

**Selectors**:
- `const count = useStore(state => state.count)` — Only re-renders when count changes
- `useShallow` for object/array selectors: `useStore(useShallow(s => ({ a: s.a, b: s.b })))`
- Without selectors, component re-renders on ANY state change

**Patterns**:
- Slice pattern: Split store into slices, combine: `create((...a) => ({ ...createAuthSlice(...a), ...createCartSlice(...a) }))`
- Outside React: `useStore.getState()`, `useStore.setState()`, `useStore.subscribe()`

#### Redux Toolkit (RTK)
- `configureStore`: Creates store with thunk middleware, devtools, serializability check by default
- `createSlice`: Generates action creators + reducer from one config. Uses Immer internally
- `createAsyncThunk`: Handles async lifecycle: `pending`, `fulfilled`, `rejected`. Returns thunk action creator
- `createEntityAdapter`: Normalized state management. `addOne`, `addMany`, `updateOne`, `removeOne`, `selectAll`, `selectById`

**RTK Query**:
- Full data fetching/caching solution built into Redux
- `createApi` with `endpoints`: `query` (GET) and `mutation` (POST/PUT/DELETE)
- Auto-generates hooks: `useGetPostsQuery()`, `useAddPostMutation()`
- Cache invalidation via tags: `providesTags` and `invalidatesTags`
- Optimistic updates: `onQueryStarted` with `dispatch(api.util.updateQueryData(...))`
- Polling: `pollingInterval: 5000`. Prefetching: `usePrefetch('getPosts')`

#### Jotai
- Atomic state model (bottom-up). Each atom is independent, derived atoms compute from others
- `const countAtom = atom(0)` — primitive atom
- `const doubleAtom = atom(get => get(countAtom) * 2)` — derived (read-only)
- `const asyncAtom = atom(async (get) => await fetch(...))` — async derived (Suspense-compatible)
- `atomWithStorage` for persistence, `atomWithQuery` for TanStack Query integration
- No providers needed (default store). Multiple stores possible for isolation

#### TanStack Query (React Query)
- Server state management. Caches, deduplicates, and synchronizes server data

**Core concepts**:
- **Stale-while-revalidate**: Serves cached data immediately, refetches in background
- `staleTime`: How long data is "fresh" (no refetch). Default 0 (always stale)
- `gcTime` (was cacheTime): How long unused cache stays in memory. Default 5 minutes
- `refetchOnWindowFocus`, `refetchOnMount`, `refetchOnReconnect`: Auto-refetch triggers

**Queries**:
```ts
const { data, isLoading, isError, error, isFetching, refetch } = useQuery({
  queryKey: ['posts', { page, filter }],  // Hierarchical key for cache matching
  queryFn: () => fetchPosts({ page, filter }),
  staleTime: 5 * 60 * 1000,
  enabled: !!userId,  // Dependent queries
  select: (data) => data.map(transform),  // Transform cached data
  placeholderData: previousData,  // Show previous page while loading next
});
```

**Mutations**:
```ts
const mutation = useMutation({
  mutationFn: createPost,
  onMutate: async (newPost) => {
    // Optimistic update
    await queryClient.cancelQueries({ queryKey: ['posts'] });
    const previous = queryClient.getQueryData(['posts']);
    queryClient.setQueryData(['posts'], old => [...old, newPost]);
    return { previous };
  },
  onError: (err, newPost, context) => {
    queryClient.setQueryData(['posts'], context.previous); // Rollback
  },
  onSettled: () => {
    queryClient.invalidateQueries({ queryKey: ['posts'] }); // Refetch
  },
});
```

**Infinite Queries**:
```ts
const { data, fetchNextPage, hasNextPage, isFetchingNextPage } = useInfiniteQuery({
  queryKey: ['posts'],
  queryFn: ({ pageParam }) => fetchPosts(pageParam),
  initialPageParam: 0,
  getNextPageParam: (lastPage) => lastPage.nextCursor,
});
// data.pages = [[...], [...], ...] — all pages
```

**Prefetching**:
- `queryClient.prefetchQuery({ queryKey, queryFn })` — prefetch on hover/route change
- `queryClient.setQueryData(key, data)` — set cache directly (from SSR props)
- Hydration: `dehydrate(queryClient)` on server, `<HydrationBoundary state={dehydratedState}>` on client

---

### 1.4 CSS — Advanced

#### Tailwind CSS
- **JIT (Just-in-Time)**: Default since v3. Generates only used classes. Enables arbitrary values: `w-[137px]`, `bg-[#1da1f2]`, `grid-cols-[1fr_2fr_1fr]`
- **Arbitrary values**: `text-[clamp(1rem,2.5vw,2rem)]`, `before:content-['hello']`, `[&>*]:p-4` (arbitrary selector)
- **Plugins**: `addUtilities()`, `addComponents()`, `addBase()`, `matchUtilities()` for dynamic values
- **Custom config**: `extend` to add without overriding. `theme.screens` for breakpoints. `darkMode: 'class'` for manual dark mode
- **Group/Peer**: `group-hover:`, `peer-checked:`, `peer-invalid:` — style based on sibling/parent state
- **@apply**: Use in CSS files for component classes. Avoid overuse (defeats purpose of utility-first)
- **v4**: CSS-first config, `@theme` directive, automatic content detection, no `tailwind.config.js` needed

#### CSS Grid Advanced
- **Subgrid**: `grid-template-columns: subgrid` — child grid aligns to parent's tracks. Critical for card layouts where content must align across cards
- **Masonry** (experimental): `grid-template-rows: masonry` — Pinterest-style layout. Chrome/Safari flag
- Named lines: `grid-template-columns: [sidebar-start] 200px [sidebar-end content-start] 1fr [content-end]`
- `auto-fill` vs `auto-fit`: `auto-fill` creates empty tracks, `auto-fit` collapses them (responsive without media queries)
- `minmax(min, max)`: `grid-template-columns: repeat(auto-fit, minmax(250px, 1fr))`

#### Container Queries
```css
.card-container { container-type: inline-size; container-name: card; }
@container card (min-width: 400px) { .card { display: grid; grid-template-columns: 1fr 2fr; } }
```
- Component-level responsive design (not viewport-level). Game-changer for reusable components
- `container-type: inline-size | size | normal`
- Container query units: `cqw`, `cqh`, `cqi`, `cqb` (like vw/vh but for container)

#### :has() Selector
- Parent selector: `div:has(> img)` — div that directly contains img
- Previous sibling: `h2:has(+ p)` — h2 immediately followed by p
- Form validation: `form:has(:invalid) button[type="submit"] { opacity: 0.5; }`
- Quantity queries: `ul:has(li:nth-child(5))` — ul with at least 5 li children

#### View Transitions API
```js
document.startViewTransition(() => { /* Update DOM */ });
```
- CSS: `::view-transition-old(root)`, `::view-transition-new(root)` for custom animations
- `view-transition-name: card-1` — unique name per element for per-element transitions
- Next.js: `<Link>` with `viewTransition` prop (experimental). SPA transitions without full reload

#### @layer (Cascade Layers)
```css
@layer reset, base, components, utilities;
@layer components { .btn { background: blue; } }
@layer utilities { .bg-red { background: red; } }
```
- Lower layer = lower priority. Utilities always win over components regardless of specificity
- Tailwind v4 uses layers internally. Custom CSS in correct layer avoids specificity wars
- Un-layered styles beat ALL layered styles (escape hatch)

#### CSS Nesting (Native)
```css
.card {
  background: white;
  & h2 { font-size: 1.5rem; }          /* Direct nesting */
  &:hover { background: gray; }         /* Pseudo-class */
  @media (width > 768px) { padding: 2rem; }  /* Media query */
  .dark & { background: #333; }         /* Parent selector */
}
```
- Native in all modern browsers (2024+). No preprocessor needed
- `&` is required when nesting type selectors: `& h2 {}` not `h2 {}`

---

### 1.5 Performance — Core Web Vitals & Optimization

#### Core Web Vitals

**LCP (Largest Contentful Paint)** — Target: < 2.5s
- Measures when largest visible element renders (image, video, text block)
- Optimization: Preload LCP image (`<link rel="preload" as="image">`), inline critical CSS, avoid render-blocking resources, use `priority` on Next.js Image, optimize server response time (TTFB)
- Common killers: Large unoptimized images, web fonts blocking render, client-side rendering delay

**INP (Interaction to Next Paint)** — Target: < 200ms (replaced FID March 2024)
- Measures responsiveness: time from user input to next visual update
- Optimization: Break long tasks (`setTimeout`, `scheduler.yield()`), avoid layout thrashing, use `startTransition` for non-urgent updates, move heavy computation to Web Workers, avoid synchronous XHR
- Measure: `PerformanceObserver` with `event` type, `reportAllChanges: true`

**CLS (Cumulative Layout Shift)** — Target: < 0.1
- Measures visual stability: sum of layout shift scores for unexpected shifts
- Optimization: Set explicit `width`/`height` on images/videos (or `aspect-ratio`), reserve space for dynamic content (ads, embeds), use `transform` for animations (not top/left/width), `font-display: optional` or font preloading, avoid inserting content above existing content

#### Bundle Optimization

**Code Splitting**:
```tsx
// Route-level (automatic in Next.js)
const Dashboard = React.lazy(() => import('./Dashboard'));

// Component-level
const HeavyChart = React.lazy(() => import('./HeavyChart'));
<Suspense fallback={<Skeleton />}><HeavyChart /></Suspense>

// Library-level
const { format } = await import('date-fns');  // Dynamic import
```

**Tree Shaking**:
- Eliminates dead code from ES modules. Requires `import { specific }` not `import *`
- `"sideEffects": false` in package.json tells bundler it's safe to tree-shake
- `"sideEffects": ["*.css"]` — preserve CSS imports
- Barrel files (`index.ts` re-exporting everything) can defeat tree shaking — use direct imports

**Image Optimization**:
- Format priority: AVIF (50% smaller than JPEG) > WebP (30% smaller) > JPEG
- `<picture>` element for format negotiation: `<source type="image/avif">`, fallback `<img>`
- `srcset` + `sizes` for responsive images. Let browser pick optimal size
- Lazy loading: `loading="lazy"` (native) or Intersection Observer. Never lazy-load above-fold
- `decoding="async"` — non-blocking image decode

**Font Loading**:
- `font-display: swap` — show fallback immediately, swap when loaded (causes CLS)
- `font-display: optional` — use if loaded within ~100ms, else stick with fallback (no CLS, may not show custom font on first visit)
- `<link rel="preload" href="font.woff2" as="font" type="font/woff2" crossorigin>` — preload critical fonts
- Subsetting: Use `unicode-range` to load only needed characters. `glyphhanger` tool for analysis
- Variable fonts: Single file for all weights/styles. Smaller than multiple static files

**Resource Hints**:
- `<link rel="preconnect" href="https://api.example.com">` — Early DNS + TCP + TLS. Use for critical third-party origins
- `<link rel="dns-prefetch" href="https://analytics.example.com">` — DNS only. Cheaper, for non-critical origins
- `<link rel="preload" href="critical.js" as="script">` — Download immediately, high priority. For resources needed in current navigation
- `<link rel="prefetch" href="next-page.js">` — Low priority download for next navigation
- `<link rel="modulepreload" href="module.js">` — Preload + parse + compile ES module

**Service Workers**:
- Cache strategies: Cache-first (static assets), Network-first (API), Stale-while-revalidate (balanced)
- Workbox: Google's library for service worker caching. `workbox-precaching`, `workbox-routing`, `workbox-strategies`
- `next-pwa` for Next.js integration

**Compression**:
- Brotli: 15-25% smaller than gzip for text. `Content-Encoding: br`. Supported everywhere
- gzip: Universal fallback. Level 6 is good balance of speed/size
- Enable at CDN/reverse proxy level. Compress text MIME types (HTML, CSS, JS, JSON, SVG)

---

### 1.6 TypeScript — Advanced Type System

#### Generics
```ts
// Constraints
function getProperty<T, K extends keyof T>(obj: T, key: K): T[K] { return obj[key]; }

// Conditional Types
type IsString<T> = T extends string ? true : false;
type Result = IsString<"hello">;  // true

// Distributive Conditional Types (distribute over union)
type ToArray<T> = T extends any ? T[] : never;
type Result = ToArray<string | number>;  // string[] | number[]
// Prevent distribution: [T] extends [any] ? T[] : never

// Mapped Types
type Readonly<T> = { readonly [P in keyof T]: T[P] };
type Partial<T> = { [P in keyof T]?: T[P] };
type Mutable<T> = { -readonly [P in keyof T]: T[P] };  // Remove readonly

// Template Literal Types
type EventName = `on${Capitalize<string>}`;  // "onClick", "onHover", etc.
type Getters<T> = { [K in keyof T as `get${Capitalize<string & K>}`]: () => T[K] };

// infer keyword
type UnwrapPromise<T> = T extends Promise<infer U> ? U : T;
type ReturnType<T> = T extends (...args: any[]) => infer R ? R : never;
type Flatten<T> = T extends Array<infer U> ? U : T;
```

#### Type Guards & Narrowing
```ts
// typeof, instanceof, in operator
function process(value: string | number) {
  if (typeof value === "string") { value.toUpperCase(); }  // narrowed to string
}

// Custom type guard (type predicate)
function isUser(obj: unknown): obj is User {
  return typeof obj === 'object' && obj !== null && 'id' in obj && 'name' in obj;
}

// Assertion function
function assertDefined<T>(val: T): asserts val is NonNullable<T> {
  if (val == null) throw new Error('Expected defined');
}

// Discriminated Unions
type Result<T> = { ok: true; value: T } | { ok: false; error: Error };
function handle(result: Result<string>) {
  if (result.ok) { result.value; }  // narrowed
  else { result.error; }
}
```

#### Branded Types
```ts
type UserId = string & { readonly __brand: unique symbol };
type OrderId = string & { readonly __brand: unique symbol };

function createUserId(id: string): UserId { return id as UserId; }
function getUser(id: UserId): User { ... }

getUser(createUserId("123"));  // OK
getUser("123" as OrderId);     // Error! Can't assign OrderId to UserId
```

#### Advanced Patterns
```ts
// satisfies operator (TS 4.9) — validate type without widening
const palette = {
  red: [255, 0, 0],
  green: "#00ff00",
} satisfies Record<string, string | number[]>;
// palette.red is number[] (not string | number[])
// palette.green is string (not string | number[])

// const assertions
const routes = ["home", "about", "contact"] as const;
type Route = typeof routes[number];  // "home" | "about" | "contact"

// Recursive types
type DeepReadonly<T> = {
  readonly [P in keyof T]: T[P] extends object ? DeepReadonly<T[P]> : T[P];
};

type JSONValue = string | number | boolean | null | JSONValue[] | { [key: string]: JSONValue };

// Module augmentation
declare module 'next-auth' {
  interface Session { user: { id: string; role: Role } & DefaultSession['user'] }
}

// Declaration merging (interface extends across files)
interface Window { __INITIAL_DATA__: AppData; }

// Covariance/Contravariance
// Function params are contravariant (accept wider types)
// Function returns are covariant (accept narrower types)
// Arrays are covariant in TS (unsound but pragmatic)

// Utility types deep dive
type Awaited<T> = T extends Promise<infer U> ? Awaited<U> : T;  // Unwrap nested promises
type Parameters<T> = T extends (...args: infer P) => any ? P : never;
type ConstructorParameters<T> = T extends abstract new (...args: infer P) => any ? P : never;
type InstanceType<T> = T extends abstract new (...args: any) => infer R ? R : any;
type ThisParameterType<T> = T extends (this: infer U, ...args: never) => any ? U : unknown;
```

---

### 1.7 Build Tools

#### Vite
- **Architecture**: Dev server uses native ES modules (no bundling in dev). Browser requests modules, Vite transforms on-the-fly
- **esbuild**: Pre-bundles dependencies (node_modules) — 10-100x faster than Webpack. Written in Go
- **Rollup**: Production bundler. Tree shaking, code splitting, minification
- **HMR**: Module-level hot replacement via WebSocket. `import.meta.hot.accept()` for manual HMR. React Fast Refresh integration via `@vitejs/plugin-react`
- **Plugin API**: Rollup-compatible + Vite-specific hooks. `transformIndexHtml`, `configureServer`, `handleHotUpdate`
- Key config: `build.rollupOptions` for chunking, `optimizeDeps` for pre-bundling, `server.proxy` for dev API proxy
- **Environment variables**: `VITE_` prefix for client-exposed vars. `import.meta.env.VITE_API_URL`

#### Webpack 5
- **Module Federation**: Share modules between independently deployed apps at runtime. `remotes` and `exposes` config. Game-changer for micro-frontends
- **Persistent Caching**: `cache: { type: 'filesystem' }` — stores build cache on disk. Subsequent builds are dramatically faster
- **Asset Modules**: `asset/resource` (file), `asset/inline` (base64), `asset/source` (raw), `asset` (auto)
- **Tree Shaking**: `usedExports: true` + `sideEffects: false`. Concatenates modules (`ModuleConcatenationPlugin`) for better tree shaking

#### Turbopack
- Rust-based bundler for Next.js (successor to Webpack for Next). Currently dev-only (production still uses Webpack)
- Incremental computation: Only recomputes what changed. Function-level caching
- `next dev --turbo` to enable

#### SWC
- Rust-based JS/TS compiler (replaces Babel in Next.js). 20x faster than Babel
- Handles: JSX transform, TypeScript stripping, minification, CSS modules
- `.swcrc` for configuration. Plugin system in Wasm

---

## 2. BACKEND

### 2.1 Node.js — Deep Internals

#### Event Loop (libuv)
```
   ┌───────────────────────────┐
┌─>│           timers          │ ← setTimeout, setInterval callbacks
│  └─────────────┬─────────────┘
│  ┌─────────────┴─────────────┐
│  │     pending callbacks     │ ← I/O callbacks deferred from previous loop (TCP errors, etc.)
│  └─────────────┬─────────────┘
│  ┌─────────────┴─────────────┐
│  │       idle, prepare       │ ← Internal use only
│  └─────────────┬─────────────┘
│  ┌─────────────┴─────────────┐
│  │           poll            │ ← Retrieve new I/O events. Execute I/O callbacks.
│  │                           │   Will block here if nothing else is scheduled.
│  └─────────────┬─────────────┘
│  ┌─────────────┴─────────────┐
│  │           check           │ ← setImmediate callbacks
│  └─────────────┬─────────────┘
│  ┌─────────────┴─────────────┐
│  │      close callbacks      │ ← socket.on('close'), etc.
│  └───────────────────────────┘
```

**Microtask queues** (run between EACH phase, and between each macro task):
1. `process.nextTick()` queue (higher priority)
2. Promise `.then()`/`.catch()`/`.finally()` queue (microtask)

**Execution order**:
```js
setTimeout(() => console.log('timeout'), 0);
setImmediate(() => console.log('immediate'));
// Order is non-deterministic in main module!
// But inside I/O callback, setImmediate ALWAYS fires first

process.nextTick(() => console.log('nextTick'));
Promise.resolve().then(() => console.log('promise'));
// Always: nextTick → promise → (then event loop phases)
```

**Thread pool** (libuv, default 4 threads, max 1024 via `UV_THREADPOOL_SIZE`):
- Used for: DNS lookup (dns.lookup), file system operations, crypto (pbkdf2, randomBytes), zlib
- NOT used for: Network I/O (uses OS-level async: epoll/kqueue/IOCP), DNS resolve (dns.resolve uses c-ares)

#### Cluster Module
```js
const cluster = require('cluster');
const numCPUs = require('os').cpus().length;

if (cluster.isPrimary) {
  for (let i = 0; i < numCPUs; i++) cluster.fork();
  cluster.on('exit', (worker) => cluster.fork()); // Auto-restart
} else {
  app.listen(3000); // Workers share the port (round-robin by default on Linux)
}
```
- Round-robin distribution (default on Linux, disabled on Windows)
- Workers are separate processes (not threads). Don't share memory
- IPC via `worker.send()` / `process.on('message')`
- **PM2** handles this automatically: `pm2 start app.js -i max`

#### Worker Threads
- True threads sharing memory. For CPU-intensive work (not I/O)
- `new Worker('./worker.js', { workerData })` — spawn worker
- Communication: `parentPort.postMessage()` / `worker.on('message')`
- `SharedArrayBuffer` + `Atomics` for shared memory (lock-free)
- `worker_threads.isMainThread` to check context
- Use case: Image processing, parsing large JSON, crypto operations

#### Streams
```js
// Types: Readable, Writable, Transform, Duplex, PassThrough

// Pipe chain (automatic backpressure handling)
fs.createReadStream('input.gz')
  .pipe(zlib.createGunzip())
  .pipe(csv.parse())
  .pipe(transform)
  .pipe(fs.createWriteStream('output.json'));

// Backpressure: When writable is slow, readable pauses automatically
// writable.write() returns false → readable pauses → writable emits 'drain' → readable resumes

// Async iteration (Node 10+)
for await (const chunk of readable) { process.stdout.write(chunk); }

// pipeline() — proper error handling (unlike .pipe())
const { pipeline } = require('stream/promises');
await pipeline(readable, transform, writable);
```

**Backpressure in detail**:
- `highWaterMark`: Buffer size threshold (default 16KB for streams, 16 objects for object mode)
- When internal buffer exceeds highWaterMark, `readable.push()` returns false → source should stop producing
- Without backpressure handling: memory grows unbounded (OOM for large files)

#### V8 Garbage Collection
- **Young Generation (Scavenge)**: Semi-space collector. Two equal halves. Objects allocated in "from" space. Surviving objects copied to "to" space, then spaces swap. Fast but 2x memory
- **Old Generation (Mark-Sweep-Compact)**: Mark reachable objects from roots, sweep unmarked, compact remaining to reduce fragmentation
- **Generational hypothesis**: Most objects die young. Scavenge handles short-lived objects efficiently
- `--max-old-space-size=4096` — Set heap limit (MB). Default ~1.5GB on 64-bit
- `--expose-gc` + `global.gc()` — Manual GC trigger (debugging only)
- Memory leaks common causes: Global variables, closures holding references, event listeners not removed, timers not cleared, cache without eviction

#### Native Addons
- **N-API (Node-API)**: Stable C API. ABI-stable across Node versions. No recompilation needed on Node upgrade
- **node-gyp**: Build tool for native addons. Uses Python + C++ compiler. `binding.gyp` config
- Use cases: Performance-critical code, OS-level APIs, integrating C/C++ libraries

---

### 2.2 Express / Fastify

#### Express
```js
// Middleware chain: each middleware calls next() or responds
app.use(helmet());                    // Security headers
app.use(cors({ origin, credentials })); // CORS
app.use(compression());              // gzip/brotli
app.use(express.json({ limit: '10mb' }));  // Body parser
app.use(rateLimit({ windowMs: 15*60*1000, max: 100 })); // Rate limiting

// Error handling middleware (4 args)
app.use((err, req, res, next) => {
  console.error(err.stack);
  res.status(err.status || 500).json({ error: err.message });
});

// Async error handling (Express 5 handles automatically, Express 4 needs wrapper)
const asyncHandler = fn => (req, res, next) => Promise.resolve(fn(req, res, next)).catch(next);
app.get('/api/data', asyncHandler(async (req, res) => { ... }));
```

**Session management**:
- `express-session`: Server-side sessions. Store in Redis for production (`connect-redis`)
- `iron-session`: Encrypted cookies (stateless). No session store needed
- `cookie-session`: Signed cookies (smaller, no server state)

#### Fastify
- 2-3x faster than Express. Schema-based validation (JSON Schema). Plugin architecture
```js
fastify.route({
  method: 'GET',
  url: '/api/users/:id',
  schema: {
    params: { type: 'object', properties: { id: { type: 'string' } } },
    response: { 200: { type: 'object', properties: { name: { type: 'string' } } } },
  },
  handler: async (request, reply) => { return { name: 'John' }; },
});
```
- **Encapsulation**: Plugins are scoped. Decorators and hooks don't leak to parent contexts
- **Serialization**: Uses `fast-json-stringify` (schema → serializer function). 2-5x faster than `JSON.stringify`
- **Hooks**: `onRequest`, `preParsing`, `preValidation`, `preHandler`, `preSerialization`, `onSend`, `onResponse`

---

### 2.3 Python / FastAPI

#### FastAPI
```python
from fastapi import FastAPI, Depends, HTTPException, BackgroundTasks
from pydantic import BaseModel, field_validator, model_validator

app = FastAPI()

class UserCreate(BaseModel):
    email: str
    age: int

    @field_validator('email')
    @classmethod
    def validate_email(cls, v):
        if '@' not in v: raise ValueError('Invalid email')
        return v.lower()

    @model_validator(mode='after')
    def validate_model(self):
        if self.age < 18 and 'admin' in self.email:
            raise ValueError('Admins must be 18+')
        return self

# Dependency Injection
async def get_db():
    db = SessionLocal()
    try: yield db
    finally: db.close()

@app.post("/users/", response_model=UserResponse)
async def create_user(
    user: UserCreate,
    background_tasks: BackgroundTasks,
    db: Session = Depends(get_db)
):
    db_user = User(**user.model_dump())
    db.add(db_user)
    db.commit()
    background_tasks.add_task(send_welcome_email, user.email)
    return db_user
```

**Asyncio event loop**:
- Single-threaded cooperative multitasking. `await` yields control back to loop
- `asyncio.gather(*tasks)` — run concurrently. `asyncio.create_task()` — schedule coroutine
- **Gotcha**: CPU-bound work blocks the loop. Use `run_in_executor()` for sync code: `await loop.run_in_executor(None, cpu_bound_fn)`
- `async for` / `async with` for async iteration and context managers

**SQLAlchemy Async**:
```python
from sqlalchemy.ext.asyncio import create_async_engine, AsyncSession
engine = create_async_engine("postgresql+asyncpg://...")
async with AsyncSession(engine) as session:
    result = await session.execute(select(User).where(User.id == 1))
    user = result.scalar_one()
```

**Alembic Migrations**:
- `alembic init alembic` → config. `alembic revision --autogenerate -m "add users"` → generate migration
- `alembic upgrade head` → apply all. `alembic downgrade -1` → rollback one
- Configure `env.py` with async engine for async SQLAlchemy

---

### 2.4 API Design

#### REST — Richardson Maturity Model
- **Level 0**: Single URI, single HTTP method (RPC-like)
- **Level 1**: Multiple URIs (resources). `/users/1`, `/orders/5`
- **Level 2**: HTTP methods. GET (read), POST (create), PUT (replace), PATCH (partial update), DELETE
- **Level 3**: HATEOAS — responses include links to related actions:
```json
{
  "id": 1, "name": "John",
  "_links": {
    "self": { "href": "/users/1" },
    "orders": { "href": "/users/1/orders" },
    "update": { "href": "/users/1", "method": "PATCH" }
  }
}
```

**Pagination patterns**:
- **Offset**: `?page=2&limit=20`. Simple but slow for large offsets (DB skips N rows)
- **Cursor**: `?cursor=eyJpZCI6MTAwfQ&limit=20`. Encode last item's sort field. Consistent for real-time data
- **Keyset**: `?after_id=100&limit=20`. WHERE id > 100. Most performant with index

**API Versioning**:
- URL: `/api/v2/users` — clear, cacheable, but couples version to URLs
- Header: `Accept: application/vnd.api+json;version=2` — clean URLs, harder to test
- Query: `?version=2` — easy to use, not RESTful

**Idempotency**:
- GET, PUT, DELETE are naturally idempotent
- POST needs `Idempotency-Key` header. Server stores key → response mapping. Retries return same response
- Implementation: Redis with TTL. `SETNX idempotency:{key}` → process if new, return cached if exists

#### GraphQL
```graphql
type Query {
  user(id: ID!): User
  users(first: Int, after: String): UserConnection!
}
type User { id: ID!, name: String!, posts: [Post!]! }

# N+1 problem: Use DataLoader
# DataLoader batches individual loads into single query
const userLoader = new DataLoader(async (ids) => {
  const users = await db.users.findMany({ where: { id: { in: ids } } });
  return ids.map(id => users.find(u => u.id === id));
});
```

**Federation** (Apollo): Split schema across microservices. Gateway composes them. `@key(fields: "id")` for entity resolution

**Persisted Queries**: Client sends hash instead of full query. Server looks up hash → query. Reduces bandwidth, prevents arbitrary queries

#### gRPC
- Uses Protocol Buffers (binary serialization, ~10x smaller than JSON)
- **Streaming types**: Unary (request-response), Server streaming (one request, stream of responses), Client streaming, Bidirectional streaming
- **Interceptors**: Middleware for gRPC. `UnaryInterceptor`, `StreamInterceptor` for logging, auth, retry
- Use cases: Microservice communication (internal), real-time data streams, mobile (efficient on bandwidth)

#### WebSocket / Socket.IO
```js
// Socket.IO server
const io = new Server(httpServer, { cors: { origin: "*" } });

// Namespaces (separate channels, different auth)
const admin = io.of("/admin");
admin.use(authMiddleware);

// Rooms (within namespace)
io.on("connection", (socket) => {
  socket.join(`user:${socket.userId}`);
  socket.to("room1").emit("message", data);  // Broadcast to room (excluding sender)
  io.to("room1").emit("message", data);      // Broadcast to room (including sender)

  // Acknowledgements (request-response over WebSocket)
  socket.emit("save", data, (response) => { console.log(response); });
});

// Client
socket.on("message", (data, callback) => {
  callback({ status: "ok" });  // Acknowledge
});
```

**Socket.IO features over raw WS**: Auto-reconnection, room/namespace, binary support, multiplexing, fallback to long-polling, acknowledgements

#### SSE (Server-Sent Events)
```js
// Server
res.writeHead(200, { 'Content-Type': 'text/event-stream', 'Cache-Control': 'no-cache', 'Connection': 'keep-alive' });
res.write(`data: ${JSON.stringify(payload)}\n\n`);
res.write(`event: custom\ndata: ${data}\n\n`);  // Named events
res.write(`id: ${id}\ndata: ${data}\n\n`);       // Last-Event-ID for reconnection
res.write(`retry: 5000\n\n`);                     // Reconnection interval

// Client
const es = new EventSource('/api/stream');
es.onmessage = (e) => console.log(e.data);
es.addEventListener('custom', (e) => { ... });
```
- Simpler than WebSocket. Unidirectional (server → client). Auto-reconnection built in
- Use cases: Live feeds, notifications, streaming AI responses

#### tRPC
- End-to-end typesafe APIs. No code generation. Types flow from server to client automatically
- Server defines router with procedures (query/mutation). Client calls them with full TypeScript inference
- Perfect for monorepos where frontend/backend share a TS codebase

---

### 2.5 Authentication — Deep Dive

#### JWT (JSON Web Tokens)
- Structure: `header.payload.signature` (base64url encoded)
- **Access token**: Short-lived (15min). Contains user ID, role. Sent in `Authorization: Bearer`
- **Refresh token**: Long-lived (7-30 days). Stored in httpOnly cookie. Used to get new access token

**Token rotation**:
```
1. Client sends refresh token → /api/auth/refresh
2. Server validates refresh token
3. Server invalidates old refresh token (one-time use)
4. Server issues new access token + new refresh token
5. If old refresh token is reused → token family compromised → revoke all
```

**Blacklisting** (for logout/revocation):
- Redis set of revoked token IDs (jti claim). Check on every request
- Alternative: Short-lived access tokens + no blacklist. Revoke refresh tokens only

**Signing algorithms**:
- `HS256` (HMAC-SHA256): Symmetric. Same secret signs and verifies. Simple but secret must be shared
- `RS256` (RSA-SHA256): Asymmetric. Private key signs, public key verifies. Better for distributed systems
- `ES256` (ECDSA-SHA256): Asymmetric, smaller keys than RSA. Preferred for performance

#### OAuth 2.0

**Authorization Code Flow (with PKCE)**:
```
1. Client generates code_verifier (random string) + code_challenge (SHA256 hash)
2. Redirect to: /authorize?response_type=code&client_id=...&code_challenge=...&code_challenge_method=S256
3. User authenticates, consents
4. Redirect back with ?code=AUTH_CODE
5. Client exchanges code + code_verifier for tokens at /token endpoint
6. Server verifies SHA256(code_verifier) === code_challenge
```
- PKCE prevents authorization code interception (no client_secret needed for public clients)

**Client Credentials Flow**: Machine-to-machine. No user involved. `grant_type=client_credentials`

**Device Flow**: For devices without browser (TV, CLI). Device shows code, user enters on separate device

#### WebAuthn / FIDO2 (Passkeys)
```js
// Registration
const credential = await navigator.credentials.create({
  publicKey: {
    challenge: serverChallenge,
    rp: { name: "My App", id: "example.com" },
    user: { id: userId, name: "user@example.com", displayName: "User" },
    pubKeyCredParams: [{ type: "public-key", alg: -7 }],  // ES256
    authenticatorSelection: { residentKey: "required", userVerification: "required" },
  }
});
// Send credential.response (attestation) to server for storage

// Authentication
const assertion = await navigator.credentials.get({
  publicKey: { challenge: serverChallenge, rpId: "example.com" }
});
// Send assertion.response to server for verification
```
- Phishing-resistant (bound to origin). No passwords to steal
- Cross-device: iCloud Keychain, Google Password Manager, Windows Hello sync credentials
- Server stores: credential ID + public key. Never stores private key

#### MFA Implementation
- **TOTP** (Time-based OTP): Shared secret → HMAC-SHA1(secret, floor(time/30)) → 6-digit code. Libraries: `otplib`, `speakeasy`
- **WebAuthn**: Hardware key or biometric as second factor
- **Recovery codes**: Generate 10 one-time codes at setup. Hash and store. User keeps plaintext backup

---

### 2.6 Real-time Systems

#### WebRTC
```
Signaling (your server, any protocol):
1. Caller creates RTCPeerConnection, creates offer (SDP)
2. Caller sends offer via signaling server to callee
3. Callee creates answer (SDP), sends back via signaling
4. Both exchange ICE candidates via signaling

ICE (Interactive Connectivity Establishment):
- Gathers candidates: host (local IP), srflx (STUN, public IP), relay (TURN, server-relayed)
- STUN: Discovers public IP/port. Free. Fails behind symmetric NAT (~15% of networks)
- TURN: Relays all traffic through server. Expensive but works everywhere. MUST have as fallback

Data Channel:
const dc = peerConnection.createDataChannel("chat");
dc.onmessage = (e) => console.log(e.data);
dc.send("hello");  // P2P, low latency, unreliable or reliable mode
```

#### MQTT
- Lightweight pub/sub. Designed for IoT (low bandwidth, unreliable networks)
- QoS levels: 0 (at most once), 1 (at least once), 2 (exactly once)
- Retained messages: New subscribers get last message on topic immediately
- Will messages: Server publishes if client disconnects ungracefully (device offline detection)
- Topic hierarchy: `home/living-room/temperature`. Wildcards: `+` (single level), `#` (multi level)

#### Redis Pub/Sub
```js
// Publisher
await redis.publish('events:user:123', JSON.stringify({ type: 'update', data }));

// Subscriber
const sub = redis.duplicate();
await sub.subscribe('events:user:123', (message) => { console.log(JSON.parse(message)); });

// Pattern subscribe
await sub.pSubscribe('events:*', (message, channel) => { ... });
```
- No persistence (missed messages are lost). Use Redis Streams for persistent messaging
- Use case: Scale WebSocket across multiple Node processes (Socket.IO Redis adapter)

#### MongoDB Change Streams
```js
const changeStream = collection.watch([
  { $match: { operationType: { $in: ['insert', 'update'] } } }
]);
changeStream.on('change', (change) => {
  // change.operationType, change.fullDocument, change.updateDescription
  io.to('room').emit('update', change.fullDocument);
});
```
- Requires replica set or sharded cluster. Uses oplog tailing internally
- Resume token: Reconnect from where you left off after disconnect

---

## 3. DATABASE

### 3.1 PostgreSQL — Deep Internals

#### MVCC (Multi-Version Concurrency Control)
- Every row has hidden columns: `xmin` (transaction that created), `xmax` (transaction that deleted/updated)
- UPDATE = insert new version (new xmin) + mark old version (set xmax). Old version visible to concurrent transactions
- **Visibility rules**: A row version is visible if `xmin` is committed AND (`xmax` is not set OR `xmax` is not committed or is from a future snapshot)
- **Snapshot isolation**: Each transaction sees a consistent snapshot. Read Committed (default): new snapshot each statement. Repeatable Read: snapshot at first statement. Serializable: detects write skew

#### WAL (Write-Ahead Log)
- All changes written to WAL before data files. Crash recovery: replay WAL from last checkpoint
- `wal_level`: minimal, replica (default, enables streaming replication), logical (enables logical decoding)
- **Checkpoints**: Flush dirty pages from shared_buffers to disk. `checkpoint_timeout` (5min default), `max_wal_size` (1GB default)

#### VACUUM
- Reclaims space from dead tuples (old MVCC versions)
- `VACUUM`: Marks space reusable (doesn't shrink file). `VACUUM FULL`: Rewrites table (exclusive lock, shrinks file)
- **Autovacuum**: Runs automatically. Tune: `autovacuum_vacuum_threshold`, `autovacuum_vacuum_scale_factor`
- Table bloat: Without vacuum, table grows indefinitely. Monitor `pg_stat_user_tables.n_dead_tup`
- **Transaction ID wraparound**: PostgreSQL uses 32-bit transaction IDs (4 billion). Must vacuum before wraparound. `autovacuum_freeze_max_age` forces aggressive vacuum

#### Indexes

**B-tree** (default):
- Balanced tree. O(log n) lookups. Supports: `=`, `<`, `>`, `<=`, `>=`, `BETWEEN`, `IN`, `IS NULL`, `LIKE 'prefix%'`
- Multicolumn: leftmost prefix used. Index on `(a, b, c)` supports queries on `(a)`, `(a,b)`, `(a,b,c)` but NOT `(b)` or `(c)` alone

**GIN (Generalized Inverted Index)**:
- For composite values: arrays, JSONB, full-text search (tsvector)
- `CREATE INDEX ON docs USING GIN (body_tsv)` — full-text search index
- `CREATE INDEX ON products USING GIN (tags)` — array containment: `WHERE tags @> ARRAY['sale']`
- `CREATE INDEX ON events USING GIN (metadata jsonb_path_ops)` — JSONB containment: `WHERE metadata @> '{"type": "click"}'`
- Slow to build, fast to query. Updates are batched (`gin_pending_list_limit`)

**GiST (Generalized Search Tree)**:
- For geometric, range, full-text. Supports: `&&` (overlap), `@>` (contains), `<->` (distance)
- PostGIS uses GiST for spatial queries. Range types: `WHERE tsrange @> now()`

**BRIN (Block Range INdex)**:
- Stores min/max per block range. Tiny index. Perfect for naturally ordered data (time-series, sequential IDs)
- `CREATE INDEX ON logs USING BRIN (created_at) WITH (pages_per_range = 32)`
- 100x smaller than B-tree. Effective when physical order matches logical order

**Partial Index**:
```sql
CREATE INDEX ON orders (created_at) WHERE status = 'pending';
-- Only indexes pending orders. Much smaller, faster for filtered queries
```

**Expression Index**:
```sql
CREATE INDEX ON users (lower(email));
-- Supports: WHERE lower(email) = 'user@example.com'
```

#### EXPLAIN ANALYZE
```sql
EXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT) SELECT ...;
```
- **Seq Scan**: Full table scan. Cost = pages * seq_page_cost + rows * cpu_tuple_cost
- **Index Scan**: B-tree lookup + heap fetch. Better for selective queries (<5-15% of rows)
- **Index Only Scan**: All data from index (no heap access). Requires recent VACUUM (visibility map clean)
- **Bitmap Index Scan**: Build bitmap of matching pages, then fetch. Good for medium selectivity (1-20%)
- **Nested Loop**: For each outer row, scan inner. Good for small outer set
- **Hash Join**: Build hash table on smaller set, probe with larger. Good for equi-joins
- **Merge Join**: Both inputs sorted, merge. Good for large pre-sorted sets
- **Sort**: `external merge` = spills to disk (increase `work_mem`). `top-N heapsort` = LIMIT optimization
- **Buffers**: `shared hit` = from cache (good), `shared read` = from disk (slow), `shared written` = dirty pages
- Key metric: **Actual Rows vs Planned Rows**. Big difference = stale statistics → `ANALYZE table`

#### Advanced Queries
```sql
-- CTEs (Common Table Expressions)
WITH RECURSIVE tree AS (
  SELECT id, parent_id, name, 0 as depth FROM categories WHERE parent_id IS NULL
  UNION ALL
  SELECT c.id, c.parent_id, c.name, t.depth + 1
  FROM categories c JOIN tree t ON c.parent_id = t.id
)
SELECT * FROM tree;

-- Window Functions
SELECT
  name, department, salary,
  ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) as rank,
  salary - LAG(salary) OVER (ORDER BY hire_date) as salary_diff,
  SUM(salary) OVER (PARTITION BY department) as dept_total,
  AVG(salary) OVER (ORDER BY hire_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) as moving_avg
FROM employees;

-- LATERAL JOIN (correlated subquery in FROM)
SELECT u.*, recent.*
FROM users u
CROSS JOIN LATERAL (
  SELECT * FROM orders WHERE user_id = u.id ORDER BY created_at DESC LIMIT 3
) recent;
-- Executes subquery for EACH user row. Like forEach + subquery

-- JSON/JSONB
SELECT
  data->>'name' as name,                    -- Text extraction
  data->'address'->>'city' as city,          -- Nested extraction
  data @> '{"status": "active"}' as is_active,  -- Containment
  jsonb_array_elements(data->'tags') as tag,     -- Unnest array
  jsonb_set(data, '{status}', '"archived"')      -- Update JSONB
FROM users
WHERE data ? 'email'                           -- Key exists
  AND data->>'age' > '18';                     -- Comparison (text, need cast for numeric)

-- Full-text search
ALTER TABLE articles ADD COLUMN search_tsv tsvector
  GENERATED ALWAYS AS (
    setweight(to_tsvector('english', coalesce(title,'')), 'A') ||
    setweight(to_tsvector('english', coalesce(body,'')), 'B')
  ) STORED;

CREATE INDEX ON articles USING GIN (search_tsv);

SELECT *, ts_rank(search_tsv, query) as rank
FROM articles, plainto_tsquery('english', 'database optimization') query
WHERE search_tsv @@ query
ORDER BY rank DESC;

-- Table Partitioning
CREATE TABLE logs (
  id bigserial, created_at timestamptz, message text
) PARTITION BY RANGE (created_at);

CREATE TABLE logs_2024_01 PARTITION OF logs
  FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');
-- Partition pruning: queries on created_at only scan relevant partition
```

#### Connection Pooling (PgBouncer)
- Modes: **Session** (default, 1:1), **Transaction** (releases connection between transactions, most common), **Statement** (releases between statements, limited)
- Essential for serverless (Lambda/Vercel) — prevents connection exhaustion. `max_client_conn=1000`, `default_pool_size=20`
- Alternative: Prisma Accelerate, Supabase Supavisor, Neon's built-in pooler

---

### 3.2 MongoDB — Deep Internals

#### WiredTiger Storage Engine
- Document-level locking (not collection-level since MongoDB 3.0)
- **Compression**: snappy (default, fast), zlib (better ratio), zstd (best balance). Applies to data + indexes
- **Cache**: Internal cache (default 50% RAM - 1GB). Documents stored in uncompressed form in cache
- **Checkpoints**: Every 60 seconds. WAL (journal) for crash recovery between checkpoints
- **Journaling**: Write-ahead log. `j: true` write concern = wait for journal fsync

#### Aggregation Pipeline
```js
db.orders.aggregate([
  { $match: { status: "completed", date: { $gte: ISODate("2024-01-01") } } },
  { $lookup: {
    from: "users", localField: "userId", foreignField: "_id", as: "user",
    pipeline: [{ $project: { name: 1 } }]  // Sub-pipeline (filtering before join)
  }},
  { $unwind: "$user" },
  { $facet: {
    byCategory: [
      { $group: { _id: "$category", total: { $sum: "$amount" }, count: { $sum: 1 } } },
      { $sort: { total: -1 } }
    ],
    byMonth: [
      { $group: { _id: { $month: "$date" }, total: { $sum: "$amount" } } }
    ],
    summary: [
      { $group: { _id: null, grandTotal: { $sum: "$amount" }, avgOrder: { $avg: "$amount" } } }
    ]
  }},
]);

// $graphLookup — recursive graph traversal
db.employees.aggregate([
  { $match: { name: "CEO" } },
  { $graphLookup: {
    from: "employees",
    startWith: "$_id",
    connectFromField: "_id",
    connectToField: "managerId",
    as: "reports",
    maxDepth: 5,
    depthField: "level"
  }}
]);
```

#### Sharding
- **Shard key selection** is the most critical decision. Cannot be changed easily
- **Hashed shard key**: Even distribution but no range queries. Good for write-heavy, random access
- **Ranged shard key**: Supports range queries but can cause hot spots. Choose high-cardinality, non-monotonic
- **Compound shard key**: `{ tenantId: 1, createdAt: 1 }` — queries scoped to tenant hit single shard
- **Chunks**: Default 128MB. Balancer moves chunks between shards for even distribution
- **Targeted queries**: Include shard key in query → goes to specific shard. Without shard key → scatter-gather (all shards)
- **Gotcha**: `_id` is unique only within a shard unless included in shard key. Use UUID or include shard key in _id

#### Indexes
- **Compound**: `{ a: 1, b: -1 }`. Direction matters for sorts. Prefix rule applies (like PostgreSQL)
- **Multikey**: Automatically created for array fields. Each array element gets index entry. Cannot compound two multikey fields
- **Text**: `{ content: "text", title: "text" }` with weights. One text index per collection. Use Atlas Search for production full-text
- **2dsphere**: GeoJSON queries. `$near`, `$geoWithin`, `$geoIntersects`
- **Wildcard**: `{ "$**": 1 }` — indexes all fields. Or `{ "metadata.$**": 1 }` for sub-document. Useful for dynamic schemas
- **TTL**: `{ createdAt: 1 }` with `expireAfterSeconds: 86400`. Auto-delete old documents. Background thread checks every 60s
- **Unique**: `{ email: 1 }` with `unique: true`. Sparse unique: skips documents without field

#### Transactions
```js
const session = client.startSession();
try {
  session.startTransaction({ readConcern: { level: "snapshot" }, writeConcern: { w: "majority" } });
  await orders.insertOne({ ... }, { session });
  await inventory.updateOne({ ... }, { $inc: { qty: -1 } }, { session });
  await session.commitTransaction();
} catch (error) {
  await session.abortTransaction();
  throw error;
} finally {
  session.endSession();
}
```
- Multi-document transactions since MongoDB 4.0 (replica set), 4.2 (sharded)
- **Performance impact**: Transactions hold locks. 60-second default timeout. Avoid long-running transactions
- **Design principle**: If you need transactions frequently, consider if your schema is properly denormalized

#### Mongoose ODM
```js
const userSchema = new Schema({
  email: { type: String, required: true, unique: true, lowercase: true, index: true },
  profile: { name: String, avatar: String },
  posts: [{ type: Schema.Types.ObjectId, ref: 'Post' }],
}, { timestamps: true, toJSON: { virtuals: true } });

// Virtual (computed, not stored)
userSchema.virtual('postCount').get(function() { return this.posts.length; });

// Middleware (hooks)
userSchema.pre('save', async function() {
  if (this.isModified('password')) this.password = await bcrypt.hash(this.password, 12);
});

userSchema.pre('find', function() { this.where({ deleted: { $ne: true } }); }); // Soft delete

// Population (JOIN)
await User.findById(id).populate({ path: 'posts', select: 'title date', match: { published: true }, options: { limit: 10, sort: '-date' } });

// Discriminators (single collection inheritance)
const eventSchema = new Schema({ date: Date });
const Event = mongoose.model('Event', eventSchema);
const ClickEvent = Event.discriminator('ClickEvent', new Schema({ element: String }));
const PageView = Event.discriminator('PageView', new Schema({ url: String }));
// All stored in 'events' collection with __t discriminator key
```

---

### 3.3 Redis — Complete Reference

#### Data Structures

**String**: Binary-safe. Max 512MB. Use: cache, counters, locks, session data
```
SET key value EX 3600 NX  # Set with 1hr TTL, only if not exists (distributed lock)
INCR counter               # Atomic increment
MGET key1 key2 key3       # Batch get (reduce round trips)
```

**Hash**: Field-value pairs. Use: user profiles, config, object storage
```
HSET user:1 name "John" age 30
HGET user:1 name
HGETALL user:1
HINCRBY user:1 age 1      # Atomic field increment
```

**List**: Doubly-linked list. Use: queues, recent items, timelines
```
LPUSH queue task1 task2    # Push left
RPOP queue                 # Pop right (FIFO queue)
BRPOP queue 30             # Blocking pop with 30s timeout (worker pattern)
LRANGE recent 0 9          # Get first 10 items
LTRIM recent 0 99          # Keep only first 100 (capped list)
```

**Set**: Unique unordered members. Use: tags, unique visitors, set operations
```
SADD tags:post:1 "redis" "database"
SISMEMBER tags:post:1 "redis"
SINTER tags:post:1 tags:post:2  # Intersection (common tags)
SUNION/SDIFF                     # Union/Difference
```

**Sorted Set**: Unique members with scores. Use: leaderboards, rate limiters, priority queues
```
ZADD leaderboard 100 "player1" 85 "player2"
ZRANGE leaderboard 0 9 REV WITHSCORES  # Top 10
ZRANGEBYSCORE leaderboard 80 100       # Score range
ZINCRBY leaderboard 5 "player1"        # Increment score
# Sliding window rate limiter:
ZADD requests:{ip} {timestamp} {uuid}
ZREMRANGEBYSCORE requests:{ip} 0 {timestamp - window}
ZCARD requests:{ip}  # Count in window
```

**Stream**: Append-only log. Use: event sourcing, message queues, activity feeds
```
XADD events * type "purchase" amount 99.99
XREAD COUNT 10 BLOCK 5000 STREAMS events $  # Read new entries, block 5s
# Consumer groups (like Kafka consumer groups)
XGROUP CREATE events mygroup $ MKSTREAM
XREADGROUP GROUP mygroup consumer1 COUNT 10 BLOCK 5000 STREAMS events >
XACK events mygroup {id}  # Acknowledge processing
```

**HyperLogLog**: Probabilistic cardinality estimation. 12KB per key. 0.81% error
```
PFADD visitors:today "user1" "user2"
PFCOUNT visitors:today           # Approximate unique count
PFMERGE visitors:week visitors:mon visitors:tue ...
```

**Bitmap**: Bit-level operations. Use: feature flags, daily active users
```
SETBIT user:1:features 0 1    # Feature 0 enabled
GETBIT user:1:features 0
BITCOUNT active:2024-01-15    # Count active users
BITOP AND active:week active:mon active:tue active:wed ...
```

#### Persistence
- **RDB (Snapshotting)**: Point-in-time dump. `save 900 1` = snapshot if 1+ write in 900s. Compact file, fast reload. Data loss between snapshots
- **AOF (Append Only File)**: Log every write command. `appendfsync always` (slow, safest), `everysec` (good default), `no` (OS decides)
- **RDB + AOF**: Use both. AOF for durability, RDB for faster restarts. Redis 7+: AOF is multi-part (base RDB + incremental AOF)

#### Replication & High Availability

**Replication**: Master-replica. Async by default. `WAIT 1 5000` for sync ack. Replicas are read-only
- Replica catches up via: full resync (RDB transfer) or partial resync (replication backlog)

**Sentinel**: Automatic failover for master-replica
- Monitors master. If quorum agrees master is down → promotes replica → reconfigures other replicas
- Clients connect to Sentinel, which provides current master address

**Cluster**: Sharding across multiple masters
- 16384 hash slots distributed across masters. Key → CRC16(key) % 16384 → slot → node
- Multi-key operations only work if all keys in same slot. Use hash tags: `{user:1}:profile`, `{user:1}:orders`
- Automatic resharding. Gossip protocol for node discovery

#### Lua Scripting
```lua
-- Atomic operations (all-or-nothing)
EVAL "
  local current = redis.call('GET', KEYS[1])
  if current and tonumber(current) >= tonumber(ARGV[1]) then
    return redis.call('DECRBY', KEYS[1], ARGV[1])
  end
  return redis.error_reply('insufficient balance')
" 1 balance 50
```
- Atomic: No other command runs during script execution. Blocks Redis (keep scripts short)
- `EVALSHA`: Cache scripts. Send SHA1 hash instead of full script

#### Eviction Policies
- `noeviction`: Return error on write when memory full
- `allkeys-lru`: Evict least recently used. Best for cache
- `volatile-lru`: Evict LRU among keys with TTL
- `allkeys-lfu`: Evict least frequently used (Redis 4.0+). Better than LRU for skewed access patterns
- `volatile-ttl`: Evict keys with shortest TTL
- `allkeys-random`: Random eviction. Simple but unpredictable

#### Redlock (Distributed Lock)
```
1. Get current time in milliseconds
2. Try to acquire lock on N/2+1 Redis instances (SET key value NX PX 30000)
3. Calculate elapsed time. If lock acquired on majority AND elapsed < TTL → success
4. If failed, release lock on all instances
```
- Controversial: Martin Kleppmann argues it's not safe (GC pauses, clock drift). Use fencing tokens for safety
- For most applications: Single Redis instance with `SET NX PX` + Lua is sufficient

---

### 3.4 ORM/ODM

#### Prisma
```prisma
// schema.prisma
model User {
  id        String   @id @default(cuid())
  email     String   @unique
  name      String?
  posts     Post[]
  profile   Profile? // 1-to-1
  role      Role     @default(USER)
  createdAt DateTime @default(now())
  @@index([email, createdAt])
  @@map("users")  // Table name
}

model Post {
  id       String   @id @default(cuid())
  title    String
  author   User     @relation(fields: [authorId], references: [id], onDelete: Cascade)
  authorId String
  tags     Tag[]    // Many-to-many (implicit join table)
}
```

```ts
// Queries (fully typed!)
const user = await prisma.user.findUnique({
  where: { id },
  include: { posts: { where: { published: true }, orderBy: { date: 'desc' }, take: 5 } }
});

// Transactions
await prisma.$transaction([
  prisma.order.create({ data: orderData }),
  prisma.inventory.update({ where: { id: itemId }, data: { qty: { decrement: 1 } } })
]);

// Interactive transaction
await prisma.$transaction(async (tx) => {
  const balance = await tx.account.findUnique({ where: { id } });
  if (balance.amount < 100) throw new Error('Insufficient');
  await tx.account.update({ where: { id }, data: { amount: { decrement: 100 } } });
});

// Raw SQL escape hatch
const users = await prisma.$queryRaw`SELECT * FROM users WHERE id = ${id}`;

// Migrations
// npx prisma migrate dev --name add_posts  → generates SQL migration
// npx prisma migrate deploy                → apply in production
// npx prisma db push                       → sync schema without migration (prototyping)
```

#### Drizzle
- SQL-like TypeScript ORM. Closer to SQL than Prisma. No code generation
```ts
const users = pgTable('users', {
  id: serial('id').primaryKey(),
  name: text('name').notNull(),
});
const result = await db.select().from(users).where(eq(users.name, 'John'));
```

---

## 4. DEVOPS & INFRASTRUCTURE

### 4.1 Docker — Production Patterns

#### Multi-stage Builds
```dockerfile
# Stage 1: Build
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production && cp -R node_modules prod_modules
RUN npm ci
COPY . .
RUN npm run build

# Stage 2: Production
FROM node:20-alpine AS runner
WORKDIR /app
RUN addgroup -g 1001 nodejs && adduser -S nextjs -u 1001
COPY --from=builder /app/prod_modules ./node_modules
COPY --from=builder /app/.next/standalone ./
COPY --from=builder /app/.next/static ./.next/static
COPY --from=builder /app/public ./public
USER nextjs
EXPOSE 3000
ENV NODE_ENV production
CMD ["node", "server.js"]
```

**Layer caching optimization**:
- COPY package*.json first, then npm install. Only re-installs when deps change
- Order Dockerfile instructions: least-changing → most-changing
- `.dockerignore`: `node_modules`, `.git`, `.next`, `*.md`, `.env*`

**BuildKit**:
- `DOCKER_BUILDKIT=1 docker build .` — parallel stage execution, better caching
- `--mount=type=cache,target=/root/.npm` — persistent cache across builds (npm/pip cache)
- `--mount=type=secret,id=npmrc` — secure secrets during build (not in image layers)

#### Security
- Run as non-root: `USER 1001` (not just `USER node`)
- Read-only filesystem: `docker run --read-only --tmpfs /tmp`
- No new privileges: `docker run --security-opt no-new-privileges`
- Scan: `docker scout cve image:tag`, Trivy, Snyk
- Minimal base: `alpine` (5MB) or `distroless` (no shell, no package manager)
- Don't store secrets in images. Use runtime env vars or Docker secrets

#### Docker Compose
```yaml
services:
  app:
    build: .
    depends_on:
      db:
        condition: service_healthy
    environment:
      DATABASE_URL: postgresql://user:pass@db:5432/app
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:3000/health"]
      interval: 30s
      timeout: 10s
      retries: 3
    deploy:
      resources:
        limits: { cpus: '1.0', memory: 512M }
    profiles: ["app"]  # Only start with --profile app

  db:
    image: postgres:16-alpine
    volumes:
      - pgdata:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U user"]

volumes:
  pgdata:
```

**Networking**:
- **bridge** (default): Containers on same network communicate by service name (DNS resolution)
- **host**: Container shares host network. No port mapping needed. Use for performance
- **overlay**: Multi-host networking (Docker Swarm). Containers across hosts communicate
- `docker network create --internal private` — no external access (for databases)

---

### 4.2 CI/CD — GitHub Actions

```yaml
name: CI/CD
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: true  # Cancel older runs on same branch

jobs:
  lint-and-type:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: 20, cache: 'npm' }
      - run: npm ci
      - run: npm run lint
      - run: npm run type-check

  test:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        shard: [1, 2, 3, 4]
    services:
      postgres:
        image: postgres:16
        env: { POSTGRES_PASSWORD: test }
        options: >-
          --health-cmd pg_isready --health-interval 10s --health-timeout 5s --health-retries 5
        ports: ['5432:5432']
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: 20, cache: 'npm' }
      - run: npm ci
      - run: npx playwright test --shard=${{ matrix.shard }}/4
      - uses: actions/upload-artifact@v4
        if: failure()
        with: { name: test-results-${{ matrix.shard }}, path: test-results/ }

  deploy:
    needs: [lint-and-type, test]
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-latest
    environment: production
    permissions:
      id-token: write  # OIDC for cloud provider auth (no stored credentials!)
    steps:
      - uses: actions/checkout@v4
      - uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::123456789:role/deploy
          aws-region: ap-southeast-1
      - run: |
          docker build -t app .
          docker tag app $ECR_URI:${{ github.sha }}
          docker push $ECR_URI:${{ github.sha }}
```

**Advanced patterns**:
- **Reusable workflows**: `.github/workflows/deploy.yml` called with `uses: ./.github/workflows/deploy.yml@main`
- **Composite actions**: Bundled steps in `action.yml`. Share across repos
- **OIDC**: No stored cloud credentials. GitHub provides short-lived token. AWS/GCP/Azure verify
- **Matrix**: Parallelize across Node versions, OS, shards. `fail-fast: false` to see all failures
- **Caching**: `actions/cache` for node_modules, build artifacts, Docker layers

---

### 4.3 Nginx — Production Config

```nginx
upstream backend {
    least_conn;  # or ip_hash for sticky sessions
    server 127.0.0.1:3000 weight=3;
    server 127.0.0.1:3001;
    server 127.0.0.1:3002 backup;
    keepalive 64;  # Connection pool to upstream
}

server {
    listen 443 ssl http2;
    server_name example.com;

    # SSL
    ssl_certificate /etc/letsencrypt/live/example.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/example.com/privkey.pem;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256;
    ssl_prefer_server_ciphers off;
    ssl_session_cache shared:SSL:10m;
    ssl_session_timeout 1d;
    ssl_stapling on;

    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "0" always;  # Disable (CSP is better)
    add_header Referrer-Policy "strict-origin-when-cross-origin" always;
    add_header Strict-Transport-Security "max-age=63072000; includeSubDomains; preload" always;
    add_header Content-Security-Policy "default-src 'self'; script-src 'self' 'nonce-$cspNonce'; style-src 'self' 'unsafe-inline'; img-src 'self' data: https:; font-src 'self';" always;

    # Compression
    gzip on;
    gzip_types text/plain text/css application/json application/javascript text/xml;
    gzip_min_length 1000;
    brotli on;
    brotli_types text/plain text/css application/json application/javascript;

    # Caching static assets
    location /_next/static/ {
        proxy_pass http://backend;
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    location /static/ {
        alias /var/www/static/;
        expires 30d;
        add_header Cache-Control "public";
    }

    # WebSocket proxy
    location /ws {
        proxy_pass http://backend;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_read_timeout 86400;  # Keep alive for 24h
    }

    # Rate limiting
    limit_req_zone $binary_remote_addr zone=api:10m rate=10r/s;

    location /api/ {
        limit_req zone=api burst=20 nodelay;
        proxy_pass http://backend;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    # Default proxy
    location / {
        proxy_pass http://backend;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }
}

# HTTP → HTTPS redirect
server {
    listen 80;
    server_name example.com;
    return 301 https://$host$request_uri;
}
```

---

### 4.4 Cloud Services

#### AWS Core Services

**Compute**:
- **EC2**: Virtual servers. Instance types: `t3` (burstable), `m6i` (general), `c6i` (compute), `r6i` (memory). Spot instances: 60-90% cheaper, can be interrupted
- **ECS/Fargate**: Container orchestration. ECS = manage EC2 instances yourself. Fargate = serverless containers (pay per vCPU/memory/second)
- **Lambda**: Serverless functions. 15min max timeout. Cold starts: 100ms-1s (depends on runtime/VPC). Memory 128MB-10GB. Provisioned Concurrency to eliminate cold starts

**Storage**:
- **S3**: Object storage. Storage classes: Standard, IA (infrequent), Glacier (archive). Presigned URLs for secure temporary access. Event notifications → Lambda/SQS
- **CloudFront**: CDN. Origin: S3, ALB, custom. Edge functions: CloudFront Functions (lightweight, <1ms) or Lambda@Edge (full Lambda, <5s)

**Database**:
- **RDS**: Managed relational. Multi-AZ (failover), Read Replicas (scale reads). Aurora: MySQL/PostgreSQL compatible, 5x throughput, auto-scaling storage
- **ElastiCache**: Managed Redis/Memcached. Cluster mode for sharding. Use for session store, caching, real-time leaderboards

**Messaging**:
- **SQS**: Message queue. Standard (at-least-once, best-effort ordering) vs FIFO (exactly-once, ordered). Dead letter queue for failed messages
- **SNS**: Pub/sub. Fan-out to multiple SQS queues, Lambda, email, SMS. Topics + subscriptions

**Networking**:
- **VPC**: Isolated network. Public subnet (internet access via IGW), Private subnet (NAT Gateway for outbound-only). Security Groups (stateful firewall), NACLs (stateless)
- **Route 53**: DNS. Routing policies: simple, weighted, latency-based, geolocation, failover
- **API Gateway**: REST/WebSocket APIs. Rate limiting, API keys, Lambda integration, request/response transformation

**Security**:
- **IAM**: Users, Groups, Roles, Policies. Principle of least privilege. Use roles (not access keys) for services
- OIDC from GitHub Actions → AWS role (no stored credentials)

#### Vercel
- **Serverless Functions**: `api/*.ts`. Cold start ~250ms. 10s default timeout (300s max Pro). Edge Functions: <1ms cold start, limited APIs
- **ISR**: `revalidate` in fetch/page config. On-demand via API route + `revalidatePath()`
- **Edge Config**: Key-value store at edge. Ultra-low latency for feature flags, redirects
- **Caching**: Automatic for static. `Cache-Control` for API routes. Stale-while-revalidate via `s-maxage=60, stale-while-revalidate`

#### Cloudflare
- **Workers**: V8 isolates (not containers). <1ms cold start. 128MB memory, 30s CPU time. `wrangler` CLI
- **Pages**: Static site hosting + serverless functions. Git integration. Preview deployments
- **R2**: S3-compatible object storage. No egress fees. Use for: assets, backups, user uploads
- **D1**: SQLite at the edge. SQL database for Workers. Good for read-heavy, low-write workloads
- **KV**: Key-value store. Eventually consistent. 25MB max value. Use for: config, feature flags, static data
- **Durable Objects**: Strongly consistent storage + compute. Single-threaded per object. Use for: collaborative editing, counters, WebSocket coordination

---

### 4.5 Monitoring & Observability

#### Prometheus + Grafana
```js
// Node.js metrics with prom-client
const { Counter, Histogram, Gauge, Registry } = require('prom-client');
const registry = new Registry();

// Default metrics (CPU, memory, event loop lag, etc.)
collectDefaultMetrics({ register: registry });

const httpRequestDuration = new Histogram({
  name: 'http_request_duration_seconds',
  help: 'HTTP request duration',
  labelNames: ['method', 'route', 'status'],
  buckets: [0.01, 0.05, 0.1, 0.5, 1, 5],
  registers: [registry],
});

// Middleware
app.use((req, res, next) => {
  const end = httpRequestDuration.startTimer();
  res.on('finish', () => { end({ method: req.method, route: req.route?.path, status: res.statusCode }); });
  next();
});

app.get('/metrics', async (req, res) => {
  res.set('Content-Type', registry.contentType);
  res.end(await registry.metrics());
});
```

**PromQL**:
```
rate(http_request_duration_seconds_count[5m])                    # Requests per second
histogram_quantile(0.99, rate(http_request_duration_seconds_bucket[5m]))  # P99 latency
sum(rate(http_request_duration_seconds_count{status=~"5.."}[5m]))         # Error rate
```

#### OpenTelemetry
- **Traces**: Distributed request tracing. Spans (parent-child). Context propagation via headers (`traceparent`)
- **Metrics**: Counters, gauges, histograms. Push or pull model
- **Logs**: Structured logging with trace correlation (trace_id in logs)
- SDK: `@opentelemetry/sdk-node`, auto-instrumentations for Express, HTTP, MongoDB, PostgreSQL
- Export to: Jaeger, Zipkin, Grafana Tempo, Datadog, New Relic

#### Sentry
```js
Sentry.init({
  dsn: "https://...",
  integrations: [nodeProfilingIntegration()],
  tracesSampleRate: 0.1,  // 10% of transactions
  profilesSampleRate: 1.0, // 100% of sampled transactions
  beforeSend(event) {
    // Scrub PII
    if (event.user) delete event.user.email;
    return event;
  }
});
```
- Error tracking with stack traces, breadcrumbs, user context
- Performance monitoring: Transaction traces, Web Vitals
- Session replay: Record user sessions for debugging
- Source maps: Upload during build for readable stack traces

---

## 5. SECURITY

### 5.1 OWASP Top 10 — Deep Dive

#### Injection
**SQL Injection**:
```sql
-- Vulnerable: `SELECT * FROM users WHERE id = '${input}'`
-- Attack: input = `' OR '1'='1' --`
-- Fix: Parameterized queries (ALWAYS)
const user = await db.query('SELECT * FROM users WHERE id = $1', [input]);
```

**NoSQL Injection**:
```js
// Vulnerable: db.users.find({ email: req.body.email, password: req.body.password })
// Attack: { "email": "admin@example.com", "password": { "$ne": "" } }  // Matches any password!
// Fix: mongo-sanitize middleware strips $ operators from input
const sanitize = require('express-mongo-sanitize');
app.use(sanitize());
// Or manually: if (typeof password !== 'string') throw new Error('Invalid');
```

**Command Injection**:
```js
// Vulnerable: exec(`ping ${userInput}`)
// Attack: userInput = "google.com; rm -rf /"
// Fix: Use execFile (no shell), or validate/escape input
const { execFile } = require('child_process');
execFile('ping', ['-c', '4', validatedHost]);
```

#### XSS (Cross-Site Scripting)
- **Stored**: Malicious script saved in DB, rendered to other users. Fix: Sanitize on output (DOMPurify), CSP
- **Reflected**: Script in URL parameter reflected in page. Fix: Encode output, CSP
- **DOM-based**: Client-side JS writes user input to DOM. Fix: Avoid `innerHTML`, use `textContent`
- React auto-escapes JSX expressions (`{userInput}` is safe). But `dangerouslySetInnerHTML` is NOT safe without sanitization

#### CSRF (Cross-Site Request Forgery)
- Attacker tricks user's browser into making authenticated request to your site
- **SameSite cookies**: `SameSite=Lax` (default in modern browsers) — prevents CSRF on POST from external sites. `SameSite=Strict` — blocks all cross-site requests
- **CSRF token**: Generate server-side, embed in form, validate on submit. Double-submit cookie pattern: token in cookie + header
- **Custom header**: API calls with `X-Requested-With` header (can't be set cross-origin without CORS)

#### SSRF (Server-Side Request Forgery)
```js
// Vulnerable: fetch(userProvidedUrl).then(r => r.json())
// Attack: url = "http://169.254.169.254/latest/meta-data/" (AWS metadata!)
// Fix: URL allowlist, block private IP ranges, use DNS resolution validation
const url = new URL(userInput);
const BLOCKED = ['127.0.0.1', '169.254.169.254', '10.0.0.0/8', '172.16.0.0/12', '192.168.0.0/16'];
if (isPrivateIP(url.hostname)) throw new Error('SSRF blocked');
```

### 5.2 Security Headers
```js
// Using helmet.js (Express)
app.use(helmet({
  contentSecurityPolicy: {
    directives: {
      defaultSrc: ["'self'"],
      scriptSrc: ["'self'", "'nonce-{random}'", "'strict-dynamic'"],
      styleSrc: ["'self'", "'unsafe-inline'"],  // CSS-in-JS may need this
      imgSrc: ["'self'", "data:", "https:"],
      connectSrc: ["'self'", "wss:", "https://api.example.com"],
      frameSrc: ["'none'"],
      objectSrc: ["'none'"],
      baseUri: ["'self'"],
      formAction: ["'self'"],
      upgradeInsecureRequests: [],
    },
  },
  crossOriginEmbedderPolicy: false,  // May break third-party images
  hsts: { maxAge: 63072000, includeSubDomains: true, preload: true },
}));
```

**CSP nonce strategy**:
- Generate random nonce per request: `crypto.randomBytes(16).toString('base64')`
- Add to CSP header: `script-src 'nonce-{value}'`
- Add to script tags: `<script nonce="{value}">`
- `'strict-dynamic'`: Trust scripts loaded by already-trusted scripts (no need to allowlist CDNs)

**CORS**:
```js
app.use(cors({
  origin: ['https://example.com', 'https://app.example.com'],  // Never use '*' with credentials
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'DELETE'],
  allowedHeaders: ['Content-Type', 'Authorization'],
  maxAge: 86400,  // Preflight cache
}));
```

### 5.3 Cryptography

**Password Hashing** (one-way, with salt):
- **argon2id** (recommended): Memory-hard. Resists GPU attacks. `argon2.hash(password, { type: argon2.argon2id, memoryCost: 65536, timeCost: 3, parallelism: 4 })`
- **bcrypt**: Widely supported. `bcrypt.hash(password, 12)` — cost factor 12 = ~250ms per hash
- **scrypt**: Memory-hard alternative. `crypto.scrypt(password, salt, 64)`
- NEVER use: MD5, SHA-256 for passwords (too fast, no salt)

**Encryption**:
- **AES-256-GCM**: Symmetric encryption with authentication. Prevents tampering
```js
const { createCipheriv, createDecipheriv, randomBytes } = require('crypto');
const key = randomBytes(32);  // 256-bit key
const iv = randomBytes(12);   // 96-bit IV for GCM
const cipher = createCipheriv('aes-256-gcm', key, iv);
let encrypted = cipher.update(plaintext, 'utf8', 'hex');
encrypted += cipher.final('hex');
const authTag = cipher.getAuthTag();
// Store: iv + authTag + encrypted
```

**JWT Signing Algorithms**:
- `HS256`: HMAC-SHA256. Symmetric. Fast. Both parties need shared secret
- `RS256`: RSA-SHA256. Asymmetric. Private key signs, public key verifies. Larger tokens (2048-bit RSA)
- `ES256`: ECDSA-SHA256. Asymmetric. Smaller keys (256-bit curve). Faster than RS256. Recommended for new systems

### 5.4 Input Validation

#### Zod (TypeScript-first)
```ts
import { z } from 'zod';

const UserSchema = z.object({
  email: z.string().email().toLowerCase(),
  password: z.string().min(8).regex(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)/),
  age: z.number().int().min(13).max(150),
  role: z.enum(['user', 'admin']).default('user'),
  tags: z.array(z.string()).max(10).optional(),
  metadata: z.record(z.string(), z.unknown()),  // { [key: string]: unknown }
}).strict();  // Reject unknown keys

type User = z.infer<typeof UserSchema>;  // Auto-generate TypeScript type

// Validation
const result = UserSchema.safeParse(input);
if (!result.success) { console.log(result.error.flatten()); }

// Transform
const DateSchema = z.string().transform((s) => new Date(s));

// Refinement
const PasswordSchema = z.string().refine(
  (val) => !commonPasswords.includes(val),
  { message: "Password too common" }
);
```

**Sanitization**:
- **DOMPurify**: `DOMPurify.sanitize(dirtyHTML)` — removes XSS vectors from HTML. Use before `dangerouslySetInnerHTML`
- **mongo-sanitize**: Strips `$` and `.` from input — prevents NoSQL injection
- **express-validator**: `body('email').isEmail().normalizeEmail().escape()`

---

## 6. ARCHITECTURE PATTERNS

### 6.1 Monorepo

#### Turborepo
```json
// turbo.json
{
  "pipeline": {
    "build": { "dependsOn": ["^build"], "outputs": [".next/**", "dist/**"] },
    "lint": {},
    "test": { "dependsOn": ["build"] },
    "dev": { "cache": false, "persistent": true }
  }
}
```
- `^build` means: build dependencies FIRST (topological order)
- **Remote caching**: `--team` and `--token`. Shared cache across CI and developers
- **Task hashing**: Inputs (source files, env vars) → hash. Same hash = skip (cached output)

#### pnpm Workspaces
```yaml
# pnpm-workspace.yaml
packages:
  - 'apps/*'
  - 'packages/*'
```
- **Strict**: No phantom dependencies. Only declared deps are accessible
- **Content-addressable store**: Shared files across projects. Saves disk space
- `pnpm --filter @app/web dev` — run command in specific workspace
- `pnpm --filter @app/web... build` — build workspace + all its dependencies

#### Changesets
- Version management for monorepos. `npx changeset` → creates changeset file
- `npx changeset version` → bumps versions, updates changelogs
- `npx changeset publish` → publishes changed packages to npm
- CI integration: Changeset bot creates PR for version bumps

### 6.2 Microservices

#### API Gateway Pattern
- Single entry point. Routes requests to services. Handles: auth, rate limiting, request aggregation, protocol translation
- Implementations: Kong, AWS API Gateway, Nginx, custom (Express/Fastify)
- **BFF (Backend for Frontend)**: Separate API gateway per client type (web, mobile). Optimized responses for each

#### Circuit Breaker
```
States: CLOSED → OPEN → HALF-OPEN → CLOSED

CLOSED: Normal operation. Track failure count
  → If failures exceed threshold → OPEN

OPEN: All requests fail immediately (no actual call). Timer running
  → After timeout → HALF-OPEN

HALF-OPEN: Allow limited test requests through
  → If success → CLOSED (reset counters)
  → If failure → OPEN (restart timer)
```
- Libraries: `opossum` (Node.js), custom implementation
- Prevents cascade failures. Gives failing service time to recover

#### Saga Pattern
- Manage distributed transactions across microservices (no 2PC/distributed lock)

**Choreography** (event-driven):
```
Order Service → "OrderCreated" event
Payment Service → listens → processes → "PaymentProcessed" event
Inventory Service → listens → reserves → "InventoryReserved" event
Shipping Service → listens → ships → "OrderShipped" event

Compensation on failure:
Payment fails → "PaymentFailed" → Order Service cancels order
Inventory fails → "InventoryFailed" → Payment Service refunds
```

**Orchestration** (central coordinator):
- Saga Orchestrator tells each service what to do, handles compensations
- Easier to understand, single point of failure

#### Event Sourcing + CQRS
**Event Sourcing**: Store events, not current state. Derive state by replaying events
```
Events: [OrderCreated, ItemAdded, ItemRemoved, OrderPaid, OrderShipped]
Current state = replay(events)  // Deterministic
```
- Benefits: Complete audit trail, temporal queries, undo/redo, debug by replay
- Challenges: Eventually consistent, event versioning, snapshotting for performance

**CQRS** (Command Query Responsibility Segregation):
- Separate write model (commands) from read model (queries)
- Write → event store → project to read-optimized views (denormalized, pre-computed)
- Scale reads and writes independently. Different storage for each (e.g., PostgreSQL write, Elasticsearch read)

### 6.3 Serverless Patterns

**Cold Start Optimization**:
- Keep deployment package small (tree-shake, no dev dependencies)
- Use lightweight runtimes (Node.js, Python > Java, .NET)
- Provisioned Concurrency (AWS Lambda): Pre-warmed instances. $$$ but eliminates cold starts
- Connection pooling: Use RDS Proxy or PgBouncer (don't open DB connection per invocation)
- Lazy imports: Only import expensive modules when needed

**Edge Functions**:
- Run at CDN edge (Cloudflare Workers, Vercel Edge, Deno Deploy)
- Sub-millisecond cold start (V8 isolates, not containers)
- Limitations: No Node.js APIs, limited compute time, limited memory
- Use for: Auth checks, A/B testing, geo-routing, header manipulation, simple API responses

### 6.4 Caching Strategy

**Cache layers** (check in order):
1. **Browser**: HTTP cache (Cache-Control), Service Worker cache
2. **CDN**: CloudFront, Cloudflare. Geographic distribution. Cache static + dynamic (stale-while-revalidate)
3. **Application**: Redis/Memcached. Session data, computed results, database query results
4. **Database**: PostgreSQL buffer cache, MongoDB WiredTiger cache, query plan cache

**HTTP Caching Headers**:
```
Cache-Control: public, max-age=31536000, immutable    # Static assets (hashed filenames)
Cache-Control: public, max-age=0, s-maxage=60, stale-while-revalidate=300  # Dynamic SSR pages
Cache-Control: private, no-cache                       # User-specific (must revalidate)
Cache-Control: no-store                                # Sensitive data (never cache)
ETag: "abc123"                                         # Content hash. 304 Not Modified if match
```

**Cache invalidation patterns**:
- **Time-based**: TTL expiry. Simple, stale data possible. Good for: config, non-critical data
- **Event-based**: Invalidate on mutation. `revalidateTag()`, Redis key delete. Consistent but complex
- **Versioning**: Change URL/key on content change (hashed filenames). Never stale. Perfect for assets
- **Stale-while-revalidate**: Serve stale, refresh in background. Best user experience for dynamic content

**Application cache patterns**:
- **Cache-aside**: App checks cache → miss → fetch from DB → store in cache → return
- **Write-through**: App writes to cache AND DB simultaneously. Consistent but slower writes
- **Write-behind**: App writes to cache → async write to DB. Fast writes, risk of data loss
- **Read-through**: Cache itself fetches from DB on miss (cache is the primary data source)

---

## 7. TESTING

### 7.1 Unit Testing

#### Vitest / Jest
```ts
import { describe, it, expect, vi, beforeEach, afterEach } from 'vitest';

describe('UserService', () => {
  let service: UserService;
  const mockDb = { findUser: vi.fn(), createUser: vi.fn() };

  beforeEach(() => {
    service = new UserService(mockDb);
    vi.useFakeTimers();
  });

  afterEach(() => {
    vi.restoreAllMocks();
    vi.useRealTimers();
  });

  it('creates user with hashed password', async () => {
    mockDb.createUser.mockResolvedValue({ id: '1', email: 'test@test.com' });

    const result = await service.createUser({ email: 'test@test.com', password: 'pass123' });

    expect(mockDb.createUser).toHaveBeenCalledWith(
      expect.objectContaining({ email: 'test@test.com' })
    );
    expect(mockDb.createUser.mock.calls[0][0].password).not.toBe('pass123');
    expect(result.id).toBe('1');
  });

  it('retries on transient failure', async () => {
    mockDb.findUser
      .mockRejectedValueOnce(new Error('timeout'))
      .mockRejectedValueOnce(new Error('timeout'))
      .mockResolvedValue({ id: '1' });

    const result = await service.findUserWithRetry('1');
    expect(mockDb.findUser).toHaveBeenCalledTimes(3);
    expect(result.id).toBe('1');
  });
});
```

**Vitest advantages over Jest**: Native ESM, TypeScript without config, Vite-powered (fast HMR in watch mode), compatible Jest API, in-source testing

#### Testing Library
```tsx
import { render, screen, waitFor } from '@testing-library/react';
import userEvent from '@testing-library/user-event';

test('submits form with user data', async () => {
  const user = userEvent.setup();
  const onSubmit = vi.fn();

  render(<UserForm onSubmit={onSubmit} />);

  // Query by role (accessible, resilient)
  await user.type(screen.getByRole('textbox', { name: /email/i }), 'test@test.com');
  await user.type(screen.getByLabelText(/password/i), 'secret123');
  await user.click(screen.getByRole('button', { name: /submit/i }));

  await waitFor(() => {
    expect(onSubmit).toHaveBeenCalledWith({ email: 'test@test.com', password: 'secret123' });
  });

  // Assertions
  expect(screen.getByText(/success/i)).toBeInTheDocument();
  expect(screen.queryByText(/error/i)).not.toBeInTheDocument();  // queryBy returns null if not found
});
```

**Query priority**: `getByRole` > `getByLabelText` > `getByPlaceholderText` > `getByText` > `getByTestId`
- `getBy`: Throws if not found (assertion). `queryBy`: Returns null. `findBy`: Async (waits)
- `userEvent` > `fireEvent`: `userEvent` simulates real user behavior (focus, keyboard events, etc.)

#### MSW (Mock Service Worker)
```ts
import { setupServer } from 'msw/node';
import { http, HttpResponse } from 'msw';

const handlers = [
  http.get('/api/users/:id', ({ params }) => {
    return HttpResponse.json({ id: params.id, name: 'John' });
  }),
  http.post('/api/users', async ({ request }) => {
    const body = await request.json();
    return HttpResponse.json({ id: '1', ...body }, { status: 201 });
  }),
  http.get('/api/error', () => {
    return new HttpResponse(null, { status: 500 });
  }),
];

const server = setupServer(...handlers);
beforeAll(() => server.listen());
afterEach(() => server.resetHandlers());
afterAll(() => server.close());

// Override for specific test
it('handles server error', async () => {
  server.use(http.get('/api/users/:id', () => new HttpResponse(null, { status: 500 })));
  // Test error handling...
});
```
- Intercepts at network level (not mocking fetch). Works with any HTTP client
- Same handlers work in browser (Service Worker) and tests (Node interceptor)

### 7.2 E2E Testing

#### Playwright
```ts
import { test, expect } from '@playwright/test';

test.describe('Checkout flow', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/products');
  });

  test('completes purchase', async ({ page }) => {
    // Interactions
    await page.getByRole('button', { name: 'Add to Cart' }).first().click();
    await page.getByRole('link', { name: 'Cart' }).click();
    await page.getByRole('button', { name: 'Checkout' }).click();

    // Fill form
    await page.getByLabel('Email').fill('test@test.com');
    await page.getByLabel('Card number').fill('4242424242424242');
    await page.getByRole('button', { name: 'Pay' }).click();

    // Assert
    await expect(page.getByText('Order confirmed')).toBeVisible();
    await expect(page).toHaveURL(/\/order\/\w+/);
  });

  test('visual regression', async ({ page }) => {
    await expect(page).toHaveScreenshot('products-page.png', {
      maxDiffPixelRatio: 0.01,
    });
  });
});

// Page Object Model
class LoginPage {
  constructor(private page: Page) {}
  get emailInput() { return this.page.getByLabel('Email'); }
  get passwordInput() { return this.page.getByLabel('Password'); }
  get submitButton() { return this.page.getByRole('button', { name: 'Sign in' }); }

  async login(email: string, password: string) {
    await this.emailInput.fill(email);
    await this.passwordInput.fill(password);
    await this.submitButton.click();
  }
}

// API testing
test('API: create user', async ({ request }) => {
  const response = await request.post('/api/users', { data: { name: 'John' } });
  expect(response.ok()).toBeTruthy();
  const body = await response.json();
  expect(body.name).toBe('John');
});

// Fixtures (test setup/teardown)
const test = base.extend<{ authenticatedPage: Page }>({
  authenticatedPage: async ({ page }, use) => {
    await page.goto('/login');
    await page.fill('[name=email]', 'test@test.com');
    await page.fill('[name=password]', 'password');
    await page.click('button[type=submit]');
    await use(page);
  },
});
```

**Playwright config**:
```ts
export default defineConfig({
  testDir: './e2e',
  retries: process.env.CI ? 2 : 0,
  workers: process.env.CI ? 1 : undefined,
  use: {
    baseURL: 'http://localhost:3000',
    trace: 'on-first-retry',  // Record trace for debugging failed tests
    screenshot: 'only-on-failure',
  },
  projects: [
    { name: 'chromium', use: { ...devices['Desktop Chrome'] } },
    { name: 'mobile', use: { ...devices['iPhone 14'] } },
  ],
  webServer: {
    command: 'npm run dev',
    port: 3000,
    reuseExistingServer: !process.env.CI,
  },
});
```

### 7.3 Specialized Testing

#### Property-Based Testing (fast-check)
```ts
import fc from 'fast-check';

test('sort is idempotent', () => {
  fc.assert(fc.property(fc.array(fc.integer()), (arr) => {
    const sorted = sort(arr);
    expect(sort(sorted)).toEqual(sorted);
  }));
});

test('encode/decode roundtrip', () => {
  fc.assert(fc.property(fc.string(), (s) => {
    expect(decode(encode(s))).toBe(s);
  }));
});

test('user validation accepts valid users', () => {
  const userArb = fc.record({
    email: fc.emailAddress(),
    age: fc.integer({ min: 13, max: 150 }),
    name: fc.string({ minLength: 1, maxLength: 100 }),
  });
  fc.assert(fc.property(userArb, (user) => {
    expect(() => validateUser(user)).not.toThrow();
  }));
});
```

#### Load Testing (k6)
```js
import http from 'k6/http';
import { check, sleep } from 'k6';

export const options = {
  stages: [
    { duration: '2m', target: 100 },   // Ramp up
    { duration: '5m', target: 100 },   // Sustained load
    { duration: '2m', target: 200 },   // Spike
    { duration: '2m', target: 0 },     // Ramp down
  ],
  thresholds: {
    http_req_duration: ['p(95)<500'],   // 95% of requests under 500ms
    http_req_failed: ['rate<0.01'],     // <1% error rate
  },
};

export default function () {
  const res = http.get('https://api.example.com/users');
  check(res, {
    'status 200': (r) => r.status === 200,
    'response time < 500ms': (r) => r.timings.duration < 500,
  });
  sleep(1);
}
```

#### Contract Testing (Pact)
- Consumer defines expected interactions. Provider verifies it fulfills them
- Prevents breaking API changes. Contract (pact file) is the shared agreement
- Consumer test generates pact → publish to Pact Broker → Provider verifies against pact

---

## 8. MOBILE — React Native

### 8.1 New Architecture (React Native 0.74+)

#### Fabric (New Renderer)
- Replaces old renderer. C++ based. Synchronous and asynchronous rendering
- Direct C++ communication between JS and native (no JSON bridge serialization)
- Concurrent features: Suspense, Transitions work properly
- Shadow tree (layout calculation) runs in C++ thread

#### TurboModules
- Lazy-loaded native modules. Old architecture loaded ALL native modules at startup
- C++ based. Type-safe (codegen from TypeScript spec). Synchronous calls possible (no bridge batching)
- `codegenNativeComponent` / `codegenNativeCommands` for type-safe native module/component specs

#### JSI (JavaScript Interface)
- Direct interface between JS and C++ (no bridge, no JSON serialization)
- Enables: synchronous native calls, shared memory, direct C++ library access
- Used by: Reanimated (run animations on UI thread), MMKV (synchronous storage)

#### Hermes
- JS engine optimized for React Native. Default since RN 0.70
- **Bytecode precompilation**: Compiles JS to bytecode at build time (not runtime). Faster startup
- **Smaller memory footprint** than V8/JSC
- **Garbage collection**: Generational, concurrent mark-sweep. Better for mobile (lower GC pauses)

### 8.2 Metro Bundler
- React Native's bundler. Resolves, transforms, serializes JS modules
- **Resolution**: platform-specific files (`Component.ios.js`, `Component.android.js`), then `Component.native.js`, then `Component.js`
- **Transform**: Babel transforms (JSX, Flow/TS stripping, polyfills). Uses worker farm for parallelism
- **Serialization**: Creates JS bundle. Development: source maps, HMR. Production: minified, tree-shaken
- `metro.config.js` for customization: `resolver.extraNodeModules`, `transformer.babelTransformerPath`

### 8.3 Key Libraries

#### React Navigation
```tsx
const Stack = createNativeStackNavigator();
const Tab = createBottomTabNavigator();

function App() {
  return (
    <NavigationContainer>
      <Stack.Navigator>
        <Stack.Screen name="Tabs" component={TabNavigator} options={{ headerShown: false }} />
        <Stack.Screen name="Details" component={Details} options={{ presentation: 'modal' }} />
        <Stack.Group screenOptions={{ presentation: 'transparentModal' }}>
          <Stack.Screen name="Alert" component={Alert} />
        </Stack.Group>
      </Stack.Navigator>
    </NavigationContainer>
  );
}

// Type-safe navigation
type RootStackParamList = { Home: undefined; Details: { id: string }; };
const navigation = useNavigation<NativeStackNavigationProp<RootStackParamList>>();
navigation.navigate('Details', { id: '123' });
```

#### Reanimated
```tsx
import Animated, { useSharedValue, useAnimatedStyle, withSpring, withTiming } from 'react-native-reanimated';

function AnimatedBox() {
  const offset = useSharedValue(0);

  const animatedStyles = useAnimatedStyle(() => ({
    transform: [{ translateX: withSpring(offset.value) }],
  }));

  return (
    <GestureDetector gesture={Gesture.Pan().onUpdate(e => { offset.value = e.translationX; })}>
      <Animated.View style={[styles.box, animatedStyles]} />
    </GestureDetector>
  );
}
```
- Animations run on UI thread (not JS thread). No bridge crossing. 60fps guaranteed
- Worklets: JS functions that run on UI thread via `'worklet'` directive
- `useSharedValue`: Shared between JS and UI threads. No serialization

#### EAS (Expo Application Services)
- **EAS Build**: Cloud builds. `eas build --platform ios`. No Mac needed for iOS builds
- **EAS Update**: OTA updates (like CodePush). `eas update --branch production`. Instant bug fixes without app store review
- **EAS Submit**: Submit to App Store / Play Store. `eas submit --platform ios`
- **Development builds**: Custom dev client with native modules (replacement for Expo Go with limitations)

#### Platform-Specific Code
```tsx
// File-based: Component.ios.tsx, Component.android.tsx
// Runtime:
import { Platform } from 'react-native';
const styles = Platform.select({
  ios: { shadowColor: '#000', shadowOffset: { width: 0, height: 2 } },
  android: { elevation: 4 },
});
```

---

## 9. KEY TEXTBOOKS & REFERENCES

### Foundational Texts

**Designing Data-Intensive Applications (Kleppmann)**:
- The bible of distributed systems. Covers: replication (single-leader, multi-leader, leaderless), partitioning (hash, range), consistency models (linearizability, eventual, causal), consensus (Raft, Paxos), stream processing, batch processing
- Key concepts: CAP theorem limitations (choose partition tolerance + either consistency or availability), ACID vs BASE, write-ahead logs, Merkle trees, vector clocks

**Patterns of Enterprise Application Architecture (Fowler)**:
- Domain model, Active Record, Data Mapper, Unit of Work, Repository, Service Layer
- Core patterns still relevant: Transaction Script (simple), Domain Model (complex business logic), Table Module (per-table logic)

**Clean Architecture (Martin)**:
- Dependency rule: dependencies point inward (entities → use cases → interface adapters → frameworks)
- Entities: Enterprise business rules. Use Cases: Application business rules. No framework in core
- Hexagonal Architecture / Ports and Adapters: Same concept different name

**Design Patterns (Gamma, GoF)**:
- **Creational**: Factory Method (virtual constructor), Abstract Factory (factory of factories), Builder (step-by-step construction), Singleton (one instance), Prototype (clone)
- **Structural**: Adapter (interface translation), Decorator (add behavior), Facade (simplified interface), Proxy (controlled access), Composite (tree structure)
- **Behavioral**: Observer (pub/sub), Strategy (swappable algorithms), Command (encapsulate request), Iterator, State (state machine), Mediator (centralized communication)

**Learning JavaScript Design Patterns (Osmani)**:
- Module pattern, Revealing Module, Observer, Mediator, Prototype, Command, Facade, Factory, Mixin, Decorator, Flyweight
- MV* patterns: MVC, MVP, MVVM and how they map to modern frameworks

**High Performance Browser Networking (Grigorik)**:
- TCP (slow start, congestion avoidance, head-of-line blocking), TLS (handshake, session resumption), HTTP/2 (multiplexing, server push, header compression), HTTP/3 (QUIC, UDP-based)
- Network optimization: Minimize latency > minimize bandwidth. Connection reuse, domain sharding (HTTP/1.1 only), resource prioritization
- WebSocket protocol details, SSE, WebRTC ICE/DTLS/SRTP

### Modern References

**Web.dev** (Google): Core Web Vitals guides, performance patterns, accessibility
**React.dev**: Official React docs (excellent for hooks, Suspense, Server Components)
**Next.js docs**: Authoritative for App Router patterns
**MDN Web Docs**: Web platform reference (CSS, JS, Web APIs)
**Node.js docs**: Event loop, streams, worker threads internals
**PostgreSQL docs**: Most thorough database documentation available
**Redis.io docs**: Command reference, data structure internals

---

## 10. QUICK REFERENCE — PRODUCTION CHECKLIST

### Pre-Launch Checklist
```
Security:
□ Input validation on all endpoints (Zod)
□ Rate limiting (API + auth endpoints)
□ CORS configured (specific origins, not *)
□ CSP headers set
□ HSTS enabled
□ No secrets in code/environment variables exposed to client
□ SQL/NoSQL injection protection (parameterized queries)
□ XSS prevention (output encoding, DOMPurify)
□ CSRF protection (SameSite cookies)
□ Auth: bcrypt/argon2, JWT rotation, secure cookies
□ Dependency audit: npm audit, Snyk

Performance:
□ Core Web Vitals passing (LCP < 2.5s, INP < 200ms, CLS < 0.1)
□ Images optimized (AVIF/WebP, lazy loading, srcset)
□ Fonts optimized (preload, font-display, subsetting)
□ Code splitting (route-level minimum)
□ Caching strategy (CDN, Redis, HTTP headers)
□ Database indexes for all query patterns
□ Connection pooling (PgBouncer/Redis pool)
□ Compression (Brotli)

Reliability:
□ Error tracking (Sentry)
□ Health check endpoint
□ Graceful shutdown handling
□ Database backups + tested restore
□ Logging (structured, with trace IDs)
□ Alerting (error rate, latency P99, disk/memory)
□ Runbook for common incidents

Infrastructure:
□ Docker: non-root user, read-only fs, multi-stage build
□ CI/CD: lint, type-check, test, build, deploy
□ Environment separation (dev, staging, production)
□ Secrets management (not in code, not in Docker image)
□ SSL/TLS everywhere
□ DNS failover / health checks
```

---

*This document represents comprehensive PhD-level full-stack engineering knowledge. Every section covers not just "how" but "why" and "when" — the internals, trade-offs, and production gotchas that distinguish senior/staff engineers from mid-level practitioners.*
