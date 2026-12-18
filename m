Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617852;
	b=Ckyb7wyXWMRT27uBtx6+BmZnKOT/Ik54jevWP+ZXfafQAbVXcgiLsXNn2zD2AvTM4FYP
	 7UlXEpgtb78F0U85voft7RQO7zqWFA28dtC6u/attsNnU08EhynkUdJ7gKa9TSK10Zjq9
	 tHxjk7J2HzhQ7RGOrfKTiB4bE80YZWpR1sMifNPChYNoBFhtIb6DiDjLxpXhpV+pZVX1J
	 mPdm6lGCEgsUJJfnaEGWClW+nXpcTLtupiSMgnIef+pyo/b78e25cm77TsCnAT4jYybGY
	 SqW+7d+TbLiNEd8Ivx0HgmuVXX8JTqslnBru862ziYKD7wl9SDk0OKKoiFfEhDyKT3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jfg6nuRFz39/pAG8OqPTIDJ8tsj3j+VEa+TqaswAgDE=;
	b=NmDrIVugwgOcCeLc8E44AeY5a4XWeYlHxzhdtA5qbk2OQYexPz0BgROxG8Zr7mgC2ncO
	 l7S5wfWn3xoQND+PWNcub59gesD2z7K88gfnbZVwiXIx0FXhJvOcgxT8bLIwG5T2W46Y5
	 +gHtCTC8CL2WoaXV+vNtU9bAiwu0WgQiG9A9yAMsZ9dH2j/qm4Yd0fwoc1EYE89Deu31x
	 m3E9BPBTNXaxgVneBENm3/2MfK94ZEVsj852d/KDz+r3AatJocb1LZt5Pw8u+3EXTp7Pt
	 0AbqfqtXwT3RbsVcoMu/S2PwoUH4naUZJxypqQU1lyuku+uaFp3cZu69nekraGLGO/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqYWgNd8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D21606A32D;
	Fri, 18 Dec 2026 18:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FqYWgNd8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C6F1F000DB;
	Fri, 18 Dec 2026 18:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617851;
	bh=jfg6nuRFz39/pAG8OqPTIDJ8tsj3j+VEa+TqaswAgDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FqYWgNd8R7O7v5Qkjs+kBj8qL/n5WWfRn2rcWRG+Kwr/CF0WVohDkQ6xv66wkGppI
	 OnEuY9u/NI5yzTbpqek9t6uHjBooQTW46hUzX/MXE/RECXSHtbeOxs63kGQwXXOeVi
	 lnWmh2GICZlstRMA5cZQPw9dQ3kcq5P8xlVp2mOiidcRlv24f/W2a3rbCvPU5DC4SE
	 UsRqsRmT75eBWQqeI7W89a7WygqfIa5Tn9numlw380SgOKFjJWKAmWsA+0UcQ+LNBi
	 XDSDURo/Cj5MxhvolTCL4NPVPp1vxBFXaB06tJifIkFxADuxhcAQCu5vWkdYAEOEfM
	 RdGgpKJ05HF5A==
From: Imre Kaloz <kaloz@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH net-next v3 01/13] net: sgi: ioc3-eth: stop handling events after an error reset
Date: Fri, 18 Dec 2026 19:17:17 +0100
Message-ID: <20261218181726.27496-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179690360152.3148.11476494728374563548@kernel.org>
References: <20261207115005.32526-2-kaloz@kernel.org> <179690360152.3148.11476494728374563548@kernel.org>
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

> This covers the call that ran ioc3_error(). Is the next call to
> ioc3_interrupt() also covered?

Yes. EMCR_RST clears EISR. ioc3_error() and ioc3_timeout() reset the
chip in ioc3_init(), after ioc3_stop() and before the RX allocation,
so after a failed reset EISR reads 0 with EMCR and EIER off, and a
later call of the handler finds no event to dispatch. Any event that
latched in the window between the acknowledge and ioc3_stop() is
cleared by the same reset. On an SGI Fuel, an RX event latched before
a failed reset reads EISR 1 before the reset and 0 after it.

v4 notes this at the reset in ioc3_init().


Thanks,
Imre
