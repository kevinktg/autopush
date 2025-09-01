# Research-to-Publication Workflow Template

This repository serves as a comprehensive template for transforming research materials into polished, interactive web presentations with automated publishing to GitHub Pages.

## 🚀 Quick Start

1. **Unzip your research files** into the repository root (creates folders like `migration-aus/`)
2. **Run the organization script**: `organize-files.bat`
3. **Enhance the presentation**: `enhance-index.bat`
4. **Publish to GitHub Pages**: `publish-github.bat`
5. **Share via email**: Use `email.html` template

## 📁 File Organization

The script automatically organizes files into:

- **`audio/`** - Audio files renamed with `audio_` prefix
- **`reports/`** - HTML files:
  - `email_*.html` - Smaller files (<10KB) for email sharing
  - `website_*.html` - Larger files for web display
- **`documents/`** - PDF, DOC, TXT, MD files
- **`research/`** - Images, data files, research assets

## 🛠️ Usage

### Complete Workflow

```batch
# 1. Unzip research files to repository root (creates folders like migration-aus/)
# Extract your zip file here

# 2. Organize and rename files
organize-files.bat

# 3. Enhance presentation with audio and AI features
enhance-index.bat

# 4. Publish to GitHub Pages
publish-github.bat

# 5. Share via email (optional)
# Edit email.html with your repository URLs
```

### Supported File Types

- **Audio**: `.mp3`, `.wav`, `.m4a`, `.aac`, `.flac`
- **HTML Reports**: `.html` (auto-categorized by size)
- **Documents**: `.pdf`, `.docx`, `.doc`, `.txt`, `.md`
- **Research**: `.png`, `.jpg`, `.jpeg`, `.gif`, `.svg`, `.csv`, `.json`, `.xml`

## 📄 Template Features

- **Interactive Web Interface**: Modern `index.html` with GSAP animations
- **Audio Integration**: Custom audio player with autoplay capabilities
- **AI Chat Interface**: DocGPT-powered Q&A on research content
- **Automatic File Organization**: Smart categorization and renaming
- **GitHub Pages Publishing**: One-click deployment to live website
- **Email Distribution**: Professional `email.html` template for sharing
- **Responsive Design**: Mobile-first approach with touch interactions
- **Dark Theme**: Modern UI with gradient backgrounds and smooth transitions

## 🌐 GitHub Pages Setup

### Automatic Setup (Recommended)

1. Run `publish-github.bat` after enhancing your presentation
2. The script will guide you through repository creation
3. GitHub Pages will be automatically enabled

### Manual Setup

1. Go to repository Settings → Pages
2. Select source: Deploy from branch `main`
3. Your site will be available at: `https://username.github.io/repository-name`

## 📧 Email Distribution

Use the `email.html` template to share your research presentation:

1. Edit the placeholder URLs in `email.html`
2. Replace `YOUR_USERNAME` and `REPO_NAME` with your actual GitHub details
3. Send the HTML file or copy the content to your email client
