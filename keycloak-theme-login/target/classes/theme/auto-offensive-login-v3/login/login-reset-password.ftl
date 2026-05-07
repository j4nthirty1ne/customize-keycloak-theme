<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Reset Password | Auto Offensive</title>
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
        margin-top: 18px;
        text-align: center;
        color: var(--muted);
        font-size: 13px;
      }

      .link {
        color: var(--primary);
        font-weight: 600;
        text-decoration: none;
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
            <a class="hero-link" href="#">Back to website -></a>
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

          <h1>Reset your password</h1>
          <p class="subtitle">Enter your username or email and we will send reset instructions.</p>

          <#if message?has_content>
            <div class="error">${kcSanitize(message.summary)}</div>
          </#if>

          <form id="kc-reset-password-form" action="${url.loginAction}" method="post" novalidate>
            <div class="field">
              <label for="username">Username or Email</label>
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
            </div>

            <button class="primary-button" type="submit">Send reset link</button>
          </form>

          <div class="footer">
            <a class="link" href="${url.loginUrl}">Back to login</a>
          </div>
        </div>
      </section>
    </main>
  </body>
</html>
