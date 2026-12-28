project "ChibiFramework"
    kind "StaticLib"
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
	"Source/%{prj.name}"
    }

    removefiles 
	{
		"Source/%{prj.name}/Entry/Unix/**.cpp",
		"Source/%{prj.name}/Entry/Windows/**.cpp",
	}

    filter "system:windows"
		systemversion "latest"

		defines
		{
			"MFT_PLATFORM_WINDOWS"
		}

	filter "system:linux"
		systemversion "latest"

		defines
		{
			"MFT_PLATFORM_LINUX"
		}

	filter "system:macosx"
		systemversion "latest"

		defines
		{
			"MFT_PLATFORM_MACOS"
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
