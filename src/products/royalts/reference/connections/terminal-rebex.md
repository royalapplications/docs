---
uid: royalts_reference_connections_terminal-rebex
name: Terminal (Rebex)
order: 9960
---

# Terminal (Rebex)

The **Terminal** connection based on Rebex can be used to connect to remote computers using Secure Shell (SSH) or Telnet, connect to devices using a serial port, or start a local PTY-capable executable using the **Custom Terminal** connection type. Royal TS V26 also includes the experimental **Royal Terminal** renderer for this plugin.

## Dashboard

The **Terminal Dashboard** is shown in the **Dashboard** panel when you select a Terminal connection based on the Rebex plugin in the **Navigation** panel. The dashboard will show files with the extension .ans (ANSI recordings) and files with the extension .log. Logging and recording configuration can be found in [Logging](#logging).

![Rebex_Dashboard](/products/images/RoyalTS/Plugins/Connections/TerminalRebex/rebex_dashboard.png)

## Dashboard Features

- Click the **Open in Explorer** button to open the folder containing the selected file in Windows Explorer.
- Copy path to clipboard context menu.
- Grid search and customization, including sort, filter and group.
- **Delete File** allows you to directly delete a recording or log file from the **Dashboard**.
- **Play/Pause, Decrease Speed and Increase Speed** buttons are used to control recording playback. Only available for **ANSI recordings** (.ans files).
- The **Export** drop down menu allows you to export a recording to a different file format.
- The **Options** drop down menu allows you to change the ANSI viewer settings: Console Size and Use Smaller Font.
- Click **Refresh** to refresh the file list.

## Dashboard Settings

To configure the application default settings for the included dashboard, open the [Plugins Management](xref:royalts_intro_plugins) and click on **Dashboard** for the Terminal plugin based on Rebex.  
To configure individual dashboard settings for a connection, use the [Dashboard](#dashboard) property page.

## Plugin Settings

To configure the plugin settings, open the Plugins Management and click on **Settings** for the Terminal plugin based on Rebex:

#### Keep Alive

Configure the interval Royal TS sends a keep alive packet to the remote session (in ms).

#### Mouse wheel speed

Configure the mouse wheel speed when scrolling back the screen buffer using the mouse wheel

#### Player size reduction

Configure the font size reduction for the recordings player in the dashboard.

#### Trigger Delay

The delay in ms to wait until triggers (such as text highlighting) are invoked.

#### Don't show warning when pasting new lines

If not checked, a warning is shown when you paste text containing new line characters.

## Connection Properties

The Terminal (Rebex) Properties dialog is shown:

- for a new Terminal connection by clicking the **Terminal** menu item in the **Add** drop down menu in the **Edit** group on the **Home** ribbon tab when the Rebex based plugin is set as the default plugin.
- for a new Terminal connection by clicking the **More...** menu item in the **Add** drop down menu in the **Edit** group on the **Home** ribbon tab and selecting the **Terminal (based on Rebex.net)** entry from the list of available objects.
- for an existing Terminal connection by selecting a Terminal connection which is configured to use the Rebex based plugin and clicking on the **Properties** command in the **Edit** group on the **Home** ribbon tab.
- as a bulk-edit dialog when multiple Terminal connections which are configured to use the Rebex based plugin were selected in the Folder / Document Dashboard and the **Properties** command in the **Edit** group on the **Home** ribbon tab is clicked. See also: [Bulk Operations](xref:royalts_tutorials_bulk)

## Terminal Properties

The **Terminal Connection** page allows you to configure basic connection settings, such as host name, connection type, terminal renderer, and optional custom command.
[!include[displayname.md](~/royalts/_shared/displayname.md)]

#### Connection Type

Select one of the supported connection types:

- **SSH Connection**
- **Telnet Connection**
- **Serial Port**
- **Custom Terminal**

Credential and private key settings are only available for SSH connections. Serial Port configuration is only available for Serial Port connections. Custom Terminal starts a local PTY-capable executable.

#### Terminal

Choose the terminal rendering engine for this connection.

- **Rebex**
- **Royal Terminal (Experimental)**

#### Custom Command

Specify the PTY-capable executable to launch for a Custom Terminal connection. If empty, `cmd.exe` is used. Replacement tokens and environment variables are supported.

[!include[computername.md](~/royalts/_shared/computername.md)]

#### Port

Specify the TCP port for the connection.

[!include[description.md](~/royalts/_shared/description.md)]
[!include[macaddress.md](~/royalts/_shared/macaddress.md)]

## Display Options

The **Display Options** page allows you to configure font settings as well as tab appearance settings based on the connection status.

### Text

#### Font

Select the font used for the terminal control.

#### Font Size

Select the font size used for the terminal control.

#### Disable Bold and Italic Styles

If checked, bold and italic styles are rendered as regular style.

#### Font is Bold

If checked, the terminal will print all characters bold.

#### Blinking Text

The Rebex based terminal connection does not support blinking text display. Specify how blinking text sequences should be displayed in the terminal control.

#### Font Rendering

- **Default (Rebex)**  
  This is the default rendering mode. Depending on the font, character spacing might be bigger than expected.
- **Compact (PuTTY)**  
  This rendering mode reduces the cell size and mimics the rendering to be more like PuTTY. This rendering mode is more compact and may not work well with all fonts.

### Advanced

#### SGR Mode

SGR Mode is how the terminal control appearance of the "Select Graphics Rendition" sequence (\e[1m).

#### Auto-Adjust Terminal Size

Enables or displays automatic terminal size adjustment based on the font size.

#### Show Pre-Authentication Banner

If checked, Royal TS will show a pre-authentication banner.

#### Show Window Title

If checked, Window Title ANSI sequences are processed and shown in the tab caption or window title.

#### Scrollback Reset on Display Activity

If checked, scrollback is reset on display activity (when data is received).

#### Data Received Indicator

If checked, Royal TS will show a \* character at the end of the tab caption to indicate that data was received.

#### Indicator for Inactivity

If checked, the tab caption of the background tab is rendered _italic_ when no data is received for a configured amount of seconds.

## ![](/products/images/RoyalTS/Plugins/Connections/TerminalRebex/SVG_PageColors_32.svg#img_header) Colors

The **Colors** page allows you to modify the terminal palette, colors for different text styles, cursor appearance, and text highlighting rules. Existing connections retain their saved color scheme; no color-scheme migration is performed when a connection is opened or saved.

The page is organized into expandable sections.

#### Color Scheme

When the **Rebex** renderer is selected, choose how Rebex interprets terminal colors:

- **ANSI Palette** uses the configured normal and bright ANSI palette entries. Cursor settings and text highlighting rules are available in this mode.
- **Monochrome** uses Rebex's monochrome rendering. Palette, style, cursor, and text highlighting settings are hidden while this mode is selected.
- **Custom Palette and Text Colors** uses the configured ANSI palette together with the semantic background, foreground, bold, faint, italic, and underline color mappings. Cursor settings and text highlighting rules are available in this mode.

Selecting or importing a palette switches a Rebex connection to **Custom Palette and Text Colors**.

When the **Royal Terminal** renderer is selected, the color scheme selector is hidden. Royal Terminal continues to use its theme and custom color settings.

#### Normal and Bright Colors

Adjust the normal and bright ANSI color palette entries. The **Palette** drop-down button at the top of the page can import, export, or apply terminal color palettes.

#### Other Colors and Styles

For Rebex connections using **Custom Palette and Text Colors**, configure the semantic default background, text, bold, faint, italic, and underline colors. Cursor colors and cursor options are available in both **ANSI Palette** and **Custom Palette and Text Colors** modes. Cursor options include cursor appearance, inverted cursor color, cursor blinking, and blinking interval.

For Royal Terminal connections, configure default background and text colors, selection colors, and cursor colors.

#### Text Highlighting

Configure regular expression based highlighting rules. These rules are available for Rebex connections using **ANSI Palette** or **Custom Palette and Text Colors**, and for the Royal Terminal renderer. They are hidden when Rebex **Monochrome** mode is selected.

> [!Note]
> The Royal Terminal renderer also has a **Text Highlighting** mode setting on the **Royal Terminal** page. The Colors page configures the shared highlighting rule list.

[!include[terminalpalette.md](~/royalts/_shared/terminalpalette.md)]

[!include[credentials.md](~/royalts/_shared/credentials.md)]

### Private Key File

#### Save Mode

- Path to Private Key Fie
- Embed Private Key File

#### Private Key File

Specify the full path to the private key file or click on browse button to browse for the file.

#### Passphrase

Enter a passphrase.

[!include[tasks.md](~/royalts/_shared/tasks.md)]
[!include[windowmode.md](~/royalts/_shared/windowmode.md)]
[!include[dashboard.md](~/royalts/_shared/dashboard.md)]
[!include[securegateway.md](~/royalts/_shared/securegateway.md)]
[!include[activeplugin.md](~/royalts/_shared/activeplugin.md)]

## ![](/products/images/RoyalTS/Plugins/Connections/TerminalRebex/SVG_PageAdvanced_32.svg#img_header) Advanced

The **Advanced** page allows you to configure advanced Terminal settings.

### General

#### Encoding

Select one of the supported encoding settings.

#### Terminal Type

Select one of the following terminal types: Ansi (Default), Wyse 60 compatible, Pick compatible.

#### Auto Wrap

Switch auto wrap on, off or to behave like in DOS.

#### Backspace Wrap

Switch backspace wrap on, off or to behave like in DOS.

#### Local Echo

Enable or disable local echo.

#### Disable Bell

If checked, the bell action (beep) is disabled.

#### Force Non-Destructive Backspace

If checked, Royal TS will treat incoming destructive backspace characters (7F) as non-destructive backspace characters (08)

#### Ignore Substitute Character

If checked, Royal TS will ignore substitute characters (1A), otherwise Royal TS will replace each substitute character with a question mark.

#### Implicit CR in LF

If checked, Royal TS implies a carriage return in every received linefeed.

### Secure Shell

#### SSH Remote Command

In SSH, you don't have to run a general shell session on the server. Instead, you can choose to run a single specific command (such as a mail user agent, for example). [Replacement tokens](xref:royalts_advanced_tokens) are supported.

### Custom Terminal

> [!Note]
> These settings are only available when **Custom Terminal** is configured on the Terminal Properties page.

#### Working Directory

Specify the initial working directory for a Custom Terminal connection. [Replacement tokens](xref:royalts_advanced_tokens) and environment variables are supported.

If the resolved working directory does not exist, Royal TS starts the Custom Terminal using the default working directory and writes a warning to the terminal log.

#### Environment Variables

Configure environment variable overrides for a Custom Terminal connection. Each entry consists of a **Variable Name** and **Value**.

Variable names are literal and cannot contain the `=` character. Variable values support [replacement tokens](xref:royalts_advanced_tokens) and environment variables, and may contain `=` characters.

When a variable name is configured more than once, the last configured value replaces the previous value case-insensitively. Configured variables are merged with the inherited process environment when the Custom Terminal starts.

## Royal Terminal

The **Royal Terminal** page allows you to configure renderer options for connections that use the Royal Terminal renderer.

> [!Note]
> Royal Terminal options are only available when the connection is configured to use **Royal Terminal (Experimental)** on the Terminal Properties page.

#### Ctrl+Wheel Zoom

Allows changing the font size with Ctrl + mouse wheel.

#### Ligatures

Uses OpenType ligatures when text shaping is enabled.

#### Sixel Graphics

Renders sixel image graphics sent by terminal applications.

#### Text Shaping

Improves rendering for complex scripts and bidirectional text.

#### Text Shaping Engine

Selects the text shaping pipeline used for terminal text rendering.

- **HarfBuzz**
- **Pretext**

#### Text Highlighting

Controls how text highlighting rules are applied by the Royal Terminal renderer.

- **Static (cached)**
- **Real time**
- **Disabled**

## ![](/products/images/RoyalTS/Plugins/Connections/TerminalRebex/SVG_PageSecurity_32.svg#img_header) Security

The **Security** page allows you to adjust security settings and allowed algorithms.

### General

#### Authentication Method

Select the authentication method to use.

> [!Note]
> You may need to switch to `Keyboard Interactive` authentication when your servers requires multi-factor authentication (MFA).

#### Authentication Agent

Select the SSH authentication agent to use:
- None
- OpenSSH Agent
- Pageant
- Legacy Pageant

> [!Note]
> Agent forwarding is currently not supported.

#### Fingerprint

Contains the stored fingerprint of the remote SSH host. Click on the button with the check mark to verify the fingerprint.

#### Fingerprint Mismatch Warning

If checked, Royal TS will display a warning if the fingerprint doesn't match.

#### Automatically send password when prompted

If checked, Royal TS automatically sends the configured password when the SSH server prompts for a password during authentication.

#### Use Strict Key Exchange

Gets or sets a value indicating whether to enable strict key exchange extension (compatible with OpenSSH 9.6).

[!include[rebexciphers.md](~/royalts/_shared/rebexciphers.md)]

## ![](/products/images/RoyalTS/Plugins/Connections/TerminalRebex/SVG_PageInput_32.svg#img_header) Input

The **Input** page allows you to configure keyboard behavior in the remote session.

### Keyboard

#### Terminal Name

Default is xterm. Allows you to set a custom terminal name.

#### Function Keys

Specify how to encode function keys such as F1-F20, INS, Del, Home, etc.

#### Home and End Key

Specify the behavior of the Home and End key.

> [!Note]
> In Standard mode the, the behavior is determined by the selected Function Keys mode.

#### Backspace Sequence

Specify the backspace key sequence 0x08 (^H) or 0x7F (^?).

#### New Line Sequence

Specify the new line sequence CR or CRLF for outgoing data.

#### Cursor Key Mode

Specify the initial cursor key mode Normal or Application.

#### Ignore Remote Cursor Key Mode

If checked, Royal TS will ignore cursor key mode changes requested by the remote server.

#### Keyboard Scrolling

If checked, the following keyboard shortcuts are supported for scrolling:

- SHIFT + PAGE UP
- SHIFT + PAGE DOWN

### Other

#### Mouse Paste Enabled

Specify the initial mouse paste mode. You can easily switch on or off mouse paste from the Actions tab while connected.

#### Hide Mouse Pointer when Typing

When enabled for the Royal Terminal renderer, the mouse pointer is hidden after accepted text input. It is restored when you move the mouse, the terminal loses focus, or you disable the option.

#### Paste Clipboard Preview
- **Never:** Paste operations are immediately applied
- **Clipboard contains line breaks:** Shows a warning with the clipboard contents when line breaks are present
- **Always:** Always shows a warning with the clipboard contents

#### Selection Mode

Specify the initial selection mode. You can easily switch on or off mouse paste from the Actions tab while connected.

#### Scrollback Lines

Specify the number of lines kept in the scrollback buffer. The maximum value is 99999.

#### Character Substitution

If checked, characters like smart quotes, ticks and long dashes are replaced with regular quotes, ticks and dashes.

#### Direct Send to Server for Key Sequences

If checked, key sequence tasks are sent to the server directly instead of simulating keyboard input.

#### Character Paste Delay

If checked, character paste delay will be enabled. You can quickly enable or disable character paste delay using the ribbon's actions tab while connected.

#### Character Paste Delay in ms

The time span in ms between each character when pasted from the clipboard.

#### Line Paste Delay

If checked, line paste delay will be enabled. You can quickly enable or disable line paste delay using the ribbon's actions tab while connected.

#### Line Paste Delay in ms

The time span in ms between each line when pasted from the clipboard.

## ![](/products/images/RoyalTS/Plugins/Connections/TerminalRebex/SVG_PageSerial_32.svg#img_header) Serial Port

The **Serial Port** page allows you to configure the port settings to connect to devices using RS232.

#### Port Name

Set the port for communications.

> [!Important]
> The Port Name must begin with COM.

#### Handshake

Set the handshaking protocol for serial port transmission of data.

#### Baud Rate

Set the speed of the serial port communication.

#### New Line

Set the value that represents the end of the line. Default is \n.

#### Data Bits

Set the standard length of data bits per byte.

#### Parity

Set the parity checking protocol.

#### Stop Bits

Set the standard number of stop bits per byte.

#### Read Timeout

Set the number of milliseconds before a time-out occurs when a read operation does not finish.

#### Write Timeout

Set the number of milliseconds before a time-out occurs when a write operation does not finish.

## ![](/products/images/RoyalTS/Plugins/Connections/TerminalRebex/SVG_PageProxy_32.svg#img_header) Proxy Settings

The **Proxy Settings** page allows you to configure a proxy server used to connect to the remote server.

#### Proxy Mode

- No proxy (direct connect): (No proxy server will be used to connect to the remote server)
- Socks 4
- Socks 4a
- Socks 5
- HTTP Connect

#### Proxy Server

Specify the proxy server name (FQDN) or IP address to use.

#### Port

Specify the proxy server port to use.

### Credential Mode

[!include[credentialmodes.md](~/royalts/_shared/credentialmodes.md)]

## ![](/products/images/RoyalTS/Plugins/Connections/TerminalRebex/SVG_PageLogging_32.svg#img_header) Logging

The **Logging** page allows you to configure ANSI session recordings and logging. Recordings as well as log files can be viewed using the Dashboard.

#### Path

Specify a path where the recordings should be stored. Click on the browse button (...) to browse for a folder.

#### Open in Explorer

Click on the button to open the configured folder.

#### Create Sub-Directory with Connection Name

If checked, Royal TS will create a sub directory for using the connection name in the configured path.

#### Always Prompt for Output Path

If checked, Royal TS will always prompt for path and file name when you click on Record Session on the Actions tab.

#### Auto-Start Recording when Connected

If checked, Royal TS will automatically start the recording as soon as the session is connected.

#### Logging

Enable or disable logging.

#### Logging Level

Use the drop down list to select how much information to log.

[!include[notes.md](~/royalts/_shared/notes.md)]
[!include[customproperties.md](~/royalts/_shared/customproperties.md)]
[!include[customfields.md](~/royalts/_shared/customfields.md)]
[!include[parentfolder.md](~/royalts/_shared/parentfolder.md)]
[!include[parentfolder-connection-warning.md](~/royalts/_shared/parentfolder-connection-warning.md)]
