Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558963;
	b=SO1vYAxz9hT6XtxCgNqsbfj4Q22c8esjUxDp8OAGGFsZxkt8/zBLsSLbGohAPINcl2XY
	 36AXZ6GFPH+9AxX1u01I9mTqKh9CQYgywjEQ01RDrkwbW3C2Sp1wx/QJC/wHjLxtYaD3T
	 ME9V/ddjikzUBer80FKWNnu09VsXLB7qdeNjvp7d6LxVgUEozDbw35wKhVRoIBQEnhe13
	 AJUnQqQqb/NiLrf/EDobyB7olj6j1NmYIhYlcmmhKJBjDVGgHXPwA1o6wbsZo0XXWtNVo
	 TFtEZlOWTWG+HyZHr4Q9xna0ec7UB5QaHpwwIfPJ1VcTY7fDZfTqz9aJwiFOyob+Ruw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XtF0M4F6c27VeczrqwbKMS6AqtrohKlag1kex8Uv0Uw=;
	b=Gz0UpEUN1D/e3WcDe8oX9pT8yfeuJDVJy0XcrIo9MGyQvaSF07u4fKUhUPCiAl/apjIp
	 sT8mdIWT3ehe+TDLLfvrgEQDtFqd/RX6bReEXqZw7VnP3z9Vch5FgK1Q4y7gBHYZHzEeD
	 L91xnjpsGUWMYFlswkPG3b9U3lA2lPLj5G4aPJ5yfQ0nNSyYBW1KzcZyorlytjzhXpJaE
	 /P2O4TNKwJgOYCz1uU8Aah8cSYu95Wpkldb7kkbbrptSpKoi0Gg6+FYYTpdm3IgGeDBE3
	 gCERlCoMvkYBvHOPw+xoIWpKb4uxX2VIKbB1MJig9lbIvRVwKSYFl1ospx8Uhzlyzwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k56vALim;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E1F606A33C;
	Fri, 18 Dec 2026 01:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k56vALim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD46E1F000DA;
	Fri, 18 Dec 2026 01:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558963;
	bh=XtF0M4F6c27VeczrqwbKMS6AqtrohKlag1kex8Uv0Uw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=k56vALim3+HlcT604CjuFBFtBxSuT9Ei6jJa6cj+fgJafYzMlUoWgDuC999gNv3Vy
	 u9Zu9wAxzvE4KM87B2O0R9cOBF6iAvZ1tTWmp8vudpv+OBYNZoEfoD/IFSvTdCc7Fo
	 MYgHZOSqusG5ZUlBivA3xEsSiX5vLXjsNWk2e021eKGlJhEB/xZ8hKJbOi37LxJhO0
	 TgeX0Kimlxl/cqBUiMKQISwt5OJbVGpv6tlq761YBb2LayEJaUgTfHNNOWqoF/pXr1
	 Tw5sbdOEkyYAh6LFvJuTj1g+iBOtXsoKfOmQHd0sXfCnzjgcVkzen6fGemReYSqjIL
	 GrKEMNC0H+X7A==
Date: Thu, 17 Dec 2026 17:56:00 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Imre Kaloz <kaloz@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, linux-mips@vger.kernel.org
Subject: Re: [PATCH net-next v3 0/2] net: sgi: ioc3-eth: two changes for the
 IOC3 on SGI IP35 machines
Message-ID: <20261217175600.19db62af@kernel.org>
In-Reply-To: <20261128155146.2836-1-kaloz@kernel.org>
References: <20261128155146.2836-1-kaloz@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 28 Nov 2026 16:51:44 +0100 Imre Kaloz wrote:
> These two changes prepare ioc3-eth for the IOC3 of the SGI Fuel,
> which sits behind an XBridge and has no MAC PROM. They were part of
> the IP35 support series, which hands the IOC3 window addresses; its
> next version attaches the MAC property. Neither side has a build
> dependency on the other.
> 
> v2 was tested on an SGI Fuel with the IP35 support, where the address
> comes only from the property, so the new order in patch 2 is not
> exercised there.

Sorry for the silence, various vacations led to overflow of the netdev
patch review queue. Could you please repost these? Looks like AI
reviewer was buggy when this was posted and at a glance x86 builds
don't cover this code so my confidence in applying a 3 week old series
is too low..
