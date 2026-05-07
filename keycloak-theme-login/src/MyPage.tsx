import { useState } from "react";

// ── Fox Avatar SVG ──────────────────────────────────────────────
function FoxAvatar() {
  return (
    <svg viewBox="0 0 260 300" width="260" height="300" xmlns="http://www.w3.org/2000/svg">
      {/* Chair */}
      <rect x="60" y="240" width="140" height="12" rx="3" fill="#888" opacity="0.6" />
      <rect x="70" y="252" width="10" height="40" rx="3" fill="#777" opacity="0.5" />
      <rect x="180" y="252" width="10" height="40" rx="3" fill="#777" opacity="0.5" />
      <rect x="55" y="200" width="10" height="50" rx="3" fill="#888" opacity="0.4" />
      <rect x="195" y="200" width="10" height="50" rx="3" fill="#888" opacity="0.4" />
      <rect x="50" y="195" width="160" height="10" rx="3" fill="#777" opacity="0.5" />
      {/* Body - suit */}
      <ellipse cx="130" cy="218" rx="55" ry="40" fill="#1a2035" />
      <rect x="82" y="195" width="96" height="65" rx="10" fill="#1a2035" />
      {/* Shirt/tie */}
      <path d="M115 195 L130 200 L145 195 L140 240 L130 245 L120 240 Z" fill="#1e3060" />
      <path d="M127 198 L133 198 L131 230 L129 230 Z" fill="#0a1530" />
      {/* Suit lapels */}
      <path d="M115 195 L95 210 L110 240" fill="#151c2e" stroke="#0d1425" strokeWidth="0.5" />
      <path d="M145 195 L165 210 L150 240" fill="#151c2e" stroke="#0d1425" strokeWidth="0.5" />
      {/* Laptop */}
      <rect x="80" y="230" width="100" height="60" rx="6" fill="#0d1f3c" opacity="0.9" />
      <rect x="85" y="233" width="90" height="50" rx="4" fill="#0a3050" opacity="0.8" />
      <rect x="88" y="236" width="84" height="44" rx="3" fill="#00e5c0" opacity="0.08" />
      <rect x="90" y="238" width="80" height="40" rx="2" fill="#00d4b4" opacity="0.12" />
      <rect x="72" y="288" width="116" height="8" rx="3" fill="#0d1f3c" />
      {/* Arms */}
      <path d="M82 215 C60 225 65 270 80 275 C88 255 90 240 100 238" fill="#c97040" stroke="#b05f30" strokeWidth="0.5" />
      <path d="M178 215 C200 225 195 270 180 275 C172 255 170 240 160 238" fill="#c97040" stroke="#b05f30" strokeWidth="0.5" />
      {/* Hands */}
      <ellipse cx="97" cy="275" rx="18" ry="10" fill="#c97040" />
      <ellipse cx="163" cy="275" rx="18" ry="10" fill="#c97040" />
      <ellipse cx="97" cy="275" rx="16" ry="7" fill="#00e5c0" opacity="0.1" />
      <ellipse cx="163" cy="275" rx="16" ry="7" fill="#00e5c0" opacity="0.1" />
      {/* Neck */}
      <rect x="118" y="160" width="24" height="35" rx="8" fill="#c97040" />
      {/* Head */}
      <ellipse cx="130" cy="130" rx="52" ry="55" fill="#d4783a" />
      {/* Snout */}
      <ellipse cx="130" cy="155" rx="22" ry="18" fill="#e8a060" />
      <ellipse cx="130" cy="148" rx="7" ry="5" fill="#1a0a05" />
      {/* Ears */}
      <path d="M85 90 L70 45 L105 78 Z" fill="#d4783a" />
      <path d="M88 88 L76 54 L103 80 Z" fill="#e5603a" />
      <path d="M175 90 L190 45 L155 78 Z" fill="#d4783a" />
      <path d="M172 88 L184 54 L157 80 Z" fill="#e5603a" />
      {/* Hair */}
      <path d="M110 80 C115 60 120 55 130 52 C140 55 145 60 150 80" fill="#c94025" />
      <path d="M115 82 C118 62 123 57 130 54 C137 57 142 62 145 82" fill="#d44828" />
      {/* VR Glasses */}
      <rect x="78" y="115" width="104" height="30" rx="8" fill="#1a2a3a" stroke="#00e5c0" strokeWidth="1.5" />
      <rect x="82" y="118" width="44" height="24" rx="5" fill="#00c9a9" opacity="0.3" />
      <rect x="82" y="118" width="44" height="24" rx="5" fill="none" stroke="#00e5c0" strokeWidth="1" />
      <rect x="134" y="118" width="44" height="24" rx="5" fill="#00c9a9" opacity="0.3" />
      <rect x="134" y="118" width="44" height="24" rx="5" fill="none" stroke="#00e5c0" strokeWidth="1" />
      <rect x="126" y="124" width="8" height="12" rx="2" fill="#0d1f30" />
      <rect x="78" y="126" width="10" height="4" rx="2" fill="#1a2a3a" />
      <rect x="172" y="126" width="10" height="4" rx="2" fill="#1a2a3a" />
      <text x="88" y="133" fontFamily="sans-serif" fontSize="7" fontWeight="600" fill="#00e5c0" opacity="0.9">Auto-Offensive</text>
      <text x="140" y="133" fontFamily="sans-serif" fontSize="7" fontWeight="600" fill="#00e5c0" opacity="0.9">Auto-Offensive</text>
      {/* Chin fur */}
      <ellipse cx="130" cy="162" rx="16" ry="12" fill="#f0c090" opacity="0.6" />
    </svg>
  );
}

