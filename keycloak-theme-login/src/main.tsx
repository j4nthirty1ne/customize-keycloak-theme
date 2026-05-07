import "./globals.css";
import "@patternfly/patternfly/patternfly-addons.css";
import "@patternfly/react-core/dist/styles/base.css";

import React from "react";
import ReactDOM from "react-dom/client";
import Login, { type LoginProps } from "./Login";

declare global {
  interface Window {
    AUTO_OFFENSIVE_LOGIN_PROPS?: LoginProps;
  }
}

const props = window.AUTO_OFFENSIVE_LOGIN_PROPS ?? {};

ReactDOM.createRoot(document.getElementById("app")!).render(
  <React.StrictMode>
    <Login {...props} />
  </React.StrictMode>
);
