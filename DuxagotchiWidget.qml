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
  readonly property bool needCritical: serviceReady && (
    petService.mood === "sick"
    || petService.hunger >= 80
    || petService.dirt >= 80
    || petService.boredom >= 80
  )
  property bool popoutOpen: false

  onNeedCriticalChanged: {
    if (needCritical) criticalBurstTimer.restart()
  }

  Timer {
    id: criticalBurstTimer
    interval: 4000
    repeat: false
  }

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

      HoverHandler {
        id: pillHover
      }

      PetSprite {
        anchors.fill: parent
        form: root.serviceReady ? root.petService.form : "egg"
        anim: root.serviceReady ? root.petService.stateAnim : "idle"
        frameMs: root.needCritical ? 350 : 600
        playing: root.surfaceLive && (pillHover.hovered || root.popoutOpen || criticalBurstTimer.running)
        tint: Theme.widgetTextColor
      }
    }
  }

  verticalBarPill: Component {
    Item {
      implicitWidth: root.iconSize
      implicitHeight: root.iconSize
      opacity: root.serviceReady ? 1 : 0.5

      HoverHandler {
        id: pillHover
      }

      PetSprite {
        anchors.fill: parent
        form: root.serviceReady ? root.petService.form : "egg"
        anim: root.serviceReady ? root.petService.stateAnim : "idle"
        frameMs: root.needCritical ? 350 : 600
        playing: root.surfaceLive && (pillHover.hovered || root.popoutOpen || criticalBurstTimer.running)
        tint: Theme.widgetTextColor
      }
    }
  }

  popoutContent: Component {
    DuxagotchiPanel {
      petService: root.petService
      Component.onCompleted: root.popoutOpen = true
      Component.onDestruction: root.popoutOpen = false
    }
  }
}
