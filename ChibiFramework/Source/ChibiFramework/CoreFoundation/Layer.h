//
// Copyright (c) 0xsmft 2026 https://0xsmft.dev
//

#pragma once

namespace mft {
	
	class Layer 
	{
	public:
		Layer() = default;
		virtual ~Layer() = default;

	public:
		virtual void OnAttach() = 0;
		virtual void OnDeatch() = 0;
		virtual void OnUpdate( float dt ) = 0;
		virtual void OnImGuiRender() = 0;
	};
	
}
