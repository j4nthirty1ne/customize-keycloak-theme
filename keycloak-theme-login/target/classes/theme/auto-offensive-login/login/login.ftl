<!DOCTYPE html>
<html lang="${locale.currentLanguageTag!"en"}">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login | Auto Offensive</title>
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
        src: url("${url.resourcesPath}/fonts/GoogleSans-VariableFont_GRAD,opsz,wght.ttf") format("truetype");
      }

      @font-face {
        font-family: "Noto Sans Khmer";
        font-style: normal;
        font-weight: 400 700;
        font-display: swap;
        src: url("https://fonts.gstatic.com/s/notosanskhmer/v30/AYCLpXPnV4gH6ZC88ZkQRzYtbpYo5g.ttf") format("truetype");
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
        font-family: "Google Sans", "Noto Sans Khmer", Arial, sans-serif;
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
          background: url("${url.resourcesPath}/img/shadow.webp") center/cover no-repeat;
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
            <a href="${url.baseUrl}" aria-label="Auto Offensive">
              <img
                src="${url.resourcesPath}/img/Auto_Offensive_Dark-mode.png"
                alt="Auto Offensive"
                class="hero-logo"
              />
            </a>
            <a class="hero-link" href="${url.baseUrl}">Back to website -></a>
          </div>
          <p class="hero-copy">
            Capturing Vulnerabilities,<br />
            Creating Security
          </p>
        </div>

        <div class="form-panel">
          <div class="mobile-logo">
            <img
              src="${url.resourcesPath}/img/Auto_Offensive_Light-mode.png"
              alt="Auto Offensive"
              class="logo-light"
            />
            <img
              src="${url.resourcesPath}/img/Auto_Offensive_Dark-mode.png"
              alt="Auto Offensive"
              class="logo-dark"
            />
          </div>

          <h1>Welcome back</h1>
          <p class="subtitle">Resume your security console session.</p>

          <#if social.providers?? && social.providers?size gt 0>
            <div>
              <#list social.providers as p>
                <a class="social-button" href="${p.loginUrl}">
                  <svg width="18" height="18" viewBox="0 0 18 18" fill="none" aria-hidden="true">
                    <path
                      d="M17.64 9.2045c0-.6381-.0573-1.2518-.1636-1.8409H9v3.4814h4.8436c-.2086 1.125-.8427 2.0782-1.7959 2.7164v2.2581h2.9086c1.7018-1.5668 2.6836-3.874 2.6836-6.615z"
                      fill="#4285F4"
                    />
                    <path
                      d="M9 18c2.43 0 4.4673-.8059 5.9564-2.1805l-2.9086-2.2581c-.8059.54-1.8368.8591-3.0477.8591-2.3441 0-4.3282-1.5831-5.036-3.7104H.9574v2.3318C2.4382 15.9832 5.4818 18 9 18z"
                      fill="#34A853"
                    />
                    <path
                      d="M3.964 10.71c-.18-.54-.2827-1.1168-.2827-1.71s.1018-1.17.2827-1.71V4.9582H.9574C.3477 6.173 0 7.5482 0 9s.3477 2.827.9574 4.0418L3.964 10.71z"
                      fill="#FBBC05"
                    />
                    <path
                      d="M9 3.5795c1.3214 0 2.5077.4541 3.4405 1.346l2.5814-2.5814C13.4632.8918 11.4259 0 9 0 5.4818 0 2.4382 2.0168.9574 4.9582L3.964 7.29C4.6718 5.1627 6.6559 3.5795 9 3.5795z"
                      fill="#EA4335"
                    />
                  </svg>
                  Continue with ${p.displayName}
                </a>
              </#list>
            </div>
          </#if>

          <div class="divider">
            <div class="divider-line"></div>
            <div class="divider-text">Verification Required</div>
            <div class="divider-line"></div>
          </div>

          <#if message?has_content>
            <div class="error">${message.summary?no_esc}</div>
          </#if>

          <form action="${url.loginAction}" method="post">
            <div class="field">
              <label for="username">${msg("usernameOrEmail")}</label>
              <div class="input-wrap">
                <input
                  class="input"
                  id="username"
                  name="username"
                  type="text"
                  value="${login.username?html}"
                  autocomplete="username"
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
              <label for="password">${msg("password")}</label>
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
              <#if realm.rememberMe>
                <label class="checkbox">
                  <input
                    type="checkbox"
                    id="rememberMe"
                    name="rememberMe"
                    <#if login.rememberMe?? && login.rememberMe>checked</#if>
                  />
                  ${msg("rememberMe")}
                </label>
              </#if>

              <#if realm.resetPasswordAllowed>
                <a class="link" href="${url.loginResetCredentialsUrl}">${msg("doForgotPassword")}</a>
              </#if>
            </div>

            <#if auth.selectedCredential?has_content>
              <input type="hidden" name="credentialId" value="${auth.selectedCredential}" />
            </#if>

            <button class="primary-button" type="submit">${msg("doLogIn")}</button>
          </form>

          <div class="footer">
            ${msg("noAccount")} <a class="link" href="/register">${msg("doRegister")}</a>
          </div>
        </div>
      </section>
    </main>
  </body>
</html>
