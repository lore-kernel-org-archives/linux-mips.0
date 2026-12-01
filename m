Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141951;
	b=itT0l74hXESt3Ko8XDhUTV7OV4Q1HwGEhCKOtxoSp+K5NRhmXcP/IpJzKyaDOsxTG6YV
	 St4/GUQQkCCNFyjTFMqsU5mHM4JfLCymyE1BRBSdOTrGRiM4/LPza5ERfCd0GGQ0gl05F
	 N+gVkxhPZC8ez/VHptTbQi6WCY5Pr13514aVjqB0Yk2Ic0rwLDoi15AwY8FfdBCcv2UHe
	 CjPAG3SIS8nlBTilad4XQf33YZwl40xQBPOaCx8fBsGRRx7lhpnH9M2eMJO6KydnO8Z3i
	 MJ9PWmV/HQIgoe0ITYJDG1dFFlfQB+FNQXz2mkTzF5cy3orBKi6I3LYwP2DBrkSe19Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
	b=oJMFxTngZGwCLuY2jTgmXjFa27p6DqwK32u3EnX7YRBiVqYWHzuY4NzWsSkoA/q8fe0r
	 hmBXVDqxsgRCXkcwACUhUCiLxlIf7LqJCI1EVPjlUrFKahwtJH3bJsKGz919abjsqwVDM
	 02UX3iHKTAqkkYItPalNfdfYheGZzf6JlFZ3+vbWqaVDZojesrN7LlKd/ATB4WPJizHTw
	 RTO65MgE8KUcwJpMW6FTxmLCOpKbpVyV7yHwgNvzcR/0Ae4PfwAjkZxxFrkbcAWtVFBm8
	 ARMGQxwx6tJMgRG6l+NMx83KiBWf1fZBLCJzV28O3F85Vyx/5jdDG2QR+SkaOGGtFlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QL6yWWwG;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC3F60A382F
	for <linux-mips@vger.kernel.org>; Tue,  1 Dec 2026 16:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC3F60A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QL6yWWwG
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so110039495e9.1
        for <linux-mips@vger.kernel.org>; Tue, 01 Dec 2026 08:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141949; x=1796746749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=QL6yWWwGkny+mbiTGufNfVmw2As/QJL/Uqh6/u2yifjec6lKFJs51L3x6ov9KquAbQ
         zKL9MmDw/ZgPLDxYLVPa67RvbmZM7EsqP4EguW0D7tKNACS/Ev48SkRF0b81Cb20R73V
         blxziM0A+vjRjWN6WcvwY4njxY9xYhz2nWCpaiwu1JaUlagLe+T0YjpY8GVyTmyyxZ93
         mpQ2tmZW0vLemnYfZaoaL3hKsNCuGzDC6F+yXWnswsZROjGoS4K4XknxxdpFWZsRwSbU
         JZ/3qCBw38V3W2ARfWdjo+BoYtFSJ1PPgGOVnozbyEwgUWAXYspWzWNcXt65W+B36AV4
         oHng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141949; x=1796746749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eu8v+ZgKDAnpWLTvwg0IoTLaXT4N9mA2rEURKvqtVPc=;
        b=EsZtlZ4z02wBp4gZwQjIUKxC+3QBJU8VUODqwdKXLRBKZqHKMgLepDIq0k116oE2X9
         W5ROtEcTDSNf+Rx/kz8BKcDJtNRamKzLZ3ppZNBLn+yERrdaZtGzKuND9qPk1GoSUyt0
         9hVd8tocyASAH8pMIEk5aHUseLftwqF5Bd8uWDF/axS4R+2YqQl9mH512NlsGJjjXXWZ
         3HxgmTWHXVzp7IOwy+SK1lSfLD3HTphHceG36ZDQU95h+jc/vYK9YkGeAOrwwg2mOoh4
         jM2fbiYU+gv/XYVC6vb1CzEp89GR/yKzhNF8itXsrl30Sl6NdL2YDJ7bSaJYJTjNHDKp
         td6g==
