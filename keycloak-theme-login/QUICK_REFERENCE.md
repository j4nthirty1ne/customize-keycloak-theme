# 🚀 Quick Reference - Keycloak Theme Workflow

## ⚡ One-Minute Setup

### Start Development
```powershell
cd keycloak-theme-login/server/bin
.\kc.bat start-dev

# Open: http://localhost:8080/realms/master/login-actions/authenticate
```

### Edit & Test
```
1. Edit theme:    server/themes/auto-offensive-login/login/login.ftl
2. Refresh:       Browser (F5)
3. See changes:   Instantly ✨
```

### Build for Production
```powershell
# Sync changes to production source
.\sync-themes.ps1

# Build JAR
mvn clean package -DskipTests

# Result: target/keycloak-theme-login.jar ✅
```

---

## 📍 Key Locations

| What | Where |
|------|-------|
| **Edit** | `server/themes/` |
| **Test** | http://localhost:8080 |
| **Sync** | `sync-themes.ps1` |
| **Build** | `mvn package` |
| **Deploy** | `target/keycloak-theme-login.jar` |

---

## 🔄 3-Step Workflow

```
1. EDIT in server/themes/
   └─ Edit login.ftl, images, CSS

2. TEST in browser
   └─ http://localhost:8080/realms/master/login-actions/authenticate

3. SYNC & BUILD (when ready)
   └─ .\sync-themes.ps1
   └─ mvn clean package
```

---

## 🎨 Theme

- **Active Theme**: `auto-offensive-login`

Switch in Admin Console:
```
http://localhost:8080/admin/
→ Realm Settings → Themes → Login Theme
```

---

## 📦 File Structure

```
Development (Edit Here)          Production (Build From Here)
server/themes/                   maven-resources/theme/
├── auto-offensive-login/        ├── auto-offensive-login/
│   ├── login/                   │   ├── login/
│   ├── resources/               │   ├── resources/
│   └── META-INF/                │   └── META-INF/
                                └── my-account/
```

---

## ✅ Checklist

- [ ] Keycloak running? `http://localhost:8080`
- [ ] Edited theme file?
- [ ] Refreshed browser?
- [ ] Ready to build? Run `.\sync-themes.ps1`
- [ ] Build JAR? `mvn clean package`

---

## 🆘 Common Tasks

| Task | Command |
|------|---------|
| Start server | `.\kc.bat start-dev` |
| Stop server | `Ctrl+C` or `taskkill /IM java.exe` |
| View login page | http://localhost:8080/realms/master/login-actions/authenticate |
| Admin console | http://localhost:8080/admin/ |
| Sync themes | `.\sync-themes.ps1` |
| Build | `mvn clean package` |
| Clean build | `mvn clean` |

---

## 💡 Tips

- **No rebuild needed** for dev testing - just edit and refresh
- **Sync before building** JAR to ensure latest changes
- **Use script** for consistent sync (less error-prone)
- **Set login theme** to `auto-offensive-login` in admin console

---

📖 **Full Guide**: See `DEVELOPMENT_WORKFLOW.md`
