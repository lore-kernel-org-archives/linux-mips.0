Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000287;
	b=tADFIzvyF72hAQtgOyHR6KH87rYchwmXnJssKyYifsVb5qra4ADUuQH4BnCXrcsEBMwf
	 rrgAeekjDugwYPgCtwDzg/TEKmz5iFXKRemSKwczBlh6Lw274PZMsIwsHX817ewIUp95+
	 6oLykgvmPKltHu91A0Gnm2OilqnzT7W3v8uujqATyItnUlQ3/Cg4NEeqHL+JzMMiJhHk5
	 oDwTfk1pDg0UuxSFwcKAHhwbDc9GSN5kbojcPCu3PlEITrkXd9SiIs7cIni9+FSGuGzQs
	 af9PC7V9NVRYnXNZxvrqWoDL5TP+aaL8YxGmjeIXNnKkbQ5ycYTGGEzJ3a+von88J4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000287;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nk/TdbevO3vws3wCQXbf93dN9vAo/S+JPEeh0c6VFN4=;
	b=jUpnxwzI7joiXj/eASMHIJbwC+4+0E+2h/0qFkogCxd4W20FKusOp/+YY9HpIv+z7W2H
	 /cb49EO6hljhgs3waOdY30a2Wp8oKOgpuoA7cYzsGXS3dKQU7POWADioUHiFkszN9qbqp
	 B5O4vhCDjLyOEnMofgPVJ3UM3dKpPvy332gfuRHBJqhLlndt/HByWpU/YkXzej/qLV3W5
	 oG/KgjGBN5AClblRaca1twjS6VGzgmYGh8s4zMlLTOF3JyLGIn2KoyGgtqVJDqvayjvNq
	 tP7bP20SgB2gFXow+o08Evy4eKPgRXyEtkMpyBAODwKEAdsXIB9tl2LWNn4fjrr62pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837EF606A31A;
	Fri, 11 Dec 2026 14:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 458FD100417; Fri, 11 Dec 2026 15:44:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id B4118C07CF; Fri, 11 Dec 2026 15:44:27 +0100 (CET)
Date: Fri, 11 Dec 2026 15:44:27 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	linux-mips@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: eyeq: add EyeQ6H I2C clocks
Message-ID: <axwMSxWONnvGcXwD@alpha.franken.de>
References: <20261127-b4-eyeq6h-i2c-v1-0-d3232984fe83@bootlin.com>
 <20261127-b4-eyeq6h-i2c-v1-3-d3232984fe83@bootlin.com>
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
In-Reply-To: <20261127-b4-eyeq6h-i2c-v1-3-d3232984fe83@bootlin.com>

On Fri, Nov 27, 2026 at 05:09:51PM +0100, Gregory CLEMENT wrote:
> Add the EyeQ6H I2C serial and peripheral clocks. The I2C controllers
> need these clocks.
> 
> Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
> ---
>  drivers/clk/clk-eyeq.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/clk-eyeq.c b/drivers/clk/clk-eyeq.c
> index ae0faee316890..712824d6bb1b3 100644
> --- a/drivers/clk/clk-eyeq.c
> +++ b/drivers/clk/clk-eyeq.c
> @@ -828,7 +828,10 @@ static const struct eqc_match_data eqc_eyeq6h_west_match_data = {
>  };
>  
>  static const struct eqc_clock eqc_eyeq6h_east_clks[] = {
> -	PLL_FRACG(0, PARENT_BY_FWNAME, "pll-east", "ref", 0x074),
> +	PLL_FRACG(EQ6HC_EAST_PLL, PARENT_BY_FWNAME, "pll-east", "ref", 0x074),
> +
> +	FF(EQ6HC_EAST_PER_OCC, EQ6HC_EAST_PLL, "east-per-occ", NULL, 1, 10),
> +	FF(EQ6HC_EAST_I2C_SER, EQ6HC_EAST_PLL, "east-i2c-ser", NULL, 1, 40),
>  };
>  
>  static const struct eqc_match_data eqc_eyeq6h_east_match_data = {
> @@ -1237,6 +1240,7 @@ static const struct eqc_clock eqc_eyeq6h_west_early_clks[] = {
>  
>  	FF(EQ6HC_WEST_PER_OCC, EQ6HC_WEST_PLL_PER, "west-per-occ", NULL, 1, 10),
>  	FF(EQ6HC_WEST_PER_UART, EQ6HC_WEST_PER_OCC, "west-per-uart", NULL, 1, 1),
> +	FF(EQ6HC_WEST_I2C_SER, EQ6HC_WEST_PLL_PER, "west-i2c-ser", NULL, 1, 40),
>  };
>  
>  static const struct eqc_early_match_data eqc_eyeq6h_west_early_match_data __initconst = {
> 
> -- 
> 2.53.0

If I get an acked-by from CLK People, I'll pick this series up for mips-next.

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
