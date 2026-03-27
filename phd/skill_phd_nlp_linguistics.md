---
name: Top 10 University PhD-Level NLP & Linguistics Knowledge
description: Top 10 uni PhD — formal linguistics, Cantonese/Chinese/Japanese, transformers, MT, speech, multilingual
type: feedback
---

# Top 10 University PhD-Level NLP & Linguistics Knowledge Base

**Curriculum internalized from:** MIT, Stanford, CMU, Johns Hopkins, University of Edinburgh, Cambridge, University of Washington, Berkeley, Columbia, ETH Zurich

## 1. Formal Linguistics

### 1.1 Phonetics

#### Articulatory Phonetics
- **Place of articulation**: bilabial, labiodental, dental, alveolar, postalveolar, retroflex, palatal, velar, uvular, pharyngeal, glottal
- **Manner of articulation**: plosive/stop, nasal, trill, tap/flap, fricative, lateral fricative, approximant, lateral approximant, affricate
- **Voicing**: voiced vs voiceless distinction; VOT (Voice Onset Time) as continuous measure
- **IPA chart**: consonants organized by place (columns) x manner (rows); vowels by height (close/open) x backness (front/back) x rounding
- **Vowel quadrilateral**: cardinal vowels /i e ɛ a ɑ ɔ o u/, diphthongs, nasalized vowels (V̰)
- **Suprasegmentals**: stress (ˈ primary, ˌ secondary), length (ː), tone (e.g., ˥˧ for Cantonese tone 2), intonation contours

#### Acoustic Phonetics
- **Spectrogram reading**: formants F1 (inversely correlated with height), F2 (correlated with backness), F3 (rhoticity)
- **F0**: fundamental frequency = perceived pitch; measured in Hz
- **VOT**: negative (prevoiced), short-lag (unaspirated), long-lag (aspirated)
- **Waveform vs spectrogram**: time-domain vs frequency-domain representation
- **Praat**: standard tool for acoustic analysis; pitch tracking, formant extraction, intensity contours
- **Source-filter model**: glottal source (vocal fold vibration) shaped by vocal tract resonances (formants)

#### Auditory Phonetics
- **Categorical perception**: listeners perceive continuous acoustic signal as discrete categories
- **McGurk effect**: visual cues override auditory (ba + visual ga = perceived da)
- **Mel scale**: perceptual pitch scale; basis for mel-frequency cepstral coefficients (MFCCs) in ASR

### 1.2 Phonology

#### Phonemes and Allophones
- **Minimal pairs**: establish phonemic contrast (e.g., /p/ vs /b/ in "pat" vs "bat")
- **Complementary distribution**: allophones occur in mutually exclusive environments
- **Free variation**: allophones interchangeable without meaning change
- **Underlying representation (UR)** vs **surface representation (SR)**: phonological rules map UR to SR

#### Distinctive Features
- Jakobson/Halle/Chomsky & Halle (SPE) feature system:
  - [±sonorant], [±consonantal], [±continuant], [±nasal], [±lateral]
  - [±voice], [±spread glottis], [±constricted glottis]
  - Place: [±labial], [±coronal], [±dorsal], [±anterior], [±distributed]
  - Vowel: [±high], [±low], [±back], [±round], [±ATR]
- **Natural classes**: groups of segments sharing features; rules target natural classes
- **Feature geometry**: features organized hierarchically (Laryngeal node, Place node, etc.)

#### Optimality Theory (OT)
- **Architecture**: GEN (generates candidates) → EVAL (evaluates against ranked constraints) → optimal output
- **Constraint types**:
  - **Markedness**: penalize marked structures (e.g., *CODA, *COMPLEX, NOCODA)
  - **Faithfulness**: penalize input-output disparity (e.g., MAX-IO = no deletion, DEP-IO = no epenthesis, IDENT-IO = no feature change)
- **Ranking**: constraints are strictly ranked; violations matter only when higher constraints tie
- **Tableau format**: candidates in rows, constraints in columns (ranked left to right), fatal violations marked with *!
- **Richness of the Base**: no restrictions on inputs; grammar (constraint ranking) determines outputs
- **Harmonic Serialism**: variant where GEN makes one change at a time (iterative)
- **Stochastic OT**: constraint rankings have noise; models optionality and variation

#### Prosodic Phonology
- **Prosodic hierarchy**: mora < syllable < foot < prosodic word < phonological phrase < intonational phrase < utterance
- **Metrical phonology**: stress as tree structures; strong/weak labeling
- **Tone**: lexical (Cantonese, Mandarin) vs postlexical (English intonation); autosegmental representation on tonal tier

### 1.3 Morphology

#### Morpheme Types
- **Free vs bound**: can/cannot stand alone
- **Root vs affix**: core meaning vs modification
- **Prefix, suffix, infix, circumfix, interfix, transfix** (Semitic root-pattern morphology)
- **Cranberry morphemes**: bound roots with no independent meaning (e.g., *cran-* in cranberry)

#### Inflectional vs Derivational
- **Inflectional**: does not change word class, obligatory in syntax, productive, paradigmatic
  - English: -s (plural), -ed (past), -ing (progressive), -s (3sg present), -er/-est (comparative/superlative)
- **Derivational**: may change word class, often lexicalized, less productive
  - e.g., -ness (adj→noun), -ize (noun→verb), un- (negation), re- (repetition)

#### Morphological Models
- **Item-and-Arrangement (IA)**: morphemes concatenated linearly
- **Item-and-Process (IP)**: base forms undergo processes (affixation, ablaut, reduplication)
- **Word-and-Paradigm (WP)**: whole word forms in paradigmatic relations; no decomposition
- **Distributed Morphology (DM)**: syntax all the way down; late insertion of phonological content

#### Morphological Parsing / Computational Morphology
- **Finite-state transducers (FSTs)**: map surface forms to morphological analyses
  - Two-level morphology (Koskenniemi): parallel rules as FSTs
  - Xerox tools (xfst, lexc): standard for computational morphology
- **Unsupervised morphology**: Morfessor (MDL-based segmentation)
- **Neural morphological analysis**: seq2seq models for morphological inflection (SIGMORPHON shared tasks)
- **Paradigm completion**: given partial paradigm, predict missing forms

### 1.4 Syntax

#### Phrase Structure / X-bar Theory
- **X-bar schema**: XP → (Spec) X' → X' (Adjunct) X' → X (Complement)
  - X = any lexical/functional head (N, V, A, P, D, T, C, v)
  - Specifier: sister of X', daughter of XP
  - Complement: sister of X, daughter of X'
  - Adjunct: sister and daughter of X'
