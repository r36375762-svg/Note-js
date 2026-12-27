# Sawan Senior Secondary School — NestJS Website

This project uses **NestJS** as the Node.js server framework. It serves a simple HTML, CSS and JavaScript school website.

## Features
- School header, navigation, banner and footer
- English, Hindi and Punjabi language switching
- Computer Lab, Science Lab and Library sections
- School gallery with left-to-right marquee animation
- Admissions, About Us, Facilities and Contact sections
- Responsive design for mobile and desktop

## Requirements
- Node.js (use a current LTS version)
- npm

## Run the project

1. Extract the ZIP file.
2. Open the extracted project folder in VS Code.
3. Open the VS Code terminal in this folder.
4. Install dependencies:

   ```bash
   npm install
   ```

5. Start NestJS in development mode:

   ```bash
   npm run start:dev
   ```

6. Visit:

   http://localhost:3000

## Build for production

```bash
npm run build
npm run start:prod
```

## Project structure

```text
Sawan_Senior_Secondary_School_NestJS/
├── src/
│   ├── main.ts
│   └── app.module.ts
├── public/
│   ├── index.html
│   ├── css/
│   │   └── style.css
│   └── js/
│       └── script.js
├── package.json
├── nest-cli.json
└── tsconfig.json
```

## Beginner explanation
- `src/main.ts` starts the NestJS application.
- `src/app.module.ts` tells NestJS to serve the website files from `public`.
- `public/index.html` contains the website sections.
- `public/css/style.css` controls the design and marquee animations.
- `public/js/script.js` controls the language buttons and mobile menu.

## Before publishing
The photos are illustrative images loaded from Unsplash, not verified photographs of this school. Replace their URLs in `public/index.html` with real school photographs. Add verified school phone, email, admission dates, staff details and official links before publishing. Confirm the school's current affiliation wording before public use.