// ── Logo SVG ────────────────────────────────────────────────────
function LogoSVG() {
  return (
    <svg viewBox="0 0 220 70" width="200" xmlns="http://www.w3.org/2000/svg">
      <path d="M18 8 C14 8 10 12 10 18 L10 36 C10 44 18 52 28 56 C38 52 46 44 46 36 L46 18 C46 12 42 8 38 8 Z" fill="#1a1a1a" stroke="#00e5c0" strokeWidth="1.5" />
      <path d="M28 14 L28 50" stroke="#00e5c0" strokeWidth="1" opacity="0.4" />
      <path d="M10 18 C4 12 2 6 6 4 C10 8 12 14 10 18 Z" fill="#555" opacity="0.8" />
      <path d="M46 18 C52 12 54 6 50 4 C46 8 44 14 46 18 Z" fill="#555" opacity="0.8" />
      <path d="M22 22 L28 18 L34 22 L34 32 C34 36 31 39 28 41 C25 39 22 36 22 32 Z" fill="#00e5c0" opacity="0.15" />
      <text x="58" y="32" fontFamily="'Syne', sans-serif" fontWeight="800" fontSize="22" fill="#00e5c0" letterSpacing="2">AUTO</text>
      <text x="58" y="54" fontFamily="'Syne', sans-serif" fontWeight="800" fontSize="18" fill="#1a7bff" letterSpacing="1">OFFENSIVE</text>
    </svg>
  );
}

// ── Icons ───────────────────────────────────────────────────────
const EyeIcon = () => (
  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
    <circle cx="12" cy="12" r="3" />
  </svg>
);

const EyeOffIcon = () => (
  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24" />
    <line x1="1" y1="1" x2="23" y2="23" />
  </svg>
);

const AtIcon = () => (
  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <circle cx="12" cy="12" r="4" />
    <path d="M16 8v5a3 3 0 0 0 6 0v-1a10 10 0 1 0-3.92 7.94" />
  </svg>
);

const ArrowIcon = () => (
  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5">
    <path d="M5 12h14M12 5l7 7-7 7" />
  </svg>
);

const SunIcon = () => (
  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <circle cx="12" cy="12" r="5" />
    <path d="M12 1v2M12 21v2M4.22 4.22l1.42 1.42M18.36 18.36l1.42 1.42M1 12h2M21 12h2M4.22 19.78l1.42-1.42M18.36 5.64l1.42-1.42" />
  </svg>
);

const MoonIcon = () => (
  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z" />
  </svg>
);

const GoogleIcon = () => (
  <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
    <path d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" fill="#4285F4" />
    <path d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" fill="#34A853" />
    <path d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.66-2.84z" fill="#FBBC05" />
    <path d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" fill="#EA4335" />
  </svg>
);

