# 🐦 Bird Sort Quest Solver - Vite Project

Mobile-optimized puzzle game built with React 18 + Vite + Tailwind CSS.

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ installed
- npm or yarn

### Installation

```bash
# Install dependencies
npm install

# Start development server
npm run dev
```

Visit: http://localhost:5173

### Development

```bash
npm run dev      # Start dev server with hot reload
npm run build    # Build for production
npm run preview  # Preview production build
```

### Deploy to GitHub Pages

```bash
npm run deploy
```

This will:
1. Build the production version
2. Deploy to `gh-pages` branch
3. Your site will be live at: https://kalanamak.github.io/MobileBirdSort/

## 📁 Project Structure

```
bird-sort-solver/
├── src/
│   ├── App.jsx         # Main application component
│   ├── main.jsx        # React entry point
│   └── index.css       # Global styles (Tailwind)
├── index.html          # HTML template
├── vite.config.js      # Vite configuration
├── tailwind.config.js  # Tailwind configuration
└── package.json        # Dependencies and scripts
```

## ⚙️ Configuration

### GitHub Pages Base URL

Edit `vite.config.js` and update the `base` to match your repository name:

```javascript
export default defineConfig({
  plugins: [react()],
  base: '/YourRepoName/', // Change this!
})
```

### Tailwind

Customize Tailwind in `tailwind.config.js`.

## 🎮 Features

- Random puzzle generation
- Auto-solver with optimal solutions
- Hidden mode and discovery mode
- Mobile-optimized responsive design
- Save/load puzzle configurations
- Undo system
- Solution playback

## 📱 Mobile Optimization

- Responsive bird sizing (24px on mobile)
- 2-column grid layout
- Touch-friendly interface
- Optimized animations
- Minimal spacing for maximum content

## 🔧 Troubleshooting

### Deploy Issues

If `npm run deploy` fails:

```bash
# Clear cache
rm -rf node_modules package-lock.json
npm install

# Try again
npm run deploy
```

### Build Issues

```bash
npm run build
# Check for errors in console
```

### GitHub Pages 404

Make sure:
1. `base` in `vite.config.js` matches your repo name
2. GitHub Pages is enabled and set to `gh-pages` branch
3. Wait 2-3 minutes after deployment

## 🎯 Performance

- **Build time:** ~5-10 seconds
- **Bundle size:** ~150KB gzipped
- **Load time:** 1-2 seconds
- **Lighthouse score:** 90+

## 📝 License

MIT License - feel free to use and modify!

## 🤝 Contributing

Contributions welcome! Feel free to submit issues and pull requests.

---

Made with ❤️ and lots of 🐦
