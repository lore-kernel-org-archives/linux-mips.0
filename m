Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933834;
	b=ZhOzW0mIlZeuww/rfOhTAbY+Vxp9u4kEj0nrGb/gi6mbU8msBsBkpAec+y+OXrrLC884
	 Hm7k1THVWryunbjGTmxnQ8Mc4wLPx7xvitPy3x6LrA/5/LPrtItJne2UNoyng2WMA8JMY
	 M5EhHPcQmf4RM+GrllRDjAeOQKpakpwU0Wyt6xUsqSkTFermxpT4bniSp833TUjKqWCkU
	 OCOJouB2/sU0SDPf+GL0IMab8LnX9ak3LZlVeJvQw59tAX1YXZw1qLbNDzAr7MOiyw1xh
	 Dc+R0k4JjoxikNWbNS2lskPYyf93xXnZhIwnAD6OA2a7RDgelEUVdCufti+RloUQQvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=q1v+TvFCz9s+jmYSSy6XOWBi99Si3KOeDNMmwNT19fytCiJxdMBj6CG9o2Q4iK+LhhRU
	 CfebiWwW5S2dyF8ti3TmPt7fx3kM4KPJ6PbsHEuJp9Cxj/f0sE2+Ee0NypiYAawFlRB/3
	 IQnWkMz9B7aHtoanafHZNJothhJNiLUtFER2ft/7fd1PpsK093NpNrCTPBusPnHpJiSUT
	 OLWpmAwAFFN+Ae3VhZ3O9lnUr1gJlNTDdnsK+ylqXeMHZ7lf2HQfV7YcxKASCL9fJLsLf
	 dxVT8yo8shWm3bpzho3+MNwalElqNOp7efDObaHs6O7siEMRQlDt3Y1cCBnqCD11i4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DurqvLNV;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1FC606A336
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 20:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1FC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DurqvLNV
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso371547c88.0
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 12:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933833; x=1797538633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=DurqvLNVrcHzjg8gCXbjeZn6w6jgyrml9YtYs/BLMUklLdDRn7CmG1bcP2+Nx1rlNT
         pyK075Fd/DZFIS6Z5PTTNEue9lq0qDSIzM0xQr6Qv3Z+JQTTg0Qigf5BTArCSoYje9Pc
         OGaanLCs/dwYZL0fzqMJ163ng6QDGE7yeEZtb16fH2eOAClBfDvU+Yjhf/VfLrNIwew7
         l9W1oBrXs8sd2UQ8jiK2p3BOHBymB9h1V4MMj14PrTgJRvWek5RzJFhl6DZnrNUpF6ja
         7tTpNUlwfX5bQOTRGI/6XbnO/LJWkW23M+tqW2Td3mCHU6ogzc/7QgVFJtLuSk8Y9YUn
         69LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933833; x=1797538633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=X4JlHwQ5n4ApH9rWM3Rg+n3upSZKTvHjdiKhdRwojXuY14kZBI9A36aD2BjZHmrM01
         qyIGH/BPqRY5zirLMCHsRyzgMA6HR/sSBFGt98w1mr6PsR7phI9AX5dVYfjiY/BFzSOx
         1tpa3i/cyuOwdNdrIuzggDn5AQT1fDhjTKs4AVf4Pi5qTTJlOCK0l+8sMHWfM3rUOcgx
         oekE5szctUfr1lj+romlF+bbQJbs0ZEz42no+gSCYU37GvavY0/Mp5Icjcr1ngcBUrBb
         7CHLpVGtRPwso2y0G3ibiqIlLYobzCsxZqOCAxD0NddbbikYtz5SGgpASOCBj5fcVaTP
         U+fw==
X-Forwarded-Encrypted: i=1; AL+hErHd9zVRsRB1hFe8c9JnyWZeDGy2Uzlpl3UDB63Q7zmfyZ9In2itEg1SxVJLZa3Nw8gGwjLYTAfpOPhN@vger.kernel.org
X-Gm-Message-State: APuU4Z+o7PZMCZvT6WOgxHq3vJxsc76zgFszWOtEDHZuECj6NfOJHMWi
	6d90ErV5p7N4CmxU1g9SlJl63O11wMhClhraM0jssu74Gqa6CSVCoMY1
