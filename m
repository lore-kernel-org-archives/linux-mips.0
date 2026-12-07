Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643633;
	b=IDR2c+11/MVUEEHdz2I/E0a0NWh4LBkibtDoXSNDgWHiOlptB4c2kQVi3vOcgYkeXTjP
	 unYUuyxyLpC99nIOunNRXALwv9mNP9U/cSbtYotiAt2k2bc7Me23Q47BIiLApwyga+uMK
	 LdFZ4Hw1mu0Bbe459Ki//Dt5a5Ow8WbCgbka0nNx/paBC1Fh6a8nJHxSi1OZpTMUv2A8/
	 pDIRmE9Gxt07Y71r+lITWjNiDPI841zAe3efJIzvQrWaGr1oFKYs20ktRLAqHg8nclyNM
	 cAjtcHaMzdxQC8YHcU0b7sjAlB8mjzJCeXN6IiGd3VEhfJhsiTJZr0iBoIcyaMarScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X/tuwi53Hh+8v/XJOwxlWDm+4TK6IyEq7LKJzT9Tjr8=;
	b=nhtgQ2gqFTkpNfMXYiCHZ3CW+ltQufUx3ZBIRj16ymlD+psTWaADsXIp+sEtDi1Qie+W
	 6Vt50Sei7nw8Dn9Dqa5ziLmlb86QOp0fi4yGi3Njavo4v9+8Bip7avJ/axbHApjveNYVZ
	 /8AZFjKLL6jD/XtyCgwH0ggr2vpmFwAkq8bOQ0ICQfmbFbLlk9X2dH0nUvaXQrhWHzn+j
	 1fYI1bzRSqv9/WyOmEx/BZ1WGOgzJ7laX7veVFYXTargPiv0+dFHB6NISQ/OfAngYBOMR
	 ckSJyMZM2aq/J5VMC9kmVZSS0VUGbxkKZ26VHBGKGSu2MKjCxYTmIWeAm3h3+hWqp1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCMrSabX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F16606A6BB;
	Mon,  7 Dec 2026 11:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCMrSabX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 387161F00A1A;
	Mon,  7 Dec 2026 11:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643633;
	bh=X/tuwi53Hh+8v/XJOwxlWDm+4TK6IyEq7LKJzT9Tjr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HCMrSabXdUqnohhI846h0Yc6zhwcgzRidFrR8r3sF+gvhsZcuRjogUpheeUJa3KCn
	 PM6auRANOxRaM6h/R/48+MfLd0gRmCxTAGpnmebMeyD4x8Zuzu7SkCJvKaX/mJwv/r
	 bH/DpGlOXCGAVCf428/FchCzSng/npaO6cf2Qsib++iRQb+ULJ8h9eV2tfKMvYuau7
	 GJM9X/pUaqXSANVJwooR349rEFQVuFXDPY3T45oHqPMd/aZx2PYfbu/eh9Fxo8nkTS
	 mTUQGZiTc8fzii2wUrrljH+vEnGXZNPMmVKkWAw1qxo5p5lpzBa4L/nGc3Sq9k3rvF
	 IHTt4/ysk512g==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 22/30] MIPS: SGI-IP27: don't register a w1 master on an XBridge or PIC
Date: Mon,  7 Dec 2026 12:39:36 +0100
Message-ID: <d849752cf5260a30488b36cbce8bb6f2221159f7.1796598827.git.kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796598827.git.kaloz@kernel.org>
References: <cover.1796598827.git.kaloz@kernel.org>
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

On an XBridge the b_nic register's 1-wire bit-bang path reads back a
constant mcr, so a sgi_w1 master registered there enumerates nothing but
phantom slave IDs. Move the w1 registration into bridge_w1_create() and
call it for classic Bridges only. On IP35 the L1 supplies the board part
number and MAC address instead.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-xtalk.c | 41 +++++++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
index e956183d1a3e..123e96fc214c 100644
--- a/arch/mips/sgi-ip27/ip27-xtalk.c
+++ b/arch/mips/sgi-ip27/ip27-xtalk.c
@@ -38,13 +38,10 @@ static unsigned long ip27_cpu_intr_offset(int cpu)
 	return cputosubnode(cpu) ? HUBPI_OFFSET : 0;
 }
 
-static void bridge_platform_create(nasid_t nasid, int widget, int masterwid,
-				   enum xtalk_bridge_type type)
+static struct platform_device *bridge_w1_create(nasid_t nasid, int widget)
 {
-	struct xtalk_bridge_platform_data *bd;
 	struct sgi_w1_platform_data *wd;
 	struct platform_device *pdev_wd;
-	struct platform_device *pdev_bd;
 	struct resource w1_res;
 	unsigned long offset;
 
@@ -53,7 +50,7 @@ static void bridge_platform_create(nasid_t nasid, int widget, int masterwid,
 	wd = kzalloc_obj(*wd);
 	if (!wd) {
 		pr_warn("xtalk:n%d/%x bridge create out of memory\n", nasid, widget);
-		return;
+		return NULL;
 	}
 
 	snprintf(wd->dev_id, sizeof(wd->dev_id), "bridge-%012lx",
@@ -84,6 +81,35 @@ static void bridge_platform_create(nasid_t nasid, int widget, int masterwid,
 	}
 	/* platform_device_add_data() duplicates the data */
 	kfree(wd);
+	return pdev_wd;
+
+err_put_pdev_wd:
+	platform_device_put(pdev_wd);
+err_kfree_wd:
+	kfree(wd);
+	return NULL;
+}
+
+static void bridge_platform_create(nasid_t nasid, int widget, int masterwid,
+				   enum xtalk_bridge_type type)
+{
+	struct xtalk_bridge_platform_data *bd;
+	struct platform_device *pdev_wd = NULL;
+	struct platform_device *pdev_bd;
+	unsigned long offset;
+
+	offset = NODE_OFFSET(nasid);
+
+	/*
+	 * An XBridge's b_nic register reads back a constant mcr on the
+	 * 1-wire bit-bang path, so a sgi_w1 master there enumerates only
+	 * phantom slave IDs. Only a classic Bridge gets one.
+	 */
+	if (type == XTALK_BRIDGE) {
+		pdev_wd = bridge_w1_create(nasid, widget);
+		if (!pdev_wd)
+			return;
+	}
 
 	bd = kzalloc_obj(*bd);
 	if (!bd) {
@@ -152,11 +178,6 @@ static void bridge_platform_create(nasid_t nasid, int widget, int masterwid,
 err_unregister_pdev_wd:
 	platform_device_unregister(pdev_wd);
 	return;
-err_put_pdev_wd:
-	platform_device_put(pdev_wd);
-err_kfree_wd:
-	kfree(wd);
-	return;
 }
 
 static int probe_one_port(nasid_t nasid, int widget, int masterwid)
-- 
2.47.3

