# AI Document Browser - Complete Guide

**Single-file portable document browser with Intel NPU/GPU acceleration**

---

## Quick Start

```bash
# Just run it:
python3 doc_browser_ai.py

# Or specify directory:
python3 doc_browser_ai.py /path/to/docs

# Check hardware:
python3 doc_browser_ai.py --check-hardware

# Generate Docker setup:
python3 doc_browser_ai.py --docker-init
```

**First run:** Auto-installs dependencies (takes 2-3 minutes)
**Subsequent runs:** Instant startup

---

## Features

### 🎨 **Dark Mode by Default**
- Professional VS Code-style dark theme
- Easy on the eyes for long reading sessions
- High contrast for readability
- Syntax-highlighted markdown

### 🧠 **AI-Powered Analysis**
- **NPU Acceleration:** 40 TOPS on Intel Core Ultra 7 165H
- **Semantic Search:** Find documents by meaning, not just keywords
- **Auto-Summarization:** AI extracts key points
- **Q&A System:** Ask questions about documents
- **Data Extraction:** Auto-find IPs, emails, passwords, URLs

### 📁 **Intelligent File Organization**
Documents automatically categorized into:
- 🔐 **Security & Credentials** - Auth, passwords, SSH, threats
- 📊 **Analysis & Reports** - Audits, assessments, crack times
- 🌐 **Network & URLs** - Domains, IPs, escalation paths
- 📚 **Documentation** - Guides, database docs, action plans
- 🐳 **Docker & Deployment** - Container configs
- 💾 **Database Files** - SQL dumps
- 📄 **Quick Reference** - Summaries, checklists

### 📝 **Markdown Syntax Highlighting**
- Headers in blue/cyan/teal (H1/H2/H3)
- Code blocks with dark background
- Inline code highlighting
- Bold and italic text
- Clickable-style links
- Formatted tables
- List items
- Blockquotes

### 🚀 **Hardware Acceleration**
- **NPU (Neural Processing Unit):** AI inference at 40 TOPS
- **Intel Arc GPU:** Image processing, OCR
- **CPU Fallback:** Works everywhere
- **Auto-detection:** Chooses best device automatically

---

## Hardware Support

### Verified On:
```
CPU: Intel Core Ultra 7 165H (Meteor Lake)
NPU: Intel AI Boost (40 TOPS) ✅
GPU: Intel Arc Graphics ✅
OpenVINO: 2025.3.0 ✅
Devices: CPU, GPU, NPU (all detected)
```

### Requirements:
- **Minimum:** Python 3.8+, pip, tkinter
- **Optimal:** Intel Core Ultra (NPU), OpenVINO installed
- **Works on:** Any system (graceful fallback)

---

## Installation

### Option 1: Direct Run (Recommended)
```bash
# Copy single file to your project:
cp doc_browser_ai.py /path/to/your/project/

# Run it:
cd /path/to/your/project/
python3 doc_browser_ai.py

# Auto-installs:
# - pdfplumber (PDF extraction)
# - Pillow (images)
# - markdown (rendering)
# - numpy, scikit-learn (AI)
# - OpenVINO (if NPU detected)
# - sentence-transformers (semantic search)
# - And more...
```

### Option 2: Docker (Isolated)
```bash
# Generate Docker files:
python3 doc_browser_ai.py --docker-init

# Build and run:
docker-compose up --build

# Includes:
# - NPU device passthrough (/dev/intel_gna)
# - GPU device passthrough (/dev/dri)
# - X11 forwarding for GUI
# - Model caching
```

---

## Usage Guide

### Basic Operations

**1. Browse Documents**
- Left panel shows categorized documents
- Click folder to expand category
- Click document to view

**2. View Content**
- Center panel shows document content
- Markdown files: Syntax highlighted
- PDF files: Extracted text
- SQL files: Syntax colored

**3. Search**
- **Keyword Mode:** Traditional text search
- **Semantic Mode (AI):** Concept-based search
  - Example: Search "how to get root" finds privilege escalation docs
  - Doesn't need exact keywords

**4. AI Features**
- **Summarize:** Click "📝 Summarize (AI)" button
  - Extracts 5 key sentences
  - Uses TF-IDF + embeddings
  - Runs on NPU if available

- **Extract Data:** Click "🔍 Extract Data"
  - Finds all IPs, emails, URLs
  - Detects passwords
  - Lists unique values