- **Functional projections**: DP (determiner phrase replaces NP), TP (tense phrase replaces S), CP (complementizer phrase replaces S')
- **VP-internal subject hypothesis**: subjects originate in Spec-vP, move to Spec-TP

#### Minimalist Program (Chomsky 1995+)
- **Merge**: basic structure-building operation (binary, recursive)
  - External Merge: combines two separate objects
  - Internal Merge: movement = re-merge of already-merged element (copies, not traces)
- **Agree**: probe-goal relation for feature checking (phi-features, Case)
- **Phase theory**: CP and v*P are phases; Phase Impenetrability Condition (PIC) limits extraction
- **Feature checking**: uninterpretable features must be valued/deleted before Spell-Out
- **Economy principles**: Shortest Move, Last Resort, Procrastinate
- **Labels**: Labeling Algorithm (Chomsky 2013) — labels determined by feature sharing or movement

#### Head-driven Phrase Structure Grammar (HPSG)
- **Sign-based**: linguistic objects are typed feature structures (signs)
- **No transformations**: surface-oriented; no movement rules
- **Type hierarchy**: sign → word | phrase; phrase → headed-phrase | ...
- **Principles**: Head Feature Principle, Valence Principle, Semantics Principle
- **ARG-ST** (argument structure) list: encodes subcategorization
- **COMPS, SPR, SUBJ** lists: valence features
- **Unification**: primary operation; feature structures unify if compatible
- **MRS (Minimal Recursion Semantics)**: underspecified semantic representation used in HPSG

#### Lexical-Functional Grammar (LFG)
- **Parallel structures**: c-structure (constituency, phrase structure), f-structure (functional, attribute-value matrices), a-structure (argument)
- **C-structure**: annotated phrase structure trees; X-bar based but language-specific
- **F-structure**: grammatical functions (SUBJ, OBJ, OBLθ, COMP, XCOMP, ADJ)
- **Mapping**: annotations on c-structure nodes map to f-structure
- **Well-formedness**: Completeness (all governed functions present), Coherence (no ungoverned functions), Uniqueness (single value per attribute)
- **No movement**: long-distance dependencies via functional uncertainty (regular expression paths in f-structure)

#### Dependency Grammar
- **Head-dependent relations**: every word except root has exactly one head
- **Dependency types**: nsubj, obj, iobj, obl, nmod, amod, det, case, mark, conj, cc, punct, etc. (Universal Dependencies)
- **Projectivity**: arcs don't cross in projective trees; non-projective trees common in free word order languages
- **Universal Dependencies (UD)**: cross-linguistic annotation standard; 150+ treebanks, 100+ languages
- **Parsing algorithms**:
  - **Transition-based**: arc-standard, arc-eager (shift, reduce, left-arc, right-arc); O(n) with neural oracle
  - **Graph-based**: maximum spanning tree (Eisner algorithm for projective, Chu-Liu/Edmonds for non-projective); O(n³) or O(n²)
  - **Biaffine parser** (Dozat & Manning 2017): state-of-the-art; biaffine attention over LSTM/transformer encodings

### 1.5 Semantics

#### Formal Semantics
- **Principle of compositionality** (Frege): meaning of whole = function of meanings of parts + combination rules
- **Truth-conditional semantics**: meaning of sentence = conditions under which it is true
- **Model-theoretic**: interpretation function maps expressions to denotations in a model M = ⟨D, F⟩ (domain, interpretation function)

#### Lambda Calculus in Semantics
- **Lambda abstraction**: λx.P(x) = function that takes x and returns P(x)
- **Function application**: (λx.P(x))(a) = P(a) (beta-reduction)
- **Type theory**:
  - e (entity), t (truth value), ⟨e,t⟩ (property/predicate), ⟨e,⟨e,t⟩⟩ (transitive verb), ⟨⟨e,t⟩,t⟩ (generalized quantifier)
  - s (possible world) for intensional types: ⟨s,⟨e,t⟩⟩ (intension of property)
- **Quantifiers as GQs**: every = λP.λQ.∀x[P(x)→Q(x)]; some = λP.λQ.∃x[P(x)∧Q(x)]
- **Scope ambiguity**: Every student read some book — ∀>∃ or ∃>∀ readings; QR (Quantifier Raising) or underspecification (UDRT, MRS)

#### Montague Grammar
- **"English as a formal language"**: Montague (1973) PTQ (The Proper Treatment of Quantification)
- **Syntax-semantics interface**: each syntactic rule paired with semantic translation rule
- **Intensional logic**: possible worlds semantics; intension = function from worlds to extensions
- **Type-logical grammar**: Lambek calculus; syntactic categories as types, combination as type-logical deduction

#### Lexical Semantics
- **Word relations**: synonymy, antonymy (gradable/complementary/relational), hyponymy/hypernymy, meronymy/holonymy, polysemy vs homonymy
- **WordNet**: lexical database; synsets (synonym sets), IS-A hierarchy, part-of, etc.
- **Frame semantics** (Fillmore): FrameNet; words evoke frames with roles (frame elements)
- **Verb classes**: Levin (1993) classes based on syntactic alternations (e.g., spray/load alternation)
- **VerbNet**: verb classification with thematic roles, syntactic frames, semantic predicates
- **Distributional semantics**: "you shall know a word by the company it keeps" (Firth); word vectors

#### Event Semantics
- **Davidsonian**: events as first-class individuals; *John kissed Mary* = ∃e[kiss(e) ∧ Agent(e,j) ∧ Patient(e,m)]
- **Neo-Davidsonian**: thematic roles as separate predicates
- **Aspect**: telic (bounded) vs atelic; Vendler classes (states, activities, accomplishments, achievements)
- **Tense**: Prior's tense logic; temporal reference (Reichenbach: S, R, E points)

### 1.6 Pragmatics

#### Speech Act Theory (Austin, Searle)
- **Locutionary act**: the utterance itself
- **Illocutionary act**: the intended force (asserting, requesting, promising, threatening, etc.)
- **Perlocutionary act**: the effect on the hearer
- **Felicity conditions**: preparatory, sincerity, essential conditions
- **Indirect speech acts**: "Can you pass the salt?" = request, not question about ability
- **Searle's taxonomy**: representatives/assertives, directives, commissives, expressives, declarations

#### Gricean Pragmatics
- **Cooperative Principle**: make your conversational contribution as required
- **Maxims**: Quantity (informative enough, not too much), Quality (truthful, evidenced), Relation (relevant), Manner (clear, brief, orderly)
- **Implicature types**:
  - **Conversational**: context-dependent, cancellable, non-detachable, calculable
  - **Scalar**: "some" implicates "not all" (Horn scale: ⟨all, most, many, some⟩)
  - **Conventional**: lexically triggered (e.g., "but" = contrast)
- **Flouting**: deliberately violating a maxim to generate implicature (irony, metaphor, etc.)
- **Neo-Gricean**: Horn's Q-principle (say enough) vs R-principle (don't say too much); Levinson's three heuristics

#### Relevance Theory (Sperber & Wilson)
- **Cognitive Principle**: human cognition tends toward maximizing relevance
- **Communicative Principle**: every utterance creates a presumption of optimal relevance
- **Relevance**: positive cognitive effects (new conclusions, strengthened/revised assumptions) with minimal processing effort
- **Explicature**: explicitly communicated content (pragmatically enriched logical form)
- **Implicature**: implicitly communicated content (contextual implications)

#### Discourse
- **Discourse Representation Theory (DRT)** (Kamp): DRSs (discourse referents + conditions); handles anaphora, presupposition, donkey sentences
- **Rhetorical Structure Theory (RST)**: discourse relations (Elaboration, Contrast, Cause, etc.) in tree structure
- **Centering Theory**: tracking discourse entities; Cb (backward-looking center), Cf (forward-looking centers), Cp (preferred center); transition types (Continue, Retain, Shift)
- **Coherence relations**: cause-effect, contrast, elaboration, narration, parallel, etc.

---

## 2. Cantonese Linguistics

### 2.1 Jyutping Romanization
- Developed by LSHK (Linguistic Society of Hong Kong)
- **Initials** (19): b, p, m, f, d, t, n, l, g, k, ng, h, gw, kw, w, z, c, s, j
  - b [p], p [pʰ], d [t], t [tʰ], g [k], k [kʰ] — aspirated/unaspirated pairs
  - z [ts], c [tsʰ], s [s] — alveolar affricates/fricative
  - gw [kʷ], kw [kʷʰ] — labiovelar
  - ng [ŋ] — can be initial or syllabic nasal
  - j [j], w [w] — glides
- **Finals**: nucleus (vowel) + optional coda
  - Vowels: aa [aː], a [ɐ], e [ɛː], i [iː]/[ɪ], o [ɔː], u [uː]/[ʊ], oe [œː], eo [ɵ], yu [yː]
  - Codas: -p, -t, -k (unreleased stops); -m, -n, -ng (nasals); -i, -u (glides)
  - Note: aa vs a distinction is crucial (saam1 三 vs sam1 心)
- **Tones** (6 citation + 3 checked):
  - 1: high level ˥ (55) — 詩 si1
  - 2: high rising ˧˥ (35) — 史 si2
  - 3: mid level ˧ (33) — 試 si3
  - 4: low falling ˨˩ (21) — 時 si4
  - 5: low rising ˩˧ (23) — 市 si5
  - 6: low level ˨ (22) — 是 si6
  - Checked tones (entering tones 入聲): syllables ending in -p, -t, -k
    - 1 (high): 識 sik1 [˥]
    - 3 (mid): 錫 sek3 [˧]
    - 6 (low): 食 sik6 [˨]
  - **Mnemonic**: 粵語正確讀法 jyut6 jyu5 zing3 kok3 duk6 faat3 — but classic mnemonic is 一碗半牛腩飯 (tones 1-6 mapped to each character)

### 2.2 Tone Sandhi
- **Changed tone** (變調): limited compared to Mandarin
  - High-rising tone (tone 2) on diminutives/familiar forms: 女 neoi5 → 女女 neoi5*2 (daughter, affectionate)
  - Some lexicalized tone changes: 鬼 gwai2 used as intensifier shifts to tone 2
