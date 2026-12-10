Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933839;
	b=XXkkFF9jwGz1up/kDP+KqRdIOWM+5YXlyCeHQX+QPoBo3qFMqYSqzj/sZwzu1qgqzeFd
	 MBpAGaVtTR2CkCPbSRb/XK80wzyjDLecLlttU14uPesbSZcUvutsa0HakiBE1sVPFUt1U
	 U49RrcVVZSqAgT6PO1VMvvISUacwS0sRy+ec1/4NmIHCBDfDa97Mjyz5lxZNFqlwjkfJy
	 hpzBQHpCFGpamGhtXCfJrGz0TdG2eFX2SC3qysFNT34Y7zSieYSdxLiKt1xHhgIBxnn9C
	 6iqnoOB7P8S155VQqlYy26y8dVLcjhixK5AIyUtDFbbRz7H0cdyZWoreMQnlZr7ubpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=J1/8CgULVYw/bXAohX9gWV9yUA3GJPubOyEz+DinX4rzASo0mzyJuhQmXIXSS3VKG0mR
	 ckoWxLwQJGllaLAdy95OLVfd78tWSe4a/7XMHGcYS7GoByM7XAtJdfy/DDzBspyq+iC4/
	 574c5dulvnJnstdkSxGjvOhoCROc3RZXS1Mo1fl8JtZFvTwKLr3n90zXWQTHBBTf0l89Y
	 7EDSVSzwFuW9JibnDBKMNXQ3MayCUTbbY1g5RKzu15vqs0zLHbWtg0ujS2pteRb/X/wqn
	 dUKYCc3CVLXLq81i95VsMKXbwr5jvY0uzMP2WYb2sxVgNfrxvm0tgeKcSPaGy5PBIHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdDL53pT;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23F3606A33C
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 20:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23F3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdDL53pT
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso371702c88.0
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 12:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933838; x=1797538638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=WdDL53pTEOrxjMH50I+kFnpQhGcsxKT4ZpEseK73NSaBd5bg1dN8FJeiyaxvTgQ54n
         KsLAVjmPbohaw1v3J4itDuezHQUvogOkVwg33upkd/sxxsyurCVlT3fZ8l+VxO3C0I6b
         NuJus3I3voISf92/q4A3iWkWgMGVn3HiqE2Zr/mB8Nc2b3MZb+UXk4YcRW4LdF/q7mJk
         m629E7FcA/VRbV4hR3NH6ebBvC9NBYoGboo/HSGS4LzdKqAdQMAQlPY7yx1BJ4l1DiQY
         6WtuBkuzf2Lju2lf9AXvE0QSI4Y8M0mh40upyXWOhfj6x7/rgz/HIoNZr0KBpFts08Id
         ZP6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933838; x=1797538638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=wnIogzd5vk0k8/oAVERsKHD30b/oHpLDPubMiCbXwt/Xx1iG649Nlmr1DJBNK7LkDB
         vpjPpUG44ebml3hkkYvHwvLz8yItXDq/ZZXf2d37apNl/LoY5l+2aku3k3bf1ts1Si2W
         b+k1fs/5zxdleKax3Qkvm6FPnz5HC/bNAT2Q3eLURYbRh8et+DbsqrEPzlp69ZDeUT8t
         8CmtzaaQzwVyIT2J41oRyg69sSZy7fMOfert0EK4pyFDsPuzHiw523PTDA1kqQs70mso
         31VX1nTaXStuzX2l8cjkliZnDnmBpwyVROumnuhIdmgCh7A1BWY5wmMNJydWeM/kf/dC
         YRjw==
X-Forwarded-Encrypted: i=1; AL+hErFUyqjWhhwMus3N2D4cQlna9gIhqYFMbz5839WjiavsNZfuIkcb+tMbsElsECaF9d7hGnXMJR2dENf/@vger.kernel.org
X-Gm-Message-State: APuU4Z+GvTXETLQ75G/+uxXdn8O6ZZ2UlFEAa00uy4dkseZrgV1vZPLz
	LnxnEtUA+hSnMqBXzzbp8qsgYunvmclG3zo8/uFgXAWf2U6RkRjjAys+
X-Gm-Gg: AZFdTZdtZTtSxKSg2UKHRmOlwrBL9GjwS17kbjF1XLgrrIUVT9GQvslxL75h/K2dcpg
	wQ36c1E4uPuYiAhIWuCoFCHXygK/8MeIq7fPIHWUJhesK/30377I1Q/5VMg+7YWpW0Z1EGAE0hs
	bGwxFkGOUSA3UrImy3Z6kDV7HcB7Cv1k8+OtG26lQXVM93OEGEgBM6yceReM8tNaYKYZ8dUEd96
	nbVoqd2XwZKpYiQYykuEmAQHNHDhbD8Qs0FfX2g7u359kzUKdCCLOLIUadY3KfJCo84ZJewuqSV
	vsRlcn6VzGXlcxEpeS7tN2MScodibjkukF0QcqeZ/vJVlVNfVwDwNRuLe2dC3NSDKSOi4kqedDL
	QHPG3srb9NOH4XUSmQaKWB7FduCtIM599PDvUutKMKM68PTl9ya4o2VYIjhXcgNdzuPp96X9o+Z
	19HlMEPFwBXXW35ajw1zzreLRmefFdKCxnmzgvdfBBiZhUZPHCbeZA/nXAPY5BiLzqemnuOatzl
	hn7JLx+IWg0FWUmPPD2ytJpgAwd86/lF/zhxfYHKn23UYGuXA+GpHcG7nRZ45EykKbSqh6jxJaV
	J47sRJLZ7zLwdFk5rei+iFpAvAJF6bctvgSp7Zl1FyPdj5AZNjnwAhtolOQYUmaJMK/P+U7/zh9
	mErne5L8WQSQApEpHurD2F8lJMz+nn9c2tvkVFIVSXqvHI3SbF8p42JckJG2rIcs7ryVu5wPynA
	pdjmM=
X-Received: by 2002:a05:7022:ec4:b0:1ac:91b6:8dfd with SMTP id a92af1059eb24-1b614df3eefmr784097c88.31.1796933837819;
        Thu, 10 Dec 2026 12:17:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:17 -0800 (PST)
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
Subject: [PATCH v7 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Thu, 10 Dec 2026 12:16:44 -0800
Message-ID: <20261210201648.76083-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

ATH79_CLK_END counts the clocks in the dt-bindings header, which means
it has to change whenever a clock is added, but it is not part of the
ABI. Size the clock table from the IDs that the clock code uses
instead, so the define can be dropped from the header.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index d72e4e4dff97..5c366965831e 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -25,13 +25,15 @@
 #include <asm/mach-ath79/ar71xx_regs.h>
 #include "common.h"
 
-static struct clk *clks[ATH79_CLK_END];
+#define ATH79_CLK_NUM	(ATH79_CLK_MDIO + 1)
+
+static struct clk *clks[ATH79_CLK_NUM];
 static struct clk_onecell_data clk_data = {
 	.clks = clks,
 	.clk_num = ARRAY_SIZE(clks),
 };
 
-static const char * const clk_names[ATH79_CLK_END] = {
+static const char * const clk_names[ATH79_CLK_NUM] = {
 	[ATH79_CLK_CPU] = "cpu",
 	[ATH79_CLK_DDR] = "ddr",
 	[ATH79_CLK_AHB] = "ahb",
-- 
2.56.1

