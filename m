Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141945;
	b=QkfNVXW65PKA68J589JoA0bwh2OLhJ9jMfr0Ah2wso/br3d0lwmGEmcQZl9Tp8868kAa
	 mBvErh0Q6QAWkVGTRVcsqD5oaloJhXCHicxGtGhVsUoZ3ByPrbx+Q+g1Rg7/w7Q91s1xk
	 n4WX9oaH3/qA8jemvGMK4pxTcEt64YuDSnsGMZB8E2N4qom2I4bbgTI7s4y8lB9T4YZ17
	 zTGMdL+nVm9zwuE2XKNCuXhB0YnhXAW/Taiqw2UYh8iCn7NBiOrRqAkg5YIc48PB3mUgF
	 8xZBPrVrv6adpJhGEKYPqqSKd3JeEB2BmwAIqQ3PlyZb4TLBT7Y99zkRBBaaqRXwptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
	b=V+V1x0QSwvi7RLijVvos20C1tJpenDM1TDfUKfnWQwuDffdOesnwE1PCq6Qz+SqHdqr+
	 S2Gl//1UIbkcyu2d/Xln+ubwD7W3hGs9AqxVO180sPYsVg3GVmPHwfVOX2FTH0nVQgMqi
	 88WfJQxXxEIV0oatTBrRstdoqDegvuUwhRGQsWqUQepKY5dUN/8ceXSPTl4LZjQ60f3RP
	 1SRNAF0aGEbPaInd02SIcyLiK6OGArHQRekuhVjc/njduZoKQ703NHm3adwdPFfdrOZEp
	 oboLkNUnl6YWxCNIRG3C4NS9zV4Es7pXbF35ycKU9d+D78j2Jd3z9q/Em5JZqrHU9yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a4mT7Kcu;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638A5606A334
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 16:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a4mT7Kcu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b467581b98so112085285e9.0
        for <linux-mips@vger.kernel.org>; Tue, 01 Dec 2026 08:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141944; x=1796746744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=a4mT7KcuX+K2i9TvtGu15nbXTvTKOOvdfPMM0G2KtP8mGFHFlS8y4Ayj2dxyZVM8sl
         AO6J5u4C1Ae1f0ns6pGMOE4WaRrgZfV2vOV6D1OWnFgY6cwVU6RcaIlvquO2TZ06OYKF
         xHYctmAEUcn40M7d+lcX7FliPf08HKZW3FAjE8aFiWWVe8sCUnA/ewhdqaUub3djdhRN
         z14y5g4bJgcV9MBebYVyWz9C7TUTwo3lRvDgXOgSV0eIX3O2zj3ecsu8Sc/OtdysT4Xp
         5XPyhfyg2/CHsFLNrgnbP8rkd4sXWGdWWJIWwggfQbF53pqiIywarf6z2p6RkX5f0bIY
         IAGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141944; x=1796746744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=vBNhJHm6GmUxPoP4OwfLxmJBTX9g136zFAF/XdjonlJKWIkPncMdstiah4UFq7hqyP
         8yxkkZ4WRPzO4Ucsld04BDTf660+I16wEIdWk3cKD+iMLnFldfdzK2Aq2WGoGS7+HM7o
         DqgY/wpnbdrzSBZ5XoBahV9MexbvN5ZJB4NwtT4TZGNkBx7jYdPA99EcEvVfElDYcH/5
         ft5YvdB12O+udZpNPP/KLrd3jrljMUy+gf1boYAobkLkJVPIb+wUuxZjAAw/1A/xbYt0
         VhULXSQ0ZTCPMg6DiCUa89V/C/9aNQSG38NLfpl/U1GiPMWwcd8sySyEVIgpH3De7BfI
         GQRA==
X-Forwarded-Encrypted: i=1; AL+hErEf6sHaerhCkKXK6J7WicIDFhojSE/FwirqrVBMcjkMZQbGhDiwTLGkE8PBGQV45N66suDEJlfqOptt@vger.kernel.org
X-Gm-Message-State: APuU4Z91vPTKsEzWefPCYgHVZU0S50iS0tr/hunWZGjVpK+DN5qrwEoI
	AGtllw9awSfsidWWDW9VgVNbRYN66Et4dheuvqerpwffmQeppTgPFiiLbu6v/YsBQjw=
X-Gm-Gg: AZFdTZdwwpVTHMD7EKX/8PveS7rWXX/CNfU0xkXJ2OusRKxrVmYyzRIYe+z9dkNND2g
	yJEiUjZgwfIxmM7IiMUzTLFPYqSiEFwCRZiqhjLhrjPHQsIjqueMqZSVYKXj4O014jAeKARTv0x
	Mlr8hOkbGEqH/Ymha+S8pNaihQ0EntpgspdnPxR19Cd8dK8e7t6uO/gIVYz1I1b5PQAjRDY3ik2
	UjkCFcg3STtfdqCZo8w2dZci6N0HPPsZJpLNJwdIC82HYS47W5v1/2OLVYPLFmgBJBrKLEsb8Iq
	sIRjWe4ueIHJ3vot5RSQ7NfnJjZ0I+Q1uhKne5D/vXAnis6bjRh3SpUwlmVV/RBEZvXq9nMJ/bl
	tJXef39SHWf2HUegCqAI/WoBmo3i2NNoOnbAC2w6QHt8HGiXpNubhXQKmQW6nBGr8snRiFkVSID
	Nl/N4J1Z9pOozCMBtkgBncFieTKag7XzHMN+674XVr/7qM0I2Navdoc+2hgPy5GlJAjWWLne6mA
	eqQAI9ZCLc1qiABJaqVwTBOR9cxf3am2647nqPwZ0kunsQR96JiWiKcdLzSpHPzuejQk6A386Wy
	m7WGOmba2CEZyLFpeHHp2uHAZMAmnw+81TKJlbQGWVzpXFRJKqWhK8ylJE0r2cBNtTWZvaTxwot
	FtJ+d
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr723788415e9.24.1796141943794;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:47 +0000
Subject: [PATCH v2 01/10] mtd: maps: pismo: Use named initializers for
 i2c_device_id
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-acpi-mtd-v2-1-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=911;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=P/I4FyG5cDodw96HqiXIt4Vu15aZo6QqwmTjAPbMRjI=;
 b=ckbuKzD9lcf4Fddd4NZXN3hWLrNx2v0NEAugrIyKiStmYj/H938LpBpQQ0DQuG1zFpn1pNryW
 cfGSHfBrP8OCo6uo8YWBY498pN0xyDVudo/mnLTy6nQBHGDb+bjIDpC
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Use a designated initializer for the i2c_device_id fields which makes the
code more readable and consistent with how lists are initialized in the
rest of the kernel code base.

Unify the list terminator to have a single space between the brackets and
no trailing comma.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/pismo.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/maps/pismo.c b/drivers/mtd/maps/pismo.c
index b0310fddcaa3..babb6d367623 100644
--- a/drivers/mtd/maps/pismo.c
+++ b/drivers/mtd/maps/pismo.c
@@ -250,8 +250,8 @@ static int pismo_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id pismo_id[] = {
-	{ "pismo" },
-	{ },
+	{ .name = "pismo" },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, pismo_id);
 

-- 
2.53.0

