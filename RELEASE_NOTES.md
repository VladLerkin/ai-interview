# Release Notes

## v1.0.3
**Release Date:** December 17, 2026

### Bug Fixes & Maintenance
- **Dependency Updates:** Updated runtime and dev dependencies to latest stable releases (`@langchain/langgraph` 1.8.1, `@langchain/openai` 1.9.0, `@langchain/anthropic` 1.6.10, `@langchain/core` 1.5.6, `@langchain/google-genai` 2.3.11, `@pixiv/three-vrm` 3.6.1, `lucide-react` 1.94.0, `vite` 8.4.4, `oxlint` 1.98.0, `@types/node` 26.6.12, `@types/react` 19.3.4).
- **Security Fixes:** Resolved 7 transitive security advisories (1 critical, 2 high, 3 moderate, 1 low) via `npm audit fix`.
- **Documentation:** Synced `README.md` LangGraph and Vite version badges with updated dependencies.

## v1.0.2
**Release Date:** December 14, 2026

### UI & Usability
- **Support the Project:** Added a localized "Support the Project" button linking to DonationAlerts in the `SetupModal` footer (`src/components/SetupModal.tsx`, `src/lib/i18n.ts`).

## v1.0.1
**Release Date:** December 14, 2026

### Documentation & Maintenance
- **Support the Project:** Added DonationAlerts badge and dedicated "Support the Project" section to `README.md`.
- **Developer Tooling:** Added `README.md` version sync check to the `check-updates` agent skill.

## v1.0.0
**Release Date:** November 30, 2026

### 🎙️ Core Features & Capabilities
- **Agentic LangGraph Workflow:** State graph-driven interview lifecycle adapting stages dynamically (Warm-up, Technical Deep-Dive, System Design, Behavioral STAR, and Wrap-up).
- **Interactive 3D Avatar:** Three.js-powered VRM and GLB avatar models featuring procedural breathing, eye contact, blinking, and natural micro-expressions.
- **Audio-Driven Phonetic Lip-Sync:** Real-time audio viseme tracking synchronized with speech synthesis and full phonetic support for English, CJK, and European languages.
- **Edge Neural TTS:** Microsoft Edge neural speech synthesis with native Cloudflare Pages Functions serverless proxy and local WebSocket fallback.
- **CV & Vacancy Grounding:** Built-in PDF resume parser (`pdfjs-dist`) and automatic job description structuring.
- **Multi-Provider LLM Support:** Seamless integration with Google Gemini, OpenAI, Anthropic, and DeepSeek, with in-app connectivity testing.
- **Multilingual Support:** UI localization, tailored prompts, and natural female neural voices across 13 languages (EN, RU, ES, IT, DE, FR, EL, TR, HE, KA, ZH, JA).
- **Instant Assessment & Feedback:** Live feedback panel providing tips on grammar, clarity, vocabulary, and phrasing.
- **PWA Ready:** Installable Progressive Web App with offline service worker support and mobile-responsive layout.
