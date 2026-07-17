import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland

PanelWindow {
    anchors.bottom: true
    anchors.left: true
    anchors.right: true
    implicitHeight: 55
    color: '#00000000'



    Rectangle {
        property Qt.vector4d u_mouse : Qt.vector4d(0.0,0.0,0.0,0.0)
        
        
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true

            property vector2d lastClick: Qt.vector2d(0, 0)

            onPositionChanged: (mouse) => {
                if (pressed) {
                    u_mouse = Qt.vector4d(mouse.x, mouse.y, lastClick.x, lastClick.y)
                } else {
                    u_mouse = Qt.vector4d(mouse.x, mouse.y, -lastClick.x, -lastClick.y)
                }
            }

            onPressed: (mouse) => {
                lastClick = Qt.vector2d(mouse.x, mouse.y)
                u_mouse = Qt.vector4d(mouse.x, mouse.y, mouse.x, mouse.y)
                
                console.log("KLICK bei: Z=" + shader.u_mouse.z + " W=" + shader.u_mouse.w)
            }

            onReleased: (mouse) => {
                u_mouse = Qt.vector4d(mouse.x, mouse.y, -lastClick.x, -lastClick.y)
                console.log("LOSGELASSEN: Z=" + shader.u_mouse.z + " W=" + shader.u_mouse.w)
            }
    }
        layer.enabled: true
        layer.effect: ShaderEffect {
            property real u_barheight : parent.height
            property real u_barwidth : parent.width
            property real u_radius : parent.radius
            property real u_screenwidth : 1920
            property real u_screenheight : 1080
            property real u_borderthickness : 1
            property Qt.


            fragmentShader: "liquid_glass_compiled.frag.qsb"
        }
        x: 540
        y: 0
        width: 920 // auf monitorbreite anpassen
        height: 50 // auf monitorhoehe anpassen
        radius: 25
        color: '#10AAAAAA'
        antialiasing: true
    }
    
}
    
    