const GitHubIcon = ({ dark }: { dark?: boolean }) => (
  <svg width="18" height="18" viewBox="0 0 24 24" fill={dark ? "#fff" : "#fff"}>
    <path d="M12 0C5.37 0 0 5.37 0 12c0 5.31 3.435 9.795 8.205 11.385.6.105.825-.255.825-.57 0-.285-.015-1.23-.015-2.235-3.015.555-3.795-.735-4.035-1.41-.135-.345-.72-1.41-1.23-1.695-.42-.225-1.02-.78-.015-.795.945-.015 1.62.87 1.845 1.23 1.08 1.815 2.805 1.305 3.495.99.105-.78.42-1.305.765-1.605-2.67-.3-5.46-1.335-5.46-5.925 0-1.305.465-2.385 1.23-3.225-.12-.3-.54-1.53.12-3.18 0 0 1.005-.315 3.3 1.23.96-.27 1.98-.405 3-.405s2.04.135 3 .405c2.295-1.56 3.3-1.23 3.3-1.23.66 1.65.24 2.88.12 3.18.765.84 1.23 1.905 1.23 3.225 0 4.605-2.805 5.625-5.475 5.925.435.375.81 1.095.81 2.22 0 1.605-.015 2.895-.015 3.3 0 .315.225.69.825.57A12.02 12.02 0 0 0 24 12c0-6.63-5.37-12-12-12z" />
  </svg>
);

// ── Theme tokens ────────────────────────────────────────────────
const themes = {
  dark: {
    bg: "#0a0a0a",
    surface: "#141414",
    inputBg: "#1c1c1c",
    inputBorder: "#2a2a2a",
    inputBorderFocus: "#00e5c0",
    textPrimary: "#ffffff",
    textSecondary: "#888888",
    textLabel: "#aaaaaa",
    accent: "#00e5c0",
    accentHover: "#00c9a9",
    accentText: "#000000",
    divider: "#2a2a2a",
    socialBg: "#1e1e1e",
    socialBorder: "#333333",
    socialText: "#ffffff",
    socialHover: "#2a2a2a",
    forgot: "#00e5c0",
    registerLink: "#00e5c0",
    registerText: "#666666",
    placeholder: "#555555",
  },
  light: {
    bg: "#f5f5f2",
    surface: "#ffffff",
    inputBg: "#efefec",
    inputBorder: "#e0e0dc",
    inputBorderFocus: "#00c9a9",
    textPrimary: "#111111",
    textSecondary: "#555555",
    textLabel: "#444444",
    accent: "#00c9a9",
    accentHover: "#00b398",
    accentText: "#ffffff",
    divider: "#e0e0dc",
    socialBg: "#111111",
    socialBorder: "#111111",
    socialText: "#ffffff",
    socialHover: "#222222",
    forgot: "#00a88c",
    registerLink: "#00a88c",
    registerText: "#888888",
    placeholder: "#aaaaaa",
  },
};

