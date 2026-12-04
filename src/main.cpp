#include "ofMain.h"
#include "ofApp.h"
#include "ofAppGLFWWindow.h"

#include <cstdlib>
#include <string_view>

int main(int argc, char **argv) {
    const bool smokeTest = argc == 2 && std::string_view(argv[1]) == "--smoke-test";
    if (argc != 1 && !smokeTest) {
        std::cerr << "Usage: physarum [--smoke-test]\n";
        return EXIT_FAILURE;
    }

    ofGLWindowSettings settings;
    settings.setGLVersion(4, 3);  // The GLSL compute shaders use #version 430.
    settings.setSize(smokeTest ? 1200 : 1920, smokeTest ? 1080 : 1200);
    settings.title = "Physarum";
    settings.windowMode = OF_WINDOW;

    auto window = std::dynamic_pointer_cast<ofAppGLFWWindow>(ofCreateWindow(settings));
    if (!window || !window->getGLFWWindow()) {
        std::cerr << "Physarum: could not create an OpenGL 4.3 window. "
                     "Check your display and graphics driver.\n";
        return EXIT_FAILURE;
    }

    ofRunApp(window, std::make_shared<ofApp>(smokeTest));
    return ofRunMainLoop();
}
