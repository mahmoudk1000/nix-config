{ theme, font }:

with theme;

''
  :root {
    --arrowpanel-background: ${base00} !important;
    --arrowpanel-border-color: ${base02} !important;
    --autocomplete-popup-highlight-color: ${base05} !important;
    --autocomplete-popup-highlight-background: ${base02} !important;
    --toolbarbutton-active-background: ${base03} !important;
    --lwt-toolbarbutton-icon-fill-attention: ${base05} !important;
    --toolbar-field-focus-border-color: ${base02} !important;
    --toolbar-field-background-color: ${base00} !important;
    --toolbar-field-focus-background-color: ${base00} !important;
    --toolbar-field-background-color-focus: ${base00} !important;
    --lwt-toolbar-field-background-color: ${base00} !important;
    --lwt-toolbar-field-focus: ${base00} !important;
    --urlbar-box-bgcolor: ${base00} !important;
    --urlbarView-hover-background: ${base01} !important;
    --urlbarView-highlight-background: ${base02} !important;
    --urlbarView-highlight-color: ${base07} !important;
    --urlbarView-separator-color: transparent !important;
    --urlbarView-url-color: ${base04} !important;
    --focus-outline-color: transparent !important;
    --tab-min-height: 40px !important;
    --tab-border-radius: 0px !important;
    --tab-block-margin: 0px !important;
    --tab-selected-outline-color: transparent !important;
  }

  * {
    font-family: "${font.name}" !important;
    font-size: 12px !important;
  }

  .chrome-block,
  .browserContainer {
    border: 0 !important;
  }

  #browser {
    padding-block-start: 0 !important;
    gap: 0 !important;
  }

  .toolbar {
    background-color: ${base00} !important;
  }

  #navigator-toolbox {
    background-color: ${base01} !important;
    background-image: none !important;
    border: none !important;
    position: relative !important;
    z-index: 100 !important;
  }

  #nav-bar {
    background-color: ${base01} !important;
    appearance: none !important;
    background-image: none !important;
    border: none !important;
    box-shadow: none !important;
    opacity: 1 !important;
    pointer-events: auto !important;
    overflow: visible !important;
  }

  #navigator-toolbox:not(:focus-within):not(:hover) #nav-bar:not(:has(#urlbar[open])) {
    max-height: 0px !important;
    min-height: 0px !important;
    padding-block: 0 !important;
    margin-block: 0 !important;
    opacity: 0 !important;
    pointer-events: none !important;
    overflow: hidden !important;
  }

  #TabsToolbar {
    z-index: 1000 !important;
    margin-block: 0 !important;
    padding: 0 !important;
    background-color: ${base01} !important;
    max-height: 40px !important;
  }

  #toolbar-menubar:not([inactive="true"]) {
    margin-block: 0 !important;
  }

  window,
  #main-window,
  #toolbar-menubar,
  #TabsToolbar,
  #PersonalToolbar,
  #sidebar-box,
  .browser-titlebar {
    background-color: ${base01} !important;
    appearance: none !important;
    background-image: none !important;
    border: none !important;
    color: ${base05} !important;
  }

  #navigator-toolbox #toolbar-menubar {
    order: 0;
  }
  #navigator-toolbox #TabsToolbar {
    order: 1;
  }
  #navigator-toolbox toolbar {
    order: 2;
  }
  #navigator-toolbox #nav-bar {
    order: 3;
  }
  #navigator-toolbox #PersonalToolbar {
    order: 4;
  }

  .notificationbox-stack,
  #tab-notification-deck,
  #global-notificationbox {
    position: relative !important;
    z-index: 1 !important;
    order: 99 !important;
  }

  notification-message {
    background-color: ${base01} !important;
    color: ${base05} !important;
    border-bottom: 1px solid ${base02} !important;
  }

  #tabbrowser-tabs {
    flex: 1 !important;
    text-align: center !important;
  }

  #tabbrowser-tabs[orient="horizontal"] {
    min-height: 40px !important;
    max-height: 40px !important;
  }

  #tabbrowser-tabs:not([noshadowfortests]) .tab-background:is([selected], [multiselected]) {
    box-shadow: none !important;
  }

  .tabbrowser-tab {
    height: 40px !important;
    z-index: 1000 !important;
    padding: 0 !important;
    padding-inline: 0 !important;
    --tab-selected-outline-color: transparent !important;
  }

  .tabbrowser-tab[fadein]:not([pinned]) {
    max-width: 100vw !important;
  }

  .tab-background {
    background-color: ${base01} !important;
    border-radius: 0px !important;
    margin-block: 0px !important;
    border: none !important;
    border-bottom: 2px solid ${base02} !important;
    outline: none !important;
    box-shadow: none !important;
  }

  .tab-background[selected],
  .tabbrowser-tab[selected] .tab-background {
    background-color: ${base00} !important;
    appearance: none !important;
    background-image: none !important;
    border-bottom: 2px solid ${base03} !important;
    outline: none !important;
  }

  .tabbrowser-tab:hover:not([selected]) .tab-background {
    background-color: ${base02} !important;
  }

  .tabbrowser-tab::before,
  .tabbrowser-tab::after,
  .tab-close-button,
  #tabs-newtab-button,
  .tab-secondary-label,
  .tab-icon-image:not([pinned]),
  #identity-box,
  #tracking-protection-icon-container,
  #alltabs-button,
  #pageActionSeparator,
  #reader-mode-button,
  #urlbar-one-offs-header-label,
  #urlbar-searchmode-switcher,
  .searchmode-switcher,
  .titlebar-buttonbox-container,
  .titlebar-spacer {
    display: none !important;
  }

  .tab-label {
    padding-top: 2px !important;
    overflow: hidden !important;
    color: ${base05} !important;
  }

  .tab-text,
  .tab-label {
    flex: 1 !important;
    text-align: center !important;
  }

  .tabbrowser-tab .tab-label-container,
  .tab-label-container {
    margin-inline-end: 7px !important;
    display: grid !important;
    justify-content: safe center !important;
    align-items: center !important;
  }

  #urlbar {
    background-color: transparent !important;
    border: none !important;
    box-shadow: none !important;
    outline: none !important;
  }

  #urlbar > .urlbar-background,
  #urlbar > #urlbar-background,
  .urlbar-background,
  #urlbar-background,
  #urlbar[focused="true"] > .urlbar-background,
  #urlbar[open] > .urlbar-background,
  #urlbar[breakout][breakout-extend] > .urlbar-background {
    background: ${base00} !important;
    background-color: ${base00} !important;
    background-image: none !important;
    border: 1px solid ${base02} !important;
    border-radius: 10px !important;
    box-shadow: none !important;
    outline: none !important;
  }

  #urlbar[open] > .urlbar-background,
  #urlbar[open] > #urlbar-background {
    box-shadow: 0 10px 28px rgba(0, 0, 0, 0.85) !important;
  }

  #urlbar-input,
  .urlbar-input,
  .urlbar-input-box,
  #urlbar-scheme,
  .searchbar-textbox {
    background-color: transparent !important;
    color: ${base05} !important;
  }

  #urlbar-input,
  .urlbar-input {
    text-align: center !important;
  }

  .urlbar-input-box {
    text-indent: 0 !important;
    padding-inline: 6px !important;
  }

  #urlbar ::selection,
  .searchbar-textbox ::selection {
    background-color: ${base03} !important;
    color: ${base07} !important;
  }

  .urlbarView {
    background: transparent !important;
    color: ${base05} !important;
    box-shadow: none !important;
    border: none !important;
  }

  .urlbarView-body-outer,
  .urlbarView-body-inner,
  #urlbar-results {
    background: transparent !important;
    border: none !important;
  }

  .urlbarView-row,
  .urlbarView-row[selected],
  .urlbarView-row:hover {
    background: transparent !important;
    border: none !important;
    outline: none !important;
    box-shadow: none !important;
  }

  .urlbarView-row-inner {
    border: none !important;
    outline: none !important;
    box-shadow: none !important;
    border-radius: 6px !important;
  }

  .urlbarView-row:hover > .urlbarView-row-inner {
    background-color: ${base01} !important;
    color: ${base07} !important;
  }

  .urlbarView-row[selected] > .urlbarView-row-inner {
    background-color: ${base02} !important;
    color: ${base07} !important;
    border: none !important;
    outline: none !important;
    box-shadow: none !important;
  }

  .urlbarView-url {
    color: ${base04} !important;
  }

  .urlbarView-row[selected] .urlbarView-url {
    color: ${base06} !important;
  }

  .urlbarView-row[label]::before {
    color: ${base04} !important;
  }

  .urlbarView-favicon {
    opacity: 0.85 !important;
  }

  .search-one-offs {
    background-color: transparent !important;
    border-top: 1px solid ${base02} !important;
  }

  .search-one-offs > .search-panel-one-offs-header::before {
    display: block;
    content: "Search With:";
    padding-inline: var(--urlbarView-item-inline-padding) 18px;
    opacity: 0.6;
  }

  #urlbar:not(:hover) #page-action-buttons .urlbar-page-action:not([open]) {
    visibility: collapse;
  }

  #page-action-buttons .urlbar-page-action {
    position: absolute;
    right: 8px !important;
  }

  #urlbar[breakout],
  #urlbar[breakout] * {
    animation: none !important;
    animation-duration: 0s !important;
    transition-duration: 0s !important;
  }

  #mainPopupSet menupopup,
  menupopup:not(.in-menulist) > menuitem,
  menupopup:not(.in-menulist) > menu {
    border: 0 !important;
    border-radius: 0px !important;
    padding: 0 !important;
  }

  .checkbox-check[checked] {
    color: ${base05} !important;
  }

  .browserContainer > findbar {
    background-color: ${base01} !important;
    color: ${base05} !important;
    order: 3;
  }

  #tabbrowser-tabpanels {
    background-color: ${base00} !important;
  }

  #back-button > .toolbarbutton-icon {
    transform: scale(0.85, 0.85) !important;
    animation: none !important;
    border: none !important;
    box-shadow: none !important;
  }

  #back-button:not(:hover),
  #back-button:not(:hover) > .toolbarbutton-icon {
    background: none !important;
  }

  #back-button:hover,
  #back-button:hover > .toolbarbutton-icon {
    border-radius: 2px !important;
  }

  #back-button {
    list-style-image: url('data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAQAAAC1+jfqAAAABGdBTUEAALGPC/xhBQAAACBjSFJNAAB6JgAAgIQAAPoAAACA6AAAdTAAAOpgAAA6mAAAF3CculE8AAAAAmJLR0QAAKqNIzIAAAAJcEhZcwAADdcAAA3XAUIom3gAAAAHdElNRQfiAxMSNzVLQoGBAAAAb0lEQVQoz43ROQqDUBSF4UMEESKCBBehOODK7ezSWZnGJmuI4xp+66CX9077FXc40k1o+fCSFRoOOgKLa3Z6QosrNt5EFpesDDwtLlgYSSzOmZlILY758SW7ykO+cYzwWNLjTI9HSc5XS86ypP+6Tw/fVEqhFbEZAAAAJXRFWHRkYXRlOmNyZWF0ZQAyMDE4LTAzLTE5VDE4OjU1OjUzKzAxOjAwq3ccegAAACV0RVh0ZGF0ZTptb2RpZnkAMjAxOC0wMy0xOVQxODo1NTo1MyswMTowMNoqpMYAAAAZdEVYdFNvZnR3YXJlAHd3dy5pbmtzY2FwZS5vcmeb7jwaAAAAAElFTkSuQmCC') !important;
  }

  #forward-button {
    list-style-image: url('data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAQAAAC1+jfqAAAABGdBTUEAALGPC/xhBQAAACBjSFJNAAB6JgAAgIQAAPoAAACA6AAAdTAAAOpgAAA6mAAAF3CculE8AAAAAmJLR0QAAKqNIzIAAAAJcEhZcwAADdcAAA3XAUIom3gAAAAHdElNRQfiAxMSOA3k2CXQAAAAbklEQVQoz5WRMQqDABAEF4UgKEIIPkKJii+3s7NLpY1N3qBR84axsPYOt1sYuNtdSZLEi5FG1yKk5U9tIQ86dioLiejZKC0k5sPK20JSBn4UFvJkYiG3kIwvM8npAt2Vc8J50onpFOVU7Y51PfcBtUFUSir+geUAAAAldEVYdGRhdGU6Y3JlYXRlADIwMTgtMDMtMTlUMTg6NTY6MTMrMDE6MDDECqmDAAAAJXRFWHRkYXRlOm1vZGlmeQAyMDE4LTAzLTE5VDE4OjU2OjEzKzAxOjAwtVcRPwAAABl0RVh0U29mdHdhcmUAd3d3Lmlua3NjYXBlLm9yZ5vuPBoAAAAASUVORK5CYII=') !important;
  }

  #star-button {
    color: ${base05} !important;
  }
''
