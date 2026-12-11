---
uid: royalts_intro_panels
name: Panels and Tabs
order: 9980
---

# Panels and Tabs

Royal TS features an advanced dock panel user interface, very similar to Visual Studio, allowing you to adjust the navigation and viewing workspace in many ways. Docked panels and floating windows can be arranged by dragging or by using the commands after right-clicking the title bar of the panels and floating windows. Docked panels can be minimized with the Auto Hide feature. Most dock panels can also be tabbed to the tab bar by just dragging them to the center of the guide diamond.

## Panels

### Floating Panels and Tabs

Any panel or tab can be un-docked and moved anywhere on the desktop.

- To position a panel outside the main window, click and drag the panel's title bar to the location you want.
- To return the floating window to its most recent docked location, double-click on the title bar of the window while holding the CTRL key.

### Dock Panels

By default, the [Navigation panel](xref:royalts_ui_panels#-navigation) is docked to the left edge of the main window and the Dashboard panel is tabbed to the tab bar. Other panels are available through the ribbon, on the **View** tab. Panels can be docked to one side of the main window. A docking guide appears when you drag a panel to another location. This guide helps you to re-dock the panel on one of the four sides of the main window.

![](~/images/RoyalTS/GettingStarted/PanelsAndTabs_01.png)

### Auto Hide

All dock-able panels can be hidden automatically (Auto Hide). Panels set to auto hide slide out of the way when you use a different panel. When a panel is auto-hidden, its name and icon are displayed as a tab at the edge of the main window. To use the panel again, move the pointer over the tab (or click on it) so that it slides back into view.

![](~/images/RoyalTS/GettingStarted/PanelsAndTabs_02.png)

- To turn on Auto Hide, click the pushpin icon on the panels title bar or right-click the panels title bar and click **Auto Hide**.
- To turn off Auto Hide, click the pushpin icon on the panels title bar or right-click the panels title bar and click **Dock**.

> [!Note]
> Panels that have Auto Hide enabled may temporarily slide into view when the panel has focus. To hide the panel again, select an item outside of the current panel. When the panel loses focus, it slides back out of view.

### Available Panels

|                                          Icon                                           |                                    Panel                                     | Description                                                                                              |
| :-------------------------------------------------------------------------------------: | :--------------------------------------------------------------------------: | -------------------------------------------------------------------------------------------------------- |
|       ![](/products/images/RoyalTS/Application/SVG_PageNavigation_32.svg#img_table)        |               [Navigation](xref:royalts_ui_panels#-navigation)               | Displays folders and objects from the Application document and all opened documents.                     |
|        ![](/products/images/RoyalTS/Application/SVG_PageDashboard_32.svg#img_table)        |                [Dashboard](xref:royalts_ui_panels#-dashboard)                | Displays various dashboards depending on the selection in the **Navigation** panel.                      |
| ![](/products/images/RoyalTS/Application/SVG_ApplicationPanelProperties_32.svg#img_table)  |               [Properties](xref:royalts_ui_panels#-properties)               | Displays the configuration in a property grid for the selected object.                                   |
|          ![](/products/images/RoyalTS/Application/SVG_PageNotes_32.svg#img_table)          |                    [Notes](xref:royalts_ui_panels#-notes)                    | Displays the notes you may have stored for the selected object.                                          |
|       ![](/products/images/RoyalTS/Application/SVG_PageCredential_32.svg#img_table)        |              [Credentials](xref:royalts_ui_panels#-credentials)              | Displays a filtered view of all your credentials from the Application document and all opened documents. |
|            ![](/products/images/RoyalTS/Application/SVG_ToDo_32.svg#img_table)             |              [To-Do Items](xref:royalts_ui_panels#-to-do-items)              | Displays a filtered view of all your To-Do Items from the Application document and all opened documents. |
|          ![](/products/images/RoyalTS/Application/SVG_PageTasks_32.svg#img_table)          |                    [Tasks](xref:royalts_ui_panels#-tasks)                    | Displays a filtered view of all your tasks from the Application document and all opened documents.       |
| ![](/products/images/RoyalTS/Application/SVG_ApplicationPanelKeySequence_32.svg#img_table) | [Key Sequence Broadcaster](xref:royalts_ui_panels#-key-sequence-broadcaster) | Displays a panel to broadcast key sequences to multiple connections.                                     |
|         ![](/products/images/RoyalTS/Application/SVG_ViewTunnels_32.svg#img_table)         |           [Active Tunnels](xref:royalts_ui_panels#-active-tunnels)           | Displays all Secure Gateway tunnels which are currently open and in use.                                 |
|       ![](/products/images/RoyalTS/Application/SVG_ApplicationLog_32.svg#img_table)        |                      [Log](xref:royalts_ui_panels#-log)                      | Displays the internal log for troubleshooting and usage statistics.                                      |

## Tabs

By default, the [Dashboard panel](xref:royalts_ui_panels#-dashboard) is tabbed to the tab bar, and each connected session has a tab. Connection tabs cannot be docked like dock panels. You can drag connection tabs to rearrange them in the tab bar and can also be dragged out to create floating windows from connection tabs.

> [!Note]
> In order to drag tabs of a connection based on external applications (such as PuTTY or VNC), you need to hold the **SHIFT** key. 

### Tab Groups

If you want to view more than one connection at a time, you can split tabs into tab groups:

![](~/images/RoyalTS/GettingStarted/PanelsAndTabs_03.png)

Right-click on the connection tab and click **New Vertical Tab Group** to tile vertically or **New Horizontal Tab Group** to tile horizontally. You can use the tab's context menu or drag and drop to move tabs between tab groups.

> [!Tip]
> You can click and drag the splitter between tab groups to resize each group. Double-clicking the splitter will restore the original splitter position.

### Layouts

If you want to view multiple connections in a grid, you can use the **Layout** command on the **View** ribbon tab:

![](~/images/RoyalTS/GettingStarted/PanelsAndTabs_05.png)

### Moving Tabs to an External Window

Royal TS supports two different modes for external windows:

#### External Tab Hosting Window

Click and drag the tab out of the tab bar to create an external tab hosting window. The external tab hosting window can also receive other tabs from other windows and allows you to group multiple tabs in one external window.

> [!Note]
> In order to drag and drop Terminal connections based on the PuTTY plugin, please hold the **SHIFT** key while dragging the panel to your desired location.

![](~/images/RoyalTS/GettingStarted/PanelsAndTabs_04.png)

#### External Connection Window

On the **Actions** tab, in the Common Actions group, click the **Change** button and select **External** to move the connection to an external window. You can also right-click on the connection tab and click **External**:

![](~/images/RoyalTS/GettingStarted/PanelsAndTabs_06.png)

To focus an external or fullscreen connection window, open the **Windows** dropdown in the **Tabs** group on the **View** ribbon tab and select the connection. The list shows each connection's icon and is available whether or not its tab is visible.

To hide the tab while a connection is external or fullscreen, enable **Remove tabs while connections are external or fullscreen** in **View > Options > Behavior > Tabs and Connections**. The session remains connected. When you embed it again, its tab returns to its previous group and position when possible, or to the main window if that group has closed. Changing the option updates existing external and fullscreen sessions immediately.

This setting does not affect tabs moved into an external tab hosting window. To return a connection to a tab, select **Change > Embedded** on the **Actions** ribbon tab. Royal TS external windows also offer **Embed Connection** in their system menu.
