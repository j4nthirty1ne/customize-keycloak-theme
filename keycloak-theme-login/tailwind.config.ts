import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./src/**/*.{html,js,ts,jsx,tsx}"],
  theme: {
    extend: {
      colors: {
        "primary-color": "var(--primary-color)",
        "variable-collection-accent-color":
          "var(--variable-collection-accent-color)",
        "variable-collection-ace-cent3": "var(--variable-collection-ace-cent3)",
        "variable-collection-background-color":
          "var(--variable-collection-background-color)",
        "variable-collection-bg-color": "var(--variable-collection-bg-color)",
        "variable-collection-bg-sidebar":
          "var(--variable-collection-bg-sidebar)",
        "variable-collection-blue100": "var(--variable-collection-blue100)",
        "variable-collection-color": "var(--variable-collection-color)",
        "variable-collection-color-nav": "var(--variable-collection-color-nav)",
        "variable-collection-dark-bg-home":
          "var(--variable-collection-dark-bg-home)",
        "variable-collection-des-color": "var(--variable-collection-des-color)",
        "variable-collection-gray-50": "var(--variable-collection-gray-50)",
        "variable-collection-gray-color":
          "var(--variable-collection-gray-color)",
        "variable-collection-pink": "var(--variable-collection-pink)",
        "variable-collection-primary-color":
          "var(--variable-collection-primary-color)",
        "variable-collection-red": "var(--variable-collection-red)",
        "variable-collection-text-color":
          "var(--variable-collection-text-color)",
        "variable-collection-white": "var(--variable-collection-white)",
      },
      fontFamily: {
        "base-text": "var(--base-text-font-family)",
        "base-text-bold": "var(--base-text-bold-font-family)",
        "base-text-meduim": "var(--base-text-meduim-font-family)",
        "dark-small": "var(--dark-small-font-family)",
        "des-bold": "var(--des-bold-font-family)",
        "des-meduim": "var(--des-meduim-font-family)",
        description: "var(--description-font-family)",
        "extra-small": "var(--extra-small-font-family)",
        "extra-small-bold": "var(--extra-small-bold-font-family)",
        "extra-small-meduim": "var(--extra-small-meduim-font-family)",
        h1: "var(--h1-font-family)",
        h2: "var(--h2-font-family)",
        h3: "var(--h3-font-family)",
        h4: "var(--h4-font-family)",
        h5: "var(--h5-font-family)",
        h6: "var(--h6-font-family)",
        "hero-text": "var(--hero-text-font-family)",
        samller: "var(--samller-font-family)",
        small: "var(--small-font-family)",
        "small-bold": "var(--small-bold-font-family)",
        "smaller-12-28": "var(--smaller-12-28-font-family)",
        "sub-des-bold": "var(--sub-des-bold-font-family)",
        "sub-des-meduim": "var(--sub-des-meduim-font-family)",
        "sub-description": "var(--sub-description-font-family)",
      },
    },
  },
  plugins: [],
};

export default config;
