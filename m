Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772196;
	b=p9bCMpXHa7XNxh0gkcBOCKw5GiWApe4Dl/+3cLpca1uY5uLnXLkGwjkP2dUE4O0myNQ5
	 zQH+Ks+uRvhBgC11opJq+5WbgGYU6EvMmhHCdOYVxH+yI/Ly3UOE5jp7P/svYxDEAe4Zi
	 OtjXxYCJAjElo8lxO6lc6WemlqBHuby6IUx7Q/Sd21gmU3I2Nrd9Y///xZ1fTwAA0YiV1
	 U7Z9/skHFAtzNJGhPvPRWr3af7eB7SzMZH+3HUAsiU4YDIuLTmjx7B4kxiwdsOhU1A6VW
	 b3jZUmUeIjjcFrLs5HuvXsVEIgs3s714mkGN5IyMRcCCAdOEZgmyrchtf+69sZuqk3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=5pFT0iqiMkRwjTRpxS2wjwUBBGraQNa/4jstuFLala22lubtwVTTdLoeDaotfmEZeDpI
	 9Ar8SPsxPZXVtsHlf3nU33TGv/VeqR3DNFN8psFc0DsTfckOjKjM7eP42kRKKuKuzuwlp
	 OyxO1ODgD1JYqS3J4WtbFFiTqlUOg7MFn9X3BiGs7IGf+u0ZowXur1EhNXJyM30TXD+ii
	 XsMU6s8PYX+oApacYhUEBHVrLY9k0zAzUrBvhhRkPdNwWcCYV4iqTiL+VuB8ArE+petsC
	 5+JG/F4eaAPNFvJWcv/RtvegenRCj/Qc7E6Rexe9tJW91TYUOKosKJ+v6tk2rNUpzSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWQjxVaD;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B1D606A33F
	for <linux-mips@vger.kernel.org>; Tue,  8 Dec 2026 23:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B1D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWQjxVaD
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso270642b3a.2
        for <linux-mips@vger.kernel.org>; Tue, 08 Dec 2026 15:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772195; x=1797376995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=rWQjxVaD4IB4EJ4k/wYzPq5cQHyW2BMN4anxnEeqM4Q+k42wNSql569g7piccaa3a2
         d1lAtyVzu9hgS5cvCLU9uKb7mFSwZ4Jeqfk/O3Qap1pSNqzInr7sHKrw9sfrcnWH8EK2
         wDEOQ7B/uS7YVVwBNieH7MMRPGwCi1l1Y8zInQq9zN6DQ8nLB6u4KCxh1+9HjLO18w6e
         ZgvJE+djMRjMiV16zr7wab2flNzT3MceeHMRr3yp+vKqwowWmCA19FLvXuZUIbJdnfy/
         h2xATlGctOV4S/tWKY/ba9llPWR1aqpLqeGpv1dpMD1DVxf3pAsazJx9Osve8kjYJM5/
         VdzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772195; x=1797376995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=HfC/ymo7kZbfpLj2Jclw55P8APNRDD9WkRbyh+xxr0NT7ZCWHfJpQ3fJiBmKnuDfcG
         7Jde8lwhTRL+8t7MlIptXVmGnhzXuEW9lAYBhQ/Ct5Cq8GvWkxwnw5OH62lrSoWFFpAm
         xJGce5qCaloWRVBcDKGs/jZ9VQtS2tAgD0vKwAs6fhoxgtK+p3jiMVel6aAfnlQqdtpW
         s1NUqGWlah4/dSHcPfuTQhFtcDFhWaZb2UxOtfr/WG45no9YuQSFoXnwVS9pBYiqYdE7
         C9Z9O/x7+P+SrckNq+zOlWDc0aqAtbj3ZkZRyi/PbQIdJy+ZQ/S3sJKkBTi+RE1+ow1i
         /ajw==
X-Forwarded-Encrypted: i=1; AL+hErHQdqlvmMS9HTRbmalVu3GxY1Kads7rai0BzXVujmbxBwacG0TjhM1dOyMI1xXp3q3RsM1BjCP+K4ZW@vger.kernel.org
X-Gm-Message-State: AB4q+uG9v7pgeMR03/X/0ceOk+CrHUmph2JqfjWmNZy+vghAbDBnyG7j
	awCkNynNH/ynLyI3PspDQTrXybVYcAyxbbBa7DDLH6/ZWutKD15UJsYk
X-Gm-Gg: AZFdTZeSfMbSsG42nBwpDpKD6/rUHke/Tnh5EefEfYcEK8y0V68Rn4uNxir3y64dGLm
	uf5sHymgta6Zz/tflY+ieY6M619e9htsBaE/RrPKDUOVq+UBA/h+Z0xlpdx2rQj4xoGorr4Q6Mp
	rGHEf05dqcrDt77QCeZEXvGwQP+zEiMmALXiOE3Jr5VE9xXSP7gvbHvocMsmGQXdlXuxgLj1s3d
	iQlKmly+VV3me5fX03fWdzviEVJmUPtNWxDdRDDXR8XHIEfuDRtvJUdRXOlL/1cw/kex/hKTdze
	2uKee043MPRlWmeguW/2n3ac5/e0ARUxn7tPWifd4HmNCiODNQY882fr3STsJOcyilRLrrzkabR
	H7xDZlC9XoF9kmB2XGVnyfzTUte2fR8zkYTOyHQuRa+Cc7GjKEUc1Cc1G9yHIBUPLEw3HOLKGlp
	/7LV4/3T43ZaGXdHhC35cy0hvSTSNLg/L2SI3/eDioyuVr/vyOpbBUcxHdrZszIcry/pLqmmeXx
	zBF6Rm++uIR3AOk6RySnjC5ic1JamOWUokSB+RTsDAUL9IhrAtJP+Mq18NRFj9dkxe/hhzRC283
	UuwWJLVjbzByFU6NdzCR/+RKCzz3FXUoQowkzOa6Hqj58nn6kDiF+xHF/D9UZl7RhHtx2H12MHF
	z/UdLcLJxFamjiA209GildAfRd7I91/3qrtKiIQRpbskt6dY9yG/qhBCqmXU07Y1tzUkpOsvVC6
	c9LA==
X-Received: by 2002:a05:6a00:4006:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8e4fce7fd80mr1287561b3a.17.1796772195234;
        Tue, 08 Dec 2026 15:23:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:14 -0800 (PST)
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
Subject: [PATCH v6 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Tue,  8 Dec 2026 15:23:03 -0800
Message-ID: <20261208232309.156415-2-rosenp@gmail.com>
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