- **Pinjam** (變音/口語變調): colloquial tone changes
  - 朝 ziu1 (morning) → ziu1 (standard) but some speakers use changed tone in casual speech
- Less systematic than Mandarin third-tone sandhi; mostly lexicalized

### 2.3 Classifier System (量詞)
- **Obligatory** with numerals and demonstratives: 呢個人 ni1 go3 jan4 (this-CL-person)
- **General classifier**: 個 go3 (default for people, abstract things)
- **Common classifiers**:
  - 隻 zek3: animals, hands, shoes (one of a pair), boats
  - 條 tiu4: long thin objects (fish, rope, road, trousers, questions)
  - 張 zoeng1: flat objects (paper, table, ticket, face)
  - 本 bun2: books, magazines
  - 部 bou6: machines, vehicles, movies
  - 間 gaan1: rooms, buildings, companies
  - 架 gaa3*2: vehicles (car, plane), machines
  - 支 zi1: stick-like (pen, candle, bottle)
  - 粒 nap1: small round things (beads, buttons, stars)
  - 把 baa2: objects with handles (knife, umbrella, chair), voices
  - 塊 faai3: flat pieces (bread, land, cloth)
  - 杯 bui1: cups of (water, coffee)
  - 碟 dip6*2: plates/dishes of (food)
  - 碗 wun2: bowls of
  - 件 gin6*2: pieces (clothing, luggage, matters/affairs)
  - 對 deoi3: pairs
  - 班 baan1: groups (people), scheduled services (flights, buses)
  - 餐 caan1: meals
- Classifiers can be used directly with nouns without numerals in colloquial speech: 個人好靚 go3 jan4 hou2 leng3 (the person is beautiful)

### 2.4 Aspect Markers
- **咗 zo2**: perfective / completed action — 食咗飯 sik6 zo2 faan6 (ate rice / have eaten)
- **緊 gan2**: progressive / ongoing — 食緊飯 sik6 gan2 faan6 (eating rice right now)
- **住 zyu6**: continuous / durative — 攞住 lo2 zyu6 (holding onto)
- **過 gwo3**: experiential — 去過日本 heoi3 gwo3 jat6 bun2 (have been to Japan)
- **開 hoi1**: habitual — 食開嗰間 sik6 hoi1 go2 gaan1 (usually eat at that place)
- **完 jyun4**: completive — 做完功課 zou6 jyun4 gung1 fo3 (finished homework)
- **返 faan1**: repetitive/restorative — 瞓返覺 fan3 faan1 gaau3 (go back to sleep)
- **晒 saai3**: exhaustive/total — 食晒 sik6 saai3 (ate all of it)
- **埋 maai4**: additive/inclusive — 加埋 gaa1 maai4 (add together)

### 2.5 Sentence-Final Particles (語氣助詞)
One of the most distinctive features of Cantonese; convey mood, attitude, evidentiality.

| Particle | Jyutping | Function | Example |
|----------|----------|----------|---------|
| 啦 | laa1 | suggestion, urging, mild imperative | 走啦 "Let's go!" |
| 喇 | laa3 | new situation, change of state (= Mandarin 了) | 好喇 "It's done now" |
| 喎 | wo3 | hearsay, surprise, reporting | 佢話唔嚟喎 "He said he's not coming (I hear)" |
| 囉 | lo1 | obviously, what else | 係囉 "That's right (obviously)" |
| 嘅 | ge3 | assertion, emphasis (also genitive marker) | 係嘅 "It is (I assure you)" |
| 咩 | me1 | question with surprise/doubt | 你唔去咩？"You're not going??" |
| 呢 | ne1 | soliciting agreement, follow-up question | 你呢？"And you?" / "What about you?" |
| 啊 | aa3 | softener, friendliness | 好啊 "Okay (friendly)" |
| 㗎 | gaa3 | emphatic assertion (=嘅+啊) | 係㗎 "It is!" |
| 㗎嘛 | gaa3 maa3 | emphatic + seeking agreement | 係㗎嘛 "It is, isn't it!" |
| 呀嘛 | aa1 maa3 | tag question, right? | 你知呀嘛 "You know, right?" |
| 吖 | aa1 | exclamation, realization | 原來係咁吖 "Oh so that's how it is!" |
| 噃 | bo3 | warning, reminder | 小心噃 "Be careful (I'm warning you)" |
| 添 | tim1 | additionally, on top of that | 仲有添 "There's even more" |
| 先 | sin1 | first, only then | 食飯先 "Eat first" |
| 吖嗱 | aa1 naa4 | now listen, pay attention | 吖嗱，你聽住 "Now listen up" |

- Particles can **stack**: 嘅啦 ge3 laa1, 㗎喎 gaa3 wo3, 囉噃 lo1 bo3
- Tonal variants change meaning: 呀 aa1 vs 啊 aa3 vs 吖 aa4

### 2.6 Written vs Spoken Register
- **Written Chinese (書面語)**: uses Standard Written Chinese (based on Mandarin grammar); formal documents, news, official communication
  - 他不去 (taa1 bat1 heoi3) — "He does not go" (written)
- **Spoken Cantonese (口語)**: different vocabulary, grammar, characters
  - 佢唔去 (keoi5 m4 heoi3) — "He doesn't go" (spoken)
- **Key differences**:
  - Pronouns: 他/她/它 (written) vs 佢 (spoken, gender-neutral)
  - Negation: 不 (written) vs 唔 (spoken general), 冇 (spoken "not have/didn't")
  - Give: 給 (written) vs 畀 (spoken)
  - COP: 是 (written) vs 係 (spoken)
  - Have: 有 (shared) / 沒有 (written neg) vs 冇 (spoken neg)
  - This/that: 這/那 (written) vs 呢/嗰 (spoken)
  - 的/地/得 (written) vs 嘅/噉/到 (spoken equivalents, roughly)
- **Hong Kong written Cantonese**: increasingly used on social media, messaging, literature; uses Cantonese-specific characters (e.g., 嘅, 咗, 喺, 嚟, 畀, 乜, 邊, 點解)

### 2.7 Code-Mixing (Cantonese-English)
- Extremely common in HK: **Mixed code** as a sociolinguistic norm
- **Patterns**:
  - Intra-sentential: 我今日好busy (ngo5 gam1 jat6 hou2 busy) "I'm very busy today"
  - English nouns in Cantonese frame: 搭lift (daap3 lift) "take the elevator"
  - English verbs with Cantonese morphology: print咗未 (print zo2 mei6) "have you printed it yet?"
  - Technical terms stay English: server, database, deploy, commit
  - Discourse markers: actually, basically, like, so, by the way
- **Phonological adaptation**: English words adapted to Cantonese phonotactics
  - "bus" → 巴士 baa1 si2 (established loanword)
  - "taxi" → 的士 dik1 si2
  - "strawberry" → 士多啤梨 si6 do1 be1 lei2

### 2.8 Yale Romanization
- Older system, still used in some dictionaries and textbooks (especially Yale/Cantonese teaching materials)
- Tones marked with diacritics + h for low register:
  - 1 (high level): sī (macron)
  - 2 (high rising): sí (acute)
  - 3 (mid level): si (unmarked)
  - 4 (low falling): sìh (grave + h)
  - 5 (low rising): síh (acute + h)
  - 6 (low level): sih (unmarked + h)
- Jyutping is now preferred in computational/academic contexts; Yale still popular in teaching

---

## 3. Chinese Linguistics

### 3.1 Traditional vs Simplified Characters
- **Traditional** (繁體字): used in HK, Macau, Taiwan; preserves historical forms
- **Simplified** (简体字): PRC standard since 1956; reduced stroke count
- **Simplification methods**:
  - Stroke reduction: 國→国, 學→学, 書→书
  - Replacing with simpler homophones: 後→后, 裏→里
  - Using cursive forms: 書→书 (from 草書), 東→东, 車→车
  - Eliminating one side: 開→开, 關→关
  - Creating new forms: 護→护, 驚→惊
- **One-to-many mapping** (simplified→traditional): 发→發/髮, 后→後/后, 面→面/麵, 里→裏/里
- Many characters unchanged: 大, 小, 人, 上, 下, 中

