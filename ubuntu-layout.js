// Plasma scripting: make the desktop resemble Ubuntu's GNOME shell.
//   - Left vertical dock: icons-only task manager + app launcher pinned at the bottom
//   - Thin top bar: clock centered, system tray on the right
// Run via apply-ubuntu-layout.sh (evaluated by plasmashell over D-Bus).

// 1. Remove all existing panels (desktop/folder containments are untouched).
var existing = panels();
for (var i = 0; i < existing.length; i++) {
    existing[i].remove();
}

// 2. LEFT DOCK
var dock = new Panel();
dock.location = "left";
dock.hiding = "none";
dock.floating = false;                     // sit flush against the screen edge (no margin)
dock.height = Math.round(gridUnit * 3);   // panel thickness (~icon size)

var tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers",
    "applications:systemsettings.desktop,applications:org.kde.discover.desktop,preferred://filemanager,preferred://browser,applications:focuswriter.desktop");
tasks.writeConfig("showOnlyCurrentDesktop", false);
tasks.reloadConfig();

// expanding spacer pushes the launcher to the very bottom of the dock
var dockSpacer = dock.addWidget("org.kde.plasma.panelspacer");
dockSpacer.currentConfigGroup = ["General"];
dockSpacer.writeConfig("expanding", true);
dockSpacer.reloadConfig();

dock.addWidget("org.kde.plasma.kickoff");   // "show applications" launcher

// 3. TOP BAR
var top = new Panel();
top.location = "top";
top.hiding = "none";
top.floating = false;                       // sit flush against the screen edge (no margin)
top.height = Math.round(gridUnit * 1.6);    // thin GNOME-style bar

var ls = top.addWidget("org.kde.plasma.panelspacer");
ls.currentConfigGroup = ["General"];
ls.writeConfig("expanding", true);
ls.reloadConfig();

top.addWidget("org.kde.plasma.digitalclock");

var rs = top.addWidget("org.kde.plasma.panelspacer");
rs.currentConfigGroup = ["General"];
rs.writeConfig("expanding", true);
rs.reloadConfig();

top.addWidget("org.kde.plasma.systemtray");

print("done: dock=" + dock.id + " top=" + top.id);
