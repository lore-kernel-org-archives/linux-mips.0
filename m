Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617855;
	b=hArUj8H+m3exv5yBmlA/6/p4s9ywmeWIoY+8IEJo0uqN+sxAOTFuH1xvftGzqesXqBXa
	 hRn7EMGsk9uHAbmi/iox5/x6LwFNuydcOLtnWvpM9pFLkEBLcMbtFdCSPyntdW26kCimU
	 moNOyfZ0fvrmzVyBNr9dvgHfNymeVRBCQyLvC5yyqlDiyWQINgDOpnFhMkmAQOmMwRVQW
	 tJ33q9EW0XSVzQpK7eNvkZAe7vKt5oy+5BuWeBLXJRCKjbpN8YL+/SBlc21YJEjKEr2cY
	 YQc8J/xXcNWsM8UzwrY5IvaofmOLlxeWy9pyoB4h7EQuQ+jr8Ej9t5dLDL/PJHleB2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UewH1jHAZdwuAPVuGFc/meZPHMVRnF0BY29W2KidC8M=;
	b=njs/vwQKGW33F8zUblMnHHpa1otKcB9NudnV6Wcb3f0NAfRvpsWZ8/Bz9oK+4GsFHWh3
	 CrBKhvXhf6/0TrhuD2UVjtzdyJnqv3xk7p2UHYnLXpQlze//zkrCGip/TZFftOlfp2eJj
	 ajjd4nqVLxrPjShqiH/oaKWbIKHBGflaMxvGMa4Q6am5LbpuuHzFRZhLDjKqDo0QGWsYN
	 IBUZxFmFgv3xNuKkA3tWMMLeoZSmAnHR3aewgQ95Y5VpdVfnlaTwaDPXlK6InLjwOt+nS
	 rfVDN39fH37w7/Z5Q8iG50hdrWXPdu5aohs4jZzzm8Fcp2qLye39Xw/PffH+TwC2PQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HjY/7iTc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BDA606A32D;
	Fri, 18 Dec 2026 18:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjY/7iTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75BBB1F000DA;
	Fri, 18 Dec 2026 18:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617855;
	bh=UewH1jHAZdwuAPVuGFc/meZPHMVRnF0BY29W2KidC8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HjY/7iTcjkJPqZIl/qnR4NqZe9ksasH02UzhNrZWpBex2+7Q/hQ0x3kRSBib864pa
	 FVjHscaWysSjkjn+fIcYkIDT2q9hXl63cA6ywY6mZElFrEeJj2g1Xh6E9bdDntS/Ke
	 WVwHLoLY00L7NVdqydXoYgBY9NKjQv5pw2BWX/gV5x+8njc1AmstZF+u47R6ZE5hVU
	 4X08py2Eu85eNSvh633SYAFrbQIkf6qoJ6G5XNRv5unNNJUxC/emVxycs8LiNhNJ22
	 c5aRhKoFgprRCpjJi/ltIahD7Je1huxWEuRzNpL/AIUkG3V/RfjJrLYtnyhmSKZuL2
	 ZVzgl//s6tf3g==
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
Subject: Re: [PATCH net-next v3 02/13] net: sgi: ioc3-eth: free a partial RX ring when allocation fails
Date: Fri, 18 Dec 2026 19:17:18 +0100
Message-ID: <20261218181726.27496-2-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179690360256.3148.17408252430609280993@kernel.org>
References: <20261207115005.32526-3-kaloz@kernel.org> <179690360256.3148.17408252430609280993@kernel.org>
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

> Is the ring actually empty after this, or only empty by its indices?

Only by its indices, and that is enough: ioc3_rx() runs only for
EISR_RXTIMERINT, and after a failed reset EISR is 0, because the
EMCR_RST in ioc3_init() clears it and EMCR and EIER stay off (see my
reply to 1/13). ioc3_close() then frees nothing, since
ioc3_free_rx_bufs() leaves rx_ci equal to rx_pi, and the next
successful ioc3_alloc_rx_bufs() rewrites every slot, so the stale
rx_skbs[] entries are never read.


Thanks,
Imre
