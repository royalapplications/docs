---
uid: royalts_reference_connections_freerdp
name: Remote Desktop (FreeRDP)
order: 9995
---

# Remote Desktop (FreeRDP)

The **Remote Desktop** connection _(based on FreeRDP)_ can be used to connect to remote computers or Hyper-V guests using the remote desktop protocol (RDP). Royal TS V26 runs FreeRDP through the updated Royal TS FreeRDP integration and supports both out-of-process and in-process execution.

## Dashboard

The **Remote Desktop Dashboard** is shown in the **Dashboard** panel when you select a Remote Desktop connection in the **Navigation** panel. Depending on the Hyper-V configuration of your connection you will either see the **Hyper-V** dashboard pane, the **Sessions** dashboard pane, or both.

![RemoteDesktop_Dashboard](/products/images/RoyalTS/Plugins/Connections/RemoteDesktopFreeRdp/remotedesktop_dashboard.png)

## Hyper-V Features

- List of all hosted Hyper-V guests (or instances) and their state.
- Grid search and customization, including sort, filter and group.
- **Start, Pause, Save State and Shut Down** Hyper-V guests directly from the **Dashboard**.
- **Add** a new **Remote Desktop** connection based on the original settings combined with the guest properties.  
  Royal TS assumes the guest name as the host name for the new connection.
- **Add** a new **Hyper-V Instance** connection based on the selected guest.  
  Royal TS creates a new **Remote Desktop** connection configured to connect directly to the Hyper-V guest.
- **Connect (Ad Hoc)** allows you to connect directly to the selected Hyper-V guest.

> [!Important]
> The Hyper-V dashboard pane relies on **WMI**. Ensure that all the necessary firewall ports for WMI are open and that the user account running Royal TS (beware of UAC) or the credentials set in the Remote Desktop connection have local administrative rights on the remote **Hyper-V host computer**.

## Sessions Features

- List of all terminal services sessions and their state.
- Grid search and customization, including sort, filter and group.
- Send a message to appear on the desktop of the selected remote session(s).
- Reset a selected remote session (similar to a forced log off).
- Restart the remote server.

> [!Important]
> The **Sessions** dashboard pane relies on **RPC communication**. Ensure that all the necessary firewall ports for RPC communication are open and that the user account running Royal TS (beware of UAC) have local administrative rights on the remote computer.

## Royal Server Support

The dashboard data can also be gathered using a Royal Server. For more information about Royal Server, click [here](xref:royalts_intro_royalserver).

## Dashboard Settings

