Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395607;
	b=vbZt8EDiE42xIAlR5WKT+MPXdaRHOKbAR+ZDNE5DKeCkd9WDR/CIu/r2tRH0bsgwK97L
	 zjLRK50eSnIH/QxCgbBvEQQV5CTVwzUSzh7cFapD2thHSCYyAfx7HHfAm82eRCrnPAWdX
	 EGEfsehKaXf/p3fhgTyVA7qrpfIs/r8Lry25OiFdlY8XrXZWh3ApD4SKNV7XlSwK1F+AL
	 GB2VQcQlLeeTB7dVrbrELVA69ojG45LeHoh0LXA2g+2HaAMOjfpv6EQ3l+qZufx1fUQZj
	 fnhnYkFjKDabaLxmMC1Nt1qSgS+3Sx4YA6uOSD4kk6U/f8qB4H+XqzbjzmTQ+2mHwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mWX3RfP+57E/gj3D4hakiwjl2dT2DqXzggDByeoWQw8=;
	b=VrmTqKDAXotNQTU9TOIUFUIhWSC73UUgkVkJsmkR2zgsEayBij9l7jwcqHhX53JL1Hkh
	 adr59jcZ6K3lK2xyDNp1pj+33Gvy3mlpw/L6fqLwk/eGQVcCbNrLnuLuPoaXUtbUA/O/k
	 LBI4RQT406JsQGiR61SYwTG90dvH5uIBqt7ziWXBK4ZIpY6Cz9ldtJQ06VncCemoHkXdA
	 AqSk2wYEZOR2888FGsWsI3n+Tyu1Qw3k86cOqm7VIuSqZ80sAJ2DrZnKrxnrLQZSxq9AW
	 B25VfcsYj/xDri0FkVmfkPbq4g5wzv2CwO3GqjskfJItVOcNHqlWxosBxbssPU70LDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=J5FNlWwG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0050606A322
	for <linux-mips@vger.kernel.org>; Fri,  4 Dec 2026 14:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0050606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=J5FNlWwG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so8999465e9.2
        for <linux-mips@vger.kernel.org>; Fri, 04 Dec 2026 06:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796395605; x=1797000405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mWX3RfP+57E/gj3D4hakiwjl2dT2DqXzggDByeoWQw8=;
        b=J5FNlWwG+lD4e5UODYPMSGgHC/gAjG5Vfl0xdnnYH38CzxO4szF3b8VjeeDrQhN0g6
         DzoTEpRItnqH7yIuGeLf6W32LpLjYV0U/qNaBYwYhhUc60Ek3/AQe9TIukq2k6l5SxXP
         NinmYjFR/07+z5w1SX5eldiDpEw6h4Ip/Yy0E81ja/y97V2vZBhMCEF6zbOfCS8pSyhz
         KAzZXbW8nhQXPHy9BUngw87c1Ci4VesKqQstmtrIxZRuirRSQ+t1EsFhk/NXfPiaIKuc
         O1ixsK+MzRt+Y6gGT/PBZIyLcDJ7qCWMFOtC20lZrcdYmjmpPfWtj39ImlN9n7zPuZk3
         qIDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395605; x=1797000405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWX3RfP+57E/gj3D4hakiwjl2dT2DqXzggDByeoWQw8=;
        b=V1y2r+RFVtJLqBByBsqXJQ0XjJzB6gD3O1q+uPa710u8HCErqoItlepqH6+yu5sk01
         jSIo2Mz/mnI8tpXtB52Vdh3pKavs0LiCNXEfHeFPp403Eo8aQNUDHUEwbGYoaIpxM1Db
         zD8I3Xx8Ejc27cGwCwbH/qSmo1OG2te80UkDnjMULlgCmEQtus9cklq//eZK0MgQDAmi
         GH8UBPKpwSFCtSvAX11VjPBMp4nWQeZ8K1Q7/+Yv50Biw2mpkDuwADIMNTTPuopfy8Er
         QJhYIqyg/Qn7EQmfbo+uph57c28DcYlvv4fqG/sbXS3EJPufenBJxpisBMb97lnGzfHy
         771A==
