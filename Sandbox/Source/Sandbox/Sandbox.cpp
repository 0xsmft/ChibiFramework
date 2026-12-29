//
// Copyright (c) 0xsmft 2026 https://0xsmft.dev
//

#include "ChibiFramework/mftpch.h"
#include "ChibiFramework/CoreFoundation/CfApplication.h"

class SandboxApplication final : public mft::CFApplication
{
public:
	SandboxApplication() = default;
	virtual ~SandboxApplication() = default;

private:

};

mft::CFApplication* Exports::CreateApplication( int count, char** ppArgs ) 
{
	return new SandboxApplication();
}
