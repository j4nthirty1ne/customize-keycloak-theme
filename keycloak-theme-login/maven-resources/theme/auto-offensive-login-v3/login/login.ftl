<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login Preview | Auto Offensive</title>
    <style>
      :root {
        --bg: #ffffff;
        --panel: #ffffff;
        --panel-border: rgba(226, 232, 240, 0.8);
        --text: #0f172a;
        --muted: #6b7280;
        --primary: #2dd4bf;
        --primary-hover: #14b8a6;
        --input-bg: #f1f5f9;
        --input-text: #334155;
        --input-border: transparent;
        --danger: #ef4444;
        --shadow: 0 24px 60px rgba(148, 163, 184, 0.6);
      }

      @font-face {
        font-family: "Google Sans";
        font-style: normal;
        font-weight: 100 900;
        font-display: swap;
        src: local("Google Sans"), local("GoogleSans"), local("Google Sans Text");
      }

      @font-face {
        font-family: "Noto Sans Khmer";
        font-style: normal;
        font-weight: 400 700;
        font-display: swap;
        src: local("Noto Sans Khmer");
      }

      @font-face {
        font-family: "Hackdaddy";
        font-style: normal;
        font-weight: 400 900;
        font-display: swap;
        src: local("Hackdaddy");
      }

      @media (prefers-color-scheme: dark) {
        :root {
          --bg: #09090b;
          --panel: #111114;
          --panel-border: #374151;
          --text: #ffffff;
          --muted: #9ca3af;
          --input-bg: #1f2937;
          --input-text: #e5e7eb;
          --shadow: 0 24px 60px rgba(0, 0, 0, 0.35);
        }
      }

      * {
        box-sizing: border-box;
      }

      body {
        margin: 0;
        background: var(--bg);
        color: var(--text);
        font-family: "Google Sans", "Noto Sans Khmer", sans-serif;
      }

      .page {
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 32px 16px;
      }

      .card {
        width: 100%;
        max-width: 1024px;
        background: var(--panel);
        border: 1px solid var(--panel-border);
        border-radius: 24px;
        overflow: hidden;
        box-shadow: var(--shadow);
        display: grid;
        grid-template-columns: 1fr;
      }

      @media (min-width: 900px) {
        .card {
          grid-template-columns: 1fr 1fr;
          min-height: 640px;
        }
      }

      .hero {
        display: none;
        position: relative;
        padding: 32px;
      }

      @media (min-width: 900px) {
        .hero {
          display: flex;
          flex-direction: column;
          justify-content: space-between;
          color: #ffffff;
          background: url("${url.resourcesPath}/images/shadow.webp") center/cover no-repeat;
        }
      }

      .hero::after {
        content: "";
        position: absolute;
        inset: 0;
        background: linear-gradient(180deg, rgba(0, 0, 0, 0.65), rgba(0, 0, 0, 0.1), rgba(0, 0, 0, 0.3));
      }

      .hero-content {
        position: relative;
        z-index: 1;
        display: flex;
        align-items: center;
        justify-content: space-between;
      }

      .hero-logo {
        height: 36px;
        width: auto;
      }

      .hero-link {
        display: inline-flex;
        align-items: center;
        border: 1px solid rgba(255, 255, 255, 0.25);
        background: rgba(255, 255, 255, 0.12);
        color: rgba(255, 255, 255, 0.9);
        padding: 6px 14px;
        border-radius: 14px;
        font-size: 12px;
        font-weight: 600;
        text-decoration: none;
        backdrop-filter: blur(8px);
      }

      .hero-copy {
        position: relative;
        z-index: 1;
        font-size: 24px;
        font-weight: 800;
        line-height: 1.2;
        margin: 0;
        font-family: "Hackdaddy", "Google Sans", "Noto Sans Khmer", sans-serif;
      }

      .form-panel {
        padding: 40px 32px;
        display: flex;
        flex-direction: column;
        justify-content: center;
        border-top: 1px solid var(--panel-border);
      }

      @media (min-width: 900px) {
        .form-panel {
          border-top: 0;
          border-left: 1px solid var(--panel-border);
        }
      }

      .mobile-logo {
        display: flex;
        justify-content: center;
        margin-bottom: 24px;
      }

      .mobile-logo img {
        width: 140px;
        height: auto;
      }

      @media (min-width: 900px) {
        .mobile-logo {
          display: none;
        }
      }

      h1 {
        margin: 0 0 6px;
        font-size: 36px;
        font-weight: 800;
        font-family: "Hackdaddy", "Google Sans", "Noto Sans Khmer", sans-serif;
      }

      .subtitle {
        margin: 0 0 24px;
        color: var(--muted);
        font-size: 14px;
      }

      .social-button {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        border: 1px solid var(--panel-border);
        background: transparent;
        color: var(--text);
        font-size: 14px;
        font-weight: 600;
        padding: 12px 14px;
        border-radius: 14px;
        text-decoration: none;
        transition: background 150ms ease;
      }

      .social-button:hover {
        background: rgba(148, 163, 184, 0.15);
      }

      .divider {
        display: flex;
        align-items: center;
        gap: 16px;
        margin: 24px 0;
      }

      .divider-line {
        height: 1px;
        flex: 1;
        background: var(--panel-border);
      }

      .divider-text {
        font-size: 11px;
        font-weight: 700;
        letter-spacing: 0.2em;
        text-transform: uppercase;
        color: var(--muted);
      }

      .field {
        margin-bottom: 16px;
      }

      label {
        display: block;
        margin-bottom: 6px;
        font-size: 11px;
        letter-spacing: 0.18em;
        text-transform: uppercase;
        font-weight: 700;
        color: var(--muted);
      }

      .input {
        width: 100%;
        border-radius: 14px;
        border: 1px solid var(--input-border);
        background: var(--input-bg);
        color: var(--input-text);
        padding: 12px 14px;
        font-size: 14px;
        outline: none;
      }

      .input-wrap {
        position: relative;
      }

      .input-icon {
        position: absolute;
        right: 12px;
        top: 50%;
        transform: translateY(-50%);
        width: 16px;
        height: 16px;
        color: #94a3b8;
        pointer-events: none;
      }

      .input:focus {
        box-shadow: 0 0 0 2px rgba(45, 212, 191, 0.3);
      }

      .error {
        margin: 12px 0;
        padding: 12px 14px;
        border-radius: 14px;
        background: rgba(239, 68, 68, 0.1);
        color: var(--danger);
        font-size: 14px;
        border: 1px solid rgba(239, 68, 68, 0.2);
      }

      .row {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        flex-wrap: wrap;
        margin: 6px 0 18px;
      }

      .checkbox {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        font-size: 13px;
        color: var(--muted);
      }

      .checkbox input {
        accent-color: var(--primary);
      }

      .link {
        color: var(--primary);
        font-weight: 600;
        text-decoration: none;
        font-size: 13px;
      }

      .primary-button {
        width: 100%;
        border: none;
        border-radius: 14px;
        background: var(--primary);
        color: #ffffff;
        font-weight: 700;
        padding: 14px 16px;
        font-size: 14px;
        cursor: pointer;
        transition: background 150ms ease;
      }

      .primary-button:hover {
        background: var(--primary-hover);
      }

      .footer {
        margin-top: 20px;
        text-align: center;
        color: var(--muted);
        font-size: 13px;
      }

      .logo-dark {
        display: none;
      }

      @media (prefers-color-scheme: dark) {
        .logo-light {
          display: none;
        }

        .logo-dark {
          display: inline-block;
        }
      }
    </style>
  </head>
  <body>
    <main class="page">
      <section class="card">
        <div class="hero">
          <div class="hero-content">
            <a href="#" aria-label="Auto Offensive">
              <img
                src="${url.resourcesPath}/images/Auto_Offensive_Dark-mode.png"
                alt="Auto Offensive"
                class="hero-logo"
              />
            </a>
            <a class="hero-link" href="https://auto-offensive.org/">Back to website -></a>
          </div>
          <p class="hero-copy">
            Capturing Vulnerabilities,<br />
            Creating Security
          </p>
        </div>

        <div class="form-panel">
          <div class="mobile-logo">
            <img
              src="${url.resourcesPath}/images/Auto_Offensive_Light-mode.png"
              alt="Auto Offensive"
              class="logo-light"
            />
            <img
              src="${url.resourcesPath}/images/Auto_Offensive_Dark-mode.png"
              alt="Auto Offensive"
              class="logo-dark"
            />
          </div>

          <h1>Welcome back</h1>
          <p class="subtitle">Resume your security console session.</p>

          <#if social.providers??>
            <#list social.providers as p>
              <a class="social-button" href="${p.loginUrl}">
                <#if p.alias == "google">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="18" height="18" aria-hidden="true">
                    <path fill="#4285F4" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"/>
                    <path fill="#34A853" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"/>
                    <path fill="#FBBC05" d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z"/>
                    <path fill="#EA4335" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z"/>
                  </svg>
                  <span>Continue with Google</span>
                <#else>
                  <span>Continue with ${p.displayName}</span>
                </#if>
              </a>
            </#list>
          </#if>

          <div class="divider">
            <div class="divider-line"></div>
            <div class="divider-text">Verification Required</div>
            <div class="divider-line"></div>
          </div>

          <#if message?has_content>
            <div class="error">${kcSanitize(message.summary)}</div>
          </#if>

          <form id="kc-form-login" action="${url.loginAction}" method="post" novalidate>
            <div class="field">
              <label for="username">Username or Email</label>
              <div class="input-wrap">
                <input
                  class="input"
                  id="username"
                  name="username"
                  type="text"
                  value="${(login.username!'')}"
                  autocomplete="username"
                  autofocus
                  required
                />
                <svg class="input-icon" viewBox="0 0 24 24" fill="none" aria-hidden="true">
                  <path
                    d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"
                    stroke="currentColor"
                    stroke-width="2"
                    stroke-linecap="round"
                    stroke-linejoin="round"
                  />
                  <circle cx="12" cy="7" r="4" stroke="currentColor" stroke-width="2" />
                </svg>
              </div>
            </div>

            <div class="field">
              <label for="password">Password</label>
              <div class="input-wrap">
                <input
                  class="input"
                  id="password"
                  name="password"
                  type="password"
                  autocomplete="current-password"
                  required
                />
                <svg class="input-icon" viewBox="0 0 24 24" fill="none" aria-hidden="true">
                  <path
                    d="M19 11H5a2 2 0 0 0-2 2v7a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7a2 2 0 0 0-2-2z"
                    stroke="currentColor"
                    stroke-width="2"
                    stroke-linecap="round"
                    stroke-linejoin="round"
                  />
                  <path
                    d="M7 11V7a5 5 0 0 1 10 0v4"
                    stroke="currentColor"
                    stroke-width="2"
                    stroke-linecap="round"
                    stroke-linejoin="round"
                  />
                </svg>
              </div>
            </div>

            <div class="row">
              <#if realm.rememberMe?? && realm.rememberMe>
                <label class="checkbox">
                  <input
                    type="checkbox"
                    id="rememberMe"
                    name="rememberMe"
                    <#if login.rememberMe?? && login.rememberMe>checked</#if>
                  />
                  Remember me
                </label>
              </#if>
              <#if realm.resetPasswordAllowed?? && realm.resetPasswordAllowed>
                <a class="link" href="${url.loginResetCredentialsUrl}">Forgot password?</a>
              </#if>
            </div>

            <button class="primary-button" type="submit">Log in</button>
          </form>

          <div class="footer">
            No account? <a class="link" href="https://auto-offensive.vercel.app/register">Register</a>
          </div>
        </div>
      </section>
    </main>
  </body>
</html>
