Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744588;
	b=dBBE//IXCclbJw2onoXN1EPx2G1xOMxuY8M56GZN2OkBQh/ApaADfRBrGREMyy/p1Apz
	 wGTGe5Gwy8NRBuCcg+y67kUtNji+qaixoXhteiQDtHpxL5IXBqZN6cGr94Rb9d5cmPEjj
	 lGCbMFJ2gTDpnYa3qA34kC4CoMkrf5XK2jC/HN3VarWLhBbA4bX1dqjAsJgGT1rF/P3gC
	 2nKNQ5POa0NL69m5sdIIJNsOKcpGwNuFBOkHY5qP/MgZwgigOpKF7cYdtWQLPk4QCCxsb
	 v07WR6f/OKsLNCpjEDyjWXUQs02AJx/uk/F5FsW2iMHzz8Y2T9vMz2rwkcVuEhprzrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BbYz98vBX9C6SvNojm2k66KiR2z+HV1Ca8mNKZ3OIVA=;
	b=W0F1f98PaYk6teAHYhf8ibWvvwz6U/YF4/t5zX2eQd3m2ZPB6/zkb5J3VckUefhrMm0f
	 MHstmQeJZOxT7oDA10H/P7sMFcEXT7uPYFYY/7rl0nctuZ4Msqb3KWcb1sP7VhclutNM4
	 dT7fu1zWoTWCWvF3wRIyPmBkAjt7+NFBf8GF4pfhhwhONkXgn0nSdyHObr4whLQg9fSi1
	 CABW9j2+KY9mmrsvrvwrWBRyekGDHPcsESgM1aVZvPzQUA/3RQZS8SD0++h+6NnmMLwiA
	 55NleeNh9P6IpiVZylmhK1VLrSZb8LP+9Q94Qtuz869dWG0x1sGCFUvUlGNlZR/G2Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbMepno1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C5B606A31D;
	Tue,  8 Dec 2026 15:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbMepno1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A981F00A04;
	Tue,  8 Dec 2026 15:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744588;
	bh=BbYz98vBX9C6SvNojm2k66KiR2z+HV1Ca8mNKZ3OIVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AbMepno1c0spQyUZxiar4ECaZRw0qKwq7hw5jVq66dbXqAWm7pxtJYx5h+SUcl3qn
	 D6urOplCckkvcT7Ketn54GOixjRR/1uMbAOzFeqHo29Tg0viQ7+gfLxCpNnrWRsf10
	 L8IO5xBRJEtTBpb9MU2pjJgSjEGWa8B/kjSNFs7Xx8F2pnmWE6ykDk7E9tfmOYbJwn
	 4aa7T27wIKMPa3PRJF55VebI5UwvruyU0nucgWvFRQyLk2/KQio0AOeSQBJUnS5cPN
	 oIq8f3LuBe2f/gzHmWWtiuHgUvSayF1ZfiY6w1+Yls6sxsM+28fHVeQ3Cr0Q9xICe6
	 1+1uipK0rvSpA==
From: Imre Kaloz <kaloz@kernel.org>
To: Simon Horman <horms@kernel.org>
Cc: tsbogend@alpha.franken.de,
	netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-mips@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 2/2] net: sgi: ioc3-eth: take the MAC address from a device property
Date: Tue,  8 Dec 2026 16:43:01 +0100
Message-ID: <20261208154303.26473-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208145220.540179-1-horms@kernel.org>
References: <20261128155146.2836-3-kaloz@kernel.org> <20261208145220.540179-1-horms@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Simon,

On Tue, Dec 08, 2026 at 02:52:20PM +0000, Simon Horman wrote:
> [Severity: Medium]
>
> Does anything in the tree supply this property?

Not yet; this patch is the consumer half, and on boards with a MAC
PROM it behaves as before. The producer is an mfd/ioc3 change for the
system-board IOC3 of the Fuel (IP34) and the Origin 300 (IO8), which I
will post to the mfd tree; neither needs the other to build. It reads
the address with eth_platform_get_mac_address(), which the IP35 series
feeds from the L1 controller, and attaches it as "local-mac-address" on
a software node.

> Also, ioc3_eth_cells[] is one static array shared by every IOC3 instance.
> A per-board MAC address can't simply be attached to it. How would the
> producer work on multi-node systems?

The software node and a copy of the cell table live in each IOC3's
private data, so only those two system-board IOC3s get the property.
Every other IOC3 keeps reading its 1-wire PROM.

> [Severity: Low]
>
> ioc3eth_probe() declares the buffer as:
>
> 	u8 mac_addr[6];
>
> with no __aligned(2).

Agreed. The buffer only reaches those helpers once a property exists,
so nothing in-tree hits it today. I'll send the __aligned(2) as a small
follow-up.

> [Severity: High]
>
> This isn't a bug introduced by this patch, but can ioc3_interrupt() run
> on a freed net_device after a probe failure or in ioc3eth_remove()?

This one is already fixed: patch 3 of the ioc3-eth fixes series [1]
moves the IRQ to ndo_open and frees it in ndo_stop, so it is gone
before the netdev and the rings are freed.

[1] https://lore.kernel.org/r/20261207115005.32526-1-kaloz@kernel.org


Thanks,

Imre
