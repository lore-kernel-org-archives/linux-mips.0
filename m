Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744578;
	b=SXW0wQN2PSxpl4XXoR/yzZUNe1kpUdceC0NH4YP/cJ8fmMFHOQMxcn4U+1544EXEajvV
	 i8H21VuoBCvpoXCYf5pfBGvkJIJYVikpxATggusP7OdD3cqYzRwMg81Puzvw5SyGdjKpU
	 0QI0V92LUgmwAEvwpoz7uwSRKdVTJ/Tm6JNXF+EmWddGkqeDLMOUXJbm5d5MmkcsRsJs4
	 28llN87dXon0GbkBOdHtHoiEds1INGJ8D2Igan08ARvNNHfTQ8RXkYDczwATQfZcwVJzY
	 /i3zmpTCja7rS6wAW2XuFsVQ+O2n5Y/zED5nGoFCOISnEMRi0SVmKM3kbwh52EmBP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eXmZtZoKXWb6WOAvX607UMFP5/kTc15uBFb5jeZXSJw=;
	b=csH/31yiK6L8UABL1PIRkx50+tlVQDWDDlnPvLMYIRNgDOcZahIbL06ieLpEA7vEtgZr
	 BA32SP502ZTvZYP0k/yRYYmO62xNHeIjLT4O2BQN3IfwHwSVGSWmJEsfytrFFdAPdji94
	 zER+7eFvJmcrkYGMS/sre/+/KamL4AmUzzTRnBPnizIgC8b8X/zfkpo0A0k6CfrTymAmY
	 kwe69OWqyWaq82wa+0VTOBopuEnpCM12s59P/tuDk4/SQSjo/HaGMxxk55RIcrrf4DzNe
	 csCZEpwcFtc9zlHTYeeBs+heq8Ts25OnV3dE4E+jRyPcKlxVXoQ2bSbdZl/yeCXjGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrH0G0O0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AE5606A330;
	Tue,  8 Dec 2026 15:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrH0G0O0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C094C1F00A11;
	Tue,  8 Dec 2026 15:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744578;
	bh=eXmZtZoKXWb6WOAvX607UMFP5/kTc15uBFb5jeZXSJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MrH0G0O0LHlpwN6+pr3nrWjwXU5oYG6RAN1vRyH4btRnqDgyTc2LtMrnkeaSHaYs7
	 DtmXqP6/RmbdN1hJKaKiztTobk5H3Tr0dUv7P66HMzxPj3/pcBOLRbwKbNxo3tG1zU
	 I0j9tIVJtGyIh44RQ8SydVtKydDu43T1qT1nngHUIbNkcgnhh3x9TS0sHwR7M3zPzY
	 lgSgawAb/jW7XB+7A2cplOR7U/DbclCEwVkqiR7QNSACihiUNk6xiKRQMBt6GqwETK
	 Zn1SFXijEhgneVswcU89jpSUpcy8QIu8Ld6JsqxbT95jXJLoQfioI0qHmOJUur4YQq
	 FRJICLzypvvlg==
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
Subject: Re: [PATCH net-next v3 1/2] net: sgi: ioc3-eth: apply the DMA attributes only to 64-bit addresses
Date: Tue,  8 Dec 2026 16:42:51 +0100
Message-ID: <20261208154252.25776-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208145207.540119-1-horms@kernel.org>
References: <20261128155146.2836-2-kaloz@kernel.org> <20261208145207.540119-1-horms@kernel.org>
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

On Tue, Dec 08, 2026 at 02:52:06PM +0000, Simon Horman wrote:
> [Severity: Low]
> This isn't a bug introduced by this patch, but the TX completion path
> seems to unmap with a handle that dma_map_single() never returned.

This one is already fixed: patch 11 of the ioc3-eth fixes series I
posted yesterday [1] keeps the dma_map_single() handles and unmaps
those, in ioc3_tx() and ioc3_clean_tx_ring().

> [Severity: Medium]
> For a 32-bit direct window address, does this leave the RX path with no
> source of the Bridge barrier attribute at all?

This patch does what ioc3-eth can do with a window address, which has
no room for attributes. In-tree, IP27 and IP30 always get 64-bit
addresses, so nothing changes for them. For the window, the barrier is
a per-slot Bridge setting: the next version of the IP35 series sets
BARRIER in Device(x) for the IOC3 slot, so this patch needs no change
for it.

> [Severity: High]
> This is a pre-existing issue, but since this patch touches ioc3_init():
> can the timer_delete_sync() at the top of ioc3_init() deadlock?

Also already fixed: patch 6 of the same series [1] removes that call.
The timer is armed only in ndo_open, and ioc3_init() no longer waits
for it.

[1] https://lore.kernel.org/r/20261207115005.32526-1-kaloz@kernel.org


Thanks,

Imre
