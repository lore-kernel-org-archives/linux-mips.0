Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869441;
	b=0u+y+0Yvr89MZGqGcWdeeSew28rb52VYv/ZvSruXLIRAKaEzsccFTwv+GFmuFE6SMDNe
	 +YFoqw2tTvdYKugRyUd4Q3Lx/DlCAzt3vgX//OP1LMmXzQy98khVon8vDgViLnAwmuWoS
	 H2A+QbL6Ud1tQ/OmmK5lQAvur6MWy2rmzeNMe6S+nm6Bt3ZbBhQ5Y1QiYYO2qpmkrspjX
	 qQXaa3jcwWC4PPFuN0+MYGiPW7rvjCIQsTgbgyuBJWu47lsJ0353uC7BdkWnPFqx0/LeL
	 hf5FmmTuOTIBkZqGYlfIqx7rW9+FArJyYZN3lTFixUQ1qx9R/EugG+QGS6O+GrjjLlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b/eQXUD1/wL/Ju21wWqRrK4xUA5ycBDzlMYtQxzk9oE=;
	b=voyZPw5D6tkxnl1A6xLRVixZxy4AsPQDhG88VFNniwjhwu9pzE6ZfSwscIOt7Ay9IlAQ
	 90mz8Ri1/MJAi7I8s3LrHVB9ROZ0IMIfn1fGBXgpNCVxVMp0hmZo9MHOTTQJ0orTfjm+2
	 rjahoEHdSW9icOL0reOH5wP1rAM7rxISlvpJ3X2GRTKqMPHzK7uKnjwWIharpfb0z/oGz
	 WntIgrd2CtrAOlTinSWJ5TbknkYTanCU73NgB7fT1hEkD9kuLVttNSepbm84++vHuo62C
	 b40oNMQC2i3jTwoCX1HTjlb6A8TGX7qePnYJKz2xpTvGYVAteJgRUsHq6NGl1hlj+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2tKotQ;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F17E606A33F
	for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 16:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F17E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2tKotQ
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1338664a91.2
        for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 08:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869440; x=1798474240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/eQXUD1/wL/Ju21wWqRrK4xUA5ycBDzlMYtQxzk9oE=;
        b=jF2tKotQab+at3WbktfqYQxaZ/ByFHHLKVPm5pzy/IUh6gQC5G1kLbTm/zJJwYKJgT
         OCeuozf7XcO8/bB47/qOAmDK26t4og8DRJwX5QwxA4H3KXIphSBHM3lwcAfPhpcwgO6k
         iIp6KWTTZK5XAuSXNhCvRncKtu9uU6mjiTCyl4F3l61TOTPYFtfq63CBzDkVotQylLb7
         KnF731xSYAtTkZ7intYyQkAwYz7vsLCYTZcJE7JxzPhjRUzo1zUlVyO0CuMkqpNt2dxa
         rIlvKy1VP6SSwR5QAnwEzWYbrVo8i4PYtg7Ot2bEGNNHCKJYEwUf+iJnUUwNj5WhHQSL
         a9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869440; x=1798474240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/eQXUD1/wL/Ju21wWqRrK4xUA5ycBDzlMYtQxzk9oE=;
        b=Pgv4m5ppMtPfGNFmG+uXZLwf+6+Q+cvvSYlsZ9S58KQ9ewjO9I84VFwabH/MDYbP3D
         HVUgnNxT8PzxxUM4wixk9uJm9X3LzedWv5TxHSuQO8tdbSDfjb2suhjDCoXMwL3a2oTZ
         UmUnsd98XotuhEugdkD9hA2O86tUTJGk3AduI0j2fq+UoSxYRNkXz8WYveP4Ma3VOge6
         IRRLS/a9pbdG4XpslV3ldrcoSxmfZFTPAEUFHiqMCZC7oxPkmffDaZt6oLxwNHeqXGvh
         BLtK2W/5YAerqZ1BT5+882/yyfqkrnV68bTmH9mGAgssVksAqEjTO3ftX2bFBz1TxISE
         CbUA==
X-Forwarded-Encrypted: i=1; AL+hErGecWKKNh+uT356pEBdewcmpd9Dlprj7C2xCxqtHD3m4A+K8aQFssSytjafM2Ik0VRxqKA0O7zzn6P5@vger.kernel.org
X-Gm-Message-State: AB4q+uFB5kq1Uv48c/ocmXXk38wxWW1B39YRJHDRYO05udX/WDq+5B5A
	6QQlS+JNkb0IjZeFzekdh2EH9V/ujTsn4JLmnNib118LXCZiIxMkeCL2