X-Forwarded-Encrypted: i=1; AL+hErGXRh9C9W1SUdKdYFMWH3YvSt+ZnpLIXcb+YnIqMqykU1/elPD6d+rjtyMp+sdmvPqO3h40/dxrJ1cE@vger.kernel.org
X-Gm-Message-State: APuU4Z8OyP/FmUow/g9/uEy8gvVYJ2dXsqbZKBojY9nqMrAHyjqGHHo1
	KCeJDEUyEnnsxkl3Q4kaKpiQ5m5/C5PzpipL0tg3TRDLOx2vUCr0Iqn8BCBJqpreBYI=
X-Gm-Gg: AZFdTZedVCVkEg+c8BInIYEq5A7YhI1jxbDc/CEF7qx6XZub0CSvUtOklzbqXmz6NOO
	GJrPNNHkRJXfr0zDRH2ATjPPw5Qm3mY5Jm5nzTRGS80Bm7qm05uBjXwgnH7kpvg37I1SIgCpCfF
	sGc3BNIxjASDhDKYxUqy8437dDHGPRoRuHiZEmP+RQaI17J1l2lf0KRl9V2BGtZ3tH2xnazoe+z
	RgMj9heB697VY9LbTQ28dbNtfJ4ScbsQYD2q+JABlIPreXfA/RmNzwpA6q2htacPU5g19oTgKkZ
	KVEauHmNif2IsCqqK/UyqkGNOzVXAyMK9BLHCIGq44kOPDzFvHs2gN7Wyy55gBN7LqkMHSo8Kjj
	fgl6vtgk0ABkvlOaYf4kLAISvrYDl2/nB77qgPSd6RiREacyFzqrQkEKRkHpdodVK/CsUXfoMhz
	4Vkg7slTknWn3S6kOSNZrO5qXVrTOFy/lihWtFbo8KSWPSk4AXLv6WlcyBcwKdZNMZNQmOVme66
	aPS1n9qX6H88Rt1wTUxh85InT8mHN1ne+Ice9XhQ5xFm1asxAJ3C9DAjfMqGDRJEKtch25ciFvR
	gesN8LygYExX3w1Lumf7se64inqaA22Zxlhcxuaa5ScoYeER5VyeXBJZ4SlGIFhJ/8A9AImrg1u
	hwWtJs0J+KUpAYr6G2lYwwoG/yQ==
X-Received: by 2002:a05:600c:e549:10b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bba60a11d2mr277150995e9.35.1796141949614;
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:09 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:49 +0000
Subject: [PATCH v2 03/10] mtd: maps: int0800: Use named initializers for
 acpi_device_id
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
Message-Id: <20261201-acpi-mtd-v2-3-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=893;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=SnrFT6fD2Xg3tKM06mppQmWbU2PiGfhEY9tVgnX0H0k=;
 b=0ECBswAzyVv4//1wthOwX0bD38qhIrqyhCP+l74QoX8DG94eUI+2jMwJ6Ysm7e8I9wK7XsmoM
 0OTLV82oGqaAcU0eQUuV+Q1UEs717IqATkONvAs1YH+qRzWnmb4F4p8
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

Use a designated initializer for the acpi_device_id fields which makes the
code more readable and consistent with how lists are initialized in the
rest of the kernel code base. Also drop explicitly setting fields to 0
where it is redundant.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Acked-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/mtd/maps/int0800.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/maps/int0800.c b/drivers/mtd/maps/int0800.c
index 1f5a7c4936dd..feb721908989 100644
--- a/drivers/mtd/maps/int0800.c
+++ b/drivers/mtd/maps/int0800.c
@@ -88,7 +88,7 @@ static void int0800_remove(struct platform_device *pdev)
 }
 
 static const struct acpi_device_id int0800_ids[] = {
-	{ "INT0800", 0 },
+	{ .id = "INT0800" },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, int0800_ids);

-- 
2.53.0

