Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772202;
	b=w6hR7ywDoDydcSd5jv7ftwvBTNzXa2bEID1ZMzWb8dFnHLNvNBQ1riVbw2bGPSuL13ko
	 io71cbxOxBkBvpvYNooE6YAvX1IYwaWyjXTSWOoY2w0ws6VXMwMhpq7b0xxTLBIm9k6Sa
	 umnWXNx19RUgcx81jdsy7VrflQnmaiX5SEp34urJbf57IR3hYADf0qu70+3+243z8L9uC
	 5+dq5H4FhT5gUPZ5wt/7njIeo8EvT8ICBB3oqUm+F9VOxhgaLKhb1j2YQa+T39w93kHTT
	 hjPFSGCxhZ55ANN6LHITMCOT4hcuU9FJxdlVghxtGYZjhsq9DjcavieTMMeFpkEBlaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
	b=ZBX1mmGUONqL5zHVYBzxJjgJV7lz9iQhfaq7pMIQVAKBXDE+KMdnazjQz8UjfDYvLMlo
	 10FApLhirXzOmYAFCfErg978x2sp9OF6+klxRsmkY+ZDwl/FjUAs7p+RbxiAgM4YzpdNQ
	 rFX7tzLPWRP5ztwUcgM/dqAb6OeZHJf0WoiEUl3zEQ9zUYuYVSTeNu1oQTcnCG5prtxy0
	 552BSWo2is/rFE3g9HPLymx4pHK+x0Hrdpr9jEJRrkxio9RiNvXT+WOi0s23h40Tu7zkK
	 4HDx51I+HGRRn7+7+ovycA/Tj3wKeEVtKRfe/1JuCkEsJdgXka+lsP2B2zRxFpf18KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wb+7FNOt;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A8360A2603
	for <linux-mips@vger.kernel.org>; Tue,  8 Dec 2026 23:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A8360A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wb+7FNOt
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so94049b3a.1
        for <linux-mips@vger.kernel.org>; Tue, 08 Dec 2026 15:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772202; x=1797377002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=wb+7FNOt6uewMAPCeuTIFQVoVuVZor4MzzA3gzyXRNwokcx06pRAF8c2FJmtUVDmq3
         KqgDGJpr8ejkZvMbUvY/W+XobJB8w1r77VpwnV3Q4lJp2thy+VmfsJRsBBZx7CpcFLWP
         e0Gjw8ZmExm9gQwEIiJqTPUyBOFz7Z20BvknLvXYctjzhgiKiS3SQFQSXaC3HqJg1LoO
         js3jnCdH8In0Kr3iDpktrhWXBQAz2xGdFPrnedLQFZErkPm12zdk+tEX2Aw1h61sjysK
         RqsClZvUaLigvLkGxH6RrYZ71e+jcirayYbNptkPbr1aGNlfToO0gVf+HfWvlXCbsl07
         9IXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772202; x=1797377002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=WMyVb7mDMA9+mOHvA43I0Uk2sLXe78A/aSK7eI4pkPueCzX4KI8Hjz0MCn8UV7oG7+
         omxAt2iTST2/tTk635DzAfcbBOwbKQJKp2CUR+E8+ehMjaujwIZ2AqkMPjFPXV/DiUP5
         j/YxG5iWVafDU8jRdK6nvMfFv2Skz0SEpKCA2oKa+dtukMpeFukmSePyR9cZ4TBL+c6P
         QTZooBOOtjU5VbEpu9spf87g/iS8lx/lVGuNavzIrSfy7XPg2KVRqqY2VkopaXKTpsBt
         S3YVsCZHTRdTpX910uIUkv5jjRsUBD8nIRnX7QegWB2GXbKLQKhufDFP+XGebiNjzKK0
         KvEQ==
X-Forwarded-Encrypted: i=1; AL+hErGthHgvoWmxZHCkyEHp6/LUHJhzbLd5MaAFkj6NZww10IyNE+jFLscnzCI8o79g4hkCKuV3XP7D7UtX@vger.kernel.org
X-Gm-Message-State: AB4q+uFWi2mXltNn87ndwXogwlUiZCYw4pXjfdpC6A4yDNT6Af7pzfIN
	+Z6Ty+yc0fr9Xz11Fh0wjopbKuydGlMX2X28nPjnItjIqYF6lLhSTm77
X-Gm-Gg: AZFdTZf+4AjQTmh+5eO5VMsbRtJRRDwGIJfubZu/Ibf8QQ/8C40JxN4+h3KKXPlDHfz
	D3PNt+z2uYiXttbSLX+usQpocQrPWXky1+AU82SjzGl1r9jzMGSM9rHX8qUUvCyQ/2tHqZrhuhF
	Sy2p3tioLl6KbdhRqSGwcgdiAlT/vV0rjdQZs8fgQNsBsgXvgZoBDpys+Moe6BC/4ERmOVMe20w
	EBL0WMIR7+SXQe8pv1AvwrHv4zXTMdZ8UjtY1Zxozjy5+YAYSC/0+0Qw7+rs5eXAWOaUpR1BFxY
	EqzkKbPbEX8Kc4KKuG0lTiOFRWxd6yeoTdHX9aRw37ukoVTWavqVOa+2b44CYOxghIw8/4zrmzd
	y4lRsK65eWFeOOb06iaVTOYGxsX4RmgR2qOecS1k4djr47yO5Mouj0tIdOh2AMjSNmtXCrafBeE
	6xw38SCgkkac/AvCDo1kJ6ZnDispRRZDAP/UTWh+mOsJYjSBQBlAgsRrycT0DrXdXbaROcuZ6KB
	w6tZp05DzoO+4+vUtuWwy9RlS35iULVDNuwjh0Ia9HJ45o73+Y3NBGvE8t3JiD7l2N4zNu+4FrU
	+AH4HWma10GaDz0CKSWouncT2hXNpuGfFPDdnF/DTOQz+EL20BLA/wZ0VXmtSTjag/4zB1noEwU
	HAbKTtQQGNvUb3ZNA96+2pVk80WBoTDkzZQEOiDvZBHunK1q9TD/a5X5y1C7ukGo5LeTQRG1o2q
	LfAw==
X-Received: by 2002:a17:90b:5868:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b86f8612b7mr1098872a91.64.1796772201988;
        Tue, 08 Dec 2026 15:23:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:21 -0800 (PST)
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
Subject: [PATCH v6 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Tue,  8 Dec 2026 15:23:07 -0800
Message-ID: <20261208232309.156415-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208232309.156415-1-rosenp@gmail.com>
References: <20261208232309.156415-1-rosenp@gmail.com>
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

Add IDs for two more clocks:

The second, high speed UART of AR934x, which is compatible with the
qca,ar9330-uart one, can run from a 100 MHz clock instead of the
reference clock.

AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
PCIe host controller nodes need to reference.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index 27e31452544d..57d966ae9722 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -11,5 +11,7 @@
 #define ATH79_CLK_AHB		2
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
+#define ATH79_CLK_UART1		5
+#define ATH79_CLK_PCIE		6
 
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

