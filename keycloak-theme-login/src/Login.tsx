import { useMemo, useState } from "react";
import autoOffensiveLightMode2 from "./assets/Auto_Offensive_Light-mode (2).png";
import mascotImage from "./assets/avatar.png";

interface SocialProvider {
  providerId: string;
  displayName: string;
  loginUrl?: string;
}

export interface LoginProps {
  url?: {
    loginAction?: string;
    loginResetCredentialsUrl?: string;
    registrationUrl?: string;
  };
  realm?: {
    displayName?: string;
  };
  social?: {
    providers?: SocialProvider[];
  };
}

// Google Icon SVG
const GoogleIcon = () => (
  <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
    <path d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" fill="#4285F4"/>
    <path d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" fill="#34A853"/>
    <path d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.66-2.84z" fill="#FBBC05"/>
    <path d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" fill="#EA4335"/>
  </svg>
);

// GitHub Icon SVG
const GitHubIcon = () => (
  <svg width="20" height="20" viewBox="0 0 24 24" fill="currentColor" xmlns="http://www.w3.org/2000/svg">
    <path d="M12 0C5.37 0 0 5.37 0 12c0 5.31 3.435 9.795 8.205 11.385.6.105.825-.255.825-.57 0-.285-.015-1.23-.015-2.235-3.015.555-3.795-.735-4.035-1.41-.135-.345-.72-1.41-1.23-1.695-.42-.225-1.02-.78-.015-.795.945-.015 1.62.87 1.845 1.23 1.08 1.815 2.805 1.305 3.495.99.105-.78.42-1.305.765-1.605-2.67-.3-5.46-1.335-5.46-5.925 0-1.305.465-2.385 1.23-3.225-.12-.3-.54-1.53.12-3.18 0 0 1.005-.315 3.3 1.23.96-.27 1.98-.405 3-.405s2.04.135 3 .405c2.295-1.56 3.3-1.23 3.3-1.23.66 1.65.24 2.88.12 3.18.765.84 1.23 1.905 1.23 3.225 0 4.605-2.805 5.625-5.475 5.925.435.375.81 1.095.81 2.22 0 1.605-.015 2.895-.015 3.3 0 .315.225.69.825.57A12.02 12.02 0 0 0 24 12c0-6.63-5.37-12-12-12z"/>
  </svg>
);

// Eye Icon
const EyeIcon = () => (
  <svg width="22" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
    <circle cx="12" cy="12" r="3"/>
  </svg>
);

// Eye Slash Icon
const EyeSlashIcon = () => (
  <svg width="22" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/>
    <line x1="1" y1="1" x2="23" y2="23"/>
  </svg>
);

// Arrow Right Icon
const ArrowRightIcon = () => (
  <svg width="10.5" height="10.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5">
    <path d="M5 12h14M12 5l7 7-7 7"/>
  </svg>
);

// Mail Icon
const MailIcon = () => (
  <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
    <circle cx="12" cy="12" r="1"/>
    <path d="M16 8v5a3 3 0 0 0 6 0v-1a10 10 0 1 0-3.92 7.94"/>
  </svg>
);

