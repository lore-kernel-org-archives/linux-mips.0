Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782524;
	b=xQsHYPAyvI55b0fBiV3lHxl2/2eG5luBM6l8fseXHdqvEMywqELXpwfJuYTWTRV6qgqV
	 sA0W1gytt7uC0Jpli8ixWqmmIiQHzpbk8G2mTM1qKHdSsxhZ08mPDsxX+3kbHkyL1oTCj
	 inKegqIVruHNcoVftUBs2DleHjS/5dm9r62Y9dBUqqJlp+Lo2mTK3qC8Z0IN6hfnqCSi0
	 KOYUtI122nSENtuCUdHL2yh6O15Np0/tLOyAhxfmeLGaCNI2DTPp+lcwfN/90fU+6FU5f
	 fOiUOjmtBagTr245lu+rNXc3Z3HRwaYZ3SazwHQql2ymf3rNTTIWC28DAeYyRGkTYiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782524;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=usGnvPmVZvCu/m9x+sOvSGJcxP+JHdsXLPKCuxwtwy4=;
	b=Zc8ngdvmbuxgf3PZLUKHzn6lrjFa5VYqWBHGhHVtFFqxnxvhfC2iCEZm2due+xsx/mun
	 A/D0DX8YuHMeB4eB3UKiFho5udaqW5MCLhuHngQ8uM8vIBq9wOgwB9g3VuQKyyImPlddM
	 niTTAY4ACGm88foSSsayLxtemL/mwnUrrL9E99+e7e6Mvn0MM4TUH22aPVJvoaICELrdE
	 KTvQcgrMh9yh+GgWefBHxSFcFNTrxgm0CZHr6FM0xMvrxLb3Pubz4qF6HE3r13wPMOeYy
	 8ZOctgVKNOoMCqaYo1sJHc1BbRmG24ZQemqwxr/iKKLybUWyc4Nii+EV4PDF7rLDjGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNHYIy6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3C1606A31A;
	Sun, 20 Dec 2026 16:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNHYIy6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8F091F000D9;
	Sun, 20 Dec 2026 16:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782524;
	bh=usGnvPmVZvCu/m9x+sOvSGJcxP+JHdsXLPKCuxwtwy4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gNHYIy6kpqqPAJnnUnVp9EzuOllgkpmArghaLK/BUgLJ0wCSWp/BaoLjmqujRJ8a2
	 SNZilLQ7gEioD8idY9aDHBXgm2HzyF7/HHpRkX+WXf1xoipScKI8dppY0j2nHig9t+
	 zTf4bCGXHfULN8Pdi+oPrxWlFyJSoNVWxdyCaA+xzcapi1O3+6N5GjqvHYGS/hy5Zp
	 rP8vgc/JjMI4H3UMcrhAhzbDJ6G9BtZ7tMBYa7NYbN9BBEWLtrs5PuzACXwZtxUqt6
	 lkp7wR52rDh9naxE5reMBvLcJxYEj1akEFitYmuMW5A4Ov+BkkE7a9lu6rIO3YhHtd
	 9IEQQrHXQVaAA==
Date: Sun, 20 Dec 2026 08:02:03 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Imre Kaloz <kaloz@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 linux-mips@vger.kernel.org
Subject: Re: [PATCH net-next v4 00/14] net: sgi: ioc3-eth: error reset,
 locking and DMA fixes
Message-ID: <20261220080203.6892aec0@kernel.org>
In-Reply-To: <20261218180147.6721-1-kaloz@kernel.org>
References: <20261218180147.6721-1-kaloz@kernel.org>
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

On Fri, 18 Dec 2026 19:01:33 +0100 Imre Kaloz wrote:
> When the reset in the error interrupt fails to allocate RX buffers, the
> handler goes on to process TX completions on the emptied ring (1), the
> old RX buffers are freed again at close (2), and the queue keeps
> feeding the dead TX ring (9).

Looks like there's a conversation going on and I need to wrap up our PR
Please resend after the merge window.
Well, I say please resend, I still find this a terrible waste of time.
Wish the retro computing people would ideally take some responsibility
for the burnout you cause.