// ── Main Component ──────────────────────────────────────────────
export default function LoginPage() {
  const [isDark, setIsDark] = useState(true);
  const [showPassword, setShowPassword] = useState(false);
  const [email, setEmail] = useState("taluntun26@gmail.com");
  const [password, setPassword] = useState("");
  const [remember, setRemember] = useState(false);
  const [emailFocus, setEmailFocus] = useState(false);
  const [pwFocus, setPwFocus] = useState(false);

  const t = isDark ? themes.dark : themes.light;

  const styles = {
    page: {
      fontFamily: "'DM Sans', sans-serif",
      background: t.bg,
      minHeight: "100vh",
      display: "flex",
      position: "relative",
      transition: "background 0.3s",
    },
    leftPane: {
      width: "50%",
      background: t.bg,
      display: "flex",
      flexDirection: "column",
      alignItems: "center",
      justifyContent: "center",
      gap: "20px",
      padding: "32px",
      transition: "background 0.3s",
    },
    rightPane: {
      width: "50%",
      background: t.bg,
      display: "flex",
      alignItems: "center",
      justifyContent: "center",
      padding: "40px 48px",
      transition: "background 0.3s",
    },
    formBox: { width: "100%", maxWidth: "360px" },
    formHeader: { marginBottom: "28px" },
    h1: {
      fontFamily: "'Syne', sans-serif",
      fontSize: "38px",
      fontWeight: 800,
      color: t.textPrimary,
      lineHeight: 1.1,
      marginBottom: "8px",
      transition: "color 0.3s",
    },
    subtitle: {
      fontSize: "13.5px",
      color: t.textSecondary,
      lineHeight: 1.5,
      transition: "color 0.3s",
    },
    field: { marginBottom: "18px" },
    labelRow: {
      display: "flex",
      justifyContent: "space-between",
      alignItems: "center",
      marginBottom: "7px",
    },
    label: {
      fontSize: "11px",
      fontWeight: 600,
      letterSpacing: "0.1em",
      textTransform: "uppercase",
      color: t.textLabel,
      transition: "color 0.3s",
    },
    forgotLink: {
      fontSize: "11.5px",
      fontWeight: 600,
      color: t.accent,
      textDecoration: "none",
      cursor: "pointer",
      background: "none",
      border: "none",
      padding: 0,
    },
    inputWrap: { position: "relative", display: "flex", alignItems: "center" },
    input: (focused: boolean) => ({
      width: "100%",
      background: t.inputBg,
      border: `1.5px solid ${focused ? t.inputBorderFocus : t.inputBorder}`,
      borderRadius: "10px",
      padding: "11px 42px 11px 14px",
      fontSize: "14px",
      color: t.textPrimary,
      fontFamily: "'DM Sans', sans-serif",
      outline: "none",
      transition: "border-color 0.2s, background 0.3s, color 0.3s",
    }),
    inputIcon: {
      position: "absolute",
      right: "12px",
      color: t.textSecondary,
      display: "flex",
      alignItems: "center",
      background: "none",
      border: "none",
      cursor: "pointer",
      padding: 0,
    },
    rememberRow: {
      display: "flex",
      alignItems: "center",
      gap: "8px",
      margin: "4px 0 8px",
    },
    rememberLabel: {
      fontSize: "13px",
      color: t.textSecondary,
      transition: "color 0.3s",
      cursor: "pointer",
    },
    btnLogin: {
      width: "100%",
      padding: "13px",
      background: t.accent,
      color: t.accentText,
      fontFamily: "'Syne', sans-serif",
      fontSize: "16px",
      fontWeight: 700,
      border: "none",
      borderRadius: "10px",
      cursor: "pointer",
      display: "flex",
      alignItems: "center",
      justifyContent: "center",
      gap: "8px",
      marginTop: "10px",
      transition: "background 0.2s, transform 0.1s",
      letterSpacing: "0.01em",
    },
    divider: {
      display: "flex",
      alignItems: "center",
      gap: "10px",
      margin: "20px 0",
    },
    dividerLine: {
      flex: 1,
      height: "1px",
      background: t.divider,
      transition: "background 0.3s",
    },
    dividerText: {
      fontSize: "10px",
      fontWeight: 700,
      letterSpacing: "0.12em",
      textTransform: "uppercase",
      color: t.textSecondary,
      whiteSpace: "nowrap",
      transition: "color 0.3s",
    },
    socialGrid: {
      display: "grid",
      gridTemplateColumns: "1fr 1fr",
      gap: "10px",
      marginBottom: "20px",
    },
    socialBtn: {
      height: "42px",
      display: "flex",
      alignItems: "center",
      justifyContent: "center",
      gap: "8px",
      background: t.socialBg,
      border: `1px solid ${t.socialBorder}`,
      borderRadius: "10px",
      color: t.socialText,
      fontSize: "13.5px",
      fontWeight: 600,
      fontFamily: "'DM Sans', sans-serif",
      textDecoration: "none",
      cursor: "pointer",
      transition: "background 0.2s",
    },
    registerRow: {
      textAlign: "center",
      fontSize: "13px",
      color: t.registerText,
      transition: "color 0.3s",
    },
    registerLink: {
      color: t.accent,
      fontWeight: 700,
      textDecoration: "none",
      marginLeft: "4px",
      cursor: "pointer",
    },
    themeToggle: {
      position: "fixed" as const,
      top: "20px",
      right: "20px",
      background: t.accent,
      border: `3px solid ${t.accentHover}`,
      borderRadius: "12px",
      padding: "10px 16px",
      fontSize: "14px",
      fontWeight: 700,
      fontFamily: "'DM Sans', sans-serif",
      color: t.accentText,
      cursor: "pointer",
      display: "flex",
      alignItems: "center",
      justifyContent: "center",
      gap: "8px",
      transition: "all 0.3s",
      zIndex: 9999,
      boxShadow: `0 4px 20px rgba(0, 229, 192, 0.4)`,
    },
  };

  return (
    <>
      {/* Google Fonts */}
      <link
        href="https://fonts.googleapis.com/css2?family=Syne:wght@700;800&family=DM+Sans:wght@400;500;600&display=swap"
        rel="stylesheet"
      />
      <style>{`
        * { box-sizing: border-box; margin: 0; padding: 0; }
        input::placeholder { font-size: 13px; color: ${t.placeholder}; }
        .login-btn:active { transform: scale(0.98); }
        .social-btn:hover { opacity: 0.85; }
        @media (max-width: 768px) {
          .left-pane { display: none !important; }
          .right-pane { width: 100% !important; }
        }
      `}</style>

      <div style={styles.page as React.CSSProperties}>
        {/* Theme Toggle */}
        <button style={styles.themeToggle as React.CSSProperties} onClick={() => setIsDark(!isDark)} title={isDark ? "Switch to Light Mode" : "Switch to Dark Mode"}>
          {isDark ? <SunIcon /> : <MoonIcon />}
          <span>{isDark ? "Light" : "Dark"}</span>
        </button>

        {/* Left Pane */}
        <div className="left-pane" style={styles.leftPane as React.CSSProperties}>
          <LogoSVG />
          <FoxAvatar />
        </div>

        {/* Right Pane */}
        <div className="right-pane" style={styles.rightPane}>
          <div style={styles.formBox}>
            {/* Header */}
            <div style={styles.formHeader}>
              <h1 style={styles.h1}>Login</h1>
              <p style={styles.subtitle}>
                Please authorize your session to access the dashboard.
              </p>
            </div>

            {/* Email Field */}
            <div style={styles.field}>
              <div style={styles.labelRow}>
                <span style={styles.label}>Email</span>
              </div>
              <div style={styles.inputWrap as React.CSSProperties}>
                <input
                  type="text"
                  placeholder="Enter your email or username"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  onFocus={() => setEmailFocus(true)}
                  onBlur={() => setEmailFocus(false)}
                  style={styles.input(emailFocus) as React.CSSProperties}
                  autoComplete="username"
                />
                <span style={styles.inputIcon as React.CSSProperties}>
                  <AtIcon />
                </span>
              </div>
            </div>

            {/* Password Field */}
            <div style={styles.field}>
              <div style={styles.labelRow}>
                <span style={styles.label}>Password</span>
                <button style={styles.forgotLink}>Forgot Password</button>
              </div>
              <div style={styles.inputWrap as React.CSSProperties}>
                <input
                  type={showPassword ? "text" : "password"}
                  placeholder="••••••••••••"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  onFocus={() => setPwFocus(true)}
                  onBlur={() => setPwFocus(false)}
                  style={styles.input(pwFocus) as React.CSSProperties}
                  autoComplete="current-password"
                />
                <button
                  style={styles.inputIcon as React.CSSProperties}
                  onClick={() => setShowPassword(!showPassword)}
                  type="button"
                  aria-label="Toggle password visibility"
                >
                  {showPassword ? <EyeOffIcon /> : <EyeIcon />}
                </button>
              </div>
            </div>

            {/* Remember Me */}
            <label style={styles.rememberRow}>
              <input
                type="checkbox"
                checked={remember}
                onChange={(e) => setRemember(e.target.checked)}
                style={{ width: "15px", height: "15px", accentColor: t.accent, cursor: "pointer" }}
              />
              <span style={styles.rememberLabel}>Remember me</span>
            </label>

            {/* Login Button */}
            <button
              className="login-btn"
              style={styles.btnLogin}
              onMouseEnter={(e) => (e.currentTarget.style.background = t.accentHover)}
              onMouseLeave={(e) => (e.currentTarget.style.background = t.accent)}
            >
              <span>Login</span>
              <ArrowIcon />
            </button>

            {/* Divider */}
            <div style={styles.divider}>
              <div style={styles.dividerLine} />
              <span style={styles.dividerText}>or secure connect</span>
              <div style={styles.dividerLine} />
            </div>

            {/* Social Buttons */}
            <div style={styles.socialGrid}>
              <button
                className="social-btn"
                style={styles.socialBtn}
                onMouseEnter={(e) => (e.currentTarget.style.background = t.socialHover)}
                onMouseLeave={(e) => (e.currentTarget.style.background = t.socialBg)}
              >
                <GoogleIcon />
                Google
              </button>
              <button
                className="social-btn"
                style={styles.socialBtn}
                onMouseEnter={(e) => (e.currentTarget.style.background = t.socialHover)}
                onMouseLeave={(e) => (e.currentTarget.style.background = t.socialBg)}
              >
                <GitHubIcon dark={false} />
                GitHub
              </button>
            </div>

            {/* Register Link */}
            <p style={styles.registerRow as React.CSSProperties}>
              Don't have Account ?
              <a href="#" style={styles.registerLink}>
                Create Account
              </a>
            </p>
          </div>
        </div>
      </div>
    </>
  );
}
