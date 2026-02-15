<div dir="rtl">

# חיבור Google Drive ל-Claude Code באמצעות MCP

## סקירה כללית
חיבור Google Drive מאפשר ל-Claude Code לגשת לקבצים ותיקיות ב-Google Drive שלך - לקרוא, לחפש ולנהל מסמכים ישירות מתוך השיחה.

---

## שלב 1 - הגדרת Google Cloud Console

1. היכנס ל-[Google Cloud Console](https://console.cloud.google.com/apis/credentials)
2. צור **פרויקט חדש** (או בחר פרויקט קיים)
3. הפעל את **Google Drive API**:
   - עבור ל-"APIs & Services" → "Library"
   - חפש "Google Drive API"
   - לחץ "Enable"
4. צור **OAuth 2.0 Credentials**:
   - עבור ל-"APIs & Services" → "Credentials"
   - לחץ "Create Credentials" → "OAuth 2.0 Client IDs"
   - בחר Application Type: **Desktop app**
   - הגדר Redirect URI: `http://localhost:3000`
5. שמור את ה-**Client ID** וה-**Client Secret** - תצטרך אותם בשלב הבא

---

## שלב 2 - התקנת Google Drive MCP

### הורדת הפרויקט
```bash
git clone https://github.com/michaelpine25/googleDriveMCP.git
cd googleDriveMCP
```

### יצירת קובץ `.env`
צור קובץ `.env` בתיקיית הפרויקט עם הערכים שקיבלת:
```
CLIENT_ID=your-client-id-here
CLIENT_SECRET=your-client-secret-here
REDIRECT_URI=http://localhost:3000
```

### התקנה ובנייה
```bash
npm install
npm run build
```

---

## שלב 3 - יצירת טוקן אימות

הרץ את הפקודה:
```bash
npm run tokenGenerator
```
- ייפתח דפדפן לאימות מול חשבון Google שלך
- אשר את ההרשאות
- קובץ `token.json` יישמר אוטומטית

---

## שלב 4 - הוספת MCP Server ל-Claude Code

### אפשרות א' - פקודת CLI (בטרמינל חיצוני)
```bash
claude mcp add googleDrive -- node "C:/path/to/googleDriveMCP/build/index.js"
```

### אפשרות ב' - עריכת קובץ הגדרות ידנית
ערוך את `~/.claude/settings.json` והוסף לתוך `mcpServers`:
```json
{
  "mcpServers": {
    "googleDrive": {
      "command": "node",
      "args": ["C:/path/to/googleDriveMCP/build/index.js"],
      "env": {
        "CLIENT_ID": "your-actual-client-id",
        "CLIENT_SECRET": "your-actual-client-secret",
        "REDIRECT_URI": "http://localhost:3000"
      }
    }
  }
}
```

> **חשוב:** החלף את `C:/path/to/googleDriveMCP` בנתיב האמיתי בו שמרת את הפרויקט.

---

## שלב 5 - הפעלה מחדש
הפעל מחדש את Claude Code כדי שה-MCP Server החדש ייטען.

---

## פרויקטים חלופיים

| פרויקט | תיאור | קישור |
|--------|--------|-------|
| **googleDriveMCP** | גישה לקבצים ותיקיות ב-Drive | [GitHub](https://github.com/michaelpine25/googleDriveMCP) |
| **google-docs-mcp** | גישה מלאה ל-Docs, Sheets ו-Drive עם עריכה | [GitHub](https://github.com/a-bonus/google-docs-mcp) |
| **google-drive-mcp** | Drive + Docs + Sheets + Slides עם Shared Drives | [GitHub](https://github.com/piotr-agier/google-drive-mcp) |

</div>
