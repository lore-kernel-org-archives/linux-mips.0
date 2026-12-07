Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676135;
	b=bq2e76ftqTLtGyphJjGL05qC89xvXuvGD3ZoNrrXMs9kaflQmSErwDEBsIbar+4IqNPM
	 nwMLGLWSoz/pJiPQfb4fxWwIXL27s0SD0SA9VgngelZA/Lut09DQ6fUESlrBnhv4NNeqp
	 Wl/DgaaAy2Q19CQUf82yPvTpxU7DfN0qxG0A9I35sNwAm+kQjqCLGDK2/C9aS8Hp1Meqb
	 QlNFAP2QXFie+3AuPaLHsyMZrZUNTWybIwC5lw8G4J8iTR0SrFnSsyHgr+ulrtK5CEJBB
	 bYUMY+IbPTHQm7BSjpYbEauGIB0CH920l3lJsBFiV575K/TFuASTXPAN2JffWXT6DUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=4KXJ+exRXPcTLb7bdXcfqRaEO8JzXUkw/Gb/FiTXnTH0DGHN97otBsAHidorHmVX3oAX
	 xpo45SgqhHOfT5zLZEp1arKDkk59rJsMk3l1ggpzFTimak3fGmB0DzSF91rwDK3rW89MU
	 LW8z0zTC53dSimzGhmJfvB2u1KjMjcOApYk8VD5hQKtVNIN2IyFTYC2Jida6R62GTTudE
	 ZPbDD55tihZQMC48QmvDB0CV3ttLtRzSMT1BTyLO8Kc5ol/h7S+Kq4lijblW6ilDrQE2B
	 S22lQYrTiVWQ7BasdD6DfLyEcOGm9bbJ/2JG9pp5kR21/Gal+TyIU12HXoVa9jYpQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTaxkCVL;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1A8606A6A4
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 20:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1A8606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTaxkCVL
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03f3631b2so23856815ad.2
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 12:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676134; x=1797280934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=NTaxkCVLrzadKEUWISss48ZVFpKs7TPxlP+R/XlsmEu22UIXkKIWETQm/GdzWw9YQy
         vVXPoE9+LMHSNiNhKQJRn8qhXdWuCBYN2M9i3bV5DZ0bLcwkwqy8P7u4nff6tB7KxdoF
         sEPN33dxZhg35Doao0aoOUTdWlkZPb2IGZprAlvEE7YC8gWr5MC0Hw4r6sLGQZ3dNWSG
         Dkdr2bdDYViPHzxN0bDWWQ7cSQlpP9WJ3ALUEWJgoR/7qGUDyYiDpSKYwa1li6nIVNwZ
         QYc40TCHVGDvKPhytWa+VXiCV4ZHw7WhS8NhlKLyXV7RiI7BA/yvgZHJb9FuedzbgxNU
         ZvoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676134; x=1797280934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=0GhxPVBIi1w2fJQlZ8sa2KQODYF2Eqbm8mNedBrAzv/Q1jSGs6WF4YVRu5FfDPtSSx
         LYokxb5p94mnXA9ueFmRuK0JGQdrf97O7knPfzGPt3CJ9z08sG7keIAR3s0kkZMwO1A5
         KUJW1E4axj1gsH/luoY29M0soDTGbu6iAnWdbgXs0o7dCIzrpZitbJEiHn0q90SguJ0S
         rl9S8n7txHDFmZ7VIFam/2OhqtbDz3HAQ0KZo8Jd/NtgEuPbrSsSdpYb0fBIAh4oRwS7
         SyCHcjYJ/7RhfplRbV+iygJOH7zQbR3N4RjuA3fLZ9Qh/HqV+hQVafqSJjwG7gIX2dL1
         nQSQ==
X-Forwarded-Encrypted: i=1; AL+hErG5lKOP/4FdvFfM8dx2Rmm5l23SHp/4PdF2OvwZ1x+wTO5UCT9WRByO/+BgW1RYIE0+XZfQqYdsT2sN@vger.kernel.org
X-Gm-Message-State: AB4q+uFDtRD8ME6UA8VnUYdx+FR/pVH29U1Mm0t1IovFwmiACjzbQidS
	Tuyyht0QdAFN+OThCSEA0278pAW5SfFfyNjKrC8+AF7cRMnF/4P10hW/
X-Gm-Gg: AZFdTZcsu07LOjnXXLxKT9iTYadq6mQ901p13UUy/0yIt2gAnh5OEPYTn12Pbxm0RiP
	CQ5TGAxSgpMzODUKgODZGjYE9q3M5cWtX4PYp/7xM4MqXShxKZEGf4CoxQvUoZ2RZTjNpHZVCBf
	sLBo3rrNpbd2yqqFW+366rgGXs1DTs9/9vCvCgub+m3L2NGgINflRbsxaMtG2j5NErFPAGlozuo
	8IJIFXmWnLTlXDLzm3S33rvnLgM6tKDgjMmISPCzKbjZ5zz22atk5EIoxeyGCQkPf5w9FmhFbW4
	nyHYyG9gcH+w9AUG8jeEfKwc2D8U9fxEuol9VflxTOKw3jhJHKbHWZkD5Yn5WamYx23mIuvAMBJ
	vD9VpuZg6EWXxXeMSo+VVLZlbRqfY3p7Tfna1IBcq/aimP2jndarsQIZELhLzGL5BtsCq7RotLM
	BA/4FOqCx692as73gbVnnaIaY8GZvf+ftK5NdBpOKPiweVvXyKht9FPTqgr48zuVaU+VI7WeowP
	Xlu5xn2IturLvIkALNkLgK1zyY2TolmnDv5Ab7YmziY/fJPnRq2SgoTcJObvfMkFO7jc2TWkRma
	rO4yhNBDOL1Xn+HlTvcViT0c+Tjwrpohyv1VxUOAYbAlmhwa5RNcTk5jKxEA/c73qMuJJ/Va4ey
	j6EJ7uMHI/WZTn2tB4Smxdguh0RyEcV/Oq2OadfZhft1iScOXNVKTjIRK2Xl4E/MJdn0tcopwHQ
	hk8A==
X-Received: by 2002:a17:902:f706:b0:2f0:4f8a:c166 with SMTP id d9443c01a7336-2f1ba181c8emr100612935ad.56.1796676133378;
        Mon, 07 Dec 2026 12:42:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:12 -0800 (PST)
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
Subject: [PATCH v5 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Mon,  7 Dec 2026 12:42:01 -0800
Message-ID: <20261207204207.55818-2-rosenp@gmail.com>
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

