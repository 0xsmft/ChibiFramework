//
// Copyright (c) 2026 0xsmft https://0xsmft.dev
//

#include "mftpch.h"
#include "CfApplication.h"

namespace mft {

	CFApplication::CFApplication()
	{
	}

	CFApplication::~CFApplication()
	{
	}

	void CFApplication::Run()
	{
		while( m_Running )
		{

		}
	}

	void CFApplication::Close()
	{
		m_Running = false;
	}

}
