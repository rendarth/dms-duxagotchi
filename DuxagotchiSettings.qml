import QtQuick
import Quickshell
import qs.Common
import qs.DCommon.Widgets
import qs.Modules.Plugins

PluginSettings {
  id: root
  pluginId: "duxagotchi"

  StyledText {
    width: parent.width
    text: "Duxagotchi"
    font.pixelSize: Theme.fontSizeLarge
    font.weight: Theme.fontWeightMedium
    color: Theme.surfaceText
  }

  StyledText {
    width: parent.width
    text: "A 1-bit desktop pet. Feed it, scrub it, and let it roam your windows."
    font.pixelSize: Theme.fontSizeSmall
    color: Theme.surfaceVariantText
    wrapMode: Text.WordWrap
  }

  ToggleSetting {
    settingKey: "roamEnabled"
    label: "Roam the desktop"
    description: "Let the pet climb and walk across your windows. It has to be at least a child to go out alone."
    defaultValue: false
  }

  SliderSetting {
    settingKey: "roamScale"
    label: "Roaming size"
    description: "Pixel zoom of the roaming sprite."
    defaultValue: 3
    minimum: 2
    maximum: 6
    unit: "x"
  }

  SelectionSetting {
    settingKey: "roamScreen"
    label: "Roaming screen"
    description: "Where the pet goes out to play. Leave it on Where I click to have it use the screen you opened the popout on."
    options: {
      var list = [{ label: "Where I click", value: "" }]
      var screens = Quickshell.screens
      for (var i = 0; i < screens.length; i++)
        list.push({ label: screens[i].name, value: screens[i].name })
      return list
    }
    defaultValue: ""
  }

  SliderSetting {
    settingKey: "soundVolume"
    label: "Sound volume"
    description: "Volume for the pet's hatching, eating and grumbling effects. Zero mutes it."
    defaultValue: 50
    minimum: 0
    maximum: 100
    unit: "%"
  }

  StyledText {
    width: parent.width
    text: "The pet keeps living while this page is closed — it ages in active shell time, so the shell has to be running."
    font.pixelSize: Theme.fontSizeSmall
    color: Theme.surfaceVariantText
    wrapMode: Text.WordWrap
  }
}
