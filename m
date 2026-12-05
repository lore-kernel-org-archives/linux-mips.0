Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469554;
	b=4CU5pSiXbzM3V61fTKBGAJQEmoxy8gZbnFDw2iNv4XaG8DA1LpAcdbdv1gb6fwdgk6zx
	 vo/Hd+wgmK58LsjmBnMbkIGAQywU+q9uziCcTq0yWjQ0ZJq0Q8kqzFhIVbY1zaqrqZ7AO
	 j5gJHi5wxAxYqHPW669cCnArwrhvtE/O/ZBiBoP+LAAb+pJ9uYowsDQoAzzw/cIzCVK4A
	 o1qY+mFdGeC733d1HofaCm7n22vAc5Y7Pz7U9HyRV8mpGFww6TojvkVxot8Jc9wGO0bnh
	 R1r/YeG6n96S1VgdxJd0fIPrrqAp//h8OARM/voFyraSkYrUh+yae61gLvtvcFyFFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469554;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4LMTe6AYyDQxZuaxy4SqZgLq4tmKKiLtlC5GEAm4Ujg=;
	b=FKpS0jvqkjbSKmSW52HSrnZD/2cR7x37HtMM4XqgDJEWgMtCsBFZC4Tt/nhDAp8KrsmL
	 CNb3WuXVoT8wwK1GYHX3ZWyXsjEfIZEUtJ/qT4xhRrKryWSXIjnFWjohY00pWa6XNDndm
	 keOAZG48wnj2mPejI8R1siKlJGfchqBJ+RNsJImdapaqFfc0Ce5ue8xxRIF2WoTDhouhl
	 VWnTQVOlB3nrx3KU7s7QlXT9qLzsxqihQUCMMHBQSTG9ggtZuNym/yMa9hdtQrI1i74Dm
	 iksz2mGIvehwdGXShq3/deByH68SlSDSmYehBDZL5DqFGt4swN9DqCia1Jy0WK4dGjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C185A606A322
	for <linux-mips@vger.kernel.org>; Sat,  5 Dec 2026 11:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C185A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id A71CD100453; Sat,  5 Dec 2026 12:19:11 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 21281C0193; Sat,  5 Dec 2026 11:29:23 +0100 (CET)
Date: Sat, 5 Dec 2026 11:29:23 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Arnd Bergmann <arnd@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH] mips: txx9: drop linux/gpio.h inclusion
Message-ID: <axPng7ivVQVX3IJk@alpha.franken.de>
References: <20261124143432.3234864-1-arnd@kernel.org>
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
In-Reply-To: <20261124143432.3234864-1-arnd@kernel.org>

On Tue, Nov 24, 2026 at 03:34:26PM +0100, Arnd Bergmann wrote:
> From: Arnd Bergmann <arnd@arndb.de>
> 
> This header is going away soon, so include the appropriate one instead.
> The legacy interface is no longer needed since the conversion to a
> lookup table, but the consumer interface is still used.
> 
> Fixes: 0caeacb11691 ("MIPS: TXX9: rbtx4927: Use GPIO lookup table for SIO DTR")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>
> --
> This was previously part of the patch to remove the header,
> but we ended up splitting that up again.
> ---
>  arch/mips/txx9/rbtx4927/setup.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/mips/txx9/rbtx4927/setup.c b/arch/mips/txx9/rbtx4927/setup.c
> index 223889c03186..fdbe2bd87979 100644
> --- a/arch/mips/txx9/rbtx4927/setup.c
> +++ b/arch/mips/txx9/rbtx4927/setup.c
> @@ -48,7 +48,7 @@
>  #include <linux/ioport.h>
>  #include <linux/platform_device.h>
>  #include <linux/delay.h>
> -#include <linux/gpio.h>
> +#include <linux/gpio/consumer.h>
>  #include <linux/gpio/machine.h>
>  #include <linux/leds.h>
>  #include <asm/io.h>
> -- 
> 2.53.0

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