export default function Login(props: LoginProps) {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [isLoading, setIsLoading] = useState(false);

  const socialProviders = useMemo<SocialProvider[]>(() => {
    if (props.social?.providers?.length) {
      return props.social.providers;
    }
    return [
      { providerId: "google", displayName: "Google" },
      { providerId: "github", displayName: "GitHub" }
    ];
  }, [props.social?.providers]);

  const handleLogin = (e: React.FormEvent) => {
    e.preventDefault();
    setIsLoading(true);
    setTimeout(() => {
      (e.target as HTMLFormElement).submit();
    }, 300);
  };

  const getSocialIcon = (providerId: string) => {
    if (providerId === "google") return <GoogleIcon />;
    if (providerId === "github") return <GitHubIcon />;
    return null;
  };

  return (
    <div className="w-full min-h-screen flex bg-white">
      <div className="w-full h-screen relative flex">
        {/* Left Visual Pane - Hidden on mobile */}
        <div className="hidden lg:flex w-1/2 flex-col items-center justify-center gap-4 bg-white">
          <div className="w-1/3 max-w-xs">
            <img
              src={autoOffensiveLightMode2}
              alt="Auto-Offensive"
              className="w-full h-auto object-contain"
            />
          </div>
          <div className="w-1/2 max-w-md">
            <img
              src={mascotImage}
              alt="Auto-Offensive mascot"
              className="w-full h-auto object-contain"
            />
          </div>
        </div>

        {/* Right Form Pane */}
        <div className="w-full lg:w-1/2 flex items-center justify-center p-6 bg-variable-collection-white">
          <form
            action={props.url?.loginAction || "/realms/master/login-actions/authenticate"}
            method="POST"
            onSubmit={handleLogin}
            className="w-full max-w-sm"
            noValidate
          >
            {/* Header */}
            <div className="mb-6">
              <h1 className="font-h3 text-variable-collection-des-color text-3xl font-bold leading-tight mb-2">
                Login
              </h1>
              <p className="font-base-text-meduim text-variable-collection-des-color text-sm leading-5">
                Please authorize your session to access the dashboard.
              </p>
            </div>

            {/* Form Fields */}
            <div className="space-y-4">
              {/* Email Field */}
              <div className="space-y-1.5">
                <label htmlFor="username" className="block font-small-bold text-variable-collection-des-color text-xs tracking-wider uppercase">
                  EMAIL
                </label>
                <div className="relative">
                  <input
                    autoFocus
                    id="username"
                    name="username"
                    type="text"
                    autoComplete="username"
                    placeholder="taluntun26@gmail.com"
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    disabled={isLoading}
                    className="w-full px-4 py-3 bg-blue-50 rounded-lg text-sm placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-variable-collection-primary-color transition disabled:opacity-60"
                    required
                  />
                  <span className="absolute right-3 top-1/2 transform -translate-y-1/2 text-gray-400">
                    <MailIcon />
                  </span>
                </div>
              </div>

              {/* Password Field */}
              <div className="space-y-1.5">
                <div className="flex items-center justify-between">
                  <label htmlFor="password" className="font-small-bold text-variable-collection-des-color text-xs tracking-wider uppercase">
                    PASSWORD
                  </label>
                  <a
                    href={props.url?.loginResetCredentialsUrl || "#"}
                    onClick={(e) => {
                      if (!props.url?.loginResetCredentialsUrl) e.preventDefault();
                    }}
                    className="font-bold text-xs hover:underline"
                    style={{ color: "var(--variable-collection-primary-color)" }}
                  >
                    Forgot Password
                  </a>
                </div>
                <div className="relative">
                  <input
                    id="password"
                    name="password"
                    type={showPassword ? "text" : "password"}
                    autoComplete="current-password"
                    placeholder="••••••••••••"
                    value={password}
                    onChange={(e) => setPassword(e.target.value)}
                    disabled={isLoading}
                    className="w-full px-4 py-3 bg-blue-50 rounded-lg text-sm placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-variable-collection-primary-color transition disabled:opacity-60"
                    required
                  />
                  <button
                    type="button"
                    onClick={() => setShowPassword(!showPassword)}
                    disabled={isLoading}
                    aria-label={showPassword ? "Hide password" : "Show password"}
                    className="absolute right-3 top-1/2 transform -translate-y-1/2 text-gray-400 hover:text-gray-600 disabled:opacity-60"
                  >
                    {showPassword ? <EyeSlashIcon /> : <EyeIcon />}
                  </button>
                </div>
              </div>

              {/* Remember Me */}
              <label className="flex items-center gap-2 my-4 cursor-pointer">
                <input
                  id="rememberMe"
                  name="rememberMe"
                  type="checkbox"
                  disabled={isLoading}
                  className="w-4 h-4 accent-variable-collection-primary-color cursor-pointer disabled:opacity-60"
                />
                <span className="text-variable-collection-des-color text-sm">
                  Remember me
                </span>
              </label>

              {/* Submit Button */}
              <button
                type="submit"
                disabled={isLoading}
                className="w-full py-3 bg-variable-collection-primary-color text-variable-collection-white font-bold text-base rounded-lg hover:bg-cyan-500 transition disabled:opacity-75 flex items-center justify-center gap-2"
              >
                <span>{isLoading ? "Logging in..." : "Login"}</span>
                {!isLoading && <ArrowRightIcon />}
              </button>
            </div>

            {/* Divider */}
            <div className="flex items-center gap-3 my-5">
              <div className="flex-1 h-px bg-gray-300" />
              <span className="text-gray-400 text-xs font-bold tracking-wider uppercase">
                OR SECURE CONNECT
              </span>
              <div className="flex-1 h-px bg-gray-300" />
            </div>

            {/* Social Buttons */}
            <div className="grid grid-cols-2 gap-3 mb-6">
              {[
                { id: "google", label: "Google" },
                { id: "github", label: "GitHub" }
              ].map((provider) => {
                const socialProvider = socialProviders.find(p => p.providerId === provider.id);
                return (
                  <a
                    key={provider.id}
                    href={socialProvider?.loginUrl || "#"}
                    onClick={(e) => {
                      if (!socialProvider?.loginUrl || isLoading) e.preventDefault();
                    }}
                    className="h-10 flex items-center justify-center gap-2 bg-gray-900 border border-gray-700 rounded-lg text-gray-300 hover:bg-gray-800 transition text-sm font-semibold"
                    style={{ pointerEvents: isLoading ? "none" : "auto", opacity: isLoading ? 0.6 : 1 }}
                  >
                    {getSocialIcon(provider.id)}
                    <span>{provider.label}</span>
                  </a>
                );
              })}
            </div>

            {/* Footer Link */}
            <p className="text-center text-variable-collection-des-color text-sm">
              Don't have Account?{" "}
              <a
                href={props.url?.registrationUrl || "#"}
                onClick={(e) => {
                  if (!props.url?.registrationUrl) e.preventDefault();
                }}
                className="font-bold hover:underline"
                style={{ color: "var(--variable-collection-primary-color)" }}
              >
                Create Account
              </a>
            </p>
          </form>
        </div>
      </div>
    </div>
  );
}
