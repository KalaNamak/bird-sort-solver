# 🚀 Deployment Instructions

## Step-by-Step Guide to Deploy Your Vite Project

### Step 1: Download and Extract

1. Download the `vite-project.zip` file
2. Extract it to your desired location
3. Open terminal/command prompt in the extracted folder

### Step 2: Install Dependencies

```bash
# Navigate to project folder
cd bird-sort-solver

# Install all dependencies (this may take 2-3 minutes)
npm install
```

You should see:
```
added 250 packages, and audited 251 packages in 45s
```

### Step 3: Test Locally

```bash
# Start development server
npm run dev
```

You should see:
```
VITE v5.0.8  ready in 500 ms

➜  Local:   http://localhost:5173/
➜  Network: use --host to expose
```

Open your browser to http://localhost:5173 and test the app.

Press `Ctrl+C` to stop the dev server.

### Step 4: Configure for Your Repository

**IMPORTANT:** Open `vite.config.js` and update the base URL:

```javascript
export default defineConfig({
  plugins: [react()],
  base: '/MobileBirdSort/', // Change to YOUR repo name
})
```

If your repo is named something else, change it to match exactly (including the slashes).

### Step 5: Build the Project

```bash
npm run build
```

You should see:
```
✓ 500 modules transformed.
dist/index.html                   0.46 kB │ gzip:  0.30 kB
dist/assets/index-AbCdEf12.css    7.81 kB │ gzip:  2.31 kB
dist/assets/index-XyZ789Ab.js   142.35 kB │ gzip: 45.78 kB
✓ built in 2.45s
```

### Step 6: Deploy to GitHub Pages

#### Option A: Using npm script (Recommended)

```bash
npm run deploy
```

This will:
1. Build your project
2. Create/update `gh-pages` branch
3. Push the built files to GitHub

You should see:
```
Published
```

#### Option B: Manual Deployment

If npm deploy doesn't work:

```bash
# Build first
npm run build

# Navigate to dist
cd dist

# Initialize git
git init
git add .
git commit -m "Deploy to GitHub Pages"

# Push to gh-pages branch
git branch -M gh-pages
git remote add origin https://github.com/kalanamak/MobileBirdSort.git
git push -f origin gh-pages

cd ..
```

### Step 7: Configure GitHub Pages

1. Go to https://github.com/kalanamak/MobileBirdSort/settings/pages
2. Under "Source", select **Deploy from a branch**
3. Select branch: **gh-pages**
4. Select folder: **/ (root)**
5. Click **Save**

### Step 8: Wait and Visit

Wait 1-2 minutes for GitHub to deploy, then visit:

**https://kalanamak.github.io/MobileBirdSort/**

🎉 Your app should now be live!

## Updating Your Site

After making changes:

```bash
# Make your changes to src/App.jsx or other files

# Test locally
npm run dev

# When satisfied, deploy
npm run build
npm run deploy
```

## Common Issues

### Issue: npm: command not found

**Solution:** Install Node.js from https://nodejs.org

### Issue: Permission denied

**Solution:** 
```bash
# On Mac/Linux
sudo npm install

# Or fix permissions
sudo chown -R $USER /usr/local/lib/node_modules
```

### Issue: Deploy fails with "Permission denied (publickey)"

**Solution:** Set up GitHub authentication:

```bash
# Use HTTPS instead of SSH
git remote set-url origin https://github.com/kalanamak/MobileBirdSort.git

# Or set up SSH key
# Follow: https://docs.github.com/en/authentication/connecting-to-github-with-ssh
```

### Issue: 404 on GitHub Pages

**Solution:** 
1. Check `vite.config.js` base matches your repo name
2. Make sure GitHub Pages is set to `gh-pages` branch
3. Wait 5 minutes for propagation

### Issue: Blank page after deployment

**Solution:**
1. Check browser console for errors (F12)
2. Verify `base` path in `vite.config.js`
3. Make sure files deployed to `gh-pages` branch:
   ```bash
   git branch -a
   # Should show: remotes/origin/gh-pages
   ```

### Issue: Styles not working

**Solution:**
```bash
# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install
npm run build
npm run deploy
```

## Project Commands Reference

| Command | Description |
|---------|-------------|
| `npm install` | Install dependencies (first time only) |
| `npm run dev` | Start development server |
| `npm run build` | Build for production |
| `npm run preview` | Preview production build |
| `npm run deploy` | Deploy to GitHub Pages |

## File Structure

```
bird-sort-solver/
├── dist/                    # Built files (created by npm run build)
├── node_modules/            # Dependencies (created by npm install)
├── src/
│   ├── App.jsx             # Your main app ✏️ EDIT THIS
│   ├── main.jsx            # Entry point
│   └── index.css           # Global styles
├── .gitignore              # Git ignore rules
├── index.html              # HTML template
├── package.json            # Dependencies and scripts
├── postcss.config.js       # PostCSS configuration
├── tailwind.config.js      # Tailwind configuration
└── vite.config.js          # Vite configuration ⚙️ UPDATE BASE URL
```

## Development Workflow

1. **Make changes** to `src/App.jsx`
2. **Test locally**: `npm run dev`
3. **Build**: `npm run build`
4. **Deploy**: `npm run deploy`
5. **Visit**: https://kalanamak.github.io/MobileBirdSort/

## Performance Comparison

| Metric | CDN Approach | Vite Build |
|--------|--------------|------------|
| First Load | 15-30s | 1-2s |
| Bundle Size | 2.5MB | 150KB |
| Mobile Performance | Poor | Excellent |
| Build Time | N/A | 5-10s |

## Need Help?

- Check the main `README.md`
- Review `VITE_GITHUB_PAGES_GUIDE.md`
- Open an issue on GitHub
- Check browser console (F12) for errors

## Success Checklist

- [ ] Extracted project files
- [ ] Ran `npm install` successfully
- [ ] Tested with `npm run dev`
- [ ] Updated `base` in `vite.config.js`
- [ ] Built with `npm run build`
- [ ] Deployed with `npm run deploy`
- [ ] Configured GitHub Pages settings
- [ ] Waited 2-3 minutes
- [ ] Visited site and it works!

---

**Your site:** https://kalanamak.github.io/MobileBirdSort/

🎉 Congratulations on deploying your optimized app!
