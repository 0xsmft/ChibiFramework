#include "mftpch.h"
#include "CfMain.h"

#include "CoreFoundation/CfApplication.h"

namespace Exports {
	extern mft::CFApplication* CreateApplication( int c, char** v );
}

namespace mft {

	int ChibiMainAgnostic( int count, char** args )
	{
		CFApplication* pApplication = Exports::CreateApplication( count, args );
		if( !pApplication )
			return 1;

		pApplication->Run();

		delete pApplication;

		return 0;
	}

}