### 3.2 Mandarin-Cantonese Differences
- **Phonology**:
  - Cantonese: 6 tones + 3 checked; Mandarin: 4 tones + neutral
  - Cantonese preserves Middle Chinese entering tone (-p, -t, -k codas); Mandarin lost them
  - Cantonese preserves more initial distinctions (e.g., ng- initial)
  - Cantonese has more vowel distinctions (e.g., long/short a)
- **Grammar**:
  - Word order differences: Cantonese allows more flexible direct/indirect object ordering
  - Double object: Cantonese 畀本書佢 (give CL-book him) vs Mandarin 給他一本書
  - Comparative: Cantonese A + adj + 過 + B vs Mandarin A + 比 + B + adj
  - Aspect system differs (see 2.4)
  - Cantonese sentence-final particles far richer than Mandarin
- **Vocabulary**: significant divergence in daily words
  - 眼: Cantonese 眼 ngaan5 vs Mandarin 眼睛 yǎnjīng
  - Cantonese 嘢 je5 (thing) vs Mandarin 東西 dōngxi
  - Cantonese 而家 ji4 gaa1 (now) vs Mandarin 現在 xiànzài

### 3.3 Classical Chinese (文言文)
- **Literary language** used for ~2000+ years; basis of written Chinese across East Asia
- **Features**:
  - Mostly monosyllabic words (one character = one morpheme = one word)
  - No grammatical particles for tense/aspect (context-dependent)
  - Flexible word class: same character can be noun, verb, adjective depending on position
  - Topic-comment structure prominent
  - Function words (虛詞): 之 (possessive/relativizer), 者 (nominalizer), 也 (copular/assertion), 乎 (question), 矣 (change of state), 焉 (at-it/there), 而 (and/but), 則 (then), 以 (with/because)
- **Registers**: still used in formal/literary Chinese, chengyu (成語 four-character idioms), legal/religious texts

### 3.4 Character Etymology — 六書 (Six Writings)
1. **象形 Pictographic**: direct pictorial representation — 日(sun), 月(moon), 山(mountain), 水(water), 木(tree), 火(fire)
2. **指事 Indicative/Simple ideographic**: abstract concepts with indicators — 上(up), 下(down), 一/二/三(numbers), 本(root: tree+mark at base)
3. **會意 Compound ideographic**: combining meanings — 明(sun+moon=bright), 休(person+tree=rest), 林(two trees=forest), 森(three trees=dense forest)
4. **形聲 Phono-semantic compound**: semantic radical + phonetic component — **~80-90% of characters**
   - 清 (water radical 氵 + 青 qīng phonetic = qīng "clear")
   - 媽 (woman radical 女 + 馬 mǎ phonetic = mā "mother")
   - 銅 (metal radical 金 + 同 tóng phonetic = tóng "copper")
5. **轉注 Derivative cognates**: characters that share a semantic root and explain each other — 考/老 (both relate to "old")
6. **假借 Phonetic loan/rebus**: borrowing character for homophone — 來 originally pictograph for "wheat", borrowed for "come"

### 3.5 Radical System (部首)
- **Kangxi radicals**: 214 radicals (standard since Kangxi Dictionary 1716)
- Used for dictionary lookup and character classification
- **Common radicals and meanings**:
  - 人/亻(person), 口(mouth), 女(woman), 子(child), 心/忄(heart/mind)
  - 水/氵(water), 火/灬(fire), 木(wood/tree), 金/釒(metal), 土(earth)
  - 手/扌(hand), 目(eye), 言/訁(speech), 食/飠(food), 衣/衤(clothing)
  - 車(vehicle), 馬(horse), 魚(fish), 鳥(bird), 犬/犭(dog)
- Radicals indicate semantic field in phono-semantic compounds
- **Stroke order rules**: top→bottom, left→right, outside→inside, close last

### 3.6 Input Methods
- **Cangjie (倉頡)**: structure-based; decomposes character into 1-5 radicals mapped to 24 keys
  - 明 = 日月 → A B (日=A, 月=B)
  - Fast for experienced users; requires knowledge of character structure
  - Standard on HK/TW keyboards
- **Quick (速成)**: simplified Cangjie; first + last code only
  - 明 = A B (same, but skips middle codes for complex chars)
  - Easier to learn; more ambiguity → candidate selection needed
- **Pinyin (拼音)**: phonetic; type romanization, select character
  - Standard in PRC; requires knowing Mandarin pronunciation
  - Google Pinyin, Sogou, Microsoft Pinyin
- **Jyutping input**: phonetic input for Cantonese
  - RIME (鼠鬚管/小狼毫): supports Jyutping, Cangjie, and many other schemes
- **Stroke (筆劃)**: input by stroke type (horizontal, vertical, left-falling, right-falling, turning) — 5 keys
- **Handwriting recognition**: draw character on touchpad; common on mobile
- **Zhuyin/Bopomofo (注音)**: phonetic symbols used in Taiwan (ㄅㄆㄇㄈ); 37 symbols + 4 tone marks

---

## 4. Japanese Linguistics

### 4.1 Writing Systems

