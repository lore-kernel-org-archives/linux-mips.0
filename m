Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772200;
	b=Qol+Q6tzmRdwaQJOmFXUsi8+saGhckYacXmxDZIQsfWXvT9ZR1tUw/6pU4jPqe91KxeR
	 xfGB+DvXOxAphRdxzAfzh4HlG6ZMkJ0ZLCC2KnWHQ6QLtWTAL+4I1+MldsX1gTQc+vvNs
	 3L2u79wmQH06UqARzWR//xVV4hiaicxgynAspKgj/XSZOnBewtV3MbatuM5ELSm2EUNny
	 mqn8FwUJtZojIfB8jz1ajfZaghcgaXK2+EqmdaHU8e0Fyg3z7bZHdJT9XIPlFEegz0aCI
	 5lWvghTqLOVazZ1jFU/GqlggO9lCWeWDVJG3Pt0hKRA7Bw+ZtG+jHI67c0Yt87DLhOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
	b=hxflbFISfbPiXNk5QwFaX6Zrxg9zhKqbjWsVQGEEB8zNviDNdrf3RzYOlKmJXgt5nhT0
	 9AMpPb7ZpYf/yrD9Djcq1HcbalV2QOZgI5NuuAkCd6ihlA6RFPPqGUzZWWKtwp9sNuP0o
	 yaAj0bIGC8WJYt5JPnT3jNRy9TasoQSsVi+P1nUpwPQ5fkyJ5JMcSHZUI9J04vMGhmgLf
	 tab2IiBBXxbWTOBU4wVoiImvS/NRiyiUxF4u7woQY7E3nvNe/AHPaeDlh/kxkG/gjtxyT
	 fxZ9ALfHaPbM2Z8Z0u58sKTNC7I6kKGaPXHk901vPRx1XT9nsEmG8PRljQY0BzcCtGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFEsNEx;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161BE606A6AC
	for <linux-mips@vger.kernel.org>; Tue,  8 Dec 2026 23:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161BE606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFFEsNEx
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so185177b3a.2
        for <linux-mips@vger.kernel.org>; Tue, 08 Dec 2026 15:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772199; x=1797376999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=nFFEsNEx+fZlzy5WJuRqZUJQNfO9yWdelhLLjS3MYrZdszJ/HfZQgkF5J78zfCp3yy
         DAlXAP8PxP96dYVPu5ctAUnLHYbWlyZvulcnRqxysDBj3zy/pYdU+L/mv794JYPz2OBE
         5L/4YKBKw2LbE7U23eJVHa9wBhJs+aPI3VZPB3pMei8cwqx9Bp9hjWIGw3GhoD2uKq3B
         d5yYkJ35LvUZt+AE7eaUxZQaQ/S7mimSGbous7nAJr0TM42R4tJml5H6YqcKRJybuzlY
         UdTlGFyWxT9R2Z3knOkbPe0KJgH0pstYHl87O5togFVLnujOoA+lVciPlvaZO21zPWJ5
         wsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772199; x=1797376999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FvLgNQ5kntNolwuBIXM0bMPG2EtTV2RsXcH7Yl0Nzo=;
        b=RhdDmupUQZ4KLxXZs2pzX9aQ6KmTsJJaQLyLCr36y9NyMif2kYqfFQLGJGc5/qUGqo
         YH6RFGqSYGyjhnEM8nzMfDDEWaMbT7d9SJujILlRnz9/urGjR62GHUhRueRqzJq4tVt6
         zKskn/6JgvUmS5bhuMLKM+VZcfog2ojwAs+9AVpN5lao/hL5cOgaQIxx6eP2hECrBNQo
         y8HNn0kEaaVO7HQynYXz8G5YBnjsA7mEO9rny03wL1Nm+6wx8tguJtkBQ4cw2Nwk2Urh
         ydCFeqdlRIiWUudsAmD7eaXvofFoxSNpitI5isLH/vc6ZV7jxUCfqbmM0CkQvBNS7sZb
         QAVg==
X-Forwarded-Encrypted: i=1; AL+hErHZgw1JTqiQMUvw2VQexAzYyahULuHdB2jlJBBwyhyZ93n5GcVltEEcZEYx4sMRWQqGMfEXeQuzyOal@vger.kernel.org
X-Gm-Message-State: AB4q+uGFF3F68jvGcpAbWOjaV2513ZfTsrcL+gPxA2/Tz2c1zGLzqAze
	DZYv5JBaiOWD76443ssV7cCJ9lw4utYJOP5Zv03Zn7WZgEgaMeQhTdrK
X-Gm-Gg: AZFdTZec67du+rdratxptJGlzR9ruwQdmv9j4dh56UoKfgdJOQlrDdqmOnNl7Gik2Sg
	UP1cs/STgcvms9w+2fA/jjSkLm+/maY/PrtpZugYWqUkvpZTKaIDwRtD78uR0ZTl9nS4ezrLbMw
	kH4Lzr4l9N4/8fz/XLWtuRnl1W5j3OngfCgsrwu4vVCI0p37Gj9iDGWpuo9XA9py9Anoy12ojQ0
	VYlP2AKbhVxByq7WPCBvC9IWmkyqJ1wj9mQggeWngMLfXwXPtzlA5FBmOz6JC8emO30ga4EzuYP
	Jm1GX/BVgyNzh2C2EK345V0M04YX5X4dRRbzcMKHNDlOu7Gy4YzNTQh2HnNUBYUWy2K1V96qpVR
	8NgS1hKP3PvqfrfoT3U7bFqjTxLvtHNKZQ1QS1adubciNexRGtz37dB+mUzNTvcnMNnjXmTbjfA
	UH8epYhgDjM2CILL/2NTL6WRMkJJD1d3eTR8Osw+q7RWNXxv0KzKFqIbIIiFN2gBdaO3zlA50K7
	/YVaJq3gOH54ZBf+RQ2iRj5wder+rfvdPE6cW/w7uYcDy+yZZ4vCiwEi492wqwLHEYQPJWeW5lS
	qiyuHnNJcVA+sTjLf9Z3cfNHaoRuemYFUZeFTLeX2eh2pnSUbJXRpZ8BNghUJaSKN6+uTHz8V9/
	R+ZydXW0OaI4rGuAmPmIdWzLIDLMkJDRyg3SxprsAsdpKszOBCUCUxkUG28gk0fTYmghNuQc/6Q
	PXBg==
X-Received: by 2002:a05:6a00:b91:b0:8e3:c5fc:8de6 with SMTP id d2e1a72fcca58-8e4ff6de794mr1233225b3a.25.1796772199448;
        Tue, 08 Dec 2026 15:23:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:18 -0800 (PST)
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
Subject: [PATCH v6 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Tue,  8 Dec 2026 15:23:06 -0800
Message-ID: <20261208232309.156415-5-rosenp@gmail.com>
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

