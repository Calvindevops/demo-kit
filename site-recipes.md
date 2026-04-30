# Site recipes — change it live, in front of the owner

Same wow as the agent recipes, but for the website. **Open Claude Code (or Cursor) in the site repo, type the prompt, watch the page change in localhost.**

## Setup (once, on home wifi)

The kit doesn't ship the full Next.js source (it's a separate ~1GB project). Clone the companion site:

```bash
# Calvin's example site:
git clone https://github.com/Calvindevops/sunny-norevel.git   # if/when this is published
# Or use any Next.js + Tailwind v4 + shadcn/ui scaffold

cd sunny-norevel
npm install
npm run dev   # localhost:3000
```

In a separate terminal pane, in the same directory:

```bash
claude        # Claude Code, or `cursor .` for Cursor, or open VS Code
```

Now you've got: dev server running on localhost:3000 (left pane), AI editor (right pane), and a browser tab. The owner watches the right pane and the browser.

## Why this works

Next.js + Turbopack hot-reloads in **~200ms** on a saved file. The AI edits a file. Browser refreshes itself. Total perceived latency from "the AI types" to "the page changes": **under 1 second**.

That's the wow. The owner has never seen anything change that fast.

---

## Recipe 1 — Change the hero subtitle

**Owner says:** "Make it say 'best chicken hibachi in JC' instead."

**You type in Claude Code:**
> Change the hero subtitle in `src/app/page.tsx` to "Best chicken hibachi in Jersey City. Pickup or delivery."

**What happens:** Claude Code finds the `<p>` under the `<h1>Sunny Hibachi</h1>` (around line 38), edits the text, saves. Page reloads. Done.

**Time:** ~15 seconds.

---

## Recipe 2 — Swap the address

**Owner says:** "I'm moving to a new spot in 3 weeks — can you change the address?"

**You type:**
> Change every reference to "446 West Side Ave, Jersey City, NJ 07304" to "920 Bergen Ave, Jersey City, NJ 07306". Update the map embed too.

**What happens:** Claude Code does a project-wide search-replace, including the iframe `src` URL on the map. Page refresh, new address in hero / find-us / map / FAQs.

**Time:** ~30 seconds.

---

## Recipe 3 — Add a featured item

**Owner says:** "Can we feature my new dish — General Tso's chicken? $11.50 pickup, $14 delivery."

**You type:**
> Add a "Featured" section above the menu in `src/app/page.tsx`. Include: General Tso's Chicken, $11.50 pickup / $14.00 delivery, "Crispy white meat in our house sweet-and-spicy sauce." Style it like the other dark glass cards. Add a NEW pill that says "★ NEW".

**What happens:** New section gets injected, existing card style cloned. New pill in accent color. Page refreshes.

**Time:** ~60 seconds.

---

## Recipe 4 — Change the brand color

**Owner says:** "Can you make it more red? The current orange is too soft."

**You type:**
> Change `--accent` in `src/app/globals.css` from the current amber to a deep hibachi red (around `oklch(0.55 0.20 25)`). Make sure the contrast still passes WCAG AA on the dark backgrounds.

**What happens:** Single CSS variable change cascades through every accent-colored element on the page. Buttons, pills, dividers, hover states — all update at once.

**Time:** ~20 seconds.

---

## Recipe 5 — Add a holiday announcement bar

**Owner says:** "We're closed Christmas Day this year — can the site say that?"

**You type:**
> Add an announcement bar above the header in `src/app/page.tsx` that says "Closed December 25 — back open the 26th. Order ahead for Christmas Eve." Make it dismissable (small × button) and use accent color background. Persist dismissal in localStorage.

**What happens:** New `<AnnouncementBar>` component or inline JSX above the existing sticky header. Closeable, persistent.

**Time:** ~90 seconds (it's the most complex of the 5).

---

## What to say while it's working

> "She just typed plain English. The page changed. No code I had to write,
> no developer she has to call. If something on your menu changes Wednesday
> at noon, I can update it from a phone in twenty seconds."

That sentence is the close. Don't say it before — let her see the speed first, then explain.

---

## If she tests something the AI gets wrong

It will happen. The AI will:
- Pick the wrong file
- Change the wrong text
- Generate something off-brand

**Don't panic. Don't explain.** Just say:
> "Watch this — I'll redirect it."

Then in Claude Code: `redirect — that change went into the wrong section. Put it in the hero, not the menu, and use the accent color from globals.css.`

Recovery looks more impressive than the original change. Use it.

---

## What this is NOT

- **Real-time co-editing** with the AI (that's not how Claude Code works — it edits, you watch).
- **A no-code site builder.** It's a real Next.js codebase. The AI knows how to edit it.
- **Always going to work first try.** Plan recipe 1 or 2 as the opener. The simpler the prompt, the more reliable.