#### Hiragana (ひらがな)
- 46 basic characters (gojuon 五十音) + dakuten/handakuten variants
- Used for: native Japanese words, grammatical particles, okurigana (verb/adjective endings), furigana (reading aids)
- Derived from cursive forms of Chinese characters (man'yogana)

#### Katakana (カタカナ)
- 46 basic characters, parallel to hiragana
- Used for: foreign loanwords (ガイジン, コンピュータ), onomatopoeia, emphasis, technical/scientific terms
- Derived from parts of Chinese characters

#### Kanji (漢字)
- Chinese characters used in Japanese; ~2,136 joyo kanji (常用漢字) for everyday use
- **On'yomi (音読み)**: Sino-Japanese reading; derived from Chinese pronunciation at time of borrowing
  - Multiple layers: Go-on (呉音, oldest, from Wu Chinese), Kan-on (漢音, Tang dynasty), To-on (唐音, Song-Ming), Kanyo-on (慣用音, conventional)
  - 山: サン (san) — on'yomi
- **Kun'yomi (訓読み)**: native Japanese reading
  - 山: やま (yama) — kun'yomi
- **Reading selection rules**:
  - Compound words (jukugo 熟語): usually on'yomi — 山火事 is mixed
  - Standalone words: usually kun'yomi
  - Proper nouns: often irregular

### 4.2 Keigo (敬語) — Honorific System

#### Sonkeigo (尊敬語) — Respectful Language
- Elevates the subject (the person you respect)
- **Patterns**:
  - お/ご + stem + になる: お読みになる (o-yomi ni naru, "read" respectful)
  - れる/られる (passive form as respect): 読まれる (yomareru)
  - Special suppletive forms: いらっしゃる (for いる/行く/来る), おっしゃる (for 言う), 召し上がる (for 食べる/飲む), ご覧になる (for 見る), くださる (for くれる)

#### Kenjogo (謙譲語) — Humble Language
- Lowers the speaker/in-group; two subtypes in modern classification:
  - **謙譲語I**: humbles speaker's action toward the listener — 申す (for 言う), 参る (for 行く/来る), いただく (for もらう/食べる), 拝見する (for 見る), お目にかかる (for 会う), 差し上げる (for あげる)
  - **謙譲語II (丁重語)**: formal self-reference without specific beneficiary — 参る, 申す, おる (for いる)
- **Pattern**: お/ご + stem + する/いたす: お持ちする (o-mochi suru, "carry" humble)

#### Teineigo (丁寧語) — Polite Language
- です/ます forms: general politeness level
- ございます: more polite form of あります/です
- Used regardless of subject (speaker politeness, not subject elevation)

### 4.3 Particles (助詞)
- **Case particles**: が (subject/nominative), を (direct object/accusative), に (indirect object/dative/location/time), で (instrument/location of action/means), へ (direction), と (comitative/quotative), から (source/from), まで (limit/until), の (genitive/nominalizer), より (comparative)
- **Topic marker**: は (wa) — marks topic (may coincide with subject or object); は vs が distinction is one of the hardest aspects of Japanese
  - は: old/known information, contrast, topic
  - が: new information, neutral description, exhaustive listing, subordinate clauses
- **Sentence-final**: か (question), ね (seeking agreement), よ (assertion/new info), わ (feminine softener, or masculine emphasis in some dialects), ぞ/ぜ (masculine emphasis), の/んだ (explanatory), っけ (trying to recall)
- **Compound particles**: について (regarding), に対して (toward/against), によって (depending on/by means of), として (as/in capacity of)

### 4.4 Verb Conjugation
- **Groups**:
  - **Godan (五段/Group I)**: consonant-stem verbs; 5 vowel bases (a, i, u, e, o)
    - 書く (kaku): 書か (nai), 書き (masu), 書く (dict), 書け (ba/potential), 書こう (volitional)
  - **Ichidan (一段/Group II)**: vowel-stem verbs; drop -ru, add ending
    - 食べる (taberu): 食べ (base for all conjugations)
  - **Irregular**: する (suru, "do") and 来る (kuru, "come")
- **Key forms**:
  - て-form (te-form): request, sequential actions, progressive (ている)
  - た-form (ta-form): past tense
  - ない-form: negative
  - ば-form, たら-form, と-form: conditionals (nuanced differences)
  - 受身形 (passive): -(r)areru
  - 使役形 (causative): -(s)aseru
  - 使役受身形 (causative-passive): -(s)aserareru
- **て-form sound changes** (godan verbs): euphonic changes (音便)
  - く→いて, ぐ→いで, す→して, む/ぶ/ぬ→んで, つ/る/う→って

### 4.5 Counter Words (助数詞)
- Japanese requires specific counters with numbers (like Chinese classifiers but more extensive)
- **Common counters**:
  - 人 (にん/り): people — 一人(ひとり), 二人(ふたり), 三人(さんにん)
  - 個 (こ): small objects
  - 本 (ほん): long thin objects (pens, bottles, trees, roads, phone calls)
  - 枚 (まい): flat objects (paper, plates, shirts)
  - 匹 (ひき): small/medium animals
  - 頭 (とう): large animals
  - 羽 (わ): birds, rabbits
  - 冊 (さつ): books
  - 台 (だい): machines, vehicles
  - 杯 (はい): cups, glasses, bowls
  - 階 (かい): floors/stories
  - 回 (かい): times/occurrences
  - 歳/才 (さい): age
  - 番 (ばん): ordinal numbers
- **Sound changes**: rendaku and special readings with 1-10 (e.g., 一本 ippon, 三本 sanbon, 六本 roppon)

---

## 5. NLP Fundamentals

### 5.1 Tokenization

#### Subword Tokenization
- **Byte-Pair Encoding (BPE)** (Sennrich et al. 2016):
  - Start with character vocabulary
  - Iteratively merge most frequent adjacent pair
  - Repeat until desired vocab size
  - Used by GPT-2/3/4, RoBERTa
  - Handles OOV by decomposing to known subwords
- **WordPiece** (Schuster & Nakajima 2012):
  - Similar to BPE but merges based on likelihood increase (not frequency)
  - Used by BERT, DistilBERT
  - Special prefix ## for continuation tokens: "playing" → "play" + "##ing"
- **SentencePiece** (Kudo & Richardson 2018):
  - Language-independent; treats input as raw unicode
  - Supports both BPE and unigram models
  - Unigram model: starts with large vocab, prunes based on likelihood loss
  - No pre-tokenization needed (crucial for CJK, no spaces)
  - Used by T5, ALBERT, XLNet, LLaMA, mBART
- **Byte-level BPE**: operates on raw bytes (256 base vocab); used by GPT-2+
  - Can encode any unicode without unknown tokens

#### CJK Tokenization
- No whitespace boundaries → need segmentation
- **Chinese/Cantonese**:
  - jieba (結巴): popular Chinese word segmenter; HMM + dictionary
  - pkuseg: PKU segmenter, better accuracy
  - CKIP: Traditional Chinese segmenter (Taiwan)
  - Character-level tokenization: common in neural models; avoids segmentation errors
  - PyCantonese: Cantonese-specific NLP library (Jyutping, POS, corpus)
- **Japanese**:
  - MeCab: most popular morphological analyzer; uses CRF
  - Juman++: Kyoto University analyzer
  - SudachiPy: modern Japanese tokenizer by Works Applications
  - Fugashi: MeCab wrapper for Python
  - Three granularity levels in Sudachi: A (short), B (middle), C (long/named entity)

### 5.2 POS Tagging
- **Tag sets**:
  - Penn Treebank: 45 tags (NN, NNS, NNP, VB, VBD, VBG, VBN, VBP, VBZ, JJ, RB, DT, IN, etc.)
  - Universal POS (UPOS): 17 tags (NOUN, VERB, ADJ, ADV, PROPN, DET, ADP, CONJ, etc.)
- **Methods**:
  - HMM tagger: generative; P(tag|word) via Bayes; Viterbi decoding
  - CRF tagger: discriminative; feature-rich; globally normalized
  - Neural: BiLSTM-CRF (Lample et al. 2016), now transformer-based (BERT + linear layer)
- **Accuracy**: ~97-98% for English (BERT-based); lower for morphologically rich/agglutinative languages

### 5.3 Named Entity Recognition (NER)
- **Entity types**: PER (person), ORG (organization), LOC (location), GPE (geo-political entity), DATE, TIME, MONEY, PERCENT
- **Annotation schemes**: BIO (B-PER, I-PER, O), BIOES/BILOU (adds single-token and end tags)
- **Methods**:
  - CRF: feature-engineered (gazetteers, word shape, prefixes/suffixes)
  - BiLSTM-CRF: character + word embeddings → BiLSTM → CRF layer
  - Transformer + CRF: BERT/RoBERTa embeddings → CRF
  - Span-based: predict entity spans directly (no sequential tagging)
- **Nested NER**: entities within entities; handled by span-based or layered models
- **Few-shot NER**: prompt-based (GPT-style) or prototypical networks
- **Multilingual NER**: WikiANN dataset (pan-x), cross-lingual transfer from English

### 5.4 Parsing

#### Constituency Parsing
- **Penn Treebank style**: (S (NP (DT The) (NN cat)) (VP (VBD sat) (PP (IN on) (NP (DT the) (NN mat)))))
- **Algorithms**:
  - CKY: dynamic programming, O(n³|G|); requires CNF grammar
  - Earley parser: top-down, handles any CFG, O(n³) worst case
  - Chart parsing: generalized; items stored in chart
- **Neural constituency parsing**:
  - Transition-based: shift-reduce with neural oracle
  - Chart-based: span representations scored independently; O(n³) CKY-style decoding
  - **Berkeley Neural Parser** (Kitaev & Klein 2018): self-attention + chart; near state-of-the-art
- **Treebanks**: Penn Treebank (English), CTB (Chinese Treebank), HKCANCOR (Hong Kong Cantonese Corpus)

#### Dependency Parsing
- See Section 1.4 (Dependency Grammar) for algorithms
- **UD (Universal Dependencies)**: de facto standard; v2 guidelines
- **Evaluation**: UAS (unlabeled attachment score), LAS (labeled attachment score)
- **State-of-the-art**: fine-tuned transformer + biaffine attention → 95%+ LAS for English

### 5.5 Coreference Resolution
- **Task**: identify which mentions refer to the same entity
- **Mention types**: proper nouns, common noun phrases, pronouns
- **Approaches**:
  - **Mention-pair**: classify each pair of mentions as coreferent or not
  - **Mention-ranking**: for each mention, rank all antecedent candidates
  - **Entity-level**: cluster mentions into entity clusters
  - **End-to-end** (Lee et al. 2017, 2018): jointly detect mentions + resolve coreference; SpanBERT-based
- **Evaluation**: MUC, B³, CEAFe, CoNLL average (avg of three)
- **Challenges**: bridging anaphora, split antecedents, event coreference

### 5.6 Word Embeddings

#### Word2Vec (Mikolov et al. 2013)
- **CBOW**: predict center word from context
- **Skip-gram**: predict context words from center word
- **Training**: negative sampling or hierarchical softmax
- **Properties**: linear analogies (king - man + woman ≈ queen), captures semantic/syntactic relations
- **Limitations**: static (one vector per word type, no polysemy), no subword information

#### GloVe (Pennington et al. 2014)
- **Global Vectors**: factorizes co-occurrence matrix
- **Objective**: wᵢᵀw̃ⱼ + bᵢ + b̃ⱼ = log(Xᵢⱼ)
- Combines global statistics (like LSA) with local context (like Word2Vec)

#### FastText (Bojanowski et al. 2017)
- **Subword embeddings**: word vector = sum of character n-gram vectors
- Handles OOV words by composing from subwords
- Better for morphologically rich languages
- Pre-trained vectors available for 157 languages

---

## 6. Deep Learning for NLP

### 6.1 Attention Mechanism
- **Problem with seq2seq**: fixed-length bottleneck vector
- **Bahdanau attention** (2014): additive attention; alignment score = vᵀtanh(Ws + Uh)
- **Luong attention** (2015): multiplicative (dot-product, general, concat variants)
- **Attention formula**: Attention(Q,K,V) = softmax(QKᵀ/√dₖ)V (scaled dot-product)
- **Self-attention**: Q, K, V all come from same sequence; captures intra-sequence dependencies

### 6.2 Transformer Architecture (Vaswani et al. 2017)

#### Encoder
- Input embedding + positional encoding
- N identical layers, each containing:
  1. Multi-head self-attention (with residual connection + layer norm)
  2. Position-wise feed-forward network (with residual connection + layer norm)
- FFN: FFN(x) = max(0, xW₁ + b₁)W₂ + b₂ (two linear transforms with ReLU)

#### Decoder
- Output embedding + positional encoding
- N identical layers, each containing:
  1. Masked multi-head self-attention (causal mask: can't attend to future tokens)
  2. Multi-head cross-attention (attends to encoder output)
  3. Position-wise FFN
- All with residual connections + layer norm

#### Multi-Head Attention
- h parallel attention heads: MultiHead(Q,K,V) = Concat(head₁,...,headₕ)Wᴼ
- Each head: headᵢ = Attention(QWᵢQ, KWᵢK, VWᵢV)
- Different heads learn different types of relationships (syntactic, semantic, positional)
- Typical: dmodel=512/768/1024, h=8/12/16, dk=dv=dmodel/h

#### Positional Encoding
- **Sinusoidal** (original): PE(pos,2i) = sin(pos/10000^(2i/d)), PE(pos,2i+1) = cos(pos/10000^(2i/d))
  - Allows model to attend to relative positions; any fixed offset is a linear transformation
- **Learned positional embeddings**: BERT, GPT — learnable vectors added to token embeddings
- **Rotary Position Embedding (RoPE)**: used in LLaMA, PaLM — encodes position in rotation of query/key vectors; supports extrapolation
- **ALiBi** (Attention with Linear Biases): adds linear bias based on distance; no positional embeddings needed

### 6.3 Key Models

#### BERT (Devlin et al. 2019)
- **Bidirectional** encoder-only transformer
- **Pre-training objectives**:
  - MLM (Masked Language Model): mask 15% of tokens (80% [MASK], 10% random, 10% unchanged); predict original
  - NSP (Next Sentence Prediction): binary classification of sentence pairs (dropped in RoBERTa)
- **Architecture**: BERT-base (12 layers, 768 hidden, 12 heads, 110M params), BERT-large (24 layers, 1024 hidden, 16 heads, 340M params)
- **Fine-tuning**: add task-specific head; [CLS] token for classification; token-level for NER/QA
- **Variants**: RoBERTa (better training), ALBERT (parameter sharing), DistilBERT (distillation), SpanBERT (span masking), DeBERTa (disentangled attention)
- **Multilingual**: mBERT (104 languages, shared WordPiece vocab)

#### GPT Series
- **GPT-1** (Radford et al. 2018): decoder-only, 12 layers, 117M params; autoregressive LM + fine-tuning
- **GPT-2** (Radford et al. 2019): 1.5B params; showed zero-shot capabilities; byte-level BPE
- **GPT-3** (Brown et al. 2020): 175B params; in-context learning (zero/few-shot); no fine-tuning needed for many tasks
- **GPT-4** (2023): multimodal (text+image); rumored MoE architecture; RLHF-aligned
- **Autoregressive generation**: P(x₁,...,xₙ) = ∏P(xₜ|x₁,...,xₜ₋₁); next-token prediction
- **Decoding strategies**: greedy, beam search, top-k sampling, top-p (nucleus) sampling, temperature scaling

#### T5 (Raffel et al. 2020)
- **Text-to-Text Transfer Transformer**: all tasks framed as text-to-text
- Encoder-decoder architecture
- Pre-trained with span corruption (like denoising)
- "translate English to German: ..." / "summarize: ..." / "question: ... context: ..."
- Variants: T5-small to T5-11B; Flan-T5 (instruction-tuned)

#### LLaMA (Touvron et al. 2023)
- Meta's open-weight models; 7B to 65B (v1), 7B-70B (v2), 8B-405B (v3/3.1)
- **Architecture choices**: RoPE, SwiGLU activation, RMSNorm (pre-norm), no bias terms, GQA (grouped-query attention in v2+)
- **Training**: ~1-2T tokens of publicly available data
- Foundation for many open models: Alpaca, Vicuna, CodeLlama, Mistral lineage

#### Other Notable Models
- **PaLM / Gemini** (Google): 540B / multimodal; Pathways architecture
- **Claude** (Anthropic): Constitutional AI (CAI), RLHF; focused on safety
- **Mistral / Mixtral**: efficient open models; Mixtral is MoE (8x7B)
- **Phi** (Microsoft): small but capable models trained on curated data
- **Qwen** (Alibaba): strong multilingual, especially CJK

### 6.4 Fine-Tuning Approaches
- **Full fine-tuning**: update all parameters; requires significant compute
- **LoRA** (Low-Rank Adaptation): inject low-rank matrices (A·B) into attention weights; train only A, B; very parameter-efficient
  - QLoRA: LoRA + 4-bit quantization of base model
- **Prefix tuning**: prepend learned continuous vectors to keys/values
- **Prompt tuning** (Lester et al. 2021): learn soft prompt embeddings; frozen model
- **Adapters**: small bottleneck layers inserted in transformer blocks
- **PEFT** (Parameter-Efficient Fine-Tuning): HuggingFace library for LoRA, prefix tuning, adapters

### 6.5 RLHF (Reinforcement Learning from Human Feedback)
- **Pipeline**:
  1. **SFT** (Supervised Fine-Tuning): fine-tune base LM on high-quality demonstrations
  2. **Reward Model (RM)**: train on human preference pairs (chosen vs rejected completions)
  3. **PPO** (Proximal Policy Optimization): optimize policy (LM) to maximize reward while staying close to SFT model (KL penalty)
- **DPO** (Direct Preference Optimization): skip reward model; directly optimize policy from preference pairs; simpler, often competitive
- **RLAIF**: use AI feedback instead of human feedback (Constitutional AI)
- **KTO** (Kahneman-Tversky Optimization): uses binary good/bad signal instead of pairwise preferences

### 6.6 Prompt Engineering
- **Zero-shot**: task description only, no examples
- **Few-shot / In-Context Learning (ICL)**: provide examples in the prompt
- **Chain-of-Thought (CoT)** (Wei et al. 2022): "Let's think step by step"; elicit reasoning before answer
- **Tree-of-Thought (ToT)**: explore multiple reasoning paths, evaluate, backtrack
- **Self-Consistency** (Wang et al. 2022): sample multiple CoT paths, majority vote on answer
- **ReAct**: interleave reasoning and action (tool use)
- **System prompts**: set behavior, persona, constraints
- **Structured output**: JSON mode, function calling, constrained decoding

### 6.7 RAG (Retrieval-Augmented Generation)
- **Architecture**: Retriever (find relevant documents) → Generator (condition on retrieved context)
- **Retriever options**: sparse (BM25), dense (DPR, Contriever), hybrid
- **Chunking strategies**: fixed-size, sentence-based, semantic, recursive
- **Vector databases**: Pinecone, Weaviate, Chroma, Milvus, FAISS, pgvector
- **Challenges**: retrieval quality, lost in the middle (LLMs focus on beginning/end of context), hallucination despite retrieval, chunk boundary issues
- **Advanced RAG**: query rewriting, HyDE (hypothetical document embeddings), multi-hop retrieval, self-RAG (model decides when to retrieve)

---

## 7. Machine Translation

### 7.1 Statistical MT (Historical)

#### Word-Based Models (IBM Models 1-5)
- **Noisy channel**: argmax_e P(e|f) = argmax_e P(f|e)P(e)
- **IBM Model 1**: word alignment based on position-independent lexical probabilities; EM training
- **IBM Model 2**: adds alignment/distortion model
- **IBM Models 3-5**: add fertility, more complex distortion
- **EM training**: E-step (compute alignment posteriors), M-step (update parameters)

#### Phrase-Based MT (Koehn et al. 2003)
- Translate phrase pairs (contiguous word sequences), not single words
- **Components**: phrase table (extracted from word alignments), distortion model, language model
- **Decoding**: beam search over phrase segmentations and translations
- **Moses**: standard open-source phrase-based MT toolkit
- **Log-linear model**: combine features (translation model, LM, distortion, word penalty) with learned weights (MERT tuning)

### 7.2 Neural MT

#### Seq2Seq with Attention
- **Encoder**: BiLSTM/BiGRU encodes source sentence
- **Decoder**: LSTM/GRU generates target tokens autoregressively
- **Attention** (Bahdanau 2014): decoder attends to all encoder states at each step
- Replaced phrase-based MT as state-of-the-art ~2016

#### Transformer MT (Vaswani et al. 2017)
- Encoder-decoder transformer; original "Attention Is All You Need" was MT paper
- **Advantages**: parallelizable training, better long-range dependencies, scales well
- **Modern systems**: MarianMT, NLLB (No Language Left Behind, Meta — 200 languages), Google Translate, DeepL

### 7.3 Evaluation Metrics
- **BLEU** (Papineni et al. 2002): n-gram precision (1-4 grams) with brevity penalty
  - BLEU = BP · exp(∑wₙ log pₙ); BP = min(1, e^(1-r/c))
  - Corpus-level metric; not ideal for sentence-level
  - Standard but flawed: doesn't reward meaning preservation well
- **METEOR** (Banerjee & Lavie 2005): unigram F-measure with stemming, synonyms, fragmentation penalty; better correlation with human judgment than BLEU
- **chrF**: character n-gram F-score; language-independent; good for morphologically rich languages
- **COMET** (Rei et al. 2020): learned metric using multilingual encoder (XLM-R); predicts human quality scores; current state-of-the-art metric
- **BLEURT**: learned metric based on BERT
- **BERTScore**: token-level cosine similarity between BERT embeddings of reference and hypothesis
- **Human evaluation**: adequacy + fluency ratings; MQM (Multidimensional Quality Metrics) error annotation; DA (Direct Assessment) scores

### 7.4 Advanced MT Topics
- **Document-level MT**: handle discourse phenomena (coreference, lexical consistency, coherence) across sentences
- **Low-resource MT**: back-translation (Sennrich et al. 2016), transfer learning from related languages, multilingual MT (one model for many language pairs), unsupervised MT, data augmentation
- **Multilingual MT**: single model for N languages; NLLB-200, M2M-100; zero-shot translation between unseen pairs
- **Simultaneous MT**: translate while source is still being produced; wait-k policy, adaptive policies
- **Post-editing**: human corrects MT output; APE (Automatic Post-Editing) models
- **Quality Estimation**: predict MT quality without reference translations

---

## 8. Speech Processing

### 8.1 Automatic Speech Recognition (ASR)

#### Traditional Pipeline
- **Feature extraction**: MFCC (Mel-Frequency Cepstral Coefficients), filter banks, spectrogram
  - MFCC: waveform → pre-emphasis → windowing → FFT → mel filterbank → log → DCT → 13 coefficients + delta + delta-delta
- **Acoustic model**: GMM-HMM (historical); DNN-HMM; end-to-end neural
- **Language model**: n-gram or neural LM for rescoring
- **Decoder**: WFST (Weighted Finite-State Transducer) composition

#### CTC (Connectionist Temporal Classification)
- **Problem**: alignment between audio frames and text unknown
- **Solution**: sum over all valid alignments (including blanks); forward-backward algorithm
- **CTC loss**: marginalizes over all alignments that produce the target sequence
- **Decoding**: greedy (collapse repeated, remove blanks), beam search with LM
- **Architecture**: typically BiLSTM or Conformer + CTC head
- Used in DeepSpeech, early wav2vec

#### Attention-Based (LAS / Listen-Attend-Spell)
- **Encoder**: processes audio features → hidden representations
- **Attention**: soft alignment from decoder to encoder states
- **Decoder**: autoregressive character/subword generation
- Often combined with CTC in hybrid: joint CTC-attention decoding

#### Whisper (Radford et al. 2022, OpenAI)
- **Architecture**: encoder-decoder transformer
- **Training**: 680,000 hours of weakly supervised multilingual data
- **Capabilities**: multilingual ASR, speech translation, language detection, timestamp prediction
- **Sizes**: tiny (39M) to large-v3 (1.5B)
- **Special tokens**: language, task (transcribe/translate), timestamps, no-speech
- Cantonese support: works but accuracy varies; better with yue language tag
- **Whisper variants**: faster-whisper (CTranslate2), whisper.cpp (C++ port), WhisperX (word-level timestamps via forced alignment)

#### Other ASR Models
- **wav2vec 2.0** (Baevski et al. 2020): self-supervised pre-training on raw audio + CTC fine-tuning; excellent for low-resource
- **HuBERT**: self-supervised; predicts pseudo-labels from k-means clustering of audio features
- **Conformer**: convolution + transformer; captures both local and global audio patterns
- **Cantonese ASR challenges**: tone recognition, code-mixing with English, lack of training data compared to Mandarin

### 8.2 Text-to-Speech (TTS)

#### Tacotron (Wang et al. 2017) / Tacotron 2 (Shen et al. 2018)
- **Architecture**: text encoder → attention → mel spectrogram decoder → vocoder (WaveNet/WaveRNN/HiFi-GAN)
- **Autoregressive**: generates mel frames one at a time; attention aligns text to audio
- **Vocoder**: converts mel spectrogram to waveform; WaveNet (slow), WaveRNN, HiFi-GAN (fast, high quality)

#### VITS (Kim et al. 2021)
- **End-to-end**: text → waveform directly (no separate vocoder)
- **Architecture**: VAE + normalizing flows + adversarial training
- **Advantages**: single-stage, high quality, supports multi-speaker
- **Monotonic Alignment Search (MAS)**: learns text-audio alignment without attention

#### Modern TTS
- **FastSpeech 2**: non-autoregressive; parallel mel generation; duration/pitch/energy predictors
- **VALL-E** (Wang et al. 2023): neural codec language model; few-shot TTS from 3-second enrollment
- **Bark** (Suno): GPT-style generative model for speech, music, sound effects
- **Coqui TTS**: open-source TTS toolkit; supports VITS, Tacotron, etc.
- **Cantonese TTS**: limited compared to Mandarin; Google TTS supports yue-HK; some open models emerging

### 8.3 Voice Cloning & Speaker Verification
- **Voice cloning**: generate speech in target speaker's voice
  - **Speaker embedding**: extract speaker representation (d-vector, x-vector) from reference audio
  - **Zero-shot**: clone from few seconds of audio (VALL-E, YourTTS)
  - **Fine-tuning**: adapt TTS model on target speaker data
- **Speaker verification**: confirm speaker identity
  - **Architecture**: speaker encoder (ECAPA-TDNN, ResNet) → embedding → cosine similarity
  - **Tasks**: text-dependent (fixed phrase) vs text-independent
  - **Evaluation**: EER (Equal Error Rate), minDCF
  - **Anti-spoofing**: detect synthetic/replayed speech (ASVspoof challenge)

---

## 9. Information Retrieval

### 9.1 Sparse Retrieval
- **TF-IDF**: term frequency × inverse document frequency
  - TF(t,d) × IDF(t) = (count of t in d / |d|) × log(N / df(t))
  - Represents documents as sparse vectors in vocabulary space
- **BM25** (Robertson et al. 1995): probabilistic relevance model
  - BM25(q,d) = Σ IDF(qᵢ) · (f(qᵢ,d)·(k₁+1)) / (f(qᵢ,d) + k₁·(1-b+b·|d|/avgdl))
  - k₁ ≈ 1.2 (term frequency saturation), b ≈ 0.75 (length normalization)
  - Still competitive baseline; used in Elasticsearch, Lucene, Solr

### 9.2 Dense Retrieval
- **DPR** (Dense Passage Retrieval, Karpukhin et al. 2020):
  - Separate BERT encoders for query and passage
  - Training: in-batch negatives + hard negatives; contrastive loss
  - Retrieval: MIPS (Maximum Inner Product Search) with FAISS
- **ColBERT** (Khattab & Zaharia 2020):
  - **Late interaction**: encode query and document tokens separately, then compute MaxSim
  - score(q,d) = Σᵢ maxⱼ qᵢᵀdⱼ (sum of max similarities for each query token)
  - Efficient: document encodings can be precomputed and indexed
  - ColBERTv2: compression with residual encoding
- **Contriever** (Izacard et al. 2022): unsupervised dense retrieval pre-training
- **E5, GTE, BGE**: modern embedding models; instruction-tuned for retrieval
- **Embedding dimensions**: typically 768 or 1024; some models support matryoshka embeddings (variable dimensionality)

### 9.3 Reranking
- **Cross-encoder reranker**: jointly encode query + document; more accurate but slower (can't precompute)
- **Pipeline**: sparse/dense retrieval (top-k) → cross-encoder reranking (top-n)
- **Models**: monoT5, RankLLaMA, Cohere Rerank, cross-encoder/ms-marco-MiniLM
- **Listwise reranking**: LLM ranks a list of documents in one pass

### 9.4 Semantic Search
- **Sentence embeddings**: Sentence-BERT (SBERT), instructor embeddings
- **Vector similarity**: cosine similarity, dot product, L2 distance
- **ANN (Approximate Nearest Neighbors)**: HNSW, IVF, PQ (Product Quantization)
- **Hybrid search**: combine BM25 (lexical) + dense (semantic) with reciprocal rank fusion (RRF) or learned combination

### 9.5 Knowledge Graphs
- **Structure**: (subject, predicate, object) triples; entities and relations
- **Major KGs**: Wikidata, DBpedia, Freebase (deprecated), YAGO, ConceptNet
- **KG embeddings**: TransE (translation), RotatE (rotation), ComplEx (complex vectors)
- **KG + LLM**: use KGs to ground LLM outputs, reduce hallucination; GraphRAG
- **SPARQL**: query language for RDF knowledge graphs
- **Ontologies**: OWL, RDFS; formal specification of concepts and relationships

---

## 10. Multilingual NLP

### 10.1 Cross-Lingual Transfer
- **Zero-shot transfer**: train on source language (usually English), evaluate on target language
- **Translate-train**: translate training data to target language; train on translated data
- **Translate-test**: translate test data to English; use English model
- **Few-shot cross-lingual**: small amount of target language data for fine-tuning

### 10.2 Multilingual Models
- **mBERT** (Multilingual BERT): 104 languages, shared WordPiece vocab (110K tokens); surprisingly good zero-shot cross-lingual transfer
- **XLM-R** (XLM-RoBERTa, Conneau et al. 2020): 100 languages, SentencePiece (250K vocab); significantly better than mBERT
  - Trained on CC-100 (2.5TB cleaned CommonCrawl)
  - Strong cross-lingual NER, classification, QA
- **mT5**: multilingual T5; encoder-decoder; mC4 corpus (101 languages)
- **BLOOM**: open multilingual LLM; 46 languages + 13 programming languages
- **NLLB**: specialized for translation; 200 languages
- **Aya** (Cohere): multilingual instruction-tuned model; 100+ languages

### 10.3 Language-Specific Challenges

#### CJK Segmentation
- No whitespace → word boundary ambiguity
- Chinese: 結合 = 結+合 or 結合? Context-dependent segmentation
- Japanese: mixed scripts complicate boundaries; MeCab handles well
- Korean: Hangul syllable blocks; agglutinative morphology; jamo decomposition useful for subword models
- **Character-level models** increasingly preferred in neural systems to avoid segmentation errors

#### Arabic Morphology
- **Root-pattern (templatic) morphology**: trilateral roots (k-t-b = writing) + vowel patterns
  - kataba (he wrote), kutiba (it was written), kitaab (book), kaatib (writer), maktaba (library)
- **Rich inflection**: gender, number, case, definiteness, person, aspect, mood
- **Clitics**: proclitics (wa-, fa-, bi-, li-) and enclitics (-hu, -haa, -hum)
- **Script challenges**: right-to-left, contextual letter forms, optional diacritics (tashkeel)
- **Tools**: CAMeL Tools, Farasa, MADAMIRA for morphological analysis and disambiguation

#### Other Challenges
- **Agglutinative languages** (Turkish, Finnish, Hungarian): long words with many morphemes; need morphological segmentation
- **Tonal languages** (Cantonese, Mandarin, Thai, Vietnamese): tone affects meaning; critical for ASR/TTS
- **Low-resource languages**: limited training data; transfer learning, data augmentation, multilingual models essential
- **Code-switching**: mixing languages within utterance; common in HK (Cantonese-English), India (Hindi-English)

---

## 11. Key Textbooks & References

### 11.1 Jurafsky & Martin — Speech and Language Processing (SLP)
- **The** NLP textbook; 3rd edition draft freely available online
- Covers: regex, tokenization, n-grams, Bayes, logistic regression, embeddings, neural nets, transformers, sequence labeling, parsing, semantics, discourse, MT, QA, dialogue, speech
- Essential reading for any NLP course or comprehensive exam

### 11.2 Manning & Schutze — Foundations of Statistical NLP
- Classic (1999) but foundational statistical methods still relevant
- Covers: probability, information theory, collocations, HMMs, POS tagging, PCFG, lexical acquisition, clustering, IR
- Historical importance; much superseded by neural methods but mathematical foundations still valid

### 11.3 Goldberg — Neural Network Methods for NLP
- Yoav Goldberg's primer on neural NLP (2017)
- Covers: feed-forward, CNNs, RNNs, attention, tree-structured networks, structured prediction
- Excellent bridge between classical ML and modern deep learning for NLP
- Concise and mathematically clear

### 11.4 Additional Key References
- **Eisenstein** — Introduction to NLP (2019): modern, covers both classical and neural
- **Bender** — Linguistic Fundamentals for NLP (2013): bridges linguistics and NLP; essential for understanding what NLP systems actually model
- **Bender & Koller** (2020) — "Climbing towards NLU: On Meaning, Form, and Understanding in the Age of Data" (Octopus paper): philosophical critique of LLMs and meaning
- **Chomsky** — Syntactic Structures (1957), Aspects (1965), Minimalist Program (1995): foundational generative grammar
- **Sag, Wasow & Bender** — Syntactic Theory: A Formal Introduction (HPSG textbook)
- **Bresnan et al.** — Lexical-Functional Syntax (LFG textbook)
- **Heim & Kratzer** — Semantics in Generative Grammar: formal semantics textbook
- **Kamp & Reyle** — From Discourse to Logic: DRT
- **Prince & Smolensky** — Optimality Theory: foundational OT
- **Matthews** — Morphology (Cambridge Textbooks in Linguistics)
- **Ladefoged & Johnson** — A Course in Phonetics
- **Hayes** — Introductory Phonology

### 11.5 Cantonese-Specific References
- **Matthews & Yip** — Cantonese: A Comprehensive Grammar: the standard reference grammar
- **Bauer & Benedict** — Modern Cantonese Phonology
- **LSHK Jyutping**: https://jyutping.org/
- **CantoDict**: community dictionary with Jyutping
- **words.hk (粵典)**: modern crowdsourced Cantonese dictionary
- **HKCANCOR**: Hong Kong Cantonese Corpus (annotated spoken corpus)
- **PyCantonese**: Python library for Cantonese linguistics (Lee 2015)

---

## Quick Reference: Common Tasks & Tools

| Task | Tool/Model | Notes |
|------|-----------|-------|
| Chinese segmentation | jieba, pkuseg | Add custom dict for domain terms |
| Cantonese processing | PyCantonese | Jyutping conversion, POS, corpus |
| Japanese tokenization | MeCab, SudachiPy | MeCab with ipadic/unidic |
| Multilingual embeddings | XLM-R, mBERT | XLM-R preferred |
| Sentence embeddings | SBERT, E5, BGE | For semantic search |
| NER (multilingual) | XLM-R fine-tuned | WikiANN for training |
| MT evaluation | COMET, chrF, BLEU | COMET > chrF > BLEU for quality |
| ASR (multilingual) | Whisper large-v3 | Use language tag for Cantonese |
| TTS | VITS, Coqui | Limited Cantonese support |
| Dense retrieval | ColBERTv2, E5 | Hybrid with BM25 recommended |
| Fine-tuning LLM | QLoRA | Most parameter-efficient |
| Dependency parsing | Stanza, spaCy | UD-based; spaCy for production |
