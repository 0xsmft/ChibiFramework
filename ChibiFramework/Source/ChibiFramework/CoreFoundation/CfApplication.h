//
// Copyright (c) 2026 0xsmft https://0xsmft.dev
//

#include "Layer.h"

namespace mft {

	class CFApplication
	{
	public:
		CFApplication();
		virtual ~CFApplication();

	public:
		void Run();
		void Close();
	
	public:

	private:
		bool m_Running = true;
		std::vector<std::shared_ptr<Layer>> m_Layers;
	};

}

namespace Exports {
	mft::CFApplication* CreateApplication( int c, char** v );
}
