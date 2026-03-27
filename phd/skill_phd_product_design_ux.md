---
name: Top 10 University PhD-Level Product Design & UX
description: Top 10 uni PhD — research, IA, interaction design, visual design, design systems, accessibility, motion, data viz, AI design
type: feedback
---

# Top 10 University PhD-Level Product Design & UX Knowledge Base

**Curriculum internalized from:** Stanford (d.school), MIT Media Lab, CMU HCII, Royal College of Art, Parsons, RISD, Georgia Tech, University of Washington, Aalto, TU Delft

## 1. Design Thinking

### IDEO Double Diamond (British Design Council, 2004)
Four phases, two diamonds: diverge then converge twice.

**Diamond 1 — Problem Space:**
- **Discover** (diverge): Explore the problem broadly. Field research, user interviews, ethnography, desk research, competitor analysis. Goal: uncover latent needs, not just stated needs.
- **Define** (converge): Synthesize findings into a clear problem statement. Affinity diagrams, "How Might We" questions, problem framing, design brief. Output: a focused design challenge.

**Diamond 2 — Solution Space:**
- **Develop** (diverge): Generate many possible solutions. Ideation workshops, brainstorming (quantity over quality), sketching, prototyping, co-design sessions.
- **Deliver** (converge): Refine, test, iterate, ship. Usability testing, pilot programs, MVP launch, measure outcomes.

Key principle: spend equal time understanding the problem as solving it. Most teams skip Discover/Define and jump to solutions.

### Empathy Mapping
Four-quadrant canvas per user segment:
- **Says**: Direct quotes from interviews ("I just want it to work")
- **Thinks**: Inferred beliefs, assumptions, mental models (may conflict with Says)
- **Does**: Observable behaviors, workarounds, habits
- **Feels**: Emotional states — frustration, anxiety, delight, confusion

Center: the user (name, photo, role). Use post-its from real research, not assumptions. Empathy maps are synthesis tools, not substitutes for research.

### Persona Creation
Evidence-based archetypes (not demographics-only stereotypes):
- **Behavioral variables**: Goals, motivations, pain points, tech literacy, context of use
- **Structure**: Name, photo, quote, bio, goals (primary/secondary), frustrations, scenarios, tech stack
- **Types**: Primary (main design target), secondary (accommodated but not optimized for), negative (explicitly not designing for)
- **Anti-patterns**: "Elastic user" (persona so vague it justifies any decision), demographics-only personas, too many personas (3-5 max)
- **Validation**: Personas must map to real interview clusters. Use behavioral clustering, not demographic segmentation.

### Journey Mapping
Visualization of a user's end-to-end experience across time:
- **Axes**: X = phases/steps/time; Y = emotional valence (high/low)
- **Lanes**: Actions, thoughts, emotions, touchpoints, channels, pain points, opportunities
- **Scope**: Current state (as-is) vs. future state (to-be)
- **Moments of truth**: Critical interaction points where trust is built or broken
- **Backstage**: Include what happens behind the scenes (systems, teams, processes)
- **Output**: Identifies gaps, redundancies, emotional valleys to fix, peaks to amplify

### Service Blueprinting (Shostack, 1984)
Extension of journey mapping that includes organizational delivery:
- **Customer actions**: What the user does (visible)
- **Frontstage**: Employee/system actions visible to user (UI, customer service)
- **Line of visibility**: Boundary between what user sees and doesn't
- **Backstage**: Internal actions invisible to user (data processing, fulfillment)
- **Support processes**: Infrastructure, policies, systems enabling the service
- **Physical evidence**: Tangible artifacts at each step (emails, receipts, packaging)

### Co-Design & Participatory Design
- **Co-design**: Users as active participants in the design process, not just research subjects
- **Participatory design**: Scandinavian tradition (1970s) — democratic, involves all stakeholders including marginalized users
- **Methods**: Design workshops, collaborative prototyping, design probes (cultural probes), generative toolkits (make-tools), future workshops
- **When to use**: Complex service design, healthcare, civic tech, products for underserved populations
- **Tension**: Balance user input with design expertise. Users are experts in their problems, not necessarily in solutions.

---

## 2. UX Research

### Qualitative Methods

**Contextual Inquiry (Beyer & Holtzblatt)**
- Observe users in their real environment while they work
- Four principles: context (go to them), partnership (collaborate), interpretation (share understanding), focus (have a research question)
- Master-apprentice model: user is the expert, researcher learns
- Output: work models (flow, sequence, artifact, cultural, physical)

**Diary Studies**
- Longitudinal (1-4 weeks typically), self-reported data in context
- Participants log entries when triggered by an event or at scheduled intervals
- Captures behaviors, emotions, context that lab studies miss
- Tools: dscout, Indeemo, or simple Google Forms + photos
- Analysis: identify patterns, themes, temporal changes
- Compensation: essential — pay well for sustained effort

**Card Sorting**
- Users organize content into groups that make sense to them
- **Open sort**: Users create their own category labels (generative, for IA discovery)
- **Closed sort**: Users sort into predefined categories (evaluative, for validating IA)
- **Hybrid**: Some categories predefined, users can create new ones
- Sample size: 15-20 for open, 30+ for closed (more quantitative)
- Analysis: similarity matrix, dendrogram, agreement score
- Tools: OptimalSort, UserZoom, physical cards

**Tree Testing (Reverse Card Sort)**
- Evaluate findability within an existing IA structure
- Users find items in a text-only tree (no visual design influence)
- Metrics: success rate, directness (first click correct path), time to completion
- Sample: 50+ participants for statistical reliability
- Run after card sorting, before wireframing

**Think-Aloud Protocol (Ericsson & Simon)**
- **Concurrent**: User verbalizes thoughts while performing tasks (real-time, but may alter behavior)
- **Retrospective**: User recalls thoughts after completion (less interference, but memory decay)
- Facilitator: minimal intervention, "keep talking" prompts only
- 5 users catch ~80% of usability issues (Nielsen & Landauer, but this is for severe issues; more complex products need more)

### Quantitative Methods

**Surveys**
- **Types**: Attitudinal (opinions, preferences), behavioral (reported actions)
- **Question design**: Avoid leading questions, double-barreled questions, loaded language
- **Scales**: Likert (agreement), semantic differential (bipolar adjectives), rating scales
- **Sample size**: 100+ for descriptive stats, 400+ for subgroup analysis
- **Response rate**: 5-30% typical for email; incentives help
- **Bias**: Self-selection, social desirability, acquiescence, recency

**A/B Testing**
- Compare two variants against a single metric (conversion, click-through, retention)
- **Requirements**: sufficient traffic (power analysis), random assignment, single variable change ideal
- **Statistical significance**: p < 0.05 (95% confidence) standard; watch for multiple comparison problem
- **Minimum Detectable Effect (MDE)**: smallest change worth detecting; drives sample size
- **Duration**: run for at least 1-2 full business cycles to account for day-of-week effects
- **Pitfalls**: peeking (checking results too early inflates false positive rate), novelty effects, Simpson's paradox
- **Multivariate testing**: test multiple variables simultaneously; requires much larger sample

**Analytics**
- **Behavioral**: Page views, bounce rate, session duration, funnel drop-off, heat maps, scroll depth, rage clicks
- **Tools**: Google Analytics 4, Mixpanel, Amplitude, Hotjar, FullStory, PostHog
- **Cohort analysis**: Group users by acquisition date, track retention over time
- **Funnel analysis**: Measure conversion at each step; identify biggest drop-off points
- **Event tracking**: Define meaningful events (not just page views) — sign_up, add_to_cart, checkout_complete

**Standard Metrics:**
- **SUS (System Usability Scale)**: 10-item questionnaire, score 0-100. Average ~68. Above 80.3 = A grade. Quick, validated, industry standard (Brooke, 1996). Alternating positive/negative items.
- **NPS (Net Promoter Score)**: "How likely to recommend? 0-10". Promoters (9-10) minus Detractors (0-6). Range -100 to +100. Controversial — single question, doesn't diagnose why.
- **CSAT (Customer Satisfaction)**: "How satisfied? 1-5". Simple, contextual (ask after specific interaction). % of 4-5 responses.
- **Task Success Rate**: Binary (completed/not) or graded (with/without errors)
- **Time on Task**: Measure efficiency. Geometric mean (log-normal distribution typical).
- **Error Rate**: Number/type of errors per task. Distinguish slips (execution) from mistakes (planning).

