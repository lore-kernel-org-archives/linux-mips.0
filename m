Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878777;
	b=4IB1Y+CRU2//lgx/OOphlyYVeGi0aimBMn6nlqTQ8qnKD7kd8EeZsJaFh80//fIf+BID
	 i348gyNiyz3OwgAxVT6D1hQDHiZrH4I/1Xrr6Qh98uohFogSoow5YqlLgtDClcHQCMhut
	 u+57ZUB+UZbs7HPumsy5QPOeMMv72fSFQnVF2dWb81DLh/Dhoxl1rg0zH1NUL/R1hdRec
	 gg1VlHohS/RzcvNLsclwhksM1nAo6q7w+T/VURY5iyDS/t52l7q+8exmbWwAQ9F/BYgTu
	 P0glPvxXXgbpzsZ1DGd1CecuGV8+Zr1qHaIZUogj+Gm2I4zLE6mSA62eruv+D8gFRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878777;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3NDlr145B0wGop2+FGGo05EN7TU7ZrepMTktqreETq4=;
	b=3zEgtBa7Gznf488pMLJQmHRKUTer+ZQAxjyQRRAAoBdGLgN7Np9KeNdX1xuuKtizhhtW
	 S3OeONu8+N9MpmswfMFpxV6WcZb8jWPP7WZCeHS0owMBWYMsu+UpiGtY/LWGZdehp7JLn
	 no4JbBc8inlrsCechBixoaQmOnktWlciG+Y6Ymnba57vUPoXR0MIONKlTCn3uPSerxiLQ
	 YPXGNSCq7UXSq3FwYzwojouaxgqQvdve1fqgd2EYYBfKFc4aWrv9hQgu5gH5ombj45rDv
	 i4R4CGdSqWhOZuu9K37xiJ2UtZP6hRuAVvSTQLRrbN5zzYgAYp4OY8B81KImsXQfqLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOJbzyxw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21B5606A684;
	Sat,  2 Jan 2027 08:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOJbzyxw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20281F000C4;
	Sat,  2 Jan 2027 08:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798878777;
	bh=3NDlr145B0wGop2+FGGo05EN7TU7ZrepMTktqreETq4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LOJbzyxwzLJJ6NECbhTxfauadj6AJ+nxwn45/kEi0tBbLa0516q6xoh0WPXJlHwJZ
	 kY+qF9NCM/Nmr+Be/nWUmXfPOYY6jHq8168EgpPfoHrSa1uuzd6vm+7/I+H4ZYV+jY
	 OjhJFfyNbBVIUIUSZ1NdqEwv53OAgI04sMQxCzyObIDs77JwKtMzqOEUbbvm/rK3wF
	 9jduLFXJt+xl6ao3U7mYpZ0dH+NvH0tAJXUg0pVJbcy1OVwYkMfyibgnPNs7TS0VAC
	 K0y/EUHdxecQ9Olzw/hLCLV+KukKICXftxxhVZ3vSO9jNtDVS6iEh38Z8pidzS94Zv
	 9UaNW2v7omAAA==
Message-ID: <59188484-81c8-41ac-a2ba-a6967d93a11a@kernel.org>
Date: Sat, 2 Jan 2027 09:32:49 +0100
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] gpio: octeon: add CN73xx, CN78xx and CNF75xx support
To: Florian Lohoff <f@zz.de>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-mips@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261231155618.2201289-1-f@zz.de>
 <20261231155618.2201289-3-f@zz.de>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261231155618.2201289-3-f@zz.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 31/12/2026 16:56, Florian Lohoff wrote:
> @@ -98,6 +108,8 @@ static int octeon_gpio_probe(struct platform_device *pdev)
>  		return PTR_ERR(reg_base);
>  
>  	gpio->register_base = (u64)reg_base;
> +	gpio->contiguous = device_is_compatible(&pdev->dev,
> +						"cavium,octeon-7890-gpio");

Use match data, instead of placing compatibles in multiple places.

>  	pdev->dev.platform_data = chip;
>  	chip->label = "octeon-gpio";
>  	chip->parent = &pdev->dev;
> @@ -107,6 +119,9 @@ static int octeon_gpio_probe(struct platform_device *pdev)
>  	if (OCTEON_IS_MODEL(OCTEON_CN30XX) || OCTEON_IS_MODEL(OCTEON_CN31XX) ||
>  	    OCTEON_IS_MODEL(OCTEON_CN50XX))
>  		chip->ngpio = 24;
> +	else if (OCTEON_IS_MODEL(OCTEON_CN73XX) ||
> +		 OCTEON_IS_MODEL(OCTEON_CNF75XX))

And you have model here as well, so does it imply continuous mode?

> +		chip->ngpio = 32;
>  	else
>  		chip->ngpio = 20;
>  	chip->direction_input = octeon_gpio_dir_in;
> @@ -125,6 +140,9 @@ static const struct of_device_id octeon_gpio_match[] = {
>  	{
>  		.compatible = "cavium,octeon-3860-gpio",
>  	},
> +	{
> +		.compatible = "cavium,octeon-7890-gpio",
> +	},
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, octeon_gpio_match);


Best regards,
Krzysztof
