# Keycloak Custom Login UI with Keycloakify - Implementation Guide

**Scope**: Custom branded **login page only**
---

## 🎯 New Approach

### Phase 1: Create Keycloakify Login Theme

```bash
# Create new Keycloakify project
npx create-keycloak-theme auto-offensive-keycloak-theme

# Your project structure:
auto-offensive-keycloak-theme/
├── src/
│   ├── login/
│   │   ├── Login.tsx          ← Customize this (login page)
│   │   ├── index.ts
│   │   └── ...
│   ├── shared/                ← Shared components
│   └── ...
├── public/                    ← Logos, images
├── package.json
└── keycloak-theme.json        ← Theme configuration
```

**Steps**:
1. [ ] Create Keycloakify project: `npx create-keycloak-theme auto-offensive-keycloak-theme`
2. [ ] Customize `src/login/Login.tsx` component
3. [ ] Add your brand colors/logos to `public/`
4. [ ] Test locally: `npm start`
5. [ ] Build JAR artifact: `npm run build`

**Note**: We're only customizing the Login component. User registration is handled by the frontend app (not Keycloak).

### Phase 2: Build & Deploy

```bash
# Build theme JAR
npm run build

# Output: dist/keycloak-theme.jar

# Deploy to Keycloak:
# - Copy JAR to keycloak/providers/ (on production server)
# - Restart Keycloak service
# - Navigate to: Realm Settings → Themes → Login Theme
# - Select your custom theme
```

### Phase 3: Backend Integration

- [ ] Verify FastAPI validates JWT from Keycloak
- [ ] Update KEYCLOAK_ISSUER env var
- [ ] Test `/auth/me` endpoint

### Phase 4: Frontend OAuth2

- [ ] Frontend calls Keycloak OAuth endpoints
- [ ] Store JWT token
- [ ] Add JWT to API requests
- [ ] Test end-to-end

### Phase 5: Testing

- [ ] Test all login scenarios
- [ ] Test on mobile
- [ ] Performance testing

---

## 📁 Repository Structure

**Three Separate Repos** (Each with its own purpose):

```
auto-offensive-backend/               ← Backend services (THIS repo)
  ├── fastapi-gateway/
  └── go-server/

auto-offensive-frontend/              ← Frontend React app
  ├── src/
  └── package.json

auto-offensive-keycloak-theme/        ← Theme source code (NEW - optional repo)
  ├── src/login/Login.tsx
  └── dist/keycloak-theme.jar         ← 🔑 THE IMPORTANT FILE
```

**Important**: 
- The Keycloakify repo is just for **development/customization**
- What matters is the **`dist/keycloak-theme.jar`** file
- That JAR gets imported/deployed to Keycloak
- The theme source code doesn't need version control in backend repo

---

## 🚀 Quick Start with Keycloakify

### Step 1: Initialize Keycloakify Project

```bash
# Create project
npx create-keycloak-theme auto-offensive-keycloak-theme

# Install dependencies
cd auto-offensive-keycloak-theme
npm install
```

### Step 2: Develop Locally

```bash
# Start dev server with hot reload
npm run dev

# Visit: http://localhost:3000
# Edit components and see changes instantly
```

### Step 3: Customize Login Component

```jsx
// src/login/Login.tsx
import { useEffect } from "react";
import type { TemplateProps } from "keycloakify";

export default function Login(props: TemplateProps) {
  return (
    <div className="login-page">
      <h1>Login to Auto-Offensive</h1>
      <form action={props.url.loginAction} method="post">
        <input 
          name="username" 
          type="text" 
          placeholder="Username"
        />
        <input 
          name="password" 
          type="password" 
          placeholder="Password"
        />
        <button type="submit">Sign In</button>
      </form>
    </div>
  );
}
```

### Step 4: Build & Deploy

```bash
# Build JAR artifact
npm run build

# Output: dist/keycloak-theme.jar
# Deploy to: https://aof-keycloak.rattanakmony.com
```

