# browse mcp

Use `browse` MCP for browser automation (connected to user's real browser via extension, e.g. Helium). Don't search for browser binary paths — just invoke `browse` tools directly.

## tools

- `status`: check relay, connected browsers, pairing state, and open tabs. Call first. If paired-offline or reconnecting, wait via shell `sleep` and retry (no `setTimeout` in `execute`).
- `tabs`: `list`, `new`, or `close` background tabs (`tab` id or custom `id` like `work-mail`). Use only tabs you opened or tabs the user lent (`lent: true`). Close tabs you opened when done.
- `execute`: run async JS on relay sandbox (no Node, `require`/`import`, `fs`, `process`, or `fetch`). Synchronous code stops after ~2s without `await`.

## workflow

1. Call `status` to confirm browser is connected.
2. Open or reuse a tab:
   - `tabs({ action: "new", url })`, or
   - `execute` without `tab` calling `await page.goto(url)` (returns `tab: <id>`).
   - Reuse that `tab` on subsequent calls (keeps `state`).
3. Inspect before acting with `snapshot()` (or `browse.snapshot({ tab })`). Refs like `e12` go stale after DOM/navigation changes — resnapshot.
4. Act with `ref("e12")` locators or `browse.click/fill/type/select/hover/drag` using `ref` + `tab`.
5. Verify with fresh `snapshot()` or `return await page.screenshot()`.
6. Close tabs you opened (`page.close()` or `tabs({ action: "close", tab })`).

## rules

- `fetch` belongs to the page (`page.evaluate`), not the sandbox.
- Prefer `snapshot()` + `ref(...)` over guessing CSS selectors.
- Use `handoff(message)` only when user input is required (login, 2FA, passkey, CAPTCHA, payment). Never retry-loop a blocked site.
- Never solve or bypass CAPTCHAs or anti-bot gates.
- Do not touch user tabs unless lent or explicitly requested.
