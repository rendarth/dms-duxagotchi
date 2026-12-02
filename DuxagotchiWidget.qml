import QtQuick
import Quickshell
import qs.Common
import qs.Services
import qs.Modules.Plugins

// Bar button: the pet's face, breathing slowly. Left click opens its home,
// right click is a quick pet on the head.
//
// The pet's brain lives in the plugin's daemon surface, so the widget only
// renders whatever state it finds there. Bar removal must not stop the pet
// from aging.
PluginComponent {
  id: root

  layerNamespacePlugin: "duxagotchi"

  readonly property var petService: {
    if (!pluginService || !pluginId) return null
    var instances = pluginService.pluginDaemonInstances
    return instances ? instances[pluginId] : null
  }
  readonly property bool serviceReady: !!petService && petService.initialized === true

  popoutWidth: 420
  popoutHeight: 660

  // Left click is left to the shell (it opens the popout). Right click pets.
  pillRightClickAction: function() {
    if (root.serviceReady) root.petService.petThePet()
  }

  horizontalBarPill: Component {
    Item {
      implicitWidth: root.iconSize
      implicitHeight: root.iconSize
      opacity: root.serviceReady ? 1 : 0.5

      PetSprite {
        anchors.fill: parent
        form: root.serviceReady ? root.petService.form : "egg"
        anim: root.serviceReady ? root.petService.stateAnim : "idle"
        // An unhappy pet fidgets in the bar to catch the eye.
        frameMs: root.serviceReady
          && root.petService.mood !== "happy" && root.petService.mood !== "egg"
          && root.petService.mood !== "sleeping"
          ? 350 : 900
        playing: root.surfaceLive
        tint: Theme.widgetTextColor
      }
    }
  }

  verticalBarPill: Component {
    Item {
      implicitWidth: root.iconSize
      implicitHeight: root.iconSize
      opacity: root.serviceReady ? 1 : 0.5

      PetSprite {
        anchors.fill: parent
        form: root.serviceReady ? root.petService.form : "egg"
        anim: root.serviceReady ? root.petService.stateAnim : "idle"
        frameMs: root.serviceReady
          && root.petService.mood !== "happy" && root.petService.mood !== "egg"
          && root.petService.mood !== "sleeping"
          ? 350 : 900
        playing: root.surfaceLive
        tint: Theme.widgetTextColor
      }
    }
  }

  popoutContent: Component {
    DuxagotchiPanel {
      petService: root.petService
    }
  }
}
