Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265684;
	b=AmIz7ymL6fc1OzQ6VMJBwkNsl9O1KU+YWaP6jD1fJD+Ygzxfxfbx+9q0eVtutnU+RZZo
	 un8bZUN1od4ONNMLuUMPEQv2m7/onWUBZ2g47fRDUgYrnBByHXajgTP4i59clRy78RzAv
	 KwLaOYiI9GaQmFF6i8qb7LUkxSbrAKWAfRGqUdwSm/aPxHIfHDH5CUeBQqhWFnWVHGDKy
	 HByXuQ8l/Ijq9n6tdT7HO1EQOSuxiCinELBODnNFTJruGvToBOxWml13VT+VITeqTUohX
	 5l3xoaSe1BZuBJ2xQeU7NRCWUXiSsNI3Y5o1dHmuTSffz63xu7kBwYkIu5Xfph8co1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265684;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a4DlDJjSiiRG+iZQNL2R6vJ7am3/KIfEw9w9e6QX2qI=;
	b=vI7KcL17O7UdfoLsjHq69Zt690jkr9jkyhKLY+Jpvya83Zcf1O5F2+y/mwqGp9vtZJ7R
	 vzk3T7K90Y6mQ3rOWTksa+XjDzOrmbSzGTss0D2cO14tevrSczJJX8Lv84QN3OleXXt9I
	 oBnZ2mgYUXZ8rbCaVTgdtCfXzN7uXBj9tHV7MvmTfs/PhQkV2d+WikNmv/yGnRgooL1Ba
	 8YmI6jE2c+KTCFPmulTgMx0X1THOVTZ1eJOwdLP2/bzXq5IAPEyp8LxTVynLD+2EHN4+5
	 8TzTbhIdSFeV2tBtfacND5Kd3Tianh/AVRQCqMmw6hEuJJsBoatXLm9YiwuOS97dZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=kSWkBPZy;
	arc=none smtp.remote-ip=198.252.153.129
Received: from mx1.riseup.net (mx1.riseup.net [198.252.153.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7D5606A336
	for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 16:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7D5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=kSWkBPZy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1797265683; bh=a4DlDJjSiiRG+iZQNL2R6vJ7am3/KIfEw9w9e6QX2qI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kSWkBPZyPhaXtU0kHwYkADROwhEwJT6eyKVDCsLmbMXIy4DSbvZBQ06WCGIcUaFoy
	 Bma2OAZuJ9eAKx+iml2n2RxQNSwJvETEVIpxE1JbjIJz32M6ZkrcjYTVxxSzBlVfGB
	 WNQuDLDegP9+EF5cvKYymKQvKwDafAASJDz3Ac2U=
Received: from fews04-sea.riseup.net (fews04-sea-pn.riseup.net [10.0.1.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1.riseup.net (Postfix) with ESMTPS id 4jp5Fb4khTzDqYj;
	Mon, 14 Dec 2026 16:28:03 +0000 (UTC)
X-Riseup-User-ID: 63CF9FBD2C16440CF81C7490254B784FE6A5BE21C84577F55A1B8E68962C661D
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews04-sea.riseup.net (Postfix) with ESMTPSA id 4jp5FY05Hxz5vh7;
	Mon, 14 Dec 2026 16:28:00 +0000 (UTC)
From: Rany Hany <rany_hany@riseup.net>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: John Crispin <john@phrozen.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Rany Hany <rany_hany@riseup.net>
Subject: [PATCH v2 3/3] MIPS: ralink: Gate other cores before restart
Date: Mon, 14 Dec 2026 18:26:48 +0200
Message-ID: <20261214162648.19704-4-rany_hany@riseup.net>
In-Reply-To: <20261214162648.19704-1-rany_hany@riseup.net>
References: <20261214162648.19704-1-rany_hany@riseup.net>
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

Some MT7621 devices hang on restart unless the other cores are
clocked off first.

Signed-off-by: Rany Hany <rany_hany@riseup.net>
---
 arch/mips/ralink/reset.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/mips/ralink/reset.c b/arch/mips/ralink/reset.c
index 4875637ef..a341f76ac 100644
--- a/arch/mips/ralink/reset.c
+++ b/arch/mips/ralink/reset.c
@@ -11,6 +11,7 @@
 #include <linux/of.h>
 #include <linux/delay.h>
 
+#include <asm/mips-cps.h>
 #include <asm/reboot.h>
 
 #include <asm/mach-ralink/ralink_regs.h>
@@ -21,8 +22,30 @@
 #define RSTCTL_RESET_PCI	BIT(26)
 #define RSTCTL_RESET_SYSTEM	BIT(0)
 
+static void ralink_stop_other_cores(void)
+{
+	unsigned int core, self = cpu_core(&current_cpu_data);
+
+	if (!mips_cm_present() || !mips_cpc_present())
+		return;
+
+	for (core = 0; core < mips_cps_numcores(0); core++) {
+		if (core == self)
+			continue;
+
+		mips_cm_lock_other(0, core, 0, CM_GCR_Cx_OTHER_BLOCK_LOCAL);
+		mips_cpc_lock_other(core);
+		write_gcr_co_coherence(0);
+		write_cpc_co_cmd(CPC_Cx_CMD_CLOCKOFF);
+		mips_cpc_unlock_other();
+		mips_cm_unlock_other();
+	}
+}
+
 static void ralink_restart(char *command)
 {
+	ralink_stop_other_cores();
+
 	if (IS_ENABLED(CONFIG_PCI)) {
 		rt_sysc_m32(0, RSTCTL_RESET_PCI, SYSC_REG_RESET_CTRL);
 		mdelay(50);
-- 
2.56.1

