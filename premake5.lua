workspace "ChibiFramework"
	configurations { "Debug-ASan", "Debug", "Release", "Dist" }

outputdir = "%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}"

group "ChibiFramework"
    include "ChibiFramework/ChibiFramework"
    include "Sandbox/Sandbox"
    include "ChibiFramework/vendor/ImGui"
    include "ChibiFramework/vendor/glfw"