X-Gm-Gg: AZFdTZfQwHmpzgPCzYTiBLE/52XMd0uxHE357VFNgB5qgyFavxmygDJc5hPjxQ0TNl/
	S5qXM9Z671VN6cLb7mNTR1ofVEkMFCRogoC++sLE2cXt61EbO9zAHOgIlhMLV9f+ObUi+fO9FDE
	b5brpNhqdae8QtZuoztnqvgb8RQdSyFMJQZFmxhtP8RPgkiaD6BVTZtxLvvwjeH2jiBvWRwtj58
	Pm4jclxRG5m/JPOLHGX5s6ftAAc8B+ZbUOH9sSOvuJg9Diect3bUVF0/iIYi2yU2k++98fvYSEx
	uDisvpt/g9EW0HUafbTHO+5t1y/LcTN8fP1jZoxIydfKU6L8UaSfUkK+vzqsxhnt87RGyzPc5vu
	qaEIon06IlsMhZhTmxGbc2SDPYvHQSYlJQMeDTc2cc031jzpyB/Rv4yx3VA8xTapJBdwWQgIUNe
	LZ3nxTEsNuxnOab1Ru4dX3yPcs5Rg8OZKDOqFSIWfNi5NBwm818Dk7NYy0BSv5Dc8Wc5h6ocpZB
	4BA0ep6dYm0AJlqhUNlswT7uy0tFHuxHZDDa1GWB2OwSQHU5pPQXHO8CoA8w7aRnMQUMA4nhxMa
	ce3ZP2NYRl2by9OApJVEJ2lvtV/Tltvs/7FbbA+qEVVdKUsLdMTCLLOKFwKDjkOS92bHc8OtuNe
	JWuAmUh3DyytxPtE=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b9b3e6d633mr5922878a91.56.1797869439722;
        Mon, 21 Dec 2026 08:10:39 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n220246052065.netvigator.com. [220.246.52.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08d8900sm12415046a91.11.2026.12.21.08.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:10:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: adc: ingenic: request IRQ with IRQF_NO_AUTOEN after setup
Date: Tue, 22 Dec 2026 00:10:34 +0800
Message-ID: <20261221161034.557248-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ingenic_adc_probe() calls devm_request_irq() before mapping MMIO
registers, putting the hardware in a passive state, or enabling the
IIO buffer. If an interrupt arrives during probe before
devm_platform_ioremap_resource(), ingenic_adc_irq() accesses an
unmapped adc->base; if it fires before buffer enable, it dereferences
a NULL iio_dev->active_scan_mask:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  ingenic_adc_irq
  __handle_irq_event_percpu

Save the IRQ number in struct ingenic_adc, request it with
IRQF_NO_AUTOEN after hardware initialization and IIO device setup, and
enable/disable it in ingenic_adc_buffer_enable() and
ingenic_adc_buffer_disable().

Fixes: b96952f498db ("IIO: Ingenic JZ47xx: Add touchscreen mode.")
Cc: stable@vger.kernel.org # v5.13+
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/iio/adc/ingenic-adc.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/ingenic-adc.c b/drivers/iio/adc/ingenic-adc.c
--- a/drivers/iio/adc/ingenic-adc.c
+++ b/drivers/iio/adc/ingenic-adc.c
@@ -109,6 +109,7 @@ struct ingenic_adc {
 	struct mutex lock;
 	struct mutex aux_lock;
 	const struct ingenic_adc_soc_data *soc_data;
+	int irq;
 	bool low_vref_mode;
 };
 
@@ -770,6 +771,7 @@ static int ingenic_adc_buffer_enable(str
 	ingenic_adc_set_adcmd(iio_dev, iio_dev->active_scan_mask[0]);
 
 	ingenic_adc_enable(adc, 2, true);
+	enable_irq(adc->irq);
 
 	return 0;
 }
@@ -778,6 +780,7 @@ static int ingenic_adc_buffer_disable(st
 {
 	struct ingenic_adc *adc = iio_priv(iio_dev);
 
+	disable_irq(adc->irq);
 	ingenic_adc_enable(adc, 2, false);
 
 	ingenic_adc_set_config(adc, JZ_ADC_REG_CFG_CMD_SEL, 0);
@@ -842,13 +845,7 @@ static int ingenic_adc_probe(struct plat
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
-
-	ret = devm_request_irq(dev, irq, ingenic_adc_irq, 0,
-			       dev_name(dev), iio_dev);
-	if (ret < 0) {
-		dev_err(dev, "Failed to request irq: %d\n", ret);
-		return ret;
-	}
+	adc->irq = irq;
 
 	adc->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(adc->base))
@@ -896,6 +893,13 @@ static int ingenic_adc_probe(struct plat
 	iio_dev->num_channels = soc_data->num_channels;
 	iio_dev->info = &ingenic_adc_info;
 
+	ret = devm_request_irq(dev, adc->irq, ingenic_adc_irq, IRQF_NO_AUTOEN,
+			       dev_name(dev), iio_dev);
+	if (ret < 0) {
+		dev_err(dev, "Failed to request irq: %d\n", ret);
+		return ret;
+	}
+
 	ret = devm_iio_device_register(dev, iio_dev);
 	if (ret)
 		dev_err(dev, "Unable to register IIO device\n");
-- 
2.47.3
