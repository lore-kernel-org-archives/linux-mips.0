Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141969;
	b=BBz7UpKljFRkkBgtRkm6SrUgFACftJact7KltCNo3+ua0pjeJxzF60Jm8vJlfIENllLi
	 h6x0AKtysl/Et4RbYtswuByb5j1B+SY9T4m3wyC2hnTmOEPhXcCcsZE9Jv8iQceUKM/sU
	 DOjOje9/01iTUE5JsDOsgfekVWmQwZf4Mkq7XSxrsBN2yc6OI6jiCKRO513shx9dqzHm2
	 uE1ui6bjUa/QLmhbNcdC7QSAa08p0rXVhjlJGH8g+ZrgEbekMiUgILKsW+O41KZR6pWWD
	 dJhXXouGhH7RduQSQXvqZqJFOOeMvWUL1jIANDdkKTefmqqMgH5vUrPUeCjhBE2y4LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nfzAcnWpNjnxeOWw+zLQXzkNmKR+gmiCSCcp5wN1OF0=;
	b=NnBdd6ariNb3Ak7i94gGKOfz+Vbcc+APrE4l40LNmaustznFGiMuRbFj3fIaZ27tfNgW
	 IzpcUPKeXdhZcmtsxaJW2OQ4VYpJD52EkyGc1c0uLC/aEG1VQC+EpA8sBxfdCpPAH2ml0
	 QNFYN++zquZgZ9cGUJik/l+ZtlCaF3+LWCNkbQCYvqYlK+XH2tbyzVuFeD2eJao0V//mG
	 nIx9fXJzyvylCbxHj3UKF7xKsz9Ms40f6eswndO0qEd40+49RBD6exd1RZub1UuwoDnRQ
	 ialuxw0e8gxYqAr6hzubVaLVGyKV9REsaTsTvlnkkzsJb1Gj7tG87cFfZMFFGDD0kLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XpiJc0Xu;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62891606B979
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 16:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62891606B979
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XpiJc0Xu
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so12692465e9.1
        for <linux-mips@vger.kernel.org>; Tue, 01 Dec 2026 08:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141967; x=1796746767; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfzAcnWpNjnxeOWw+zLQXzkNmKR+gmiCSCcp5wN1OF0=;
        b=XpiJc0Xua6atoYs7IV9UkW2JcK2jCTxrmMUx8JiU24+jAGGszfMwXKmGpIK6gUyxB6
         EOD36gy/RMsk4YRR9Mu7FGSLJdxBBehyeQmsUUgLOqQhlaiO7vRk6FZJo0nEkoX33buI
         NpubVR0VzMGtOLM6gUCo92Rwnbrq1imxrDNHwiB9Sh8YqbcUoq+ESvdeTAYIt7HNGBMg
         /N9IZ5blAOtGWNeLlIjrd+Fgevi4pCVBpaotkl8ZBh4VtwHCE87icpX3OY+Hv2xsMlBK
         G4L7kNkDiff0uTtPjKWgI/tiQ8Yc+8gRU78GPecNLE+8MyjE6Tt70dEjsPnhgI9leePc
         HJCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141967; x=1796746767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfzAcnWpNjnxeOWw+zLQXzkNmKR+gmiCSCcp5wN1OF0=;
        b=GhCRRopanfZ+NNm8Ed2QUQnui5F1B+QCmH9nBqQzE2pMxjqgZYrTHceXqFvKDaxXl5
         9Kv8tckzwQe3YCGTUPyDX/VX+ok53wmyY7s/vVrSdmS6blHIibn8xh8e2XoeXLyjh7xV
         tRXRFg+MNLt8y4ckmEpUBnc2PycOggHymmqEFTiAniuirNVFxFox1d7qV5sIswCvK73S
         /o2limRc3bNijh0WbxIPHTCEi5GUL8uvcnpk7fN1zhJi44ugNWMERdfHPrY6HLOLFWhq
         p/6DYL+08coQ/YsTY6prN3gtFnopbY4nOPCzRXEJbi3isEUzu3HmS223Z9B+qOaksjEc
         0BsA==
X-Forwarded-Encrypted: i=1; AL+hErHtivZAi5vpe0yXceE+69uoczlKIxp/raGkUw11F6b7weFwtNovFiUQeNnKN3FV8YjFRcGl8qv/ukBp@vger.kernel.org
X-Gm-Message-State: APuU4Z+ocC0ITprbkQEn5WPswIjkfJw3wazcdQnzKbLybEQUS51BhoL4
	SCgfk42XAnPvbtV8k8rl2nlp9LPbWii/mAmCpVzM4BO686L+EMAJr+KIBScDfwyvQPA=
X-Gm-Gg: AZFdTZeaeWzW2+PMFsBCvA1UBXvNcU7IochdmUVcmjbVAorE95DmlHvC8W6lGUEGcNY
	7dRnhyJNzyXfTKqNpfVRx8CyFlCu7EASLYpx0XfDo8ChrVxkg2HsJIXntC8vpDH/N4yXZNGL4Tu
	4NsrsTh5ijG/g2zIV7sqsPS7w1jyVe3xv83Md4JqlbAVYaOQ8RJanHXdMtV2p9ABuKIluVBBpRw
	kBz6mqWDpzs/7fF3g1jrI7sdefK2wjr6SNpdvzbHxI/m+np/4LwI/cbb+9KKeyZxsLraeHZlHLE
	jUqK2nf8IBip0iTvoZEohoK0c/QFBJuJjUMbRgGq828Ryq3OOnGyiQH+3AwcroIZxYEH17flUdR
	BmY3ya+9ObQlDO71OUBZLTxiCobG8L9S4vFlxB8f5ykdRJOpPr51+ymiAAfZ0+g0X/RnPagH+3C
	woOyh1lwPdxQchHaKiTLJON6W/+2eLFeYdv2X6qsaxxVIHG6hCTxTBKSt6UEcmFiK0Jq6zrSlRw
	xwv4aL2m1tFd5TpDFHP9bGt+RoIS7YBOiyLvPAy4J7x9ASG+xu5cH11OgtK9PrsrWB0UKb1TlBE
	QpnAs6gEAu495y2JSmPlOAGjRGeFEvTOWP2juNzppgsvwolvsbI6e+ZXduA4MwYxfKHu84PSQF1
	I2pc8HBcZ1tu8FXPBCyAg4t9n1A==