### Mixed Methods
- **Sequential**: Qual first (discover) then quant (validate), or quant first (identify patterns) then qual (explain why)
- **Concurrent**: Qual and quant simultaneously, triangulate findings
- **Triangulation**: Multiple data sources converge on same finding = higher confidence
- **Why mixed**: Quant tells you what/how much; qual tells you why/how. Neither alone is sufficient.

### Sample Size Guidelines
- **Usability testing**: 5-8 per round (iterative rounds more valuable than one large study)
- **Card sorting (open)**: 15-20; (closed): 30+
- **Tree testing**: 50+
- **Surveys**: 100+ minimum; 385 for 95% CI ±5% margin on a population
- **A/B tests**: Use power calculator; typically thousands to tens of thousands depending on baseline conversion and MDE
- **Interviews**: 12-20 for saturation in most domains; 6-12 for focused topics

### Statistical Significance
- **p-value**: Probability of observing result if null hypothesis is true. p < 0.05 = reject null.
- **Confidence interval**: Range likely containing true value. 95% CI standard.
- **Effect size**: Magnitude of difference (Cohen's d: 0.2 small, 0.5 medium, 0.8 large). Always report alongside p-value.
- **Power**: Probability of detecting a real effect (1 - beta). Target 0.80 minimum.
- **Bonferroni correction**: When running multiple tests, divide alpha by number of tests to control family-wise error rate.

### Nielsen's 10 Usability Heuristics (1994)
1. **Visibility of system status**: Keep users informed about what's happening (loading indicators, progress bars, success/error states)
2. **Match between system and real world**: Use users' language, follow real-world conventions, natural and logical order
3. **User control and freedom**: Undo, redo, cancel, escape hatches. Users make mistakes — let them recover easily.
4. **Consistency and standards**: Internal consistency (within product) and external consistency (platform conventions). Don't make users wonder if different words/actions mean the same thing.
5. **Error prevention**: Better than good error messages. Eliminate error-prone conditions or check and confirm before commitment. Constraints, defaults, confirmation dialogs.
6. **Recognition rather than recall**: Minimize memory load. Make options, actions, objects visible. Don't make users remember info across screens.
7. **Flexibility and efficiency of use**: Accelerators for experts (keyboard shortcuts, customization) invisible to novice users. Allow personalization.
8. **Aesthetic and minimalist design**: Every extra unit of information competes with relevant information. Dialogues should not contain irrelevant or rarely needed information.
9. **Help users recognize, diagnose, and recover from errors**: Error messages in plain language, precisely indicate the problem, constructively suggest a solution.
10. **Help and documentation**: Best if system needs no documentation, but provide searchable, task-focused, concise help when needed.

---

## 3. Information Architecture

### Mental Models vs. Conceptual Models
- **Mental model** (user's): Internal representation of how something works, formed from prior experience. Incomplete, inconsistent, evolving. Users don't read manuals — they form models through interaction.
- **Conceptual model** (designer's): The model we present to users through the interface. Goal: align conceptual model with user mental models.
- **System model** (engineer's): How it actually works. Should be hidden from users.
- **Gap**: When conceptual model diverges from mental model, usability suffers. Research (card sorting, interviews) reveals mental models.

### Site Maps & IA Structures
- **Hierarchical** (tree): Most common. Broad (flat) vs. deep (narrow). Flat is generally better (fewer clicks to content, but too flat = overwhelming choices per level).
- **Sequential** (linear): Wizards, onboarding flows, checkout processes.
- **Matrix**: Multiple navigation dimensions (e.g., by topic AND by audience).
- **Database/Faceted**: Content accessed via multiple attributes (e.g., e-commerce filters: price, color, size, brand).
- **Hub-and-spoke**: Central hub with spokes to sections (common in mobile apps — home screen as hub).

### Navigation Patterns
- **Global navigation**: Persistent across all pages (header, sidebar). Primary categories. Max 5-7 items (Miller's law applied).
- **Local navigation**: Section-specific sub-navigation. Tabs, sidebar within a section.
- **Contextual navigation**: Inline links, related content, "See also." Connects content associatively.
- **Breadcrumbs**: Location-based trail showing hierarchy position. Useful for deep sites. Not a primary navigation — supplementary.
- **Utility navigation**: Secondary actions (account, settings, help, language). Usually top-right.
- **Faceted navigation**: Filter/refine by multiple attributes simultaneously. Essential for large catalogs.
- **Mega menus**: Expose sub-categories in a large dropdown panel. Good for complex hierarchies.

### Search Design
- **Search box**: Prominent placement, wide enough to show query, magnifying glass icon standard
- **Autocomplete/suggest**: Show suggestions after 2-3 characters, max 5-8 suggestions, highlight matching text
- **Search results**: Show total count, sort options (relevance, date, popularity), snippets with query terms highlighted, filters/facets
- **No results**: Helpful — suggest alternatives, check spelling, broaden search, offer popular content
- **Scoped search**: Allow searching within a section vs. entire site
- **Search analytics**: Track queries (especially zero-result queries) to improve IA and content

### Taxonomy & Labeling
- **Taxonomy**: Classification scheme for content. Controlled vocabulary reduces ambiguity.
- **Labels**: Clear, concise, user-tested. Avoid jargon. Verb-based for actions ("Create report" not "Report creation").
- **Card sorting** validates taxonomy. **Tree testing** validates labels and hierarchy together.

### Foundational Laws

**Fitts's Law (1954)**
- Time to reach a target = f(distance to target, size of target)
- T = a + b × log2(1 + D/W) where D = distance, W = width
- **Implications**: Make important targets large and close to cursor/thumb. Edges and corners of screen are infinitely wide (on desktop — cursor stops there). Infinite-width targets: screen edges, corners, taskbar.
- **Mobile**: Prime thumb zone for one-handed use (bottom-center). Put primary actions there.

**Hick's Law (Hick, 1952; Hyman, 1953)**
- Decision time increases logarithmically with number of choices
- T = b × log2(n + 1) where n = number of equally probable choices
- **Implications**: Reduce choices at each level. Progressive disclosure. Categorize options. Highlight recommended option. Remove rarely used options to settings.
- **Caveat**: Applies to equally probable choices. If one option is clearly dominant, adding more doesn't slow down much.

**Miller's Law (1956)**
- Working memory capacity: 7 ± 2 chunks of information
- **Implications**: Limit nav items to ~5-7, chunk phone numbers, use progressive disclosure
- **Modern revision**: Cowan (2001) suggests 4 ± 1 is more accurate. Design conservatively.
- **Chunking**: Group related items to fit within working memory (e.g., phone: 852-1234-5678 not 85212345678)

---

## 4. Interaction Design

### Micro-Interactions (Saffer, 2013)
Four-part structure:
1. **Trigger**: What initiates it. User-initiated (click, swipe, voice) or system-initiated (notification, time-based, location-based)
2. **Rules**: What happens when triggered. The logic/behavior. Invisible to user but defines the interaction.
3. **Feedback**: How the system communicates what's happening. Visual (animation, color change), auditory (click sound), haptic (vibration). Must be immediate (< 100ms for direct manipulation feel).
4. **Loops & Modes**: What happens over time. Does behavior change with repeated use? Does it expire? Modes alter rules (e.g., edit mode vs. view mode).

Examples: Pull-to-refresh (trigger: pull gesture; rules: check for new data; feedback: spinner animation; loop: returns to idle), like button (trigger: tap; rules: toggle state, update count; feedback: heart animation + haptic; loop: persists state).

### Affordances (Gibson, 1979; Norman, 1988)
- **Gibson's affordance**: Possibilities for action that the environment offers, independent of perception. A chair affords sitting whether or not you perceive it.
- **Norman's perceived affordance**: What the user perceives as possible. A flat button that looks clickable has perceived affordance (even if not functional).
- **Anti-affordance**: Actively prevents action (e.g., a padlock icon signals "locked, can't edit")
- **Hidden affordance**: Action is possible but not signaled (e.g., swipe-to-delete with no visual cue until discovered)
- **False affordance**: Perceived action that isn't possible (e.g., text that looks like a link but isn't clickable — a UX failure)

### Signifiers (Norman, 2013 revision)
- Perceivable signals that indicate what actions are possible
- Buttons with shadows/depth (indicate "press me"), underlined text (indicate "link"), scrollbars (indicate more content), placeholder text in inputs (indicate "type here")
- Signifiers are what designers actually control; affordances are properties of objects. Design signifiers, not affordances.

### Constraints
- **Physical**: Shape limits use (USB-A only fits one way — USB-C fixed this)
- **Logical**: Greying out unavailable options. Disabled state until prerequisites met.
- **Cultural**: Red = stop/danger (in most cultures). Conventions vary by culture.
- **Semantic**: Meaning restricts use (a rearview mirror only makes sense facing backward)

### Mapping
- Relationship between controls and their effects
- **Natural mapping**: Spatial correspondence. Stovetop controls arranged like burners. Scroll direction matches content movement.
- **Good mapping**: Light switch position maps to light state (up = on). Volume slider left = quiet, right = loud.
- **Poor mapping**: Row of identical switches controlling different lights with no spatial correspondence.

### Feedback
- **Immediate** (< 100ms): Direct manipulation feel. Button press visual change.
- **Short** (100ms - 1s): Loading spinners, progress indication.
- **Long** (> 1s): Progress bars with percentage, estimated time remaining.
- **Modalities**: Visual (most common), auditory (alerts, success chime), haptic (vibration — mobile), combination (multimodal is most effective for critical feedback)
- **Absence of feedback is the worst feedback**: Users repeat actions, get confused, abandon tasks.

### Progressive Disclosure
- Show only essential information/options initially; reveal more on demand
- **Benefits**: Reduces cognitive load, simplifies initial experience, accommodates novice and expert
- **Implementation**: "Show more", expandable sections, advanced settings, contextual help, wizard flows
- **Risk**: If critical information is hidden too deep, users won't find it. Test discoverability.

### Direct Manipulation (Shneiderman, 1983)
- Objects visible and continuously represented
- Physical actions (pointing, clicking, dragging) instead of complex syntax
- Rapid, reversible, incremental operations
- Immediate visible feedback
- Examples: Drag-and-drop file management, pinch-to-zoom, drawing apps, WYSIWYG editors

### Error Prevention & Recovery
- **Prevention**: Constraints, confirmations, defaults, inline validation, undo-able actions, autosave
- **Types**: Slips (right intention, wrong action — typos, mis-clicks) vs. Mistakes (wrong intention — misunderstood model)
- **Slip prevention**: Larger targets, spacing between destructive actions, constrain input (date picker vs. free text)
- **Mistake prevention**: Clear labeling, preview before commit, good defaults, progressive disclosure
- **Recovery**: Undo (most powerful), redo, clear error messages (what happened + how to fix), don't clear form data on error, autosave drafts, trash/archive instead of permanent delete

---

## 5. Visual Design

### Gestalt Principles (Wertheimer, Koffka, Kohler — 1920s)

**Proximity**: Elements close together are perceived as a group. Most powerful grouping principle. Use spacing to create visual groups without borders/lines. Spacing between groups > spacing within groups.

**Similarity**: Elements sharing visual properties (color, shape, size, texture) are perceived as related. Use consistent styling for same-function elements. Break similarity intentionally to draw attention (the Von Restorff/isolation effect).

**Closure**: Mind completes incomplete shapes. Allows using minimal visual elements — users fill in gaps. Logos, icons exploit this. Reduces visual clutter.

**Continuity**: Eye follows smooth paths. Aligned elements perceived as related. Guides reading flow. Use alignment grids. Disrupting continuity draws attention.

**Figure-Ground**: Perception separates foreground from background. Ambiguity = confusion. Ensure clear hierarchy. Modals use dimmed background to establish figure-ground. Cards, shadows, contrast all establish this.

**Common Region**: Elements within a shared boundary are grouped. Cards, containers, bordered sections. More explicit than proximity alone.

**Common Fate**: Elements moving in the same direction/speed are grouped. Carousel items, animated list items.

### Color Theory

**Color Models:**
- **HSL** (Hue, Saturation, Lightness): Most intuitive for design. Hue = color wheel position (0-360). Saturation = vivid vs. grey (0-100%). Lightness = light vs. dark (0-100%).
- **HSB/HSV**: Similar but Brightness instead of Lightness. Preferred in some design tools.
- Build color palettes by varying S and L while keeping H consistent (monochromatic) or using complementary/analogous hue relationships.

**Color Systems in Design:**
- **Primary**: Brand color, main CTA
- **Secondary/Accent**: Supporting brand colors
- **Neutral**: Greys for text, backgrounds, borders. Build a 9-step grey scale.
- **Semantic**: Success (green), warning (amber/yellow), error (red), info (blue). These are near-universal conventions.
- **Surface/Background**: Layered surfaces for elevation (Material Design approach)

**WCAG 2.1 Contrast Requirements:**
- **AA (minimum)**: 4.5:1 for normal text, 3:1 for large text (18pt+ or 14pt+ bold), 3:1 for UI components and graphical objects
- **AAA (enhanced)**: 7:1 for normal text, 4.5:1 for large text
- Tools: WebAIM contrast checker, Stark plugin, Chrome DevTools accessibility audit
- **Never use color alone** to convey information (color-blind users). Always pair with icon, text, pattern, or position.

### Typography

**Hierarchy**: Establish 3-4 levels minimum (H1, H2, H3, body, caption). Each level must be visibly distinct. Use size, weight, color, spacing to differentiate.

**Type Scale**: Use a mathematical scale for consistent sizing. Common ratios:
- **Minor Third** (1.2): Subtle progression. Good for dense UIs.
- **Major Third** (1.25): Moderate. Good general purpose.
- **Perfect Fourth** (1.333): Strong contrast. Good for marketing/editorial.
- **Golden Ratio** (1.618): Dramatic. Headlines and hero sections.
- Base size: 16px (browser default, highly readable on screen)

**Measure (Line Length)**: 45-75 characters per line for body text. 66 characters ideal (Bringhurst). Too wide = eyes lose track. Too narrow = constant line breaks disrupt reading.

**Leading (Line Height)**: 1.4-1.6x font size for body text. Tighter (1.2-1.3) for headings. More leading needed for wider measure, smaller text, and sans-serif fonts.

**Tracking (Letter Spacing)**: Generally leave body text at default. Increase for all-caps text (+0.05-0.1em). Slight increase for small text (< 12px). Decrease for large headings (> 36px).

**Font Selection:**
- **Sans-serif**: Screen-optimized, modern feel. Inter, SF Pro, Roboto, Noto Sans (CJK support critical for HK market)
- **Serif**: Authority, editorial, luxury. Source Serif, Noto Serif, Georgia
- **Monospace**: Code, data, technical content. JetBrains Mono, SF Mono, Fira Code
- **Variable fonts**: Single file, multiple weights/widths. Reduces file size. Use `font-variation-settings`.
- Max 2 font families per project (one for headings, one for body). Use weight/size for variety.

### Grid Systems

**8pt Grid (8px base unit)**:
- All spacing, sizing, and positioning use multiples of 8: 8, 16, 24, 32, 40, 48...
- Why 8: Divisible by 2 and 4 (scales to half and quarter units), aligns well on most screen densities
- **4pt baseline grid**: Some systems use 4pt for tighter control. Text aligns to 4pt baseline.
- Nudge: 8px standard, 4px for fine adjustments

**12-Column Grid**:
- Divides layout into 12 equal columns with gutters
- Why 12: Divisible by 2, 3, 4, 6 — maximum flexibility
- **Column**: Content lives here
- **Gutter**: Space between columns (16px or 24px typical)
- **Margin**: Space outside the grid (varies by breakpoint)
- Responsive: Content spans different column counts at different breakpoints (e.g., 12 cols mobile = full width, 6 cols tablet = half, 4 cols desktop = third)

### Whitespace
- **Macro whitespace**: Space between major sections, margins, padding around content blocks
- **Micro whitespace**: Space between lines, letters, list items, form fields
- Whitespace is not "empty" — it's an active design element that creates breathing room, hierarchy, and focus
- Luxury/premium brands use generous whitespace. Dense UIs (dashboards, tools) use less but still need rhythm.
- Consistent spacing scale (8, 16, 24, 32, 48, 64, 96) prevents arbitrary spacing decisions

### Visual Hierarchy
- **Size**: Larger = more important
- **Weight**: Bolder = more important
- **Color**: Higher contrast / saturated color = more important. Muted = secondary.
- **Position**: Top-left (LTR languages) gets seen first. Above the fold gets more attention.
- **Spacing**: Isolated elements draw attention (Von Restorff effect)
- **Depth**: Elevated elements (shadows, overlays) appear closer and more important

### Reading Patterns (Eye-Tracking Research)
- **F-Pattern** (Nielsen, 2006): Text-heavy pages. Users scan horizontally at top, then down the left side, with shorter horizontal scans. Place key content in the F-zone. Left-align important elements.
- **Z-Pattern**: Landing pages, minimal content. Eye moves: top-left → top-right → diagonal to bottom-left → bottom-right. Place logo top-left, CTA top-right, key message along diagonal, final CTA bottom-right.
- **Layer-cake pattern**: Headings/subheadings scanned, body text skipped. Make headings descriptive and front-loaded.
- **Spotted pattern**: Users scan for specific targets (links, buttons, numbers). Use visual distinctiveness for scannable elements.

---

## 6. Design Systems

### Atomic Design (Brad Frost, 2013)
Five levels of increasing complexity:

1. **Atoms**: Smallest indivisible UI elements. Button, input field, label, icon, color swatch, typography token. Atoms correspond to HTML elements.
2. **Molecules**: Simple groups of atoms functioning together. Search form (input atom + button atom + label atom), nav item (icon + text), form field (label + input + helper text + error message).
3. **Organisms**: Complex components made of molecule/atom groups. Header (logo + nav items + search form + user menu), card grid, form section, data table.
4. **Templates**: Page-level layout structures with placeholder content. Define content choreography, grid usage, component placement. Clients/stakeholders review structure here.
5. **Pages**: Templates with real content. Test with realistic data — edge cases (long names, missing images, empty states, error states). This is where design meets reality.

### Design Tokens
Abstract, platform-agnostic design decisions stored as key-value pairs:

**Token Categories:**
- **Color**: `color-primary-500: #2563EB`, `color-surface-default: #FFFFFF`, `color-text-secondary: #6B7280`
- **Spacing**: `space-xs: 4px`, `space-sm: 8px`, `space-md: 16px`, `space-lg: 24px`, `space-xl: 32px`
- **Typography**: `font-size-body: 16px`, `font-weight-bold: 700`, `line-height-normal: 1.5`, `font-family-sans: 'Inter', sans-serif`
- **Elevation/Shadow**: `shadow-sm: 0 1px 2px rgba(0,0,0,0.05)`, `shadow-md: 0 4px 6px rgba(0,0,0,0.1)`
- **Border radius**: `radius-sm: 4px`, `radius-md: 8px`, `radius-full: 9999px`
- **Motion**: `duration-fast: 150ms`, `duration-normal: 300ms`, `easing-default: cubic-bezier(0.4, 0, 0.2, 1)`

**Token Tiers:**
- **Global tokens** (reference): Raw values. `blue-500: #2563EB`
- **Alias tokens** (semantic): Purpose-based. `color-action-primary: {blue-500}`, `color-feedback-error: {red-500}`
- **Component tokens** (scoped): Component-specific. `button-primary-bg: {color-action-primary}`

**Token Pipeline**: Figma → token JSON (Style Dictionary / Tokens Studio) → platform-specific outputs (CSS custom properties, Swift, Kotlin, Tailwind config)

### Component API Design
- **Props**: Clearly named, typed, with sensible defaults. `variant`, `size`, `disabled`, `loading`, `onClick`.
- **Composition**: Favor compound components over mega-props. `<Select><Select.Option>` not `<Select options={[...]}>`
- **Polymorphism**: `as` or `component` prop for rendering as different elements. A `Button` rendered as `<a>` for links.
- **Controlled vs. Uncontrolled**: Support both patterns. Default to uncontrolled with option to control.
- **Accessibility built-in**: Components must be accessible by default (correct ARIA roles, keyboard handling, focus management). Not optional.
- **Slots/Render props**: Allow customization without breaking encapsulation. `startIcon`, `endIcon`, `prefix`, `suffix`.

### Documentation & Tooling
- **Storybook**: Component development environment. Stories = visual test cases for each state (default, hover, active, disabled, error, loading, responsive). Interactive controls for props. Accessibility addon for automated a11y checks. Visual regression with Chromatic.
- **Figma components**: Mirror code components 1:1. Use auto-layout (≈ flexbox), component properties, variants, boolean properties. Maintain design-code parity.
- **Versioning**: Semantic versioning (MAJOR.MINOR.PATCH). Breaking changes = major. New features = minor. Fixes = patch. Changelog for every release. Migration guides for breaking changes.
- **Adoption metrics**: Track component usage, custom overrides (design debt signal), consistency scores across products.

---

## 7. Mobile Design

### iOS HIG vs. Material Design 3

| Aspect | iOS (HIG) | Android (Material 3) |
|---|---|---|
| **Navigation** | Tab bar (bottom, max 5), Navigation bar (top, back + title) | Bottom nav (3-5), Navigation drawer (hamburger), Top app bar |
| **Typography** | SF Pro, Dynamic Type (11-34pt), 11 text styles | Roboto, Material type scale, 15 styles (display, headline, title, body, label) |
| **Shape** | Rounded rectangles (continuous corners / squircle) | Shape theme (small, medium, large, extra-large) with customizable corner radius |
| **Color** | System colors adapt to light/dark mode, tint color | Material You: dynamic color from wallpaper, tonal palettes |
| **Elevation** | Subtle, blur-based (vibrancy, materials) | Shadow-based elevation system (0-5 levels), tonal elevation (color shift) |
| **Haptics** | UIImpactFeedbackGenerator (light/medium/heavy), UINotificationFeedbackGenerator | Haptic feedback API, less standardized across OEMs |
| **Lists** | UITableView patterns, swipe actions, grouped/inset grouped | LazyColumn, swipe-to-dismiss, expandable lists |
| **Modals** | Sheets (`.sheet`, `.fullScreenCover`), page sheets pull down to dismiss | Bottom sheets, dialogs, full-screen dialogs |
| **Icons** | SF Symbols (5000+, variable weight/scale/color) | Material Symbols (2500+, variable fill/weight/grade/size) |

### Touch Targets
- **iOS**: Minimum 44 x 44 points (Apple HIG). Points ≠ pixels. 1pt = 2px on Retina, 3px on Super Retina.
- **Android**: Minimum 48 x 48 dp (Material Design). 1dp = 1px at 160dpi.
- **WCAG 2.2**: Level AA requires 24 x 24 CSS pixels minimum target size (Target Size criterion 2.5.8).
- **Best practice**: Visual element can be smaller than touch target. Use padding to increase hit area. Space between targets to prevent accidental taps.

### Bottom Navigation
- 3-5 items. If > 5, use "More" tab or navigation drawer.
- Active state: icon + label (always show labels — icons alone are ambiguous)
- iOS: Tab bar at very bottom, below safe area. Tinted icon + label for selected.
- Android: Navigation bar at bottom. Indicator pill on selected item (M3). Optional: FAB integrated in nav bar.
- **Avoid**: Hiding bottom nav on scroll (disorienting), using bottom nav for less than 3 destinations, nested tab bars.

### Gesture Patterns
- **Swipe**: Horizontal for navigation/actions (swipe to delete, swipe between tabs/pages). Keep discoverable — provide visual hints.
- **Pull-to-refresh**: Pull down from top of scrollable content. Standard for feeds/lists. Provide haptic feedback + animation.
- **Long press**: Context menus (iOS), drag-to-reorder. Secondary action — never the only way to access important features.
- **Pinch**: Zoom in/out (maps, images, documents)
- **Edge swipe**: Back navigation (iOS: swipe from left edge). Don't override this — users depend on it.
- **Double tap**: Zoom, like (Instagram pattern). Not discoverable — use as shortcut only.

### Safe Areas
- **iOS**: Account for Dynamic Island/notch (top), home indicator (bottom), rounded corners. Use `safeAreaInsets` / `SafeAreaView` in React Native. Never place interactive elements in unsafe areas.
- **Android**: Cutouts (notch/punch-hole), navigation bar (gesture or button), status bar. Use `WindowInsets` API.
- **Landscape**: Safe areas change significantly. Left/right safe areas for notch in landscape.

### Adaptive Layouts
- **Compact** (phone portrait): Single column, full-width components, bottom navigation
- **Medium** (phone landscape, small tablet): Two-column possible, navigation rail (left side)
- **Expanded** (tablet, desktop): Multi-column, master-detail, navigation drawer persistent
- **iOS**: Size classes (compact/regular width × compact/regular height). Use `@Environment(\.horizontalSizeClass)`.
- **Android**: Window size classes (compact/medium/expanded). Use `WindowSizeClass` in Compose.

---

## 8. Responsive Design

### Breakpoints
Common breakpoints (mobile-first):
```
320px  — Small phones (iPhone SE)
375px  — Standard phones
428px  — Large phones (iPhone Pro Max)
768px  — Tablets portrait
1024px — Tablets landscape / small laptops
1280px — Laptops
1440px — Large desktops
1920px — Full HD monitors
```
- **Don't design for devices, design for content**: Breakpoints should be where your content breaks, not at arbitrary device widths.
- **Mobile-first**: Start with smallest layout, add complexity at wider breakpoints. `min-width` media queries.

### Fluid Grids
- Percentage-based widths instead of fixed pixels
- CSS Grid + Flexbox: Modern layout tools. Grid for 2D layouts, Flexbox for 1D (row or column).
- `fr` units in CSS Grid for proportional sizing
- `max-width` with `margin: 0 auto` for content containers (typically 1200-1440px max)

### Container Queries
- Style components based on their container size, not viewport size
- `@container (min-width: 400px) { ... }`
- Enables truly modular, context-aware components
- A card component adapts whether it's in a sidebar (narrow) or main content (wide)
- Supported in all modern browsers (2023+)

### Responsive Images
- **`srcset` + `sizes`**: Browser selects optimal image based on viewport width and pixel density
  ```html
  <img srcset="small.jpg 400w, medium.jpg 800w, large.jpg 1200w"
       sizes="(max-width: 600px) 100vw, (max-width: 1200px) 50vw, 33vw"
       src="medium.jpg" alt="Description">
  ```
- **`<picture>`**: Art direction — different crops/images at different breakpoints
  ```html
  <picture>
    <source media="(min-width: 1024px)" srcset="hero-wide.jpg">
    <source media="(min-width: 768px)" srcset="hero-medium.jpg">
    <img src="hero-mobile.jpg" alt="Description">
  </picture>
  ```
- **Formats**: WebP (30% smaller than JPEG), AVIF (50% smaller), fallback to JPEG/PNG
- **Lazy loading**: `loading="lazy"` for below-fold images. Never lazy-load above-fold/LCP image.

### Content Choreography
- Content reflows at breakpoints: reorder, hide, reveal, transform
- Priority: Decide what content is most important at each breakpoint
- **Patterns**: Stack (columns → single column), reflow (grid items rearrange), toggle (show/hide sections), off-canvas (sidebar becomes drawer)
- Use CSS `order` property or different grid-template-areas per breakpoint

### Responsive Typography
- **`clamp()`**: `font-size: clamp(1rem, 0.5rem + 2vw, 2rem)` — minimum, preferred (fluid), maximum
- **Fluid type scale**: Font size grows proportionally with viewport. Prevents text from being too small on mobile or too large on desktop.
- **`rem` units**: Relative to root font size. Respects user browser settings. Always use rem, never px for font-size.
- **Viewport units for headings**: `font-size: clamp(2rem, 5vw, 4rem)` for hero text that scales dramatically
- **Line length**: Use `max-width: 65ch` on text containers to maintain readable measure at any viewport width

---

## 9. Accessibility (a11y)

### WCAG 2.1 / 2.2 Conformance Levels
- **Level A** (minimum): Basic accessibility. Alt text, keyboard operable, no seizure-inducing content, page titles.
- **Level AA** (standard target): Contrast 4.5:1, resize to 200%, captions for video, consistent navigation, error identification. **This is the legal standard in most jurisdictions.**
- **Level AAA** (enhanced): Contrast 7:1, sign language for video, no timing, reading level, pronunciation. Aspirational — not typically required across entire site.

**WCAG 2.2 Additions (2023):**
- **2.4.11 Focus Not Obscured (AA)**: Focused element not entirely hidden by sticky headers/footers/modals
- **2.4.12 Focus Not Obscured Enhanced (AAA)**: Focused element not even partially hidden
- **2.4.13 Focus Appearance (AAA)**: Minimum size and contrast for focus indicators
- **2.5.7 Dragging Movements (AA)**: Drag operations must have a non-dragging alternative (click/tap)
- **2.5.8 Target Size Minimum (AA)**: 24x24 CSS pixels minimum, with exceptions
- **3.2.6 Consistent Help (A)**: Help mechanisms in consistent location across pages
- **3.3.7 Redundant Entry (A)**: Don't ask for the same info twice in a process
- **3.3.8 Accessible Authentication Minimum (AA)**: No cognitive function test for auth (allow paste in password fields, support password managers, passkeys)

### ARIA (Accessible Rich Internet Applications)

**Roles** — define what an element is:
- Landmark roles: `banner`, `navigation`, `main`, `complementary`, `contentinfo`, `search`, `form`, `region`
- Widget roles: `button`, `checkbox`, `dialog`, `menu`, `menuitem`, `tab`, `tabpanel`, `slider`, `switch`, `alert`, `alertdialog`, `tooltip`
- **First rule of ARIA**: Don't use ARIA if native HTML will do. `<button>` over `<div role="button">`. Native elements have built-in keyboard handling, focus management, and screen reader semantics.

**States & Properties:**
- `aria-expanded="true|false"` — collapsible sections, menus
- `aria-selected="true|false"` — tabs, list items
- `aria-hidden="true"` — hide from screen readers (decorative elements, duplicated content)
- `aria-live="polite|assertive"` — dynamic content announcements. `polite` waits for pause; `assertive` interrupts.
- `aria-label` — accessible name when no visible text (icon buttons)
- `aria-labelledby` — references another element's text as label
- `aria-describedby` — references supplementary description (help text, error messages)
- `aria-invalid="true"` — marks form field as invalid
- `aria-required="true"` — marks required field (prefer HTML `required` attribute)
- `aria-current="page|step|location|date|true"` — current item in a set (current page in nav)

### Keyboard Navigation
- **Tab order**: Logical, follows visual layout. Use semantic HTML structure. `tabindex="0"` adds to tab order, `tabindex="-1"` makes focusable via script only, never use positive `tabindex` values.
- **Focus indicators**: Visible, high contrast. Never `outline: none` without an alternative. Custom focus styles: at least 2px solid with 3:1 contrast against adjacent colors.
- **Focus trapping**: In modals/dialogs, tab cycles within the modal. Focus returns to trigger element on close.
- **Skip links**: "Skip to main content" link as first focusable element. Visible on focus.
- **Common key patterns**: Enter/Space to activate buttons, Escape to close modals, Arrow keys for menus/tabs/radio groups, Home/End for first/last item.

### Screen Reader Patterns

**Landmarks**: `<header>`, `<nav>`, `<main>`, `<aside>`, `<footer>` map to ARIA landmarks automatically. Screen reader users navigate by landmarks (like sighted users scan layout).

**Live Regions**: `aria-live` for dynamic content (chat messages, form validation, notifications, search results count).
- `polite`: Announced after current speech. Use for non-urgent updates.
- `assertive`: Interrupts current speech. Use for errors, urgent alerts only.
- `role="status"` implies `aria-live="polite"`. `role="alert"` implies `aria-live="assertive"`.

**Heading Structure**: Must be hierarchical (h1 → h2 → h3, no skipping levels). One `<h1>` per page. Screen reader users navigate by heading level. ~67% of screen reader users navigate by headings.

**Form Patterns**: Label every input (`<label for="id">`). Group related fields with `<fieldset>` + `<legend>`. Error messages linked via `aria-describedby`. Announce errors with live region.

### Color Blindness
- ~8% of males, ~0.5% of females affected
- **Types**: Deuteranopia (red-green, most common), protanopia (red-green), tritanopia (blue-yellow), achromatopsia (total color blindness, rare)
- **Design rules**: Never use color alone. Add icons, patterns, text labels, position. Test with simulation tools (Sim Daltonism, Chrome DevTools emulation).
- **Safe palette combinations**: Blue + orange, blue + red (with sufficient luminance difference), avoid red vs. green without additional differentiation

### Motion Sensitivity
- **`prefers-reduced-motion`**: Media query. Users who enable "Reduce Motion" in OS settings.
  ```css
  @media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
      animation-duration: 0.01ms !important;
      transition-duration: 0.01ms !important;
    }
  }
  ```
- Respect it by: removing parallax, auto-playing video, large-scale motion. Keep essential transitions (opacity fades) but remove decorative animation.
- **Vestibular disorders**: Large moving areas, zoom animations, and parallax can cause dizziness, nausea, disorientation.

### Cognitive Accessibility
- **Clear language**: Plain language, short sentences, avoid jargon. Reading level: target 8th grade for general public.
- **Consistent layout**: Navigation and page structure predictable across the site.
- **Error prevention**: Confirmation dialogs for destructive actions, input masks, helpful defaults.
- **Time**: Extend or remove time limits. Allow users to save progress.
- **Cognitive load**: Reduce extraneous information. Progressive disclosure. Break complex tasks into steps.
- **COGA (Cognitive and Learning Disabilities Accessibility)**: W3C guidance. Support personalization, adaptable content, clear purpose.

---

## 10. Animation & Motion Design

### 12 Principles of Animation (Disney, 1981)
Applied to UI:
1. **Squash and stretch**: Elements compress/expand (button press, loading dots). Conveys weight and elasticity.
2. **Anticipation**: Small reverse motion before main action (button slightly shrinks before bouncing up). Prepares user for change.
3. **Staging**: Draw attention to the important action. Dim background, spotlight element, use motion to guide focus.
4. **Straight ahead / Pose to pose**: In UI, typically pose-to-pose (define start and end states, let easing handle between).
5. **Follow-through and overlapping action**: Different parts resolve at different rates. List items stagger in. Secondary elements catch up.
6. **Slow in / Slow out**: Easing. Objects accelerate and decelerate naturally. Don't use linear easing for UI (feels robotic).
7. **Arc**: Natural motion follows curved paths, not straight lines (except for purely mechanical movements).
8. **Secondary action**: Supporting animation that reinforces primary action without distracting (confetti on success, ripple on touch).
9. **Timing**: Duration determines weight and personality. 150-300ms for most UI transitions. < 100ms feels instant. > 500ms feels sluggish.
10. **Exaggeration**: Amplify motion for clarity (element bounces past target then settles). Use sparingly in UI.
11. **Solid drawing**: 3D consistency. In UI: consistent shadows, perspective, depth.
12. **Appeal**: Personality. Micro-interactions that delight without distracting. Aligned with brand personality.

### Easing Curves
- **Linear**: Constant speed. Avoid for most UI (feels unnatural). OK for progress bars, continuous rotation.
- **Ease-in**: Starts slow, accelerates. Use for elements leaving the screen (exits).
- **Ease-out**: Starts fast, decelerates. Use for elements entering the screen (entrances). Most common UI easing.
- **Ease-in-out**: Slow start, fast middle, slow end. Use for elements moving between two on-screen positions.
- **Spring physics**: `spring(damping, stiffness)`. More natural feel. Used by iOS system animations, Framer Motion. Parameters: mass, stiffness, damping.
- **Cubic-bezier**: Custom curves. `cubic-bezier(x1, y1, x2, y2)`. Standard Material: `cubic-bezier(0.4, 0, 0.2, 1)` (standard), `cubic-bezier(0, 0, 0.2, 1)` (deceleration), `cubic-bezier(0.4, 0, 1, 1)` (acceleration).

### Purposeful Motion Categories
- **Feedback**: Confirm user action succeeded. Button press, toggle switch, checkbox check. Immediate (< 100ms delay).
- **Orientation**: Help users understand spatial relationships. Page transitions, navigation, hierarchy changes. Where did I come from? Where am I going?
- **Focus/Attention**: Guide user to important changes. Notification badges, error shake, pulse animation on new content.
- **Delight**: Brand personality, emotional engagement. Success celebrations, empty state illustrations, loading character animations. Use sparingly — delight must never impede function.

### FLIP Technique (Paul Lewis)
High-performance animation technique:
1. **F**irst: Record element's initial position/size
2. **L**ast: Move element to final position (instantly, no animation)
3. **I**nvert: Calculate difference and apply inverse transform (element appears to be in original position)
4. **P**lay: Remove inverse transform with animation (element animates to final position)

Why: Transforms and opacity are GPU-composited (no layout/paint). FLIP lets you animate layout-triggering properties (width, height, top, left) using only transforms.

### Performance
- **Compositor-only properties**: `transform` and `opacity` can be animated on the GPU without triggering layout or paint. Always prefer these.
- **`will-change`**: `will-change: transform` promotes element to its own compositor layer. Use sparingly — each layer consumes memory. Remove when animation completes.
- **Layout thrashing**: Avoid animating `width`, `height`, `top`, `left`, `margin`, `padding` — these trigger layout recalculation every frame.
- **60fps target**: Each frame = 16.67ms budget. Animation logic must complete within this.
- **`requestAnimationFrame`**: Always use for JS animations. Syncs with browser's render cycle.

### Animation Libraries
- **CSS Transitions/Animations**: Simple state changes, hover effects. Best performance, no JS needed.
- **Framer Motion** (React): Declarative, spring physics, layout animations, AnimatePresence for exit animations. `<motion.div animate={{ opacity: 1 }} />`. Best DX for React.
- **GSAP** (GreenSock): Most powerful. Timeline-based, complex sequences, ScrollTrigger for scroll-linked animations. Framework-agnostic. Best for complex/marketing animations.
- **Lottie**: After Effects → JSON → web/mobile. Vector-based, small file size. Bodymovin plugin exports. `lottie-react`, `lottie-react-native`.
- **React Native Animated/Reanimated**: Native thread animations. Reanimated 3 uses worklets on UI thread for 60fps. `useAnimatedStyle`, `withSpring`, `withTiming`.

---

## 11. Data Visualization

### Chart Selection (Abela Framework — "Chart Chooser")
Choose based on what you want to show:

**Comparison:**
- Among items: Bar chart (horizontal for many items/long labels), grouped bar, dot plot
- Over time: Line chart (continuous data), bar chart (discrete periods), slope chart (two time points)

**Composition:**
- Static: Stacked bar, pie/donut (max 5 slices, use with caution — humans are bad at judging angles), treemap, waffle chart
- Over time: Stacked area, stacked bar over time, 100% stacked (proportional)

**Distribution:**
- Single variable: Histogram, box plot, violin plot, density plot
- Two variables: Scatter plot, 2D density, hexbin
- Multi-variable: Heatmap, parallel coordinates

**Relationship:**
- Two variables: Scatter plot (with optional size = bubble chart, color = third variable)
- Three+ variables: Bubble chart, scatter matrix, parallel coordinates

**Spatial:**
- Choropleth map, dot density map, flow map, heat map

### Visual Encoding (Cleveland & McGill hierarchy, most to least accurate)
1. **Position on common scale** — most accurate (bar chart, dot plot)
2. **Position on non-aligned scale** — (small multiples)
3. **Length** — (bar chart)
4. **Angle/Slope** — (pie chart — this is why pie charts are inferior to bars)
5. **Area** — (bubble chart, treemap)
6. **Volume** — (3D charts — almost always a bad idea)
7. **Color saturation/hue** — least accurate for quantitative data, fine for categorical

### Tufte's Principles (Edward Tufte)
- **Data-ink ratio**: Maximize the proportion of ink devoted to data. Remove non-data elements. Every drop of ink should present new information.
  ```
  Data-ink ratio = data-ink / total ink
  ```
  Remove gridlines, borders, backgrounds, 3D effects, redundant labels.
- **Chartjunk**: Decorative, non-informative elements. Moiré patterns, heavy gridlines, unnecessary 3D, clip art, gradient fills. Eliminate ruthlessly.
- **Lie factor**: `Lie Factor = Size of effect in graphic / Size of effect in data`. Should be close to 1.0. Common violation: truncated Y-axis, inconsistent scales, area/volume scaling errors.
- **Small multiples**: Same chart repeated for different categories/time periods. Enables comparison. Consistent scales across all multiples.
- **Sparklines**: Small, intense, word-sized graphics. Inline with text. No axes, no labels. Pure data. "Data words."
- **High data density**: Show as much data as possible in smallest reasonable space. Avoid "big empty charts."

### Dashboard Design
- **Information hierarchy**: Most important KPIs at top. Summary → detail (overview first, zoom and filter, details on demand — Shneiderman's mantra).
- **Layout**: F-pattern scanning. Top-left = most important metric. Group related metrics. Use consistent card sizes.
- **Filtering**: Global filters at top (date range, segment). Local filters per widget. Show active filter state clearly.
- **Real-time considerations**: Indicate data freshness. Don't auto-refresh entire dashboard (disorienting). Highlight changes.
- **Comparison**: Show trend/change, not just current value. "Revenue: $50K (+12% vs last month)" is more useful than "Revenue: $50K".
- **Empty/error states**: Dashboard with no data or loading errors must still be usable and informative.
- **Responsive dashboards**: Cards reflow. Prioritize which cards show at which breakpoints. Allow user customization (drag/drop, show/hide widgets).

### Accessibility in Data Visualization
- **Alt text**: Every chart needs descriptive alt text summarizing the key insight ("Sales increased 40% from Jan to Mar, with the steepest growth in February").
- **Color**: Don't rely on color alone. Use patterns, labels, direct annotation. Test with color blindness simulators.
- **Contrast**: Data elements against background must meet contrast requirements. Thin lines need higher contrast.
- **Keyboard**: Interactive charts must be keyboard navigable. Data points focusable. Values announced by screen reader.
- **Table fallback**: Provide data table alternative for complex charts. Screen readers can navigate tables but not SVG charts.
- **Text descriptions**: For complex visualizations, provide a text summary of key insights.

### Tooling
- **D3.js**: Low-level, maximum flexibility. SVG/Canvas/WebGL. Steep learning curve. Use for custom, novel visualizations. Not a charting library — a data visualization grammar.
- **Recharts**: React + D3. Declarative, composable components. Good for standard charts in React apps. `<LineChart><Line dataKey="value" /></LineChart>`.
- **Nivo**: React + D3. More chart types than Recharts, beautiful defaults, responsive, supports server-side rendering.
- **Chart.js**: Canvas-based, simpler API, good performance with large datasets, less customizable than D3.
- **Observable Plot**: D3 team's high-level charting API. Concise grammar. Good for exploration.
- **Apache ECharts**: Feature-rich, great for dashboards, strong CJK/i18n support (relevant for HK market).

---

## 12. Psychology in Design

### Cognitive Load Theory (Sweller, 1988)
Three types of cognitive load (total must stay within working memory capacity):

- **Intrinsic load**: Inherent complexity of the task itself. Can't be eliminated but can be managed through chunking, sequencing, scaffolding. A tax return is inherently complex.
- **Extraneous load**: Unnecessary load imposed by poor design. CAN and SHOULD be eliminated. Confusing navigation, inconsistent layouts, unnecessary animations, jargon. This is what UX design reduces.
- **Germane load**: Productive load spent forming mental models and schemas. The "good" cognitive work. Enhance this through clear conceptual models, progressive complexity, well-structured information.

**Design implications**: Minimize extraneous load (simplify UI, remove distractions), manage intrinsic load (break complex tasks into steps, provide defaults), maximize germane load (use familiar patterns, consistent mental models).

### Dual Process Theory (Kahneman, System 1 / System 2)
- **System 1**: Fast, automatic, intuitive, low effort, pattern-matching, emotional. Handles ~95% of decisions. Drives impulse purchases, first impressions, habitual interactions.
- **System 2**: Slow, deliberate, analytical, high effort, logical. Activated for complex decisions, unfamiliar situations, error detection.

**Design for System 1**: Clear affordances, familiar patterns, strong visual hierarchy, minimal choices, recognition over recall. Landing pages, CTAs, onboarding.
**Design for System 2**: Comparison tables, detailed specifications, reviews, calculators. Complex purchases, configuration, settings.
**Transition**: Don't force System 2 thinking when System 1 is appropriate (don't over-complicate checkout). Don't rely on System 1 when System 2 is needed (financial decisions should slow users down).

### Cognitive Biases in UX

**Anchoring**: First piece of information disproportionately influences judgment. "Was $99, now $49" — the $99 is the anchor. Pricing pages: show expensive plan first. Default selections act as anchors.

**Social Proof**: People follow what others do, especially under uncertainty. Reviews, ratings, "X people bought this", testimonials, "most popular" badges, user counts. More effective when the social proof comes from similar users.

**Scarcity**: Limited availability increases perceived value. "Only 3 left in stock", countdown timers, limited edition, waitlists. Powerful but easily abused — must be genuine. See dark patterns section.

**Loss Aversion** (Kahneman & Tversky): Losses feel ~2x more painful than equivalent gains feel good. Frame outcomes as losses avoided rather than gains. "Don't miss out" > "You could save." Trial periods work because canceling feels like a loss. Free trials with credit card required exploit this.

**Status Quo Bias / Default Effect**: People tend to stick with the current option. Defaults are enormously powerful. Choose defaults wisely — they are de facto decisions for most users. Opt-out > opt-in for desired behaviors (ethically).

**Peak-End Rule**: Experiences are judged by their peak moment and their ending, not the average. Invest in: (1) a delightful peak moment and (2) a strong ending. A frustrating middle is forgiven if the peak and end are good.

### Persuasive Design: Fogg Behavior Model (B = MAP)
Behavior occurs when Motivation, Ability, and Prompt converge simultaneously:

- **Motivation**: Pleasure/pain, hope/fear, social acceptance/rejection. Design can increase motivation through social proof, storytelling, progress visualization, rewards.
- **Ability**: How easy it is. Simplify the action. Reduce steps, time, cognitive effort, money, social deviance, non-routine behavior. This is where UX design has the most impact.
- **Prompt**: The trigger. Call to action, notification, email, physical cue. Well-designed prompts at the right moment. Hot triggers (actionable now) vs. cold triggers (noticed but not actionable yet).

**Key insight**: If motivation is low, make the behavior extremely easy. If the behavior is hard, increase motivation significantly. The prompt must come when both M and A are sufficient.

### Dark Patterns (Awareness)
Named by Harry Brignull. Deceptive UX patterns that trick users:

- **Confirmshaming**: Opt-out text that guilts users ("No thanks, I don't want to save money")
- **Roach motel**: Easy to sign up, impossibly hard to cancel
- **Hidden costs**: Fees revealed only at final checkout step
- **Forced continuity**: Free trial silently converts to paid subscription
- **Misdirection**: Visual design draws attention away from unfavorable options
- **Bait and switch**: User intends one action, different thing happens
- **Trick questions**: Confusing double-negatives on opt-in/out checkboxes
- **Sneak into basket**: Items pre-added to cart
- **Privacy zuckering**: Confusing settings that expose more data than intended
- **Disguised ads**: Ads that look like content or navigation

**Our stance**: Know these patterns to recognize and prevent them, never to implement them. Dark patterns erode trust, increase support costs, invite regulation (EU Digital Services Act, California CCPA, FTC enforcement), and are ethically indefensible.

---

## 13. Design for AI

### Explainability in UI
- **Why this recommendation?**: Always offer an explanation. "Because you watched X" (Netflix), "Based on your purchase history" (Amazon).
- **Transparency levels**: Summary explanation (most users), detailed explanation (power users), technical explanation (developers/auditors).
- **Model cards**: Document model capabilities, limitations, training data, known biases. Not just for ML engineers — simplified versions for end users.

### Confidence Indicators
- Display confidence level when AI is uncertain. "I'm 85% confident this is a cat."
- **Don't show raw probabilities** to general users — use natural language or visual indicators (high/medium/low, green/yellow/red).
- **Threshold design**: Below confidence threshold → ask for human input rather than presenting low-confidence result as fact.
- Allow users to see and correct AI outputs. "Did I get this right?" feedback loops.

### Progressive Trust
- Start with low-stakes AI actions. Let users verify AI outputs before trusting them.
- **Stages**: Suggestion → Preview → Auto-apply with undo → Fully autonomous
- Earn trust through demonstrated accuracy. Don't jump to automation before users trust the system.
- Provide an easy way to fall back to manual control at any stage.

### Error Correction
- AI will be wrong. Design for graceful failure.
- Make corrections easy: edit in place, reject and redo, provide explicit feedback ("This is wrong because...")
- **Feedback loop**: Corrections should improve future results. Tell users their corrections matter.
- Never make it seem like the AI's decision is final or unquestionable.

### Human-in-the-Loop (HITL)
- Design checkpoints where humans review/approve AI decisions before execution
- Critical for: Medical diagnosis, financial decisions, content moderation, hiring/HR decisions
- **Automation spectrum**: Full manual → AI assists human → Human reviews AI → AI acts, human monitors → Full automation
- Each step requires different UI: suggestion UI, confirmation UI, override UI, monitoring dashboard

### Prompt Design (LLM Interfaces)
- Guide users toward effective prompts. Examples, templates, autocomplete.
- Show what the model can and cannot do. Set expectations explicitly.
- **Conversation UI**: Chat is not always the best interface. Sometimes structured forms, sliders, or direct manipulation are better for AI input.
- **Context management**: Show the AI what context it has. Let users add/remove context. Transparency about what informs the response.

### Adaptive Interfaces
- UI that adapts based on user behavior, preferences, or AI analysis
- **Risk**: Unpredictable interfaces violate consistency heuristic. Users lose orientation.
- **Safe adaptations**: Content personalization, smart defaults, predictive text, feature recommendations based on usage patterns
- **Dangerous adaptations**: Moving navigation items, changing UI layout unexpectedly, hiding features the system "thinks" users don't need
- Always allow users to revert to default/standard interface

---

## 14. Design Ops

### Design Critique
- **Structured format**: Presenter shares context (goals, constraints, where feedback is needed), reviewers give specific feedback, discuss, align on next steps.
- **Critique vs. feedback**: Critique evaluates against goals/heuristics. "Does this achieve the goal of reducing drop-off?" vs. "I don't like the blue."
- **Methods**: Silent critique (sticky notes first, then discuss), round-robin (each person speaks), facilitated (neutral facilitator guides discussion)
- **Rules**: Separate ego from work. Critique the design, not the designer. Be specific. Offer alternatives. Ground in data/principles.

### Design QA
- Compare implemented UI against design specs pixel by pixel
- **Checklist**: Spacing, typography (size/weight/color/line-height), colors, border radius, shadows, responsive behavior, interaction states (hover/active/focus/disabled/error/loading), animations, dark mode, empty states, edge cases (long text, no data, error states)
- **Tools**: Overlay Figma screenshots over implementation (browser extensions), Storybook visual regression (Chromatic), Percy
- **Acceptance criteria**: Define in tickets — what states must be implemented, what browsers/devices, what a11y requirements

### Handoff
- **Figma Dev Mode**: Inspect panel shows CSS, spacing, colors, assets, component props. Developers get read access.
- **Zeplin**: Generates style guides, specs, assets from design files. Code snippets for CSS/Swift/XML.
- **Design-to-code workflow**: Design → Spec + redlines → Development → Design QA → Iteration
- **Anti-pattern**: "Throw it over the wall." Designers and developers should collaborate throughout, not waterfall.
- **Best practice**: Designers available during development for questions. Quick sync for ambiguous cases. Shared Slack/Discord channel.

### Design Tokens Pipeline
```
Figma (Tokens Studio plugin)
  → tokens.json (Git repository)
  → Style Dictionary (transform)
  → CSS custom properties + Tailwind config + Swift constants + Kotlin values
  → Published as npm/pod/gradle package
  → Consumed by all platforms
```
- Single source of truth. Change a token value → all platforms update.
- **Versioning**: Tokens are versioned with the design system. Breaking changes (renaming, removing tokens) require major version bump.

### Design Debt
- Accumulated design inconsistencies, outdated patterns, and technical compromises
- **Types**: Inconsistent patterns (3 different button styles), outdated components (old design but works), accessibility gaps, undocumented patterns
- **Measurement**: Audit component usage (how many custom overrides?), count inconsistencies, a11y audit findings
- **Resolution**: Prioritize alongside tech debt. Create "design debt" tickets. Allocate percentage of sprint capacity.
- **Prevention**: Strong design system, design QA process, regular audits, documentation

---

## 15. Key Textbooks & References

### Core Texts
- **Donald Norman — "The Design of Everyday Things" (1988, revised 2013)**: Foundational. Affordances, signifiers, mapping, feedback, conceptual models. Required reading for anyone in product design. The "why" behind good design.
- **Steve Krug — "Don't Make Me Think" (2000, 3rd ed. 2014)**: Web usability bible. Practical, concise, actionable. Key principle: self-evident > self-explanatory > requires explanation. Testing cheaply and often.
- **Alan Cooper — "About Face: The Essentials of Interaction Design" (4th ed. 2014)**: Comprehensive IxD textbook. Goal-directed design, personas (Cooper invented the method), interaction patterns, mobile, social.
- **Dan Saffer — "Microinteractions" (2013)**: Deep dive into micro-interactions structure (trigger-rules-feedback-loops). Contains hundreds of examples. Essential for interaction designers.
- **William Lidwell et al. — "Universal Principles of Design" (2003, revised 2010)**: 125 design principles, cross-disciplinary (not UX-specific). Each principle: description, examples, guidelines. Great reference book.
- **Edward Tufte — "The Visual Display of Quantitative Information" (1983, 2nd ed. 2001)**: Data visualization masterwork. Data-ink ratio, chartjunk, small multiples, sparklines. Beautiful production. Also: "Envisioning Information" (1990), "Visual Explanations" (1997).

### Supplementary References
- **Jesse James Garrett — "The Elements of User Experience" (2002, 2nd ed. 2010)**: Five planes model (strategy, scope, structure, skeleton, surface). Great for understanding layers of UX.
- **Aarron Walter — "Designing for Emotion" (2011)**: Emotional design, personality in interfaces. Maslow's hierarchy applied to UX (functional → reliable → usable → pleasurable).
- **Luke Wroblewski — "Mobile First" (2011)**: Responsive design philosophy. Design for constraints first (mobile), then enhance. Also "Web Form Design" (2008) — definitive guide to forms.
- **Indi Young — "Mental Models" (2008)**: Deep methodology for understanding user mental models and aligning product design.
- **Kim Goodwin — "Designing for the Digital Age" (2009)**: Comprehensive, 700+ pages. Goal-directed design methodology from Cooper.
- **Jeff Johnson — "Designing with the Mind in Mind" (2010, 3rd ed. 2021)**: Cognitive psychology applied to UX. Perception, attention, memory, learning, decision-making.
- **Refactoring UI (Wathan & Schoger, 2018)**: Practical visual design tips for developers. Color, spacing, typography, hierarchy. Highly actionable.

### Standards & Guidelines
- **WCAG 2.1/2.2**: W3C Web Content Accessibility Guidelines. The standard. https://www.w3.org/WAI/WCAG21/quickref/
- **Apple Human Interface Guidelines (HIG)**: iOS, macOS, watchOS, tvOS design standards. https://developer.apple.com/design/human-interface-guidelines/
- **Material Design 3**: Google's design system and guidelines. https://m3.material.io/
- **Nielsen Norman Group**: Research-based UX articles and reports. https://www.nngroup.com/
- **Baymard Institute**: E-commerce UX research. 130+ studies, evidence-based guidelines. https://baymard.com/
- **GOV.UK Design System**: Exemplary government design system. Accessibility-first, research-backed. https://design-system.service.gov.uk/

---

## Quick Reference: Decision Frameworks

### "Which research method?" Decision Tree
1. **What do you know?** Nothing → Qualitative exploratory (interviews, contextual inquiry)
2. **Have hypotheses?** → Qualitative evaluative (usability testing, think-aloud)
3. **Need to validate at scale?** → Quantitative (survey, A/B test, analytics)
4. **Ongoing measurement?** → Analytics + periodic qual check-ins
5. **Complex service?** → Service blueprinting + journey mapping

### "Which chart?" Quick Rules
- Comparing values → Bar chart
- Trend over time → Line chart
- Part of whole → Stacked bar (not pie)
- Distribution → Histogram or box plot
- Relationship → Scatter plot
- Geospatial → Map
- Hierarchical → Treemap
- Flow → Sankey diagram

### Accessibility Checklist (Quick)
- [ ] Color contrast ≥ 4.5:1 (text), ≥ 3:1 (large text, UI elements)
- [ ] All images have alt text
- [ ] All form inputs have labels
- [ ] Keyboard navigable (tab order logical, focus visible, no traps)
- [ ] Headings hierarchical (h1 → h2 → h3)
- [ ] ARIA landmarks present (header, nav, main, footer)
- [ ] Error messages linked to inputs
- [ ] Focus management in modals/dynamic content
- [ ] No color-only information encoding
- [ ] `prefers-reduced-motion` respected
- [ ] Touch targets ≥ 44pt/48dp
- [ ] Content readable at 200% zoom
