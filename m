Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643621;
	b=0ia2Pmw0Z5f3+O4YvLX1oHqMqGQr0AXrdZzVIejZAa8hhGtUiMCT8ONtrHebS9q23mqT
	 19vFfDT88XM6CPcEKZY9a3a82nc+3SdGsFL8QdZjUHwyICOJKXB+AQf10MGfe3K6WdwHw
	 XI6M+husv8AdmsSUxszLcdHktL3USyDMTrIJYhQd9tTSuqFQiQijAHcZKfFEtnrfSpXDq
	 XHga55oolGPukv7L0/s0MQcwCOTTfI20BXdcqjuqw42Tk0Ys4qY+rdDiB/kW0rEUMuqHu
	 Rwi/g2sFtdYYfM1DaSx66qX7NpHr2xfbNdtzH1gdzFhI/VJ/UPB8DU4TF83XNRi+Y9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gujBtG5arjAprllHraKPEWQy6QVU9PHy3SdOvprYnhQ=;
	b=acKi6QDQRRIkZZG32KYhZtX5K0tJBs/RkI1CtDLC8RSUU3rn6/Qqwu2aCNS3reXkijAA
	 yOmAj1V7IvDQ8dh5nCous4iEJOGinUkLMAC8MT9LYsCNnQyCplvN57Q28yruj9styTUc/
	 D0VxKKbAlmGIPOQr7+CCoq6gKqKHIoo1W4OdgRRJA74iCfM/HiVZJi8lZJaoaYg/AUW9n
	 dLB4ckERWo2q05Cw5FjeD1OQNn3likiVTsMR5UnUK6B9YlTPkMJOGySHn7ZnossPM9yUT
	 TQUjw6qkyt4c25/u9xnMYVZJi0TT3M2yiNaWz2k+nHpAsNtMl8Gm5QkaEGj+RBGlVgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQfEf1qL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FAD606A69D;
	Mon,  7 Dec 2026 11:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQfEf1qL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12E241F0093B;
	Mon,  7 Dec 2026 11:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643621;
	bh=gujBtG5arjAprllHraKPEWQy6QVU9PHy3SdOvprYnhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EQfEf1qLDCOVpHqIrLcHwj8yIGHOaELO5j5qfOVwXub+d5rOkIfTRpdLRwnfOjOin
	 yTs9UlV6jPOxfldwpQYHNzsN5rSZDX1+gBpaZ4hsmJk2Cj514A4FPhN83LrxJsEoif
	 /d5Kx0eXz9q1uvwdt85cBpfUMi3yk9IbExXNE+g91fz/FjCxdZBo+3VxlrMJzX95th
	 +vD2JDj+1smLqxQbPkW3gGGrD2yYNk7A4XR6ra/OgUJkbJnZ31EqxWB14T/G+dDRcC
	 8Vm0I6QAVNOTNujril03W2LSyAAhDzq7YoxcsMtevto6JVSkprL8BhzISayS6dheKK
	 6ArdosGm320fw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 15/30] MIPS: SGI-IP27: recognize the PXBow crossbar
Date: Mon,  7 Dec 2026 12:39:29 +0100
Message-ID: <bfb8316df9ddd59158149673e404790a8fd1b402.1796598827.git.kaloz@kernel.org>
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

A Tezro's crossbar is a PXBow, widget part number 0xd100. Without
recognizing it, xtalk_probe_node() logs the widget as unknown and never
calls xbow_probe(), leaving every IO widget behind it unenumerated.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/xtalk/xwidget.h | 7 +++++++
 arch/mips/sgi-ip27/ip27-xtalk.c       | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/arch/mips/include/asm/xtalk/xwidget.h b/arch/mips/include/asm/xtalk/xwidget.h
index 6dae5d9628f7..8a0b8458deb3 100644
--- a/arch/mips/include/asm/xtalk/xwidget.h
+++ b/arch/mips/include/asm/xtalk/xwidget.h
@@ -109,6 +109,7 @@
 #define WIDGET_BDRCK_PART_NUM	0xc110
 #define WIDGET_TPU_PART_NUM	0xc202
 #define WIDGET_XXBOW_PART_NUM	0xd000
+#define WIDGET_PXBOW_PART_NUM	0xd100
 #define WIDGET_XBRDG_PART_NUM	0xd002
 #define WIDGET_NULL_PART_NUM	-1
 
@@ -183,6 +184,12 @@ static const struct widget_ident __initconst widget_idents[] = {
 		"xxbow",
 		{NULL, "1.0", "2.0", NULL},
 	},
+	{
+		WIDGET_XXBOW_MFGR_NUM,
+		WIDGET_PXBOW_PART_NUM,
+		"pxbow",
+		{NULL, "1.0", NULL},
+	},
 	{
 		WIDGET_XBRDG_MFGR_NUM,
 		WIDGET_XBRDG_PART_NUM,
diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
index 13e83f2d85d8..91fab16edc94 100644
--- a/arch/mips/sgi-ip27/ip27-xtalk.c
+++ b/arch/mips/sgi-ip27/ip27-xtalk.c
@@ -21,6 +21,7 @@
 
 #define XBOW_WIDGET_PART_NUM	0x0
 #define XXBOW_WIDGET_PART_NUM	0xd000	/* Xbow in Xbridge */
+#define PXBOW_WIDGET_PART_NUM	0xd100	/* PXbow */
 #define BASE_XBOW_PORT		8     /* Lowest external port */
 
 enum xtalk_bridge_type {
@@ -248,6 +249,7 @@ static void xtalk_probe_node(nasid_t nasid)
 		break;
 	case XBOW_WIDGET_PART_NUM:
 	case XXBOW_WIDGET_PART_NUM:
+	case PXBOW_WIDGET_PART_NUM:
 		pr_info("xtalk:n%d/0 xbow widget\n", nasid);
 		xbow_probe(nasid);
 		break;
-- 
2.47.3

