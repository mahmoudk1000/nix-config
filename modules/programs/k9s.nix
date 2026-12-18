{ x }:

{
  programs.k9s = {
    enable = false;
    aliases = {
      pp = "v1/pods";
      sv = "v1/services";
      dp = "deployments";
      sec = "v1/secrets";
      jo = "jobs";
      cr = "clusterroles";
      crb = "clusterrolebindings";
      ro = "roles";
      rb = "rolebindings";
      np = "networkpolicies";
    };
    skins = {
      default = {
        k9s = {
          body = {
            fgColor = "${x.base05}";
            bgColor = "${x.base00}";
            logoColor = "${x.base0D}";
          };
          prompt = {
            fgColor = "${x.base05}";
            bgColor = "${x.base00}";
            suggestColor = "${x.base03}";
            border = {
              command = "${x.base03}";
              default = "${x.base04}";
            };
          };
          help = {
            fgColor = "${x.base05}";
            bgColor = "${x.base01}";
            keyColor = "${x.base0D}";
            numKeyColor = "${x.base03}";
            sectionColor = "${x.base0B}";
          };
          dialog = {
            fgColor = "${x.base05}";
            bgColor = "${x.base01}";
            buttonFgColor = "${x.base06}";
            buttonBgColor = "${x.base02}";
            buttonFocusFgColor = "${x.base07}";
            buttonFocusBgColor = "${x.base03}";
            labelFgColor = "${x.base07}";
            fieldFgColor = "${x.base0D}";
          };
          info = {
            fgColor = "${x.base05}";
            sectionColor = "${x.base0D}";
          };
          frame = {
            border = {
              fgColor = "${x.base02}";
              focusColor = "${x.base03}";
            };
            menu = {
              fgColor = "${x.base06}";
              fgStyle = "bold";
              keyColor = "${x.base0D}";
              numKeyColor = "${x.base08}";
            };
            crumbs = {
              fgColor = "${x.base05}";
              bgColor = "${x.base00}";
              activeColor = "${x.base02}";
            };
            status = {
              newColor = "${x.base0B}";
              modifyColor = "${x.base09}";
              addColor = "${x.base0C}";
              pendingColor = "${x.base0F}";
              errorColor = "${x.base08}";
              highlightcolor = "${x.base03}";
              killColor = "${x.base08}";
              completedColor = "${x.base02}";
            };
            title = {
              fgColor = "${x.base0D}";
              bgColor = "${x.base00}";
              highlightColor = "${x.base05}";
              counterColor = "${x.base0F}";
              filterColor = "${x.base0A}";
            };
          };
          views = {
            table = {
              fgColor = "${x.base05}";
              bgColor = "${x.base00}";
              cursorFgColor = "${x.base00}";
              cursorBgColor = "${x.base0D}";
              cursorColor = "${x.base02}";
              markColor = "${x.base0A}";
              header = {
                fgColor = "${x.base0D}";
                bgColor = "${x.base00}";
                sorterColor = "${x.base08}";
              };
            };
            xray = {
              fgColor = "${x.base05}";
              bgColor = "${x.base00}";
              cursorColor = "${x.base0D}";
              cursorTextColor = "${x.base00}";
              graphicColor = "${x.base0A}";
            };
            charts = {
              bgColor = "${x.base00}";
              dialBgColor = "${x.base03}";
              chartBgColor = "${x.base01}";
              focusFgColor = "${x.base0D}";
              focusBgColor = "${x.base00}";
            };
            picker = {
              mainColor = "${x.base0D}";
              focusColor = "${x.base0A}";
              shortcutColor = "${x.base0B}";
            };
            yaml = {
              keyColor = "${x.base05}";
              colonColor = "${x.base0A}";
              valueColor = "${x.base0B}";
            };
            logs = {
              fgColor = "${x.base07}";
              bgColor = "${x.base00}";
              indicator = {
                fgColor = "${x.base05}";
                bgColor = "${x.base01}";
                toggleOnColor = "${x.base0B}";
                toggleOffColor = "${x.base08}";
              };
            };
          };
        };
      };
    };
    settings = {
      k9s = {
        liveViewAutoRefresh = true;
        refreshRate = 2;
        maxConnRetry = 5;
        enableMouse = false;
        enableImageScan = false;
        ui = {
          skin = "default";
          enableMouse = false;
          headless = false;
          logoless = true;
          crumbsless = false;
          reactive = false;
          noIcons = false;
        };
        view = {
          allNamespaces = true;
          favNamespaces = [
            "kube-system"
          ];
        };
        readOnly = false;
        logger = {
          tail = 500;
          buffer = 5000;
          sinceSeconds = -1;
          textWrap = true;
          showTime = false;
        };
      };
    };
    views = {
      "v1/pods" = {
        sortColumn = "NAME:asc";
        columns = [
          "NAMESPACE"
          "NAME"
          "IP"
          "NODE"
          "STATUS"
          "READY"
          "AGE"
        ];
      };
      "v1/services" = {
        sortColumn = "NAME:asc";
        columns = [
          "NAMESPACE"
          "NAME"
          "CLUSTER-IP"
          "EXTERNAL-IP"
          "PORT(S)"
          "SELECTOR"
          "AGE"
        ];
      };
      "apiextensions.k8s.io/v1/customresourcedefinitions" = {
        sortColumn = "GROUP:asc";
        columns = [
          "NAME"
          "GROUP"
          "KIND"
          "VERSION"
          "SCOPE"
          "AGE"
        ];
      };
    };
  };
}
