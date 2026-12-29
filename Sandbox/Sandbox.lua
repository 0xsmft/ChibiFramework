project "Sandbox"
    kind "ConsoleApp"
    cppdialect "C++23"
    staticruntime "Off"
    
    targetdir ("../bin/" .. outputdir .. "/%{prj.name}")
    objdir ("../bin-int/" .. outputdir .. "/%{prj.name}")

    files 
    {
        "Source/**.h",
        "Source/**.cpp",
    }

    includedirs
    {
		"Source/%{prj.name}",
		"../ChibiFramework/Source",
		"../ChibiFramework/vendor/imgui",
		"../ChibiFramework/vendor/glfw/include",
		"../ChibiFramework/vendor/glm",
    }

    removefiles 
	{
		"../ChibiFramework/Source/ChibiFramework/Entry/Unix/**.cpp",
		"../ChibiFramework/Source/ChibiFramework/Entry/Windows/**.cpp",
	}

    links 
    {
        "ChibiFramework"
    }

    filter "system:windows"
		systemversion "latest"

		defines
		{
			"MFT_PLATFORM_WINDOWS"
		}

        files 
        {
            "../ChibiFramework/Source/ChibiFramework/Entry/Windows/**.cpp",
        }

	filter "system:linux"
		systemversion "latest"

		defines
		{
			"MFT_PLATFORM_LINUX"
		}

        files 
        {
            "../ChibiFramework/Source/ChibiFramework/Entry/Unix/**.cpp",
        }

	filter "system:macosx"
		systemversion "latest"

		defines
		{
			"MFT_PLATFORM_MACOS"
		}

        files 
        {
            "../ChibiFramework/Source/ChibiFramework/Entry/Unix/**.cpp",
        }

    filter "configurations:Debug or configurations:Debug-ASan"
		defines "MFT_DEBUG"
		runtime "Debug"
		symbols "on"

	filter "configurations:Release"
		defines "MFT_RELEASE"
		runtime "Release"
		optimize "on"
		symbols "on"

	filter "configurations:Dist"
		defines "MFT_DIST"
		runtime "Release"
		optimize "on"
		symbols "Off"
