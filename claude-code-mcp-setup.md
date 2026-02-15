# 🔧 הגדרת MCP Servers ל-Claude Code

## תאריך: 15/02/2026
## מקור: תצורת claude.ai של Sam

---

## 📁 אופציה 1: קובץ `.mcp.json` (ברמת פרויקט)

שמור את הקובץ בתיקיית הפרויקט שלך:

**נתיב:** `/path/to/your/project/.mcp.json`

```json
{
  "mcpServers": {
    "zapier": {
      "type": "http",
      "url": "https://mcp.zapier.com/api/mcp/a/18625063/mcp"
    },
    "canva": {
      "type": "http",
      "url": "https://mcp.canva.com/mcp"
    },
    "huggingface": {
      "type": "http",
      "url": "https://huggingface.co/mcp"
    }
  }
}
```

---

## 📁 אופציה 2: קובץ `~/.claude.json` (ברמת משתמש - גלובלי)

שמור בתיקיית הבית שלך כדי שיהיה זמין בכל הפרויקטים:

**נתיב:** `~/.claude.json`

```json
{
  "mcpServers": {
    "zapier": {
      "type": "http",
      "url": "https://mcp.zapier.com/api/mcp/a/18625063/mcp"
    },
    "canva": {
      "type": "http",
      "url": "https://mcp.canva.com/mcp"
    },
    "huggingface": {
      "type": "http",
      "url": "https://huggingface.co/mcp"
    }
  }
}
```

---

## 🖥️ אופציה 3: פקודות CLI (הוספה ישירה דרך הטרמינל)

הרץ את הפקודות הבאות בטרמינל:

```bash
# === שרתי MCP מרוחקים (Remote) ===

# Zapier - אוטומציות
claude mcp add --transport http --scope user zapier "https://mcp.zapier.com/api/mcp/a/18625063/mcp"

# Canva - עיצוב
claude mcp add --transport http --scope user canva "https://mcp.canva.com/mcp"

# Hugging Face - מודלים ו-AI
claude mcp add --transport http --scope user huggingface "https://huggingface.co/mcp"
```

לאחר ההוספה, הרץ את הפקודה הבאה בתוך Claude Code לאימות:
```bash
/mcp
```

ולאימות OAuth (אם נדרש):
```bash
claude mcp list
```

---

## 🔑 אימות OAuth

שרתים מרוחקים כמו Canva ו-Zapier דורשים אימות OAuth.
לאחר ההוספה, הרץ בתוך Claude Code:

```
/mcp
```

זה יפתח תפריט אינטראקטיבי שמאפשר לך לעבור את תהליך ה-OAuth בדפדפן.

---

## ⚠️ הערות חשובות

### מה עובד ב-Claude Code:
- ✅ **Zapier** - שרת MCP מרוחק עם OAuth
- ✅ **Canva** - שרת MCP מרוחק עם OAuth
- ✅ **Hugging Face** - שרת MCP מרוחק

### מה לא מועבר (אינטגרציות מובנות של claude.ai בלבד):
- ❌ **Google Drive** - צריך שרת MCP נפרד
- ❌ **Gmail** - צריך שרת MCP נפרד
- ❌ **Google Calendar** - צריך שרת MCP נפרד
- ❌ **Claude in Chrome** - extension ייחודי ל-claude.ai
- ❌ **Web Search** - מובנה ב-Claude Code בנפרד

### חלופות לשירותי Google ב-Claude Code:
```bash
# Google Drive MCP (דוגמה)
claude mcp add --transport stdio --scope user google-drive -- npx -y @anthropic/google-drive-mcp

# או שרת MCP מותאם אישית שבנית בעבר
claude mcp add --transport stdio --scope user my-gdrive -- node /path/to/your/gdrive-mcp/index.js
```

---

## 📋 אימות התקנה

לאחר ההגדרה, ודא שהכל עובד:

```bash
# רשימת כל שרתי MCP
claude mcp list

# בדיקת שרת ספציפי
claude mcp get zapier
claude mcp get canva
claude mcp get huggingface

# בתוך Claude Code session
/mcp
```

---

## 🗑️ הסרת שרת MCP

```bash
claude mcp remove zapier
claude mcp remove canva
claude mcp remove huggingface
```

---

## 📊 סדר עדיפות קבצי תצורה ב-Claude Code

1. **Local** (פרויקט נוכחי) - `.mcp.json` בתיקיית הפרויקט
2. **Project** (צוותי) - `.mcp.json` בשורש הפרויקט
3. **User/Global** (כל הפרויקטים) - `~/.claude.json`

---

## 💡 טיפ: הוספה מהירה עם JSON

```bash
# הוספה ישירה עם JSON מלא
claude mcp add-json zapier '{"type":"http","url":"https://mcp.zapier.com/api/mcp/a/18625063/mcp"}'

claude mcp add-json canva '{"type":"http","url":"https://mcp.canva.com/mcp"}'

claude mcp add-json huggingface '{"type":"http","url":"https://huggingface.co/mcp"}'
```
