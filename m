Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953333;
	b=3BhCk1ixZTshSkvtt/+4Zv+XKjQwHuowVOp95m/22dS3Htanli6FBSfUDOic8B1aXQT6
	 FE7L4n6poOLeVEvjcf4ZEOM9+xqvwDvZeZeCkulr0pkWK5z+YR3slHdxQIZWPWLa28pGZ
	 naEgR9KJbicFrypnFfnwB68cUdFthdKs/hyj4x1Ys9fU4VKuhM4+SUnnTdF8Fh2wJ4TwB
	 pdCWn3esFtcvxu+XJx/ECn69SqfF0OA9QgXC38KXpnY1B8UPVeQaLjGYTqHZTzOmXcCMx
	 M3Q6AP4jGte8QlMY4nRrjzlLT2d0+xGQy11ZG+CulRaen3foTcnWA5EWgzBleJ0NqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953333;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mjnHlASTYhvMD+i/cTt6PBLizIuPTzRpt2LCk+dSWe8=;
	b=Auo9awFvlGkcmRPG+yAdcS1x4ChkncX4qX676K+PLZ+pTkQ6ywNRB/uwEqEHxGRgDJhn
	 yXzsi2T0kwu6bb59r5SyVCg6pyO8RpBZocMZWRE/ag3TEHfM5rrddP6f2wnO/bZSpQU3t
	 ajd5yF7AaG2hlmrks/ZsxvPUiqNAbHSKwai8OeKKe2LBL+KNEIh3K28PdP6Py8o9awtBm
	 7/d7Pq/HRf5n4DooQ9i7WxRhFgTZXH7eRJlrOrAZDr8gthPxWGIu5n3QZWtOSHvu+MnBy
	 2rnFvZspSfLB2fjjMEAiNqZ+X/NomIr9PR7rWxM7WP6wdIvEUfXJ6DgtOXbKSngHo0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9piiKEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC06606A327;
	Fri, 11 Dec 2026 01:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9piiKEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 156E21F0092B;
	Fri, 11 Dec 2026 01:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953333;
	bh=mjnHlASTYhvMD+i/cTt6PBLizIuPTzRpt2LCk+dSWe8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M9piiKEFfDeltujml5xZBU/jxoGiCgQpffV0skoi/g1EceFmlTlo94XgGxtd8mC0H
	 KVweUL2PYnQ9KuBsFi2c2eK4RiQVHTtfyoFeueU4+J+W/BJW05EcBr1ynsgY+nX85c
	 VGDgqlk9Yh4uePoAVaP5lwOeaM1ljlhGc4WC6VSJyHpnUy7BYbXNmP4VS9LDPA1O8F
	 f9JiWJ/yestyoRp+F1t5Xmf6U0xtQcZ1bAa+9o8gD3/ajD/5kLjXqmw5jHOBfE94CG
	 /Hh6MyKGmeSfAVccjBAmEnBTbqiZDk9OIClTBU7wsrac+z0g3h9RUXN6BQhaBnifC2
	 VgY+JlYHpJqKA==
Date: Thu, 10 Dec 2026 19:42:11 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-mips@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, Alban Bedel <albeu@free.fr>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Antony Pavlov <antonynpavlov@gmail.com>
Subject: Re: [PATCH v6 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Message-ID: <179695333124.110117.2795360378371511535.robh@kernel.org>
References: <20261208232309.156415-1-rosenp@gmail.com>
 <20261208232309.156415-5-rosenp@gmail.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208232309.156415-5-rosenp@gmail.com>


On Tue, 08 Dec 2026 15:23:06 -0800, Rosen Penev wrote:
> ATH79_CLK_END only counts the clocks for the driver. No device tree uses
> it and it is not part of the ABI, and it would have to change whenever
> a clock is added. Drop it.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  include/dt-bindings/clock/ath79-clk.h | 2 --
>  1 file changed, 2 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

