import QtQuick
import QtQuick.Effects
import Qt5Compat.GraphicalEffects
import Quickshell
import Quickshell.Wayland

PanelWindow {
    anchors.bottom: true
    anchors.left: true
    anchors.right: true
    height: 55
    color: '#00000000'

    Rectangle {
        x: 540
        y: 0
        width: 920
        height: 50
        radius: 25
        color: '#10AAAAAA'
        antialiasing: true

        Rectangle {
            id: maskSource
            anchors.fill: parent
            radius: parent.radius
            color: "transparent"         
            border.color: "black"       
            border.width: 2            
            antialiasing: true
            visible: false               
        }

        Rectangle {
            id: gradientSource
            anchors.fill: parent
            radius: parent.radius
            antialiasing: true
            visible: false              

            gradient: Gradient {
                orientation:Gradient.Horizontal
                GradientStop { position: 0.0; color: "#FFFFFF" }
                GradientStop {position : 0.25; color : '#000000FF'}
                GradientStop {position : 0.5; color : '#FFFFFF'}
                GradientStop {position : 0.75; color : '#000000FF'}
                GradientStop { position: 1.0; color: "#FFFFFF" }
            }
        }

        OpacityMask {
            anchors.fill: parent
            source: gradientSource       
            maskSource: maskSource       
        }
        NumberAnimation on time {
        from: 0; to: 100; duration: 50000; loops: Animation.Infinite
    }
    property real time: 0.0

    ShaderEffect {
        anchors.fill: parent

        // Properties, die wir hier definieren, werden automatisch als Variablen ("uniforms") an den Sh>
        property real u_time: time
        property real u_width: parent.width
        property real u_height: parent.height

        // Der eigentliche Fragment-Shader (Pixel-Code)
        fragmentShader: "liquid_glass_compiled.frag.qsb"
    
    }
    }
}