X-Gm-Gg: AZFdTZd6KZvNWZ/sFu7z8uuCnZvTODu7qgY4YIHD+/8Og9n+yhU/MgwaNmhoH64icnS
	e4MBGaro8/IeHWlIzYCbe0rJ9W/E/YkZu56IBjx8amcbbN4JM70k9KR1QFNRgP3toVdHLr/SRf6
	I+WPSnvO2dcWQVXRGggvCMYj/x/cCpxxwxigSKKVKT5qf/BneIBshjt8tMTVGvT5Nb1lIaoKdYk
	gzsIbjCGWca7PsrlqNzKarFOWo2kUsBvzNtAnTwVFTE8ws27bJTV4cQo45mo1YW63QGeJCWlLyX
	HJZQWoSxuoriE/zppUBjok6jFyacsxKnx9tRrkxxlqTqAP+kw3rViAWUo6EDd/2ISFkrFZzdKyJ
	GWFAbzZ957FPbnluXFHmbXZr6hSSQ9OE4OFpYK6au2lUT7vCrelVUhJZ2F7b0RfgAX8eKFrNRGG
	U1YGMG7lYaH4esL90od0mzbHPv9VOnSZ6KLPQblHhftBXOAiB3susmZjLN7hLn+qj1vIzzj2ylv
	4HWYrHTo5pjzbKoqm6VqUehadIxZreUJDybEe1yhGFSms6nLQUQJYYwhq4uGiDY0iXiztneMFCb
	bR9dpiqY1lHJXtEiItvX0k+Kkgqt0LsBPOAQPre5HcLwKD4N04adqU90Rn7YkwpVRJqHOeO/ZWa
	F46EkNB3TCahaX0BhA2ucgboH1X+TDq2b2GZHd8DYisvD0Y3bN7pqqNNKOVF0H58xVsdI14EmFk
	QKWd8=
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr597555c88.1.1796933833107;
        Thu, 10 Dec 2026 12:17:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:12 -0800 (PST)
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
Subject: [PATCH v7 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Thu, 10 Dec 2026 12:16:42 -0800
Message-ID: <20261210201648.76083-2-rosenp@gmail.com>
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

qca956x_clocks_init() enables the MIPS timer interrupt in the misc
interrupt controller, which QCA956x needs before the clocks are set
up, or there are no jiffies. That has nothing to do with the clocks,
and it ties the clock code to ath79_reset_base.

Do it in plat_time_init() right before of_clk_init() instead, which
runs the clock setup. The order is the same. TP9343 boards use the
QCA956x PLL and took this path too, so check for both.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 10 ----------
 arch/mips/ath79/setup.c | 13 +++++++++++++
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index 1ae8b21ef04d..dfea050bfa6a 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -538,16 +538,6 @@ static void __init qca956x_clocks_init(void __iomem *pll_base)
 	u32 cpu_pll, ddr_pll;
 	u32 bootstrap;
 
-	/*
-	 * QCA956x timer init workaround has to be applied right before setting
-	 * up the clock. Else, there will be no jiffies
-	 */
-	u32 misc;
-
-	misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
-	misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
-	ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
-
 	bootstrap = ath79_reset_rr(QCA956X_RESET_REG_BOOTSTRAP);
 	if (bootstrap &	QCA956X_BOOTSTRAP_REF_CLK_40)
 		ref_rate = 40 * 1000 * 1000;
diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
index 4e18cdcf65a0..d9e1cc77ad04 100644
--- a/arch/mips/ath79/setup.c
+++ b/arch/mips/ath79/setup.c
@@ -241,6 +241,19 @@ void __init plat_time_init(void)
 	struct clk *clk;
 	unsigned long cpu_clk_rate;
 
+	/*
+	 * QCA956x needs the MIPS timer interrupt enabled in the misc
+	 * interrupt controller before the clocks are set up, or there are
+	 * no jiffies.
+	 */
+	if (soc_is_qca956x() || soc_is_tp9343()) {
+		u32 misc;
+
+		misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
+		misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
+		ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
+	}
+
 	of_clk_init(NULL);
 
 	np = of_get_cpu_node(0, NULL);
-- 
2.56.1

