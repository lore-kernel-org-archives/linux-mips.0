Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774151;
	b=gMO2QE3JM0rrrukTQxEmDIKG14Ghy6wNMip4Q4dxVpAfPk+WKOUK0uk+pp8EM+m4Q7bx
	 87fDcKDbBX92ZkU/ewPLdlr3ydTl3MMN71f/Wnx93w7q7xkQF4ErmvxKKNLlBgu6MT/r2
	 BWPOUrdcUG2cvOlLuZcPcd0BZaPDJ8iFCNODNF/G3owtS1SDtS3XjBjPzmN2YfWQnE4XN
	 0V7FI/rmTJEuw3YP9HL5eUze1jhj7/j7PdUgu2rG6gEl2ZfXAqpD9DQeyxPOCwgykYC1v
	 9AlcLZEr3GtF+Udmv8Nf+m1POXNsvDAo6v/+nxKrDNq63iN8t9q04XD3r4DEUzKEZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774151;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=zUQrHHVlbU0DEUrBUOd3LfHMLJgids0DIFd0RLIzDZ0=;
	b=mWXot6eFxmNGzTv0UcQdIWPRmZTVwIBGpPnSbAEZ3e023Gi8wS9ui90rBHuzvsOBDrBC
	 bMoVk4ppTWBnLOi1erjXuSMKMjvhymKP3fqbbkOARnsHAgLWzl9Zy8NLIHjmP8uLIJhWC
	 4/zRrswaaGZD4myl/vhvLQ7s8sJ++9rgNYprk4R8sbvUxULAlMVV+JEHG4bAx7zqizcfv
	 IWCYo+gfmy20JOTUxxPq+65Qu6RVvgaocfzdFPaW8HqkYCi0ob85zJqTb3gxkkRQVV/ot
	 YuNP4jC1Sr+B5WGwrBuYb0zwbwfv04TVnZPftjnUaOAO6VAS/D6mp2SjkLmeM6N9pSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDh6Lxku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0022B606A31A;
	Sun, 20 Dec 2026 13:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDh6Lxku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378F01F000D9;
	Sun, 20 Dec 2026 13:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774150;
	bh=zUQrHHVlbU0DEUrBUOd3LfHMLJgids0DIFd0RLIzDZ0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=IDh6Lxku6K09qlQ02iAEiI9H9hbHW/aJPBjKEzWu6sM97Av2vZdKeFAJvK/uv1ymU
	 bWJ6pUbCXT1Ol7feMHrE5OSoF1CmWSjDc8VqkCt1qGFdmVFiFT9iMq/rBH/0sFddir
	 MKRLOetj1nUBz3lQCiUd9+1v6tMs8wfywQS8PtOtKK849V2jeMjkl0kvHmeirdohbw
	 M5z4EhLEOw18pnf4Yo0aZV2FNhDNGK7evBS1ryyVRKJLQfVDM8KJj+SsR1MIx5W2Nl
	 lyhg+p4pleQSSVTvMXuvPgWrjlDU9HQx8sRki8J3oFQOOmfi3v5hg6lAAr8TPyeYvs
	 xOT/dt4qTIqXw==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 93943198003A;
	Sun, 20 Dec 2026 08:42:28 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Sun, 20 Dec 2026 08:42:28 -0500
X-ME-Sender: <xms:Qtsna_9EmSF4fF29Mx7dyhktEXgQn2CXRar4K3t0ew72PjTkRa94XA>
    <xme:Qtsna2hO4ppXvdbq2vgUM5K8B2rQwaPIthQltBO2wKmESVQq5qSZfb9T4ogv-LJfG
    u6Sz57Q4M1PVaCBioxYKyADDQ32E8bI7wvIrN4dLiNXOYoyi5sL47fC>
