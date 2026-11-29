// Copyright (c) 2026 0xsmft https://0xsmft.dev


namespace {

	class CFApplication
	{
	public:
		CFApplication();
		~CFApplication();

		void Run();
		void Close();
		
	private:
		bool m_Running = true;
	};

}
