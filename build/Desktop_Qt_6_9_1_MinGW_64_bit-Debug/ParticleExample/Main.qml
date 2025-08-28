import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Particles 2.15

Window {
    width: 800
    height: 600
    visible: true
    color: "black"
    title: "Particle Spark Example"

    ParticleSystem {
        id: ps
    }

    Emitter {
        id: sparkEmitter
        system: ps
        width: 1
        height: 1
        emitRate: 0   // start off
        lifeSpan: 1000
        size: 34
        velocity: AngleDirection { angle: 45; magnitude: 120; magnitudeVariation: 60 }

        ImageParticle {
            system: ps
            source: "https://static.vecteezy.com/system/resources/thumbnails/026/798/736/small/fireworks-sparks-isolated-on-transparent-background-file-png.png"
            entryEffect: ImageParticle.None
            alpha: 0.8
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: function(mouse) {
            // move emitter to click point
            sparkEmitter.x = mouse.x
            sparkEmitter.y = mouse.y
            sparkEmitter.burst(20)   // emit 40 particles
        }
    }
}
