<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Auto-Offensive Login</title>
    <link rel="stylesheet" href="${url.resourcesPath}/css/styles.css">
</head>
<body>
    <main class="page-shell">
        <section class="brand-panel" aria-hidden="true">
            <div class="orbit orbit-a"></div>
            <div class="orbit orbit-b"></div>
            <div class="brand-content">
                <img src="${url.resourcesPath}/images/logo.png" alt="Auto-Offensive" class="brand-logo">
                <h2>Control the edge.</h2>
                <p>Secure identity access with a sharp, modern operational experience.</p>
                <img src="${url.resourcesPath}/images/avatar.png" alt="Brand avatar" class="brand-avatar">
            </div>
        </section>

        <section class="auth-panel">
            <div class="auth-card">
                <div class="auth-header">
                    <p class="eyebrow">Realm Access</p>
                    <h1>Welcome back</h1>
                    <p>Authenticate to continue into your operations dashboard.</p>
                </div>

                <form id="kc-form-login" class="auth-form" action="${url.loginAction}" method="post" novalidate>
                    <div class="field-wrap">
                        <label for="username">Username or email</label>
                        <input
                            type="text"
                            id="username"
                            name="username"
                            value="${(login.username!'')}"
                            autofocus
                            autocomplete="username"
                            placeholder="name@company.com"
                            required
                        >
                        <#if messagesPerField.existsError('username')>
                            <p class="field-error">${kcSanitize(messagesPerField.get('username'))}</p>
                        </#if>
                    </div>

                    <div class="field-wrap">
                        <div class="label-row">
                            <label for="password">Password</label>
                            <#if (realm.resetPasswordAllowed!false)>
                                <a href="${url.loginResetCredentialsUrl}" class="inline-link">Forgot password?</a>
                            </#if>
                        </div>
                        <div class="password-wrap">
                            <input
                                type="password"
                                id="password"
                                name="password"
                                autocomplete="current-password"
                                placeholder="Enter your password"
                                required
                            >
                            <button type="button" class="password-toggle" id="toggle-password" aria-label="Show password">
                                Show
                            </button>
                        </div>
                        <#if messagesPerField.existsError('password')>
                            <p class="field-error">${kcSanitize(messagesPerField.get('password'))}</p>
                        </#if>
                    </div>

                    <#if (realm.rememberMeAllowed!false)>
                        <label class="remember-row" for="rememberMe">
                            <input
                                type="checkbox"
                                id="rememberMe"
                                name="rememberMe"
                                <#if login.rememberMe?? && login.rememberMe>checked</#if>
                            >
                            <span>Keep me signed in</span>
                        </label>
                    </#if>

                    <button type="submit" class="login-btn">Sign in</button>

                    <#if social.providers??>
                        <div class="divider"><span>or continue with</span></div>
                        <div class="social-grid">
                            <#list social.providers as p>
                                <a href="${p.loginUrl}" class="social-btn">${p.displayName}</a>
                            </#list>
                        </div>
                    </#if>

                    <#if (realm.registrationAllowed!false)>
                        <p class="register-row">
                            Need an account?
                            <a href="${url.registrationUrl}" class="inline-link">Create one</a>
                        </p>
                    </#if>
                </form>
            </div>
        </section>
    </main>

    <script>
        (function () {
            var input = document.getElementById('password');
            var toggle = document.getElementById('toggle-password');
            if (!input || !toggle) return;
            toggle.addEventListener('click', function () {
                var showing = input.type === 'text';
                input.type = showing ? 'password' : 'text';
                toggle.textContent = showing ? 'Show' : 'Hide';
                toggle.setAttribute('aria-label', showing ? 'Show password' : 'Hide password');
            });
        })();
    </script>
</body>
</html>
