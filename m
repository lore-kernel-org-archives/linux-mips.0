Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620226;
	b=erNht4du88kvApKbLG+fUa/5FfPO2aSGkx/OHEI8j6VaBqH/HMESav9gnnUPA/LHJZ7m
	 Pcag+93H7xO2OoM3GFUjofcCOYwh14f+Pt7scasdrYRwBxx7lu7FsBGsHpuG7T8wb4RuH
	 JFqS54KAvgwQeU+Nod4xyON6lxubTf/GvS6VnLx5VTu1DLx1E991k9fVgcUShz2sGeUls
	 KKZ/zsbJ956G1ejR4MV/5HUoIhpfzbIEgve3jbkAzx9mRku8IfnhtX64Yn/yKi7wwelVp
	 IEeLSGR0aN3OyfjTSzw+WplMiEXsHsaC2ZiAMTF4joVXST6crV7YIuSKu01m2CagrLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620226;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bQfu2CcuM3eMKtQA82GXMIblBYzwArrcY4EpUMOSBzE=;
	b=a5EWMSS/Aqb4MjoCbyEGde5XntphBnz882+ZHqJDwtTv1KMC2i794bcjQ1XYHu+5iigi
	 Y3+XmGTDNk1gMaLa5FNbeJpKyGAsKOMvoEEWfRRHMMc4PupL79yie8aiFj7YvBeeuboj4
	 B/NMf+S0ZLZd8AXm90UC+7O+UL7Ut+L1/2WG14AZLljKnn0c+IlG8moZpaNPAOZVEo0jx
	 ygYMsCcdHpeFd5herXDppFdrsRnCBfg/6qg1u6WLHDpcziTZ2BHyOvPmr3Rwluccs2bnU
	 pCZj9M4WecREAQ8Z5n0DwoMO4WBHzGFVrwHdFmHg9uY2tV7fypiYc3ZljC/zIsdB7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdHMkdw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A51606A31F;
	Wed, 30 Dec 2026 08:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdHMkdw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7021F000D9;
	Wed, 30 Dec 2026 08:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620225;
	bh=bQfu2CcuM3eMKtQA82GXMIblBYzwArrcY4EpUMOSBzE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PdHMkdw+esB3m0L9Uc8b4RlRma8ymOr95sJs1K/ke9xSAz6fR28PvdBXe5/hMQ6Wk
	 ynSytxsY5BjQuDiQwPu51X0i6Fn0Rt/UsfrESvglBkzb5OlZ4Ef6qJUXz+nU2s7yZb
	 Q9uIrUXD0DssWaBYDP46mAYrnrhMdsfl+MTYLZb0bwybt29s8xKKUw5ay8HxCA6okO
	 7z1+Qx1gq7VzkaaqWZO8CrJHFgNgmNP5u7kPI3dhSTpRZTGUceTUlUwlv0xX08cxJq
	 TCh1/xMAuWglz0QX1Xou3GPMotnlr7/rfSiZzjf0mBoggQmhKI7YPEqQm5UG8x9qrS
	 w3gTRKcurFqWw==
Date: Wed, 30 Dec 2026 09:43:40 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Paul Cercueil <paul@crapouillou.net>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, letux-kernel@openphoenux.org
Subject: Re: [PATCH v3 2/2] clk: ingenic: jz4780: fix indentation of constants
Message-ID: <20261230-famous-complex-shellfish-371d96@quoll>
References: <cover.1798553152.git.hns@goldelico.com>
 <f16407f365b732d1ec747f0cc88a32a4abb25862.1798553152.git.hns@goldelico.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <f16407f365b732d1ec747f0cc88a32a4abb25862.1798553152.git.hns@goldelico.com>

On Tue, Dec 29, 2026 at 03:05:53PM +0100, H. Nikolaus Schaller wrote:
> https://elixir.bootlin.com/linux/v7.4/source/drivers/clk/ingenic/jz4780-cgu.c
> 
> and
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/clk/ingenic/jz4780-cgu.c
> 
> show different alignment of constants for jz4780.
> 
> I've checked the actual source using 8-character tab stops, as specified by
> the Linux kernel coding style:
> 
> git show v7.4:drivers/clk/ingenic/jz4780-cgu.c | expand -t 8 | \
> 	awk '/^#define / { match($0, /^#define[[:space:]]+[^[:space:]]+[[:space:]]+/); printf "%2d %s\n", RLENGTH + 1, $0 }'
> 
> This reports that most values in upstream code start at column 41, whereas
> some start at column 33 or 49.
> 
> I.e. the indentation of constants for jz4780-cgu should be fixed in source
> code.
> 
> The patch adds the missing or removes extra tabs so that all clock definitions
> are consistently aligned at column 41.
> 
> So the misalignment is present in the upstream source, independently of how
> web frontends or text editors render it, and should be fixed.

I don't understand this explanation at all. Why would EVER website
representation matter? The indentation in the sources matters only.
Whatever you see via HTTPS is not relevant here.

Best regards,
Krzysztof