X-Received: by 2002:a05:600c:848a:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bb887fb678mr694764765e9.4.1796141966796;
        Tue, 01 Dec 2026 08:19:26 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:26 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:55 +0000
Subject: [PATCH v2 09/10] mtd: nand: Unify list terminator for *_device_id
 lists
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
Message-Id: <20261201-acpi-mtd-v2-9-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=3617;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=L57desKnq4SweqpLVEYKz76WqgUpkqaspEqOMVMB2qw=;
 b=V/NYWXNyWWrDM04ATJ61U/zz4SqMZwNUtsgEq7tuOYglSL1CDPrJo84kJwA0q6e/O8w11/xkq
 ySVhgPIryBaAlZj+sUKejxwAbM4XYgF/mIoA1Xd0sNzzCJyGHaaqxaw
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Unify the list terminator to have a single space between the brackets and
no trailing comma. This change doesn't introduce any diffs between
pre/post to the compiled binaries of the modified drivers and just aligns
these to the common style with other *_device_id arrays.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/nand/ecc-mtk.c                 | 2 +-
 drivers/mtd/nand/ecc-mxic.c                | 2 +-
 drivers/mtd/nand/ecc-realtek.c             | 2 +-
 drivers/mtd/nand/onenand/onenand_omap2.c   | 2 +-
 drivers/mtd/nand/onenand/onenand_samsung.c | 3 ++-
 drivers/mtd/nand/spi/core.c                | 4 ++--
 6 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/nand/ecc-mtk.c b/drivers/mtd/nand/ecc-mtk.c
index a3a285170fcd..854f513c4952 100644
--- a/drivers/mtd/nand/ecc-mtk.c
+++ b/drivers/mtd/nand/ecc-mtk.c
@@ -530,7 +530,7 @@ static const struct of_device_id mtk_ecc_dt_match[] = {
 		.compatible = "mediatek,mt7986-ecc",
 		.data = &mtk_ecc_caps_mt7986,
 	},
-	{},
+	{ }
 };
 
 static int mtk_ecc_probe(struct platform_device *pdev)
diff --git a/drivers/mtd/nand/ecc-mxic.c b/drivers/mtd/nand/ecc-mxic.c
index 41ee49419798..30434ec8f6a0 100644
--- a/drivers/mtd/nand/ecc-mxic.c
+++ b/drivers/mtd/nand/ecc-mxic.c
@@ -859,7 +859,7 @@ static const struct of_device_id mxic_ecc_of_ids[] = {
 	{
 		.compatible = "mxicy,nand-ecc-engine-rev3",
 	},
-	{ /* sentinel */ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mxic_ecc_of_ids);
 
diff --git a/drivers/mtd/nand/ecc-realtek.c b/drivers/mtd/nand/ecc-realtek.c
index fb573c7f2280..a59b6ecbdd19 100644
--- a/drivers/mtd/nand/ecc-realtek.c
+++ b/drivers/mtd/nand/ecc-realtek.c
@@ -448,7 +448,7 @@ static const struct of_device_id rtl_ecc_of_ids[] = {
 	{
 		.compatible = "realtek,rtl9301-ecc",
 	},
-	{ /* sentinel */ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, rtl_ecc_of_ids);
 
diff --git a/drivers/mtd/nand/onenand/onenand_omap2.c b/drivers/mtd/nand/onenand/onenand_omap2.c
index 4c1379343fbd..9efde604e0eb 100644
--- a/drivers/mtd/nand/onenand/onenand_omap2.c
+++ b/drivers/mtd/nand/onenand/onenand_omap2.c
@@ -587,7 +587,7 @@ static void omap2_onenand_remove(struct platform_device *pdev)
 
 static const struct of_device_id omap2_onenand_id_table[] = {
 	{ .compatible = "ti,omap2-onenand", },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, omap2_onenand_id_table);
 
diff --git a/drivers/mtd/nand/onenand/onenand_samsung.c b/drivers/mtd/nand/onenand/onenand_samsung.c
index 8c2d3866a6d6..bf516130130e 100644
--- a/drivers/mtd/nand/onenand/onenand_samsung.c
+++ b/drivers/mtd/nand/onenand/onenand_samsung.c
@@ -984,7 +984,8 @@ static const struct platform_device_id s3c_onenand_driver_ids[] = {
 	}, {
 		.name		= "s5pc110-onenand",
 		.driver_data	= TYPE_S5PC110,
-	}, { },
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(platform, s3c_onenand_driver_ids);
 
diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 22756832eacf..75a012770f63 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -2104,14 +2104,14 @@ static int spinand_remove(struct spi_mem *mem)
 
 static const struct spi_device_id spinand_ids[] = {
 	{ .name = "spi-nand" },
-	{ /* sentinel */ },
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, spinand_ids);
 
 #ifdef CONFIG_OF
 static const struct of_device_id spinand_of_ids[] = {
 	{ .compatible = "spi-nand" },
-	{ /* sentinel */ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, spinand_of_ids);
 #endif

-- 
2.53.0

