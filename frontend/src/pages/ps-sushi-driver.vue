<template>
    <div class="ps-sushi-driver">
        <div id="unity-container" class="unity-desktop">
            <canvas id="unity-canvas" width=960 height=600 tabindex="-1"></canvas>
            <div id="unity-loading-bar">
              <div id="unity-logo"></div>
              <div id="unity-progress-bar-empty">
                <div id="unity-progress-bar-full"></div>
              </div>
            </div>
            <div id="unity-warning"> </div>
            <div id="unity-footer">
              <div id="unity-webgl-logo"></div>
              <div id="unity-fullscreen-button"></div>
              <div id="unity-build-title">DriftArcade</div>
            </div>
          </div>
    </div>
</template>

<script>
import '../assets/styles/style.css';
export default {
    name: 'ps-sushi-driver',
    components: {},
    props: {},
    data() {
        return {
            
        }
    },
}
</script>

<style>
.ps-sushi-driver {
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}
</style>