To configure the application default settings for the included dashboard, open the [Plugins Management](xref:royalts_intro_plugins) and click on Dashboard for the Remote Desktop plugin.  
To configure individual dashboard settings for a connection, use the [Dashboard](#dashboard) property page.

## Plugin Settings

To configure the Remote Desktop (FreeRDP) plugin settings, open the [Plugins Management](xref:royalts_intro_plugins) and click on **Settings** for the Remote Desktop (FreeRDP) plugin:

The settings are organized into collapsible **General** and **Diagnostics** sections. Changes take effect when you save the plugin settings; cancelling the dialog leaves the settings unchanged.

### General

#### Close tab on log off, reboot or disconnect

If checked, Royal TS will close the tab when a log off, reboot or disconnect is initiated from within the remote session.  
This setting is only effective when **Keep tabs open when remotely disconnected** in the [User Interface](xref:royalts_reference_options#-user-interface) option is enabled.

#### Auto Reconnect on Disconnected Tab

If checked, the automatic reconnect feature is enabled when the disconnected tab is shown.

#### Always Reconnect

If checked, automatic reconnect also applies to user-initiated events such as signing out of the remote session or rebooting the remote computer. This setting is available when **Auto Reconnect on Disconnected Tab** is enabled.

#### Set Domain to '.' for Local Accounts

If checked, a dot ('.') will be used as domain for local account user names if no domain is specified.

### Diagnostics

#### Enable FreeRDP diagnostic logging

Enables a separate diagnostic file for all connections using the FreeRDP plugin. Logging is disabled by default and must be explicitly enabled here; application-wide **Trace** logging does not enable this diagnostic file.

Diagnostics cover both out-of-process and in-process connections. Native in-process messages apply to the Royal TS process and cannot be attributed to an individual connection.

For security, enablement is automatically reset to disabled the next time Royal TS starts. The configured log level and file path are retained.

Reconnect after enabling diagnostics or changing the log level to capture the complete connection sequence at the selected verbosity. Disabling stops accepting diagnostic records immediately, although records already queued may finish flushing.

#### Log Level

Select `TRACE`, `DEBUG`, `INFO`, `WARN`, or `ERROR`. The default is `DEBUG`.

#### Log File

Specify the diagnostic log-file path, or use the browse button to select a file. Environment variables such as `%TEMP%` are expanded when the file is opened. The default is `%TEMP%\RoyalTS-FreeRDP-V26.log`; an empty path uses this default.

Saving a new file path applies immediately to active capture. Records already queued for the old file may finish flushing there. An invalid or unwritable destination stops diagnostic capture and produces a warning in the Royal TS log, but does not prevent connections. Correct the destination and enable diagnostics again to resume capture.

The level and file controls are disabled while diagnostic logging is off.

> [!Warning]
> Log files may contain sensitive connection data. Review them before sharing and store them securely.

## Connection Properties

The Remote Desktop Properties dialog is shown:

- for a new Remote Desktop connection by clicking the **Remote Desktop** menu item in the **Add** drop down menu in the **Edit** group on the **Home** ribbon tab.
- for an existing Remote Desktop connection by selecting a Remote Desktop connection and clicking on the **Properties** command in the **Edit** group on the **Home** ribbon tab.
- as a bulk-edit dialog when multiple Remote Desktop connections were selected in the **Folder / Document Dashboard** and the **Properties** command in the **Edit** group on the **Home** ribbon tab is clicked.  
  See also: [Bulk Operations](xref:royalts_tutorials_bulk)

## ![](/products/images/RoyalTS/Plugins/Connections/RemoteDesktopFreeRdp/SVG_PluginIconConnectionInactive_32.svg#img_header) Remote Desktop Properties

[!include[displayname.md](~/royalts/_shared/displayname.md)]
[!include[computername.md](~/royalts/_shared/computername.md)]

#### Port

Specify the TCP port for the remote desktop connection. The default RDP port is 3389.

#### Console/Admin Session

Similar to the /console or /admin switch from the original terminal services client (mstsc.exe).

[!include[description.md](~/royalts/_shared/description.md)]
[!include[macaddress.md](~/royalts/_shared/macaddress.md)]

## ![](/products/images/RoyalTS/Plugins/Connections/RemoteDesktopFreeRdp/SVG_PageDisplayOptions_32.svg#img_header) Display Options

#### Color Depth

The color depth (in bits per pixel) for the control's connection.

> [!Note]
> Higher color depth needs more bandwidth. If you are working with slow connections, reduce the color depth.

#### Desktop Size

Select one of the predefined desktop sizes or specify your own desktop width and height.

#### Scale Factor

Select the initial remote desktop scale factor. Older clients or servers may not support desktop scaling.

- **Automatic**  
  Automatically set scale factor.
- **Custom percentage**  
  Manually set scale factor.

#### Resize Mode

Configure how Royal TS handles session window resize events.

- **Scroll Bars**  
  Decreasing the window size will show scroll bars in the remote session.
- **Smart Reconnect**  
  Changing the window size will force a reconnect, so that the remote desktop will adapt to the new size.

> [!Note]
> Keep in mind that a large desktop size and high color depth drastically increases memory usage of Royal TS - especially when you connect to many servers at the same time.

[!include[credentials.md](~/royalts/_shared/credentials.md)]
[!include[tasks.md](~/royalts/_shared/tasks.md)]
[!include[windowmode.md](~/royalts/_shared/windowmode.md)]
[!include[dashboard.md](~/royalts/_shared/dashboard.md)]

### Dashboard Settings

#### Automatically show Hyper-V instances

If checked, the Hyper-V dashboard will automatically retrieve instance information from the remote host.

#### Automatically show terminal sessions

If checked, the Sessions dashboard will automatically retrieve terminal session information from the remote host.

#### Use configured credentials

If checked, Royal TS will also use the configured credentials to retrieve the dashboard information if necessary.

[!include[royalserver.md](~/royalts/_shared/royalserver.md)]
[!include[securegateway.md](~/royalts/_shared/securegateway.md)]
[!include[activeplugin.md](~/royalts/_shared/activeplugin.md)]

## ![](/products/images/RoyalTS/Plugins/Connections/RemoteDesktopFreeRdp/SVG_PageAdvanced_32.svg#img_header) Advanced

### Authentication

#### Authentication Level

Specifies the authentication level to use for the connection.

- **Connect and do not warn me if server authentication fails**  
  No authentication of the server.
- **Do not connect, if server authentication fails**  
  Server authentication is required and must complete successfully for the connection to proceed.
- **Connect, but warn me if server authentication fails**  
  Attempt authentication of the server. If authentication fails, the user will be prompted with the option to cancel the connection or to proceed without server authentication.

#### Network Level Authentication

If the computer you want to connect to requires Network Level Authentication, you need to check this option.

> [!Note]
> NLA is enabled by default on Vista/Windows 2008 or later.

#### Authentication Package

Specifies the authentication package to use for the connection.

- **Negotiate**
- **NTLM**
- **Kerberos**

#### TLS Encryption

Determines whether TLS encryption is enabled for the connection.

#### Restricted Admin Mode

In this mode, credentials are not sent to the remote server.

#### Authenticate using Smart Card

Use a smart card to authenticate the remote desktop connection.

#### Password contains Smart Card Pin

When enabled, Royal TS will send the smart card personal identification number (PIN) using the password field.

#### Entra ID Authentication (Experimental)

Uses an embedded Microsoft Entra sign-in flow equivalent to the **Use a web account to sign in to the remote computer** option in Microsoft Remote Desktop Connection. Enter the account's user principal name (UPN), such as `user@domain.com`, as the username.

This option is required for Azure Virtual Desktop connections that authenticate through Microsoft Entra ID. Microsoft Edge WebView2 Runtime is required for the interactive sign-in.

> [!Note]
> Microsoft Entra ID authentication requires a host name rather than a literal IP address. It cannot be used through a Royal TS Secure Gateway tunnel. Conventional RPC or HTTP Remote Desktop Gateways and proxy servers must use separate credentials instead of reusing the remote computer credential.

### Connection

#### Compression

Specifies whether compression is enabled.

#### Bitmap Caching

Bitmap caching can improve performance but requires additional memory and disk resources.

#### Session Takeover Warning

When Session Takeover Warning is enabled, the client first checks for terminal sessions and warns the user if a session is already active with the same username.

#### In-Process Execution

If enabled, the FreeRDP connection is executed in the Royal TS process.

#### Keep Alive

If checked, the session will be kept alive through periodic, non-intrusive input simulation to help prevent idle-time disconnects based on Group Policy settings.

#### Automatic Reconnect

Specify the number of reconnect attempts during automatic reconnection. Set the value to 0 to disable automatic reconnect.

#### Load Balance Info

Specifies the load balancing cookie that will be placed in the X.224 Connection Request packet.

## ![](/products/images/RoyalTS/Application/SVG_PageRDSGateway_32.svg#img_header) Remote Desktop Gateway

The **Remote Desktop Gateway** page allows you to setup your connection to use a Remote Desktop Gateway.

#### Gateway Mode

- **Use Gateway from parent**  
  The remote desktop gateway configuration from the parent folder will be used.
- **Use an existing Gateway**  
  Allows you to select an existing remote desktop gateway object.
- **Specify Gateway settings**  
  Allows you to configure the gateway settings below.

#### Use Gateway Server

Specifies when to use a Remote Desktop Gateway server.

- **Never**  
  Do not use a Remote Desktop Gateway server.
- **Always**  
  Always use a Remote Desktop Gateway server
- **On demand**  
  Use a Remote Desktop Gateway server if a direct connection cannot be made to the Remote Desktop Session Host server.

#### Gateway Server

Specifies the host name of the Remote Desktop Gateway server.

#### Transport Type

Selects the transport used to connect to a connection-specific Remote Desktop Gateway.

- **Automatic** - Lets FreeRDP select the appropriate gateway transport.
- **RPC** - Uses the RPC gateway transport.
- **HTTP** - Uses the HTTP gateway transport.
- **ARM** - Uses the Azure Resource Manager transport required by Azure Virtual Desktop workspace connections. ARM uses Microsoft Entra token authentication and does not use conventional Remote Desktop Gateway username and password credentials.

> [!Note]
> When an existing shared gateway is selected, its configured transport is used instead.

#### Access Token

Specifies the token passed to a Remote Desktop Gateway Pluggable Authentication and Authorization (PAA) plugin. The value is stored encrypted in the document.

For CyberArk Secure Infrastructure Access (SIA), enter `secureaccess` as both the gateway username and **Access Token**.

#### Logon Method

Specify the Logon Method for the gateway server.

- **Ask for credentials on connect**  
  No credentials configured. Connections that require credentials may prompt the user to enter credentials upon connecting or will fail to connect.
- **Use from this connection**  
  The same credentials as configured in the Credentials page are used for gateway authentication.
- **Smart card**  
  Smart card logon is used for gateway authentication.
- **Specify username and password**  
  Provide a Username and Password. For domain accounts use the syntax "domain\username"
- **Use an existing credential**  
  Choose an existing credential from the drop-down list. You may also Add a new credential or Edit the selected credential.
- **Specify a credential name**  
  Enter or choose a credential name.

> [!Note]
> Assigning existing credentials using the name is recommended when a team of users share the same configuration file.
> Each user can define a credential with the same name in his own personal and protected document.
> This makes sharing files across team members very easy while keeping credentials safe.
> See Work with [Personal Credentials in a Shared Document](xref:royalts_tutorials_credentials#working-with-personal-credentials-and-a-shared-document) for more information.

## ![](/products/images/RoyalTS/Application/SVG_PageProxy_32.svg#img_header) Proxy Settings

The **Proxy Settings** page allows you to configure a proxy server used for the Remote Desktop connection.

#### Proxy Mode

The following proxy modes are available:

- Do not use a proxy server
- SOCKS 5
- HTTP

#### Proxy Server

Specify the proxy server name (FQDN) or IP address to use.

#### Port

Specify the proxy server port to use.

### Credential Mode

[!include[credentialmodes.md](~/royalts/_shared/credentialmodes.md)]

## ![](/products/images/RoyalTS/Plugins/Connections/RemoteDesktopFreeRdp/SVG_PageHyperV_32.svg#img_header) Hyper-V

The **Hyper-V** page allows you to setup your connection as a Hyper-V host to display the Hyper-V management in the Dashboard and optionally allows you to configure a target instance you want to connect to by default.

#### Hyper-V Mode

Specifies whether or not the remote host is a Hyper-V mode host.

- **This is a standard RDP connection (Default)**  
  The Sessions dashboard pane is shown in the Dashboard panel but not the Hyper-V dashboard pane.
- **This is a Hyper-V host, show VM instances in dashboard**  
  The Sessions dashboard pane and the Hyper-V dashboard pane is shown in the Dashboard panel.

> [!Note]
> Use the Connect (Ad Hoc) button in the Hyper-V dashboard pane toolbar to connect directly to the console of a selected instance. There's no need to have any Hyper-V tools or vmconnect.exe as Royal TS seamlessly integrates Hyper-V remote control.

- **This is a Hyper-V host, connect to a specific instance**  
  The Hyper-V dashboard pane is shown in the Dashboard panel for the configured instance.

#### Port

The Hyper-V proxy port. By default, Hyper-V hosts listen to port 2179.

#### Instance

Enter an instance ID (GUID) or click on the browse button (...) on the right to show the Hyper-V instance picker.

> [!Note]
> Instance browsing relies on WMI. Ensure that all the necessary firewall ports for WMI are open and that the user account running Royal TS (beware of UAC) or the credentials set in the Remote Desktop connection have local administrative rights on the remote Hyper-V host computer.

## ![](/products/images/RoyalTS/Plugins/Connections/RemoteDesktopFreeRdp/SVG_PagePerformance_32.svg#img_header) Performance

The **Performance** page allows you to configure various Remote Desktop settings which will directly impact the connection performance.

#### Connection Speed

On Windows 7/Windows Server 2008R2 you need to set the Connection Speed to LAN in order to enable RemoteFX. On Windows 8/Windows Server 2012 this isn't a requirement anymore but you should set it to LAN speed if you are connecting to the server with a high speed connection. The connection speed setting will affect the bandwidth usage in your RDP connections.

#### Desktop Background

If not checked, no wallpaper is displayed in the remote session.

#### Font Smoothing

If checked, allows "Clear Type" to render text.

#### Menu Animations

If not checked, menu and window animations are not displayed.

#### Show Window Contents while Dragging

If not checked, only the window outline is displayed when a window is moved.

#### Bandwidth Detection

Specifies if bandwidth changes are automatically detected.

#### Visual Styles

If not checked, themes are ignored and not displayed.

#### Graphics Pipeline

The Graphics Pipeline is enabled by default in Royal TS for Windows. You can change this setting for a FreeRDP connection on the **Performance** page. Reconnect to apply the change.

For connections generated by a Dynamic Folder script, see [EnableGraphicsPipeline](../../../scripting/objects/connections/royalrdsconnection.md#enablegraphicspipeline).

#### Hardware Acceleration

If checked, hardware acceleration will be used where supported. Overview thumbnails may not work with hardware acceleration enabled.

## ![](/products/images/RoyalTS/Plugins/Connections/RemoteDesktopFreeRdp/SVG_PageRedirection_32.svg#img_header) Redirection

The Redirection page allows you to configure device and resource redirection for use in the remote session.

#### Printers

If checked, redirection of printers is allowed.

#### Smart Cards

If checked, redirection of smart cards is allowed.

#### Clipboard

If checked, clipboard sharing is allowed.

#### Drive Redirection

- **No Drives**
  Redirection of local disk drives is not allowed.
- **All Drives**
  Redirection of local disk drives is allowed for all drives.
- **Specific Drives**
  Redirection of local disk drives is only allowed for the selected drives.

#### Audio

Select the audio redirection mode.

- **Bring to this computer**  
  All audio from the remote computer is played on this computer.
- **Leave at remote computer**  
  All audio from the remote computer is played on the remote computer.
- **Do not play**  
  Audio is disabled on the remote computer.

#### Record Audio from this Computer

If checked, the default audio input device is redirected from the client to the remote session.

## ![](/products/images/RoyalTS/Plugins/Connections/RemoteDesktopFreeRdp/SVG_PageInput_32.svg#img_header) Input

The **Input** page allows you to configure keyboard behavior and keyboard layout in the remote session.

#### Accelerator Passthrough

If checked, keyboard accelerators will be passed to the remote session.

#### Windows Keys Passthrough

If checked, Microsoft Windows key combinations like Alt+Tab will be passed to the remote session.

#### Keyboard Layout

Specify a predefined or custom keyboard layout in your remote session.

> [!Note]
> This setting will only be effective for freshly logged on sessions. Changing this setting will not affect sessions where a user is already logged on. Ensure you log off the user before you change this setting.

## ![](/products/images/RoyalTS/Plugins/Connections/RemoteDesktopFreeRdp/SVG_PageStartProgram_32.svg#img_header) Program

The **Program** page allows you to configure the program to be started on the remote server upon connection.

#### Program

Specifies the program to be started on the remote server upon connection. [Replacement tokens](xref:royalts_advanced_tokens) are supported.

#### Working Directory

Specifies the working directory of the start program.

#### Maximize

Specifies whether the program should be maximized.

### Remote App Configuration

#### Remote App Program

Specifies the remote application identifier used by Azure Virtual Desktop. This value is distinct from **Program**, which starts a program after connecting to a full remote desktop. Azure Virtual Desktop `.rdpw` files normally provide this identifier through the `remoteapplicationprogram` property.

[!include[notes.md](~/royalts/_shared/notes.md)]
[!include[customproperties.md](~/royalts/_shared/customproperties.md)]
[!include[customfields.md](~/royalts/_shared/customfields.md)]
[!include[parentfolder.md](~/royalts/_shared/parentfolder.md)]
[!include[parentfolder-connection-warning.md](~/royalts/_shared/parentfolder-connection-warning.md)]
