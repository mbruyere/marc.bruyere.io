# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## About This Repository

This is Marc Bruyere's academic website built with Hugo and the Wowchemy Academic theme. It's a static site showcasing research publications, projects, and professional information in the field of computer networking.

## Development Commands

### Building and Serving
- `hugo` - Build the static site
- `hugo server` - Start development server with live reload
- `hugo --gc --minify` - Build with garbage collection and minification for production

### Deployment
The site is deployed to Netlify with automatic builds from git commits. The Netlify configuration is in `netlify.toml`.

## Architecture and Structure

### Content Organization
- `content/authors/admin/` - Main author profile (Marc Bruyere)
- `content/publication/` - Academic publications (each in separate folder with `index.md` and `cite.bib`)
- `content/project/` - Research projects
- `content/post/` - Blog posts
- `content/event/` - Events and talks

### Configuration
- `config/_default/` - Hugo configuration files
  - `config.yaml` - Main site configuration
  - `params.yaml` - Theme parameters and site settings
  - `menus.yaml` - Navigation menus
  - `languages.yaml` - Language settings

### Content Management
- Publications use BibTeX format (`cite.bib` files) and markdown (`index.md`)
- Images and assets are stored in respective content folders
- Static files (like PDFs) go in `static/uploads/`

### Theme and Styling
- Uses Wowchemy v5 theme via Hugo modules
- Theme configuration in `config/_default/params.yaml`
- Custom styling possible through theme parameters

### Hugo Modules
The site uses Hugo modules for theme management:
- `github.com/wowchemy/wowchemy-hugo-themes/modules/wowchemy/v5`
- `github.com/wowchemy/wowchemy-hugo-themes/modules/wowchemy-plugin-netlify`
- `github.com/wowchemy/wowchemy-hugo-themes/modules/wowchemy-plugin-reveal`

### Publication Workflow
Each publication follows a standard structure:
1. Create folder under `content/publication/`
2. Add `index.md` with frontmatter (title, authors, abstract, etc.)
3. Add `cite.bib` with BibTeX citation
4. Optional: Add `featured.jpg/png` for publication image

## Hugo & Theme Upgrade Notes (evaluated Nov 2026)

- **Versions:** Netlify builds with Hugo 0.119.0; local Hugo is newer (0.170.x, needs Dart Sass via `brew install sass/sass/sass`). The theme is Wowchemy v5 (Bootstrap), frozen since 2023 and no longer maintained.
- **Local patches for newer Hugo** (harmless on 0.119):
  - `layouts/shortcodes/table.html` replaces the removed `getCSV` function.
  - `layouts/partials/blocks/about.biography.html` works around Hugo ≥0.146 template lookup, which otherwise renders the avatar block instead of the biography.
  - `_build` was renamed to `build` in `content/authors/_index.md`.
- **Successor theme:** HugoBlox Kit (`github.com/HugoBlox/kit/modules/blox`, Tailwind). Moving to it is a full migration, not an update:
  - It needs Hugo ≥0.161.1, Node ≥22 and npm Tailwind. Hugo 0.170 also needs `^tailwindcss$` added to `security.exec.allow`.
  - Config moves under `hugoblox:`. Authors move to `data/authors/<slug>.yaml` with the avatar at `assets/media/authors/<slug>.*`.
  - Sections become `publications/blog/projects/events`, so page addresses change and need redirects.
  - The 84 custom templates in `layouts/` don't carry over, and the contact block has no Formspree form.
- **Fonts on the new theme:** a test migration on a throwaway branch built successfully. The current fonts can be reproduced with a custom `data/fonts/minimal.yaml`:
  - Families: Montserrat for headings (weight 400), Roboto for body and menu text, Roboto Mono for code.
  - Line heights: 1.25 for headings, 1.65 for body.
  - Size: the root font size (16.17px, 21px at ≥58em) must be set through a `head-end` hook.

## Key Files to Understand
- `go.mod` - Hugo module dependencies
- `netlify.toml` - Deployment configuration
- `config/_default/config.yaml` - Core Hugo settings
- `content/authors/admin/_index.md` - Main author profile