- **Ask Questions:** Type in AI panel, click "Ask AI"
  - Uses RAG (Retrieval-Augmented Generation)
  - Finds relevant paragraphs semantically
  - Shows confidence score

### Advanced Features

**Hardware Info**
```bash
python3 doc_browser_ai.py --check-hardware
```
Shows:
- CPU model and cores
- NPU availability
- GPU availability
- OpenVINO devices
- Optimal device selection

**Docker Init**
```bash
python3 doc_browser_ai.py --docker-init
```
Generates:
- Dockerfile (with NPU/GPU support)
- docker-compose.yml
- .dockerignore
- README_DOCKER.md

**No AI Mode** (faster startup)
```bash
python3 doc_browser_ai.py --no-ai
```

---

## File Organization

### Intelligent Categorization

The browser analyzes filenames and automatically organizes them:

**Security Files** → 🔐 Security & Credentials
- Pattern: `security`, `credential`, `password`, `ssh`, `root`, `auth`, `threat`
- Examples: `SSH_ROOT_ACCESS_METHODS.md`, `CREDENTIALS_QUICK_REFERENCE.md`

**Analysis Files** → 📊 Analysis & Reports
- Pattern: `analysis`, `report`, `audit`, `crack`, `time`, `realistic`
- Examples: `SECURITY_CRACK_TIME_ANALYSIS.md`, `THREAT_ACTOR_PRESENTATION.md`

**Network Files** → 🌐 Network & URLs
- Pattern: `network`, `url`, `domain`, `ip`, `escalation`, `server`
- Examples: `NETWORK_MAP.md`, `WEBSITE_URLS_INVENTORY.md`

**Documentation** → 📚 Documentation
- Pattern: `documentation`, `readme`, `guide`, `database.*doc`
- Examples: `DATABASE_DOCUMENTATION.md`, `README.md`

**Database Files** → 💾 Database Files
- Pattern: `.sql` extension
- Examples: `hosting1_mssa.sql`, `webhost_bill.sql`

**Quick Refs** → 📄 Quick Reference
- Pattern: `quick`, `summary`, `reference`
- Examples: `CREDENTIALS_QUICK_REFERENCE.md`, `URL_SUMMARY.txt`

---

## Keyboard Shortcuts

- **Enter:** Open selected file externally
- **Ctrl+F:** Focus search box
- **Escape:** Clear search
- **F5:** Refresh file list

---

## Color Scheme (Dark Mode)

```
Background:       #1e1e1e (dark gray)
Code Background:  #252526 (darker)
Text:             #d4d4d4 (light gray)
Selection:        #264f78 (blue)
Highlight:        #007acc (bright blue)
Success (NPU):    #4ec9b0 (teal)
Warning:          #ce9178 (orange)
Error:            #f48771 (red)
Links:            #3794ff (bright blue)
Comments:         #6a9955 (green)
```

### Markdown Syntax Colors:
- **H1 Headers:** #569cd6 (blue), 16pt bold
- **H2 Headers:** #4ec9b0 (teal), 14pt bold
- **H3 Headers:** #4fc1ff (cyan), 12pt bold
- **Code Blocks:** #ce9178 (orange) on #1a1a1a
- **Inline Code:** #ce9178 on #2d2d2d
- **Lists:** #dcdcaa (yellow)
- **Bold:** #ffffff (white) bold
- **Links:** #3794ff (blue) underlined
- **Tables:** #dcdcaa on #2d2d2d

---

## Technical Details

### Architecture

**Single File Design:**
- 1,923 lines of Python
- 7 classes, 53 functions
- Zero external files (except model cache)
- Completely portable

**Classes:**
1. `HardwareDetector` - NPU/GPU detection
2. `DependencyManager` - Auto-installation
3. `AIModelManager` - OpenVINO model management
4. `DockerGenerator` - Docker file generation
5. `PDFProcessor` - PDF text extraction
6. `SemanticSearchEngine` - Embedding-based search
7. `EnhancedDocumentBrowser` - Main UI

**Dependencies (Auto-Installed):**
```
Core:
- pdfplumber (PDF extraction)
- Pillow (image handling)
- markdown (rendering)

AI (Optional):
- numpy, scikit-learn
- openvino, openvino-dev
- optimum-intel (NPU optimization)
- sentence-transformers (embeddings)
- transformers, torch
```

### Performance

**NPU Acceleration:**
- Model inference: ~40 TOPS
- Embedding generation: 10-50x faster than CPU
- Power efficient (< 5W vs 15-30W CPU)
- Low latency (< 100ms for most operations)