X-Forwarded-Encrypted: i=1; AL+hErGE9tOfQr6CphLQN67jUjdKvJoyHCPZYYCCRWCqKRS+apWhTXv/KPcHLh32yOuxOm9mUW62pZy/Qn1h@vger.kernel.org
X-Gm-Message-State: APuU4Z/lhryq39wg0fWjoeYIMs2/UIBE0oTR600ByWufb6tatFhfh/08
	UTznzC/O16n4Nc/nuOSA8WmIqP6L9pW+rLMpLffESHjJyHAlODnfnEYqcavLp8YV93gROqUkqhh
	28T57
X-Gm-Gg: AZFdTZcXavBa+omzhFPX3BNuRv4WBUsYuaRtMrHVKCRX/VN3Te4elrT92F6cU89oaMP
	H8lRQKm6bACqPX8lKAFa26zDVm0QY18e3sN+gbnBlfwvBjLQkF7bcwb/srOWFxNtzsM3rdOB00v
	u//8/HdursMeinEajJSMU9KgKiJaOh4fciTVc2vmMADAN1Zh7rNEGdDeCLmI4BTkU2E3A3ZaSRZ
	4ce3DNa0bXpXtvVHoxn35q/IeVgWI6znYw80gNACAYxjrJL/qcjEDkFhiHRXpZA0N7ThaTwt2R9
	cpg0XfN5bnhVr5lMgKakbesLJhcwMFzXYojUCfLyU7nzsnOcg/ncLU2JkVkd5hfQicOvwA2Z/da
	aaAVBUerqJQyyF72PbRacBENfHlO7ZLu7jXLMdpRd2djUz9/G+ENKzPc4PRZNxFJXSmG2loi7qp
	RFAv4EBNTXlVarp6RLEx0AMEZKaIFsbrnZdmai1ap166aOHfF85eedwqtK4OyAHYeZ0x11eRr7G
	iCXtoSef7keMbQHw1Hs04zN8hYwwUWAmrpfywid6Kuy4cs6qeW7iJ4C+mOsdPckPU1AsMzdF5Ik
	X+9EyDWIvdxpUJ013YHBZnseLXrL54sMiG61cieZn5EanmKQFVOLq4OHh/M=
X-Received: by 2002:a05:600c:c83:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bbeb8f9922mr44211345e9.35.1796395605037;
        Fri, 04 Dec 2026 06:46:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:e852:fb1a:4f12:11fc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cdc0sm62094275e9.4.2026.12.04.06.46.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 06:46:44 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Paul Cercueil <paul@crapouillou.net>,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH] ASoC: jz4740-i2s: Explain the X1600 capture divider field
Date: Fri,  4 Dec 2026 15:45:28 +0100
Message-ID: <20261204144528.84715-1-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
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

The X1600 has a separate receive divider in I2SDIV (bits 24:16), but
the AIC only uses it in independent clock mode (AICFR.DMODE), which the
driver never sets. In shared clock mode capture runs from the transmit
clocks, so field_i2sdiv_capture points at the transmit divider, as in
the X1000 entry. Say so where the field is set.

Suggested-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
---
Asked for in the v3 thread:
https://lore.kernel.org/all/67b465f9-a848-4ce9-b151-40216ab729e5@sirena.org.uk/

 sound/soc/jz4740/jz4740-i2s.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/jz4740/jz4740-i2s.c b/sound/soc/jz4740/jz4740-i2s.c
index ea996d7cd..a9b0671ad 100644
--- a/sound/soc/jz4740/jz4740-i2s.c
+++ b/sound/soc/jz4740/jz4740-i2s.c
@@ -412,6 +412,12 @@ static const struct i2s_soc_info x1600_i2s_soc_info = {
 	.dai = &jz4740_i2s_dai,
 	.field_rx_fifo_thresh	= REG_FIELD(JZ_REG_AIC_CONF, 24, 27),
 	.field_tx_fifo_thresh	= REG_FIELD(JZ_REG_AIC_CONF, 16, 20),
+	/*
+	 * I2SDIV has a receive divider in bits 24:16, but it is only used in
+	 * independent clock mode (AICFR.DMODE), which this driver never sets.
+	 * In shared clock mode capture runs from the transmit clocks, so
+	 * both fields point at the transmit divider.
+	 */
 	.field_i2sdiv_capture	= REG_FIELD(JZ_REG_AIC_CLK_DIV, 0, 8),
 	.field_i2sdiv_playback	= REG_FIELD(JZ_REG_AIC_CLK_DIV, 0, 8),
 	.i2sdiv_even = true,

base-commit: 441d6a9067353d1473fd2f22e0cc1bf9c40a5953
-- 
2.39.5

