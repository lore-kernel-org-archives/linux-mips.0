Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043463;
	b=OIgt8PDqhM8614VxFExBmwu5aDL7lyfHZ+z5nX3I2MJYaafOromEdWiwy1UdewAh7wNe
	 gzyucBY/tWdaH9KmtVnWeQdI9iCC7fVJ/2aEAPxhflvYcTjV/Q02hBhSHHwx+u97gA8Dy
	 tWJypW3Qk0gXvxD78GipKDAsD9oxsPJRhdcNH0J1GpIWz9fwvUKh0x/87Dob62zvbEWA+
	 tYT/VwiHMikV+W5yrfXxBCLIuuiMPZjsolqimK+1utybOP7x9BpOpYt4DebGwvWCzHXJF
	 8JS6YsnyVcX4W345B+wX3St1lLdrntk3o449CaGm0Lx7m6zjwxwcb5pWlE181VSKB4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
	b=zL2D+/5Yd1QmNrtXr3/XVATzRmdb8IG2hdfxwGSqU7soPQBBsYFADUzHPJ9l9GPUPF7m
	 CTWuv6FTJLz7jLRg8Ctgz5/dTSmCd/e6sHtUfnHpQuB0E5chA633IpT1NOwUA4eaHP/L3
	 rGY1bnZBeglnmUQBplmultauVSWp80xj9bxlkOdQVuLurmiy13YNKQHVeFT2nByDBmKXs
	 ctb6mG0IDN7IO9OoMn12n0ovzoKf2IaqV3cDI+5BpBfh5Mvl87VoK2cGDsjieyM3jz01F
	 l+EhxCqWKY1BzqgpnNlhqXmMt+x3OMoCX9VEIJ7GB43UP2BIpsx1s9TYuIY3RM6ZmRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="JptebYl/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6104606A320
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6104606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JptebYl/
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9215934a14cso85556586d6.0
        for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 04:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=djUr/XOilVetam6AmjoIQJ/NPkFNtIWXse69QkWs2eNsjwQZ5xFS8NT5DfPtIhhZkb
         XxM/0PSjqXsbdsxmqMg+qUDIlCfYZZExR3yCLbKoZ2CXoRr1W7WrF7eDCNUvZ+XZHZHd
         TW/NSpOhHBcQP9dcO94anStiCPOGrv+Pkpq6wwXwwwCvmggrUShp6/kqnNdMozu3q2N+
         4Wzye5v/Lhs4AJzAn8egx2RDi9yx55Y+JoX1k6nKZ9Dt5BcLLvfPQnU9GxggyMx1/JK1
         R2FPivdb2QUeB2DSy+zLn1IbEmzhsl/TZTRc920N95T8n3nnBoXXURgg5BxVhPCWuu3x
         YfMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=MYtDej+rc7HdDfcvh3elwyuZ5BlOH9nCp1KgoKRF5vM=;
        b=lonspZ4Hpr8jEm7hpHiJCSdTQHW/0hzhKXovUGyMpmpSkXtmZIyZZ5jGGtW4r0tR3l
         xa7STzno8vkxVC4eFXvNxAFVXCYnWsOgrJ1Nq/zWzrFAR5NqHNAM/MSP11E0pQ9s2gz+
         xo0InT7UG+JN+81Eh/HA8Octf3SI/YYAmWCnmDDZFCdV15DIAS5/L4HryYQeWEiR+rp+
         oS37u+FMnQcy2en2q4A7P8L2fVAXs2vFmYsX14NkYgoV78AicXAy9wsUO7+G/YLC5Kvy
         3MvCtszQVilYRKFQWv8fIDgRYzRHm6kC6Q0wRSE8GQEVWHRBCn/jtkR9scKsABpuErPf
         xujg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=JptebYl/XTDhJjd3q2knRs+p8l5QCYb/JfwwpUwHM1sFxcgSkoxicWIJA2cMU8xh9P
         g4fsNKOyPsfFkQCUl4NRNd+0CQj8WZ3uIgyEtgYjT8xnbPJ2ATgF3XU02OKKVsocJG3d
         wi6SjrcEM0J/URpoYgtkl2yx6Rfg3DD6XyE9txPrOyb5VtXnqoSh8n5GqYSvODFIXbWX
         K/3jAre3czitjokbtrtMF297ADqifVI/RTJJK/1iB5FsWayHP6IMVC1wKN0Cb/nQ+TZ3
         acGYsWxrLF7CkwPqcOqtDAwlx5+oe5p8r4SEVSTgao7laSfMqDEh3SfFVnNi72UoqeY3
         qoxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=mGRKI14I9hrhdKS/QTAyPHb4+fT8aBR/FVhk86lDdg3YxcHaJ9MmyINwW9fSkHSwG6
         5BWr2s2TrabvCtzbGa+2QsPAXSIxwqwJzcPgeV6wuhKRPe2hbNW0X3rvdYGXRUIWds5G
         b0whK444G25CxcsR+ejNVtsKc821B43wE76w7ySrcBv7LDWusDJdmHlXqmIWeQvkjZer
         73uvIUf01yKDqMHV6BVmO+vDK5Ba4mWjfV668xrG1ZefcDr8dOSijX1qohaonseFn5E0
         fFhcqTjA4LdH41qWSZqKC1ufsbjU4O5vsJBXm1QwOSAg6CKlLWEHxa1V/bhbzNnjeJa5
         9mpg==
X-Forwarded-Encrypted: i=1; AL+hErFDA2CY72ZTGapNvugaNxwVdfm2H67IGM1boKcEfDajDop1OggNV7WMqdHL1YCusWjZkMdt2bAvi2vc@vger.kernel.org
X-Gm-Message-State: APuU4Z86AmAv9pYDU2mOXRcofQXpjAR9QiHTnxHC0QtjMMStUX2YNUZR
	/YzHsscFZPZlty4CH2uFy9GJeCvO77uxI7QDGg75yYROJHZbEOVrMjg91ZO316zzj4p+bth2Fdo
	4x0NMSpYgFkJn3XLs73UWvVMr7Lwfnv5rdqtt81lthg==
X-Gm-Gg: AZFdTZcoHh/UPy6khQ1pzoq3QU8q8oxmcqfhmLk/Mlvgd2zaqZ1hYgrp/Jz8WZ/pxPd
	uPveMVeeoEb6eVYdxzFO8nG5Mfq86iedhBSOt1P+nIm4uDr0qXhGPA0Op0r2VaRVEDF375mhasb
	pHQLjurh/I6oszRNw8U6gtoCBrORAO/aSDVq3R7xW1f8Nz0weSs59nJXRmA1VJPwUfB+l574DRm
	/hVGfwGa3DgEr2kiMS6VmF/sbtLH0EOzjadMSJ/zUh2UYWexPvczzsGtGFSneJIJBhwziuz9Hvz
	TYZ6uwwLR+Nl85XqLrZRBAszdgDmN1RQ/eSctBAPiNSyNCmhcQXFJgYvG/7AyjiIG7ycK4hAXLr
	Se4wkzxT5wzHnPOUL93NRNWkWLDS5cdmxmH/YsizQoLz0WoXh6H+/+DbZXUswrAUN1stkv0Mosi
	ZS4lumkj7MMwhwo9WZzP9WS+elKUHi04s=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset="UTF-8"

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.
