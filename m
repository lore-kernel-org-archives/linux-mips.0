Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617861;
	b=F07yE8L59eFCuL9O6mu1JDlqMSQR+ZAlII5Ue23wR3J9cosCMU8gzGokxPZbFcQIMyrR
	 NKNsyUwuVbCQXOp0+NSJ/RfLfb6EAdlU1z6aXerQlqKaou0R4g+2umbKEv1IWvPdZf+Sb
	 CQ0AsUS2U128hMxlARaT7hC/KnoLTfDWKkGTLUv4vZ+ETBGVZKgUxGyxUZyH4sbWaqUHn
	 yu5IfKLCLEHhaXiuer11RRsCQ97vWeX2LpOe3acBpgnXCkDmC6n2WBskYacezRJGk5WzM
	 2HlaXEi0bOSuvaLXTebsV5somcAO9Yi0xlJutMXyua9diPAtcEW90M77ZmR43PN445A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iuLadr/geF4x0stTcKjPyy2WtdHKDjf+Ll8CAf5uT4U=;
	b=un2IjjXhxYytdwYedSgWDRs3Zaw1ew/Dau1Z1HTcsgr5C9azJJmjfGGbgFCQiR/5QFqn
	 OcgY1j4FqLRzhjF99/xCxONCvN7I9TMFsWaFE+VJJKfHNEWQT6f0GXyHLlgKXjlNx29ih
	 urh28Nt/ZJlnm6Zqc0Wf/Wo6uCPmbYlAtVYpas/pVuQYic0bG3M0CTQICm9bRSx2rq+di
	 2tE4ij3SoRKUD0JXtf2yTi7AMyAQqZ+E4YXumsXdAuYxGLyjzxVW7Zw0MyocC+yua+tMG
	 pIOeS2lqJ+yZ9hVz834IaF+EloN7XIOltUJ3YJPH9+V+BsJL9kJz9S+wcIF50vuuRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=et8a0YfI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD9D606A32E;
	Fri, 18 Dec 2026 18:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=et8a0YfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052491F000D9;
	Fri, 18 Dec 2026 18:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617861;
	bh=iuLadr/geF4x0stTcKjPyy2WtdHKDjf+Ll8CAf5uT4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=et8a0YfI+RiRVupMmSG9FlZtkRyhRO/+LMpNtn0d6xCsf4cU7IAOfzDDebZ7Bdv4/
	 FLUxxsPwLhHIi7TLDB15SSkshdavPXYuyhE6SX57WucCh1o6vDBXZV7q1mijh/7Z2y
	 C0xW7WXz5IiKoo16C6MyGZCvTlyx1JRKYTrmHu2IQ/H/0Ih8Q5j3Hou/5PsXyL7/Xq
	 FxKwBKM/zMXj78Rb2B4/OqicLzCv5QLn2LennhqdKrQE4AN1BOJVFplGv1vWbI1WNc
	 SXUTOOaMGeGNqGtLAeZdIBnKDT9fbBolBSippZi0SrXZs4zQ6F13nwWK5jilFVFryB
	 kOXQP3bYdUp4g==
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
Subject: Re: [PATCH net-next v3 06/13] net: sgi: ioc3-eth: do not wait for the link timer in ioc3_init
Date: Fri, 18 Dec 2026 19:17:20 +0100
Message-ID: <20261218181726.27496-4-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179690360600.3148.3058134114461204884@kernel.org>
References: <20261207115005.32526-7-kaloz@kernel.org> <179690360600.3148.3058134114461204884@kernel.org>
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

v4 drops the Cc: stable tags from the series, so there is no backport
to order. 5/14 comes before this patch in the series.


Thanks,
Imre
