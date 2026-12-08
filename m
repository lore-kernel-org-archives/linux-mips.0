Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772199;
	b=m9piXYSR5d8/wYjciDEyCayVpRAhHd9MsAwA5nG740/+LEVDa7m9k04XG/U2vCnQFD5V
	 FObVEdggwE2Ws4Q3U2Fm+L7lIT1e/WPECnyUZBwr16aTFtaxYdLm2NzmxjrG5ZrpjtNei
	 mbjjGoVbWnnnL3DPaslDDMQwGgw+avaPiviEBTIDFlPYqgSJvlndtqZLhRvi7YMEHVBS5
	 rV9szNZlGPdXs06TtIVId0VGrSf4gdSwqiu6uMFE2UT5giFt97ETkrf34fceOUwwVfVD4
	 V1WcCNlCa2P9ORrGOwjXCz+5QcsJ6Q7PUFdefRUGjhioWIfdyrACmjXAXbXj8QZbt1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
	b=lWJmdt7/WibgyfILXNyG91AAtctJ/G58PFFt8yvWTTdPWrmIDuyyMYJRVBz7vOupfUVI
	 6IF+zlx2vJZFy4xFcIQudz+1tgWIhJkOy6dlDIdZXochSi0bhM5mKaqpN1ppGR3H14HYN
	 N5wo+vnjVUfgFmrLLZot4QVk70975CjU9SVCXoDaYzQUhZYs9pm6bkkeQBOL1wVytBF6J
	 YaHzRPr65GARXeYgsYUMpxj/w3Pv6cIT+dAnOY2lWACl64H6+YSt/0Yaa1tNjw7iL3sVw
	 zDZ44adlPVYeUQou2lIf70tYzpAP3pI+EJ1ffzjlsXITlSMHBu8XYpd1whY+WuHdJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rKtMWX/8";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F04606A69B
	for <linux-mips@vger.kernel.org>; Tue,  8 Dec 2026 23:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F04606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKtMWX/8
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so119188b3a.0
        for <linux-mips@vger.kernel.org>; Tue, 08 Dec 2026 15:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772198; x=1797376998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=rKtMWX/86dxY0I9Cjm9DD8ufSFK4HtKP/Yih4GQCfvwM6s6ywYXK+qhxv05GJsZ0Y7
         V6R6HiIgWWjDjJtwla7BELeLT5IJzVEFh5MFanT/AY2dAPxDOmojR6a53cE7BmG+nzyI
         SL6LizKQw6jSaOmi0zNHc9JvEXkkaH85qkaiGswev6kYF+OefnuTnFKHWS/0hJhKgulm
         pvWB7ClDnAc75dDHNGOPpdsqMDKX74prOeBU/pzmbmD9k8nj1dAtbLg76XwFFJ2K3SQi
         j8G78nH5VMEdBPY7fn9xrCWd4YCOZ5w4Zj3LaScEMH9gxFJZNOHz/U07/pYNNvvzzzrc
         iDEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772198; x=1797376998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUYG2cZecFGm9Lp9dp2sk0jnVxgHYdcmXwHzyJVRWHQ=;
        b=bA2bnLy/EO5esBGDD5Qyq38J1KlsHB5evEg9kBOkfQ+8OmqCpgc5R8diI9GVNp+WIB
         FT3VJUOjw1s7JxAw3ThT9R4ed6wYdr0Za5ofONX7kxBQO93lm1axys0DZ1sOm2OmGiMK
         dEqn5/H1Z3eNeoGQy5yilPt77O6/x6oEuQY1vPMCTj1awvWCtYdExJPUqJPjsrWHFT+w
         lV8xf2ab4fFCpMBuzC148oxq/XEeN46G47BoceP+BRfrrj4SLdZ9nn/2zOQu7KPJiJMp
         YBBH8UBBoj2BmdgEQBR20s9w6XjjT8B179BL/yL2TkuUBmtZtRhWlYCnTbf2q+q/wRc2
         7+vA==
X-Forwarded-Encrypted: i=1; AL+hErHAsz8FK9PThmuRiTDcqnNjSBGh4Yfes+Yvu9VaalnhqNBH6Qmc+nUsivsXFVC3TOTGDJvT6UpjyS6/@vger.kernel.org
X-Gm-Message-State: AB4q+uHzgUeHFYkGZTONf31Yvo0sn4px90BgXFN6UNV+Q2nWNHJTwaXo
	bW4/SeqareYVAkDg85jr7IW4pTTa/GvaBPMhpxbWQt5PcbvOCgK5OKFx
X-Gm-Gg: AZFdTZePcu+s4L7sRIlZxdzRxEXOShHDyLIYxNC9WzVC9rTdFJ7a+K4M/+H39ed9vVc
	qumt2QAV+VltTTY+aIVEKpyHyn1EKfcWqTIbk89UxrZ+vdlNSg53ICzXqA+kT7YT303/wPCnTiU
	D/Y9ZJd8gF45pTzffjnphkzfEe8tNvicgDVNP7/Be3BZHPCAry7HnXsQ5WWeUrmE3J9ssoEhqSd
	KCFeW7Zywkv1ACrbw65ar0XHnChduOEbxaK/Y+uBtc1J9r6F88B7K0MMRWEm4d7c/xPqRR06Iwk
	CcpJzRfA3e25VasYTygiA6ECUFYtrARcI6i9TnL1yyVIEojI2lnLG+pyXuRQkUi33Hf5yP82a7v
	QWqjpbSmNqJs7r2LRgqdZpSyfC73XWj5PNkNFlJUTB6kuvS4HSPipEyuwydx9kRVGmUs6RkpbjA
	RnmFgZpcVNOqRNvmGO4LGLeJCsbm6Do77WH1cOwYBQ6hTJZeCHnGGiAjoqBlK8e1R3FBV6n8DVH
	G4W+/yTuqEw6oPG4z9grqqOXq0AvNwUG2UN5kM+pWV74RVLglcUKkypMw1nAmTxiGLz1nmdRxMq
	nUn/IMRihpfj3pbPvyhdfwd80JYSawoIBI8Iw/p6MZhDnxKZ3zjtbEGG35cnBgEZ8INSjJuWkya
	n1y+IuUxIQA9DpbSi8n+WJAZCkC0oXrfp6A2pHHIuHMDsButnXlvrDvKzagz2EeSQuypSkKjEDm
	5pgLQ=
X-Received: by 2002:a05:6a00:2e86:b0:89d:ec58:ce47 with SMTP id d2e1a72fcca58-8e50088fb48mr1139533b3a.55.1796772198048;
        Tue, 08 Dec 2026 15:23:18 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:17 -0800 (PST)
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
Subject: [PATCH v6 3/7] MIPS: ath79: stop using ATH79_CLK_END
Date: Tue,  8 Dec 2026 15:23:05 -0800
Message-ID: <20261208232309.156415-4-rosenp@gmail.com>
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

