# Personal Website: James Healy

The source of [jameshealy.co.uk](https://jameshealy.co.uk): one static page built with
[Astro](https://astro.build/), [Tailwind CSS](https://tailwindcss.com/) and [daisyUI](https://daisyui.com/).
It ships no JavaScript.

## Commands

Run these from the root of the project. Node 22.23.4 or later is required.

| Command           | Action                                              |
| :---------------- | :-------------------------------------------------- |
| `npm install`     | Install dependencies                                |
| `npm run dev`     | Start the dev server at `localhost:4321`            |
| `npm run build`   | Type-check, then build the static site to `./dist/` |
| `npm run preview` | Serve the built site locally                        |
| `npm run format`  | Format the code with Prettier                       |

## Structure

```
src/
  pages/index.astro     the page, with its content inline
  layouts/Layout.astro  the HTML shell and head metadata
  styles/global.css     Tailwind, the daisyUI theme, the font and the brand colours
  components/           site pieces: SiteNav, Hero, SkillCard, ProjectTile
  components/ui/        owned daisyUI components
  components/images/    images, optimised at build time
```

## Components

`src/components/ui/` holds the site's own copy of each daisyUI component it uses, shadcn-style: one
`.astro` file per component, edited in place. daisyUI component classes (`btn`, `card`, …) appear
only there, so the page and the site pieces read as plain components.

To add one, copy the shape of `ui/Button.astro`: extend `HTMLAttributes` for the root element,
spread the rest attributes, merge the caller's `class` last, and map each variant through a
`Record<Variant, string>` of complete class strings. Build only the variants the page uses.

## Deployment

A Cloudflare Worker serves `dist/` as static assets (`wrangler.jsonc`). Workers Builds deploys every
push to `main`: it runs `npm run build`, then `npx wrangler deploy`.
..