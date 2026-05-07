# Keycloak Login Theme Integration Guide

## ✅ What's Been Completed

1. **React Login Component** - Built with Tailwind CSS
   - Beautiful two-column layout (logo/avatar on left, form on right)
   - Fully responsive design
   - Modern styling with teal accent colors
   - Social login integration (Google & GitHub)
   - Form validation and loading states

2. **Keycloak Theme Structure** - Created complete theme
   - `login.ftl` - FreeMarker template for Keycloak login page
   - `theme.properties` - Theme configuration
   - CSS resources - Tailwind styles
   - Images - Logo and avatar assets

3. **Built Production Assets**
   - CSS: `dist/assets/main-pMyUb_7W.css`
   - JS: `dist/assets/main-Dk4DdRHt.js`
   - Images: Logo and avatar PNG files

## 📦 Deployment to Keycloak

### Option 1: Build JAR with Maven (Recommended)

```bash
cd keycloak-theme-login
mvn clean package -DskipTests
```

This will create `target/my-account-ui-25.0.4.jar`

### Option 2: Manual Deployment

1. **Prepare the JAR file:**
```bash
# Create a JAR structure manually or use Maven
# The structure should be:
# - META-INF/keycloak-themes.json
# - theme/auto-offensive-login/login/
#   - login.ftl
#   - theme.properties
#   - resources/css/styles.css
#   - resources/images/logo.png
#   - resources/images/avatar.png
```

2. **Deploy to Keycloak:**
```bash
# Copy JAR to Keycloak providers directory
cp keycloak-theme-login/target/my-account-ui-25.0.4.jar \
   /path/to/keycloak/providers/

# Rebuild and restart Keycloak
/path/to/keycloak/bin/kc.sh build
/path/to/keycloak/bin/kc.sh start
```

### Option 3: Docker Deployment

```dockerfile
FROM quay.io/keycloak/keycloak:25.0.4

# Copy theme JAR
COPY keycloak-theme-login/target/my-account-ui-25.0.4.jar \
     /opt/keycloak/providers/

# Run build
RUN /opt/keycloak/bin/kc.sh build

ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
CMD ["start"]
```

## 🎨 Using the Theme in Keycloak

1. Go to Keycloak Admin Console
2. Navigate to: **Realm Settings → Themes**
3. Set **Login Theme** to: `auto-offensive-login`
4. Visit the login page of your realm

## 📁 Theme Files Location

```
keycloak-theme-login/
├── maven-resources/
│   ├── META-INF/
│   │   └── keycloak-themes.json
│   └── theme/
│       └── auto-offensive-login/
│           └── login/
│               ├── login.ftl
│               ├── theme.properties
│               └── resources/
│                   ├── css/
│                   │   └── styles.css
│                   └── images/
│                       ├── logo.png
│                       └── avatar.png
├── dist/
│   └── assets/
│       ├── main-pMyUb_7W.css
│       ├── main-Dk4DdRHt.js
│       └── Auto_Offensive_Light-mode (2).png
└── pom.xml
```

## 🔧 Customization

### Change the Logo
Replace the image at: `src/assets/Auto_Offensive_Light-mode (2).png`

### Change Colors
Edit `src/globals.css` CSS variables:
```css
--variable-collection-primary-color: rgba(0, 208, 178, 1);
```

### Modify Text/Labels
Edit `maven-resources/theme/auto-offensive-login/login/login.ftl`

## 🚀 Next Steps

1. Install Maven if needed
2. Run: `mvn clean package -DskipTests`
3. Deploy the generated JAR to your Keycloak server
4. Restart Keycloak
5. Configure the theme in Admin Console

## 📝 Notes

- The theme is built on Keycloak 25.0.4
- Supports responsive design (mobile, tablet, desktop)
- Includes Keycloak integration for:
  - Realm settings (reset password, registration)
  - Social providers
  - Error handling
  - Form validation
