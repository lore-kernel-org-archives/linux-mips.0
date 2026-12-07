Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676139;
	b=chW2hGEx0nbhz20O3u5JvHoRV2UcNnOraOHouM1iEJN/DlbR1RgkxCB39IwYrqu5HBmy
	 XLmJHZxrSxX0ZcDf4+m/MnLIP8LLNQULhXrCH39PqSRgZK/oBbcWuGSJhOvBRNUtRT684
	 FboOi9b4hGRc8FUoejQ1BQVtMy2jKj0a+Cn9aTVpAk3JUSDnvzlWLPu0fTWvGvP1WExtl
	 XoxRyHsGpBLf7Z9K32tm23I9fh1EaZdQAf6++WguMIF9sLgcGZIy18pNoJWazYbeaekkt
	 dzHzSI2/g1Xu9/0RezFNT9X+I48X9g62pF9nHJWKisXywtEACls94EVlZ/Yr69TjFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
	b=PoqhLj8CBqOsbpxZJaxZz8EV/Xug994ASyvaoC1XyDibPbdIcr53cRczI7tw8/sK+eHm
	 t51BgRwr0ePWNFN6DBMND3LtJOABA0swHNnTtxU/lSRm+UQMVf0OqxK1lRoZtTxfwOKgB
	 +6JxCtNw6mluYrQNm2lyy6+TI8iH2oVutE3pPDMLwP93nf4h8E2L3qZR+BYYIRTcVG5MJ
	 slglaoaOdicFbE1R3NfgAbewVvmDJp1jq3hi9MzdpWUS+lM91xnJQdMUHwUmfn1glz0q5
	 KVtMUfNDG/SfJRP9bdb5KAflHBAuN2Cs8v5edVDZBYyEEVsLYLkCSl1bzCGp+LOH7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gDFm9WJ/";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F93A606A6BB
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 20:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F93A606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDFm9WJ/
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f020d0169eso18625395ad.0
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 12:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676138; x=1797280938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=gDFm9WJ//4q82TXn0MWys5Wkdr9b2sa+uYdSlfCt70a0u4k/94AKnqKU97PCFRJeYg
         cwg2DzYzSsweUDDTnz2gjttoPJVCrkPfrjBaLG6F3bloG6rDrHXwHXUXTBP4gC6qARRp
         rqhI7qsv+pSX6tv8RqXFWe1h+gk55/uokcYOwfCcXjlgpFG3O2oRTpP4bqN9VP9us2bZ
         Dlt7+J24R6STWFuLSVkhs+N2QAMhtE65Cmg2LRw/FuOj9jtqNaVJzcjsKWbiTl2+4veC
         10Xu7mBqqKMhZ5ZNiTrqqCzpIPlGGC1tM0PcKnGIOGb4Zf6ElzjtwGOwSoBwa3MWZfpU
         0UEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676138; x=1797280938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=AWscgqM25LV8RfAjx+Rh2x/MHJzWQJYI5fOcude5V6xGdJHxuWD2XcgkBghCZu+PGB
         P6WDpRN9Xcx2VFSQ3CeI6Eayrv8eZ06eDMVtEcTiwFiaqpUfosGqzhheD12NlKBRFDuO
         rdaXcRXEeD93V6jX1GKONz+9y/+jQP/U1VT7ZBmwqUdp6hPafik4Sc80naRsM4KYy/gZ
         HbdShV7RB3T8FGxRzF+eCgDWsiip6q/M04V3hVI7ZPuXOTD4XmzW+ksQcjFxkndvipQQ
         RUg4rRWMUPUwTJP9o9IUih5nscWlMfvRQrugnPc2ySYrNs45/KboMQ0KZWFm1R0t0ibU
         8UTA==
X-Forwarded-Encrypted: i=1; AL+hErEWNxDWIdq+QNEcwXnzTZzawlh6VszP2LdDN1i4XSpdYh/wi/zt3kAPfGP2V2+ZfCZtsgQHiJPUSfRe@vger.kernel.org
X-Gm-Message-State: AB4q+uGY6w0lGfCQvkYV3SOWnL29Mss3t515B7F6PArYV7BKhzpjllH9
	PeM5VWUqdt+51kjqM8cXBi84tAa2I+ooaurmJ6G3JTucBwtZ8mL4KFT+
X-Gm-Gg: AZFdTZfYzqatgBbT9WxQjb64iUF8BOh1Ywpyz47sxd8vz3Hm/pxn0WKWJLTF5+W9T6B
	kaAD0xCPP1xecUwmh2GjCAL4BPzq/1E25MAoA7G8gwGP4uWqQg4z6OOs/y57SAZ5O8/WmJtyQ/n
	bDDhlb32YZVp9vRfjktmfDeDPgQU92TJaCM368miS86oXksWj2XJj/yi65OVGZh723ASBp9/tz+
	L+7tICbdxxrOmyoNgcKrEJHaQHTTjuLHpC9ZKZxnz1AWq4aQQsXxUrOkjJMWnv7AkLE7wlTGtm5
	ZgdB5o95kbZnxy3MsU2zgQRrSD4mjlH99KyZOR5sfqEY6zmNFkESnDOe6nYXElASg+i0GZLr3Yx
	yd8KZd1myUa5Q8ZKeSYShVQ7n0kOHgVC1nUphdfm7w5q+ZtkEvX/9ylKcZcUfiQQQM+sMZLiRS2
	SVfSaMWEj/7DtE2UJ9QpoxoaC1sRLvhSTT2rErU2bQ1eH1wR5Z9bW9zYGkkjK7jD5hMlqnIMS/q
	87kkp+PdRx5m085iBetZa/zWznNuCixvSwen6e8FjWj9ijT1jtfuhTafs1aAKAh6QR3WSOxM79Q
	n5ZUMnM0WK2o15bxc/4OlufnOnWqI9X1ATbPvEDd4LO9zHP+NdPWpRq5AGUwQoCQQo4A9LHoauM
	NZuWkyf2VoMmZCbJoGlEpJ224u75sjT+xBYUplMw5OAVtFK6TPvi/x4jkWtWnRyTaZJa4TzdmZg
	Ow0A==
X-Received: by 2002:a17:902:c403:b0:2ef:f3ce:1e91 with SMTP id d9443c01a7336-2f1ba148da4mr111749065ad.9.1796676137928;
        Mon, 07 Dec 2026 12:42:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v5 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Mon,  7 Dec 2026 12:42:04 -0800
Message-ID: <20261207204207.55818-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

ATH79_CLK_END only counts the clocks for the driver. No device tree uses
it and it is not part of the ABI, and it would have to change whenever
a clock is added. Drop it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index eec8f399b9e6..27e31452544d 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -12,6 +12,4 @@
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
 
-#define ATH79_CLK_END		5
-
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

