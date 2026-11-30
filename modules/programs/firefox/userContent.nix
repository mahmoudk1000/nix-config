{ theme, font }:

with theme;

''
  @namespace url("http://www.w3.org/1999/xhtml");

  :root {
    scrollbar-color: ${base02} ${base00};
  }

  * {
    scrollbar-width: thin;
  }

  @-moz-document url-prefix("about:") {
    :root {
      --background-color-canvas: ${base00} !important;
      --background-color-box: ${base01} !important;
      --background-color-box-info: ${base01} !important;
      --border-color-card: ${base02} !important;
      --border-color-default: ${base02} !important;
      --border-color-interactive: ${base03} !important;
      --color-accent-primary: ${base03} !important;
      --color-accent-primary-hover: ${base04} !important;
      --color-accent-primary-active: ${base04} !important;
      --color-accent-primary-selected: ${base03} !important;
      --button-background-color: ${base01} !important;
      --button-background-color-hover: ${base02} !important;
      --button-background-color-active: ${base03} !important;
      --button-background-color-primary: ${base03} !important;
      --button-background-color-primary-hover: ${base04} !important;
      --button-text-color-primary: ${base07} !important;
      --text-color: ${base05} !important;
      --text-color-deemphasized: ${base04} !important;
      --link-color: ${base0D} !important;
      --focus-outline-color: ${base03} !important;
      --in-content-page-background: ${base00} !important;
      --in-content-page-color: ${base05} !important;
      --in-content-box-background: ${base01} !important;
      --in-content-box-border-color: ${base02} !important;
      --in-content-accent-color: ${base03} !important;
      --in-content-accent-color-active: ${base04} !important;
      --in-content-primary-button-background: ${base03} !important;
      --in-content-primary-button-background-hover: ${base04} !important;
      --in-content-primary-button-text-color: ${base07} !important;
      --in-content-button-background: ${base01} !important;
      --in-content-button-background-hover: ${base02} !important;
      --toolbar-field-focus-border-color: ${base03} !important;
      --toolbarbutton-active-background: ${base03} !important;
    }

    body {
      background-color: ${base00} !important;
      color: ${base05} !important;
    }

    #categories > .category[selected],
    #categories > .category.selected {
      background-color: ${base03} !important;
      color: ${base07} !important;
    }

    #categories > .category:hover:not([selected]) {
      background-color: ${base01} !important;
    }

    input[type="checkbox"]:checked,
    .checkbox-check[checked] {
      background-color: ${base03} !important;
      border-color: ${base03} !important;
    }
  }

  @-moz-document url("about:newtab"), url("about:home") {
    * {
      font-family: "${font.name}" !important;
    }
    body {
      background-color: ${base00} !important;
      color: ${base05} !important;
    }
    .logo-and-wordmark,
    .SnippetBaseContainer,
    .icon-settings,
    .personalize-button,
    .body-wrapper {
      display: none !important;
    }
    .search-handoff-button {
      border-radius: 10px !important;
      border: 1px solid ${base02} !important;
      box-shadow: none !important;
      background-size: 0px !important;
      background-color: ${base01} !important;
      padding-inline: 12px !important;
    }
    .search-handoff-button:hover {
      border-color: ${base03} !important;
    }
    .fake-textbox {
      text-align: center !important;
      color: ${base04} !important;
    }
    .search-wrapper input {
      background-color: ${base01} !important;
      color: ${base05} !important;
      border: 1px solid ${base02} !important;
      border-radius: 10px !important;
      background-image: none !important;
      text-align: center !important;
      font-size: 16px !important;
      padding-inline: 12px !important;
    }
    .search-wrapper input:focus {
      border-color: ${base03} !important;
      text-align: left !important;
    }
  }
''