X-ME-Proxy-Cause: dmFkZTFwvCTLXLARt73gwo5uaVxQjxLnmAYn9xGC7eCOjtjT0MOT99BQPWqdNWrx283klB
    /Z4NeRnvWzu5WnQGRUJWoVd8AzmnI7zvAFfJDgNVudbQenW9ymdNbf29hS88nQKLqVqtfN
    +/nyP97KAsmnwZgqMwWjalc7g0EhR4lUl9BuGq4IWizBRt3Rup4Jp5vxGvnM50svEl1xVl
    8CoHhftAuC7MgpZ9ecIhwZAoCElXLuft7rfGlrutmtWIKncYcOcJzw1ZNZTRH59Mv5F8sv
    4PbxeyrshVCh16iFRBNv4j+DXsYM4waxXYMzK8sWCQUA6jmrkH9CR1uWHLe3mu7/fhMwNp
    dcoB660gAeisJzWiVv/rmNGmaZiiaYN+INvl4XR9tzZJohYpuSdXIoO6EmKxMTwOAjctss
    ihFKtEW4g1okQl/xPiBOEJ56U6Z0ED4e3XnzR2jf6ZMx/4KD9+BCc1nOHJYuXpCEaEQ9kT
    uTQiGMSiIHkBb/N0CIZpTP0bGT4QVmcM7y19ZTNi122xaUPIq3TKKy3DvrFVP3S5HIREeF
    jPP8/KBrqZe+vCUlOpLYmLqCcbm25ynXDN3mJj6dlf10QJ5ljcKE0LP5bSOJhVl9NbuEH6
    gQNASOEYXsbOxl72wlCI6iHuTs1Aqcw2Ak6++0n2zcKltSnhSOrRauCC6tSQ
X-ME-Proxy: <xmx:RNsnayj9wVdmyedU2XqhGr_I7mEf7WW7D3euO-maXS7Vd0EHmZ3AeA>
    <xmx:RNsna7PKXHqplTqcSCXf4SNR-FxSErTQcL1qR3SrbLzaj5vPVOZbKw>
    <xmx:RNsna1riHRhuEOFi_2gd9eoqkF3Jt1h1jVZCaumsPlsSuk8gE-Ppfw>
    <xmx:RNsna17Chjc1GeEnURwFpS4r8rsGOnNKi7R817Gmh2KmzaxNcOjxsA>
    <xmx:RNsna7h592AFOgjEw56uzh5PuzegdIvtPeqQttpwXTcFZ4B9dUhmgi_Q>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 340132F8005B; Sun, 20 Dec 2026 08:42:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A9rwlJH2_tBo
Date: Sun, 20 Dec 2026 14:41:54 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 linux-mips@vger.kernel.org
Message-Id: <11038e80-dd14-4341-ad59-475ede310522@app.fastmail.com>
In-Reply-To: <d08fad4b-3315-4d8c-b511-09ba52df352d@lunn.ch>
References: <20261218180147.6721-1-kaloz@kernel.org>
 <20261218180147.6721-13-kaloz@kernel.org>
 <d08fad4b-3315-4d8c-b511-09ba52df352d@lunn.ch>
Subject: Re: [PATCH net-next v4 12/14] net: sgi: ioc3-eth: bound MDIO waits, scan for
 the PHY only in probe
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Andrew,

On Sun, Dec 20, 2026, at 14:05, Andrew Lunn wrote:
> On Fri, Dec 18, 2026 at 07:01:45PM +0100, Imre Kaloz wrote:
>> ioc3_error() and ioc3_timeout() rescan for the PHY. On an SGI Fuel
>> without this change, a reset spun with IRQs off for the 2 s an MII busy
>> bit was forced, and with no PHY answering, phy_id -1 reached the link
>> timer.
>> 
>> Keep the probe's PHY and bound the waits.
>> 
>> Discovered by an AI code review agent. The busy bit and the missing PHY
>> were faked by a modified kernel; with this change, the longest MDIO
>> spin was under 5 ms and the PHY was kept.
>
> Since you have the hardware, it might be better to port to
> phylink. The very old mii code is deprecated.

Happy to do that, but  first I would like to get this series landed, though.
Every round so far has turned up yet another old issue that has been sitting
in this driver for many years, and I would rather get through those fixes before
replacing the link handling underneath them. Once they have settled, the
phylink conversion will follow as its own series.


Thanks,
Imre
