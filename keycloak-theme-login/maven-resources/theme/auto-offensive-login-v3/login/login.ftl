<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Auto-Offensive Login v2</title>
    <link rel="stylesheet" href="${url.resourcesPath}/css/login.css">
</head>
<body>
    <div class="auth-container">
        <div class="auth-grid">
            <aside class="brand-panel" aria-hidden="true">
                <a href="${url.loginUrl}" class="brand-link light-logo-wrap">
                    <img src="${url.resourcesPath}/images/Auto_Offensive_Light-mode.png" alt="Auto Offensive Logo" class="brand-logo light-logo">
                </a>
                <a href="${url.loginUrl}" class="brand-link dark-logo-wrap">
                    <img src="${url.resourcesPath}/images/Auto_Offensive_Dark-mode.png" alt="Auto Offensive Logo" class="brand-logo dark-logo">
                </a>
                <img src="${url.resourcesPath}/images/fox-login.png" alt="Auto Offensive Mascot" class="mascot-image">
            </aside>

            <main class="form-panel">
                <form id="kc-form-login" class="login-form" action="${url.loginAction}" method="post" novalidate>
                    <h2 class="login-title">LOGIN</h2>
                    <p class="subtitle">Please authorize your session to access the dashboard.</p>

                    <div class="field-block">
                        <label for="username">EMAIL</label>
                        <div class="input-wrap">
                            <input
                                type="text"
                                id="username"
                                name="username"
                                value="${(login.username!'')}"
                                autofocus
                                autocomplete="username"
                                placeholder="taluntun26@gmail.com"
                                required
                            >
                            <span class="input-icon" aria-hidden="true">@</span>
                        </div>
                        <#if messagesPerField.existsError('username')>
                            <p class="field-error">${kcSanitize(messagesPerField.get('username'))}</p>
                        </#if>
                    </div>

                    <div class="field-block password-block">
                        <div class="label-row">
                            <label for="password">PASSWORD</label>
                            <#if realm.resetPasswordAllowed?? && realm.resetPasswordAllowed>
                                <a class="forgot-link" href="${url.loginResetCredentialsUrl}">Forgot Password</a>
                            </#if>
                        </div>
                        <div class="input-wrap">
                            <input
                                type="password"
                                id="password"
                                name="password"
                                autocomplete="current-password"
                                placeholder="••••••••••••"
                                required
                            >
                            <button type="button" class="password-toggle" id="toggle-password" aria-label="Show password" aria-pressed="false">
                                <span class="eye-icon eye-open" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
                                        <path d="M2 12s3.75-6 10-6 10 6 10 6-3.75 6-10 6-10-6-10-6z" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
                                        <circle cx="12" cy="12" r="3" stroke="currentColor" stroke-width="1.8"/>
                                    </svg>
                                </span>
                                <span class="eye-icon eye-closed" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none">
                                        <path d="M3 3l18 18" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>
                                        <path d="M10.58 10.58a2 2 0 0 0 2.84 2.84" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>
                                        <path d="M9.88 5.08A11.5 11.5 0 0 1 12 5c6.25 0 10 7 10 7a18.04 18.04 0 0 1-3.36 4.19" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
                                        <path d="M6.61 6.61A17.97 17.97 0 0 0 2 12s3.75 7 10 7a11.53 11.53 0 0 0 5.39-1.39" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
                                    </svg>
                                </span>
                            </button>
                        </div>
                        <#if messagesPerField.existsError('password')>
                            <p class="field-error">${kcSanitize(messagesPerField.get('password'))}</p>
                        </#if>
                    </div>

                    <button type="submit" class="login-btn">
                        Login
                        <span class="btn-icon" aria-hidden="true">↗</span>
                    </button>

                    <#assign loginBase=(url.loginUrl!'')>
                    <#assign joiner=(loginBase?contains('?'))?then('&','?')>
                    <#assign googleUrl=loginBase + joiner + 'kc_idp_hint=google'>
                    <#assign githubUrl=loginBase + joiner + 'kc_idp_hint=github'>
                    <#if social.providers??>
                        <#list social.providers as p>
                            <#if p.providerId == "google">
                                <#assign googleUrl=p.loginUrl>
                            <#elseif p.providerId == "github">
                                <#assign githubUrl=p.loginUrl>
                            </#if>
                        </#list>
                    </#if>

                    <div class="divider">
                        <div class="line"></div>
                        <span>Or Secure Connect</span>
                        <div class="line"></div>
                    </div>

                    <div class="social-row">
                        <a href="${googleUrl}" class="social-btn">
                            <svg width="18" height="18" viewBox="0 0 18 18" fill="none" aria-hidden="true">
                                <path d="M17.64 9.2045c0-.6381-.0573-1.2518-.1636-1.8409H9v3.4814h4.8436c-.2086 1.125-.8427 2.0782-1.7959 2.7164v2.2581h2.9086c1.7018-1.5668 2.6836-3.874 2.6836-6.615z" fill="#4285F4"/>
                                <path d="M9 18c2.43 0 4.4673-.8059 5.9564-2.1805l-2.9086-2.2581c-.8059.54-1.8368.8591-3.0477.8591-2.3441 0-4.3282-1.5831-5.036-3.7104H.9574v2.3318C2.4382 15.9832 5.4818 18 9 18z" fill="#34A853"/>
                                <path d="M3.964 10.71c-.18-.54-.2827-1.1168-.2827-1.71s.1018-1.17.2827-1.71V4.9582H.9574C.3477 6.173 0 7.5482 0 9s.3477 2.827.9574 4.0418L3.964 10.71z" fill="#FBBC05"/>
                                <path d="M9 3.5795c1.3214 0 2.5077.4541 3.4405 1.346l2.5814-2.5814C13.4632.8918 11.4259 0 9 0 5.4818 0 2.4382 2.0168.9574 4.9582L3.964 7.29C4.6718 5.1627 6.6559 3.5795 9 3.5795z" fill="#EA4335"/>
                            </svg>
                            <span>Google</span>
                        </a>

                        <a href="${githubUrl}" class="social-btn">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                                <path d="M12 0C5.374 0 0 5.373 0 12c0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23A11.509 11.509 0 0112 5.803c1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 1.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576C20.566 21.797 24 17.3 24 12c0-6.627-5.373-12-12-12z"/>
                            </svg>
                            <span>GitHub</span>
                        </a>
                    </div>

                    <p class="register-row">
                        Don't have Account ?
                        <a href="/register" class="register-link">Create Account</a>
                    </p>
                </form>
            </main>
        </div>
    </div>

    <script>
        (function () {
            var input = document.getElementById('password');
            var toggle = document.getElementById('toggle-password');
            if (!input || !toggle) return;
            toggle.addEventListener('click', function () {
                var showing = input.type === 'text';
                input.type = showing ? 'password' : 'text';
                toggle.setAttribute('aria-label', showing ? 'Show password' : 'Hide password');
                toggle.setAttribute('aria-pressed', showing ? 'false' : 'true');
                toggle.classList.toggle('is-visible', !showing);
            });
        })();
    </script>
</body>
</html>
