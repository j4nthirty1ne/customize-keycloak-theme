# Auto-Offensive Keycloak Login Theme - Deployment Guide

## 📦 Phase 1: Theme Creation ✅ COMPLETED

Your custom Keycloak login theme has been successfully created and packaged.

### What's Included

**Deliverable**: `keycloak-theme-login/target/auto-offensive-keycloak-theme-1.0.0.jar`

**Theme Features**:
- ✅ Custom branded login page (Auto-Offensive orange: #ff6b35 → #f7931e)
- ✅ Email/Username input field
- ✅ Password field with visibility toggle
- ✅ Remember me checkbox
- ✅ Responsive mobile design
- ✅ Dark mode support
- ✅ Modern, professional styling

### Project Structure

```
keycloak-theme-login/
├── src/
│   ├── Login.tsx                 ← Login component (React)
│   ├── Login.module.css          ← Custom styling
│   ├── index.ts                  ← Component exports
│   └── ...other files
├── maven-resources/
│   ├── META-INF/
│   │   └── keycloak-themes.json  ← Theme registration
│   └── theme/
│       └── auto-offensive-login/
├── dist/                         ← Built assets
├── target/
│   └── auto-offensive-keycloak-theme-1.0.0.jar  ← 🔑 DEPLOYMENT ARTIFACT
└── package.json
```

---

## 🚀 Phase 2: Deployment Steps

### Step 1: Copy JAR to Keycloak Server

```bash
# On your Keycloak server:
cp /local/path/auto-offensive-keycloak-theme-1.0.0.jar \
   /path/to/keycloak/providers/

# Example with Docker:
docker cp auto-offensive-keycloak-theme-1.0.0.jar \
  <keycloak-container-id>:/opt/keycloak/providers/
```

### Step 2: Restart Keycloak

```bash
# Docker:
docker restart <keycloak-container-id>

# systemd:
sudo systemctl restart keycloak

# Manual JAR:
# Stop Keycloak, wait for restart (may take 1-2 minutes while libs are built)
```

### Step 3: Configure Theme in Keycloak Admin Console

1. Log in to Keycloak Admin Console: `https://aof-keycloak.rattanakmony.com/admin/`
2. Go to **Realm Settings** → **Themes**
3. Under **Login Theme**, select **`auto-offensive-login`**
4. Click **Save**

### Step 4: Verify the Theme

1. Visit the login page: `https://aof-keycloak.rattanakmony.com/auth/realms/{realm-name}/protocol/openid-connect/auth?client_id=...`
2. You should see:
   - Auto-Offensive logo
   - Orange gradient background
   - Custom login form

---

## 🎨 Customization

### To Customize Colors, Logo, or Styling

1. Edit the files in the `keycloak-theme-login/` directory:
   - **Logo**: Place logo image in `keycloak-theme-login/public/logo.svg`
   - **Colors**: Update hex values in `src/Login.module.css`:
     ```css
     .logoContainer {
       background: linear-gradient(135deg, #YOUR_COLOR_1 0%, #YOUR_COLOR_2 100%);
     }
     .submitButton {
       background: linear-gradient(135deg, #YOUR_COLOR_1 0%, #YOUR_COLOR_2 100%);
     }
     ```
   - **Fonts**: Modify in `src/Login.module.css`
   - **Form Fields**: Update in `src/Login.tsx`

2. Rebuild and redeploy:
   ```bash
   cd keycloak-theme-login
   npm run build
   powershell -ExecutionPolicy Bypass -File .\build-jar.ps1
   # Copy new JAR to Keycloak
   ```

### To Add Social Login Providers

Edit `src/Login.tsx` and add:
```jsx
{/* Social Providers */}
{props.social?.providers && props.social.providers.length > 0 && (
  <div className={styles.socialProviders}>
    {props.social.providers.map((provider) => (
      <a key={provider.providerId} href={`/social/${provider.providerId}`}>
        {provider.displayName}
      </a>
    ))}
  </div>
)}
```

---

## 📋 Backend Integration Checklist (Phase 3-4)

- [ ] **Backend**: Verify FastAPI validates JWT from Keycloak
  - [ ] Set `KEYCLOAK_ISSUER` environment variable
  - [ ] Update JWT validation in gateway
  - [ ] Test `/auth/me` endpoint

- [ ] **Frontend**: Implement OAuth2 flow
  - [ ] Install: `npm install react-oidc-context`
  - [ ] Configure Keycloak auth endpoints
  - [ ] Store JWT token
  - [ ] Add JWT to API headers
  - [ ] Create ProtectedRoute wrapper

---

## 🧪 Testing Checklist

- [ ] Login page displays correctly
- [ ] Form fields are functional
- [ ] Password visibility toggle works
- [ ] Remember me checkbox works
- [ ] Submit button submits form
- [ ] Forgot password link works
- [ ] Sign up link directs to frontend signup
- [ ] Mobile responsive (test on phone)
- [ ] Design loads correctly in browser
- [ ] No JavaScript errors in console

---

## 🛑 Troubleshooting

### Issue: JAR not recognized by Keycloak

**Solution**:
- Verify `keycloak-themes.json` has correct format
- Ensure theme name in JSON matches folder name
- Check that JAR was placed in correct `providers/` directory
- Restart Keycloak after placing JAR

### Issue: Theme doesn't appear in admin console

**Solution**:
- Wait 1-2 minutes after restart (Keycloak rebuilds cache)
- Check Keycloak logs: `docker logs <container-id>`
- Verify JAR file size (should be ~3.8 MB)

### Issue: Styling not applied

**Solution**:
- Clear browser cache (Ctrl+Shift+Delete)
- Check browser console for CSS loading errors
- Verify assets are in JAR: `unzip -l auto-offensive-keycloak-theme-1.0.0.jar`

---

## 📁 File Locations Reference

| File | Purpose |
|------|---------|
| `keycloak-theme-login/src/Login.tsx` | Login component (React) |
| `keycloak-theme-login/src/Login.module.css` | Component styling |
| `keycloak-theme-login/maven-resources/META-INF/keycloak-themes.json` | Theme registration |
| `keycloak-theme-login/target/auto-offensive-keycloak-theme-1.0.0.jar` | **Deployment artifact** |
| `keycloak-theme-login/build-jar.ps1` | JAR build script |

---

## 📞 Support

For issues with the theme:
1. Check the troubleshooting section above
2. Review Keycloak logs on your server
3. Run: `npm run build` again to rebuild after making changes
4. Clear Keycloak browser cache (Realm Settings → Cache → Clear)

For backend OAuth2 integration questions, refer to `TEAM_APPROVAL_PLAN.md` Phase 3-4.

---

**Status**: ✅ Phase 1 Complete - Ready for Deployment

**Next**: Deploy to Keycloak server (Phase 2)