**GPU Acceleration:**
- Image processing
- OCR (if tesseract installed)
- Parallel document parsing

**Optimization:**
- First run: Downloads and converts models (~2-3 min)
- Models cached: `~/.cache/doc_browser_ai/`
- Future runs: Instant model loading
- Background indexing: Non-blocking UI

---

## Troubleshooting

### Issue: GUI doesn't appear

**Check DISPLAY:**
```bash
echo $DISPLAY
# Should show :0 or :1
```

**Test Tkinter:**
```bash
python3 -c "import tkinter; tkinter.Tk()"
# Should open blank window
```

**Install Tkinter:**
```bash
sudo apt-get install python3-tk
```

### Issue: AI features not working

**Install AI packages:**
```bash
pip install sentence-transformers optimum-intel --break-system-packages
```

**Or skip AI:**
```bash
python3 doc_browser_ai.py --no-ai
```

### Issue: NPU not detected

**Check CPU:**
```bash
cat /proc/cpuinfo | grep "model name"
# Should show "Intel(R) Core(TM) Ultra"
```

**Check OpenVINO:**
```bash
python3 -c "from openvino import Core; print(Core().available_devices)"
# Should include 'NPU'
```

### Issue: Dependencies fail to install

**Manual installation:**
```bash
pip install pdfplumber Pillow markdown numpy scikit-learn
pip install openvino sentence-transformers
```

**Use system Python:**
```bash
sudo apt install python3-pil python3-numpy python3-sklearn
```

---

## Use Cases

### 1. Security Documentation (This Project)
- Browse audit reports
- Search for credentials
- Find attack pathways
- Analyze threat scenarios
- Extract IPs and emails

### 2. Technical Documentation
- API references
- Architecture docs
- Implementation guides
- Troubleshooting guides

### 3. Project Documentation
- README files
- Wiki content
- Design docs
- Meeting notes

### 4. Research Papers
- PDF extraction
- Semantic search
- Cross-document search
- Summarization

---

## File Structure

```
doc_browser_ai.py            # Single file - copy this
~/.cache/doc_browser_ai/     # Model cache (auto-created)
├── all-MiniLM-L6-v2/       # Embedding model
├── all-MiniLM-L6-v2_ov_NPU/ # Optimized for NPU
└── [other models...]

# Generated by --docker-init:
Dockerfile                   # Container config
docker-compose.yml           # Orchestration
.dockerignore               # Exclude patterns
README_DOCKER.md            # Docker guide
```

---

## Development

### Extending the Browser

**Add new file category:**
```python
# In _categorize_documents method:
patterns = [
    ('🎯 Your Category', [
        r'pattern1|pattern2',
        r'more_patterns'
    ]),
    # ... existing patterns
]
```

**Add new file type icon:**
```python
# In _get_file_type_icon method:
icons = {
    '.your_ext': '🎯',
    # ... existing icons
}
```

**Add new markdown tag:**
```python
# In setup_markdown_highlighting method:
self.content_text.tag_configure('your_tag',
                               foreground='#color',
                               background='#color',
                               font=('Font', size, 'style'))
```

---

## Performance Metrics

**Hardware:** Intel Core Ultra 7 165H

**Document Loading:**
- Small files (< 1MB): Instant
- Large files (1-10MB): < 1 second
- Huge files (> 10MB): 2-5 seconds
- PDF extraction: 1-3 seconds per MB

**AI Operations (with NPU):**
- Embedding generation: 50-100ms per document
- Semantic search: 100-200ms for 50 docs
- Summarization: 500ms-2s depending on length
- Q&A: 300-800ms per question

**Memory Usage:**
- Base: ~50MB
- With AI models loaded: ~500MB-1GB
- Large documents cached: +document size

---

## Security Notes

### For Security Audit Documentation:

**Automatic Detection:**
- ✅ Finds password references
- ✅ Extracts IP addresses
- ✅ Lists email addresses
- ✅ Detects URLs
- ✅ Highlights security keywords

**Categories Specific to Security:**
- 🔐 Security & Credentials
- 📊 Analysis & Reports
- 🌐 Network & URLs
- All automatically organized

**Semantic Search Examples:**
- "how attackers get root" → Finds privilege escalation docs
- "SSH access methods" → Finds all SSH-related content
- "crack time analysis" → Finds password security docs
- "network architecture" → Finds topology and diagrams

---

## Portability

### Copy to Any Project:

```bash
# Project 1:
cp doc_browser_ai.py ~/project1/
cd ~/project1
python3 doc_browser_ai.py

# Project 2:
cp doc_browser_ai.py ~/project2/docs/
cd ~/project2/docs
python3 doc_browser_ai.py

# Project 3 (different structure):
cp doc_browser_ai.py ~/project3/
cd ~/project3
python3 doc_browser_ai.py ./documentation/
```

**It automatically:**
- Detects documentation structure
- Finds all document types
- Categorizes intelligently
- Adapts to any layout
- Works immediately

---

## Model Cache

**Location:** `~/.cache/doc_browser_ai/`

**Contents:**
- Downloaded models (~500MB)
- OpenVINO optimized models (~200MB per model)
- Conversion cache

**Management:**
```bash
# View cache:
ls -lh ~/.cache/doc_browser_ai/

# Clear cache (models will re-download):
rm -rf ~/.cache/doc_browser_ai/

# Cache is shared across all projects (efficient)
```

---

## Comparison: Original vs Enhanced

| Feature | doc_browser.py | doc_browser_ai.py |
|---------|----------------|-------------------|
| Lines | 1,678 | 1,923 |
| Theme | Light | **Dark** |
| File List | Alphabetical | **Intelligent Categories** |
| Markdown | Plain text | **Syntax Highlighted** |
| Search | Keyword only | **Keyword + Semantic** |
| NPU Support | No | **Yes (40 TOPS)** |
| AI Summary | No | **Yes** |
| Q&A | No | **Yes (RAG)** |
| Data Extraction | Basic | **Advanced** |
| Icons | None | **Emoji icons** |
| Docker | No | **Auto-generates** |

---

## FAQ

**Q: Do I need NPU for this to work?**
A: No. It detects NPU and uses it if available, but works fine on CPU.

**Q: Can I use this without AI features?**
A: Yes. Run with `--no-ai` flag for faster startup.

**Q: Does it work on Windows/Mac?**
A: Yes. NPU features are Intel Linux-specific, but browser works everywhere.

**Q: How big can documents be?**
A: Tested up to 100MB files. Streaming mode handles larger files.

**Q: Will it slow down my system?**
A: No. Uses NPU for AI (very power-efficient). Background indexing doesn't block.

**Q: Can I customize the theme?**
A: Yes. Edit the `self.colors` dictionary in `setup_dark_theme()` method.

**Q: Does it phone home?**
A: No. All processing is local. Models download from HuggingFace on first run only.

**Q: Can I use my own AI models?**
A: Yes. Modify `load_embedding_model()` to point to your model.

---

## Tips & Tricks

### For Security Documentation:

1. **Find all credentials:**
   - Search: "password"
   - Click "Extract Data" on any doc
   - Lists all found passwords

2. **Find escalation paths:**
   - Semantic search: "privilege escalation"
   - Finds related docs even without exact phrase

3. **Quick navigation:**
   - Categories auto-group related docs
   - Security, Network, Analysis all separate

4. **Ask specific questions:**
   - "What IP addresses are in this doc?"
   - "How do attackers get SSH access?"
   - AI finds relevant sections

### For Large Documentation Sets:

1. **Background indexing:**
   - First 50 docs indexed automatically
   - No UI blocking

2. **Semantic search:**
   - Toggle to "🧠 Semantic (AI)" mode
   - Finds conceptually related docs

3. **Categorization:**
   - Automatic organization
   - No manual sorting needed

---

## Contributing

This is a single-file tool by design for maximum portability.

**To enhance:**
1. Edit `doc_browser_ai.py`
2. Keep as single file
3. Test across different projects
4. Ensure backward compatibility

---

## Credits

- **OpenVINO:** Intel's AI inference toolkit
- **Sentence-Transformers:** HuggingFace
- **Design:** VS Code color scheme inspiration
- **Hardware:** Intel Core Ultra 7 165H NPU/GPU support

---

## Version History

**v2.0.0-NPU** (Current)
- Dark mode by default
- Intelligent file categorization
- Real OpenVINO NPU optimization
- Markdown syntax highlighting
- RAG-based Q&A
- Full error handling

**v1.0.0**
- Basic browser
- Light theme
- Simple file list

---

## License

Portable single-file tool - use in any project.

---

**Repository:** https://github.com/SWORDIntel/sqls

**File:** `doc_browser_ai.py` (1,923 lines, 72KB, portable)

**Status:** ✅ Production Ready
