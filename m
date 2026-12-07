Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643647;
	b=yOoJAZYYi+A2ol6joForaBoBgOWE7MucKOztlGoHjLClVa/80UduDMzmrAoqtjMrObgd
	 5hzGs7VjiM6LKbRoHUQTv+NrRsj5pqOFe2gd22pwYpKnp9Tk9WH+L9iVH6V5Iieints7U
	 4OacS0i2dfE43MlNRKJBz1cm5MQ3cmG4Jm2HqEgu5c0bF9FJxGetLIhz0UPD8fZkTxdpL
	 L4n8rQEPrWHyhCQJpgvkoAyOXD/FqMpkc81lQkvHBf2Gu1JhvK2cIaGDnmvWQjXvECn8P
	 L2FHnFQcZty9SPwi228GoxpfqdRQYDGnVdDIXa8+yvb7CGfPD59rcwvcFhWwxKAXAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643647;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BDU6kBTQiASyp+6eeoPfOWn8UUfpjm2eWulW6N2CojU=;
	b=100tWLroyzUWbQhd7FD42h+Amdrk2DB6R9fIwDjs5KkpQk/O8DRJ66d8ZmMdHNb1dH/p
	 /movNcJ0hf9l4fBRwMFBH/rErtNJ2CUaBSMqqNbY3GmVW/ZrdhzAuFUeUVYZcGAfE+c0U
	 46ql79YiBWkGMV9m9p8O4aV5WGF0CCO3kZwHktJRrFeQiC7oNfe1fFFw1bLV9C7bQWCM4
	 asE4udhPPnIIt9FmGiMuKD+k4z+MXNeiuKblC65+v7N0olXOCXxB6XUOhbjFmcfkfTwqv
	 5pIduekO7ocfGN701rfHz8ghL8roqFWbgAf/+NBpqvGKN/5eTRO+amPYwtz85yDQq9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtMZTrBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1A1606A6BE;
	Mon,  7 Dec 2026 11:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtMZTrBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84B9E1F00936;
	Mon,  7 Dec 2026 11:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643646;
	bh=BDU6kBTQiASyp+6eeoPfOWn8UUfpjm2eWulW6N2CojU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XtMZTrBb26neXGGxQuy4z6OowjaGSi8p63f91UfJZkk1lYryFPSpUWz+lTcRKLi7D
	 GW8xMI/wMatWLSV0cbs6CddXEjV+gNeVciLifdavp1U2Jd625/lVpcHBcSy3jTUsFC
	 ddZnMsTIQIFAOvEIZoUxaBpSYqePcLj78hLCaiTCAdULy2NKo7ZZi7b4J3TQD3fVvP
	 I4ikaTHruyqQhjMySsqiPSphwd/6SG8O3RMx3huyY4GtHQ4rW5tMzfzUjmetjPSFPz
	 OIfnB29VyLyY+91lucbuUf7/9PKP82DzGrjwdRISzIHzR5NsblHdx7mfHJ5yF1D+Xq
	 mhzxZO/n6qJcQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 30/30] MIPS: SGI-IP27: show the OS state on the Fuel and Tezro front panels
Date: Mon,  7 Dec 2026 12:39:44 +0100
Message-ID: <d454079e5feffc0a9a6a715692c1f7a76694a0d0.1796598827.git.kaloz@kernel.org>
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

Register the front-panel LED device on a Fuel and a deskside Tezro and
blink the red LED on panic. A Tezro also shows "Linux booting", "Linux
running" or "Linux panic" on line 2 of its L1 display.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-init.c | 52 ++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/arch/mips/sgi-ip27/ip27-init.c b/arch/mips/sgi-ip27/ip27-init.c
index 978d995855be..0e4562236724 100644
--- a/arch/mips/sgi-ip27/ip27-init.c
+++ b/arch/mips/sgi-ip27/ip27-init.c
@@ -13,6 +13,9 @@
 #include <linux/smp.h>
 #include <linux/mm.h>
 #include <linux/export.h>
+#include <linux/notifier.h>
+#include <linux/panic_notifier.h>
+#include <linux/platform_device.h>
 #include <linux/cpumask.h>
 #include <linux/ctype.h>
 #include <asm/bootinfo.h>
@@ -122,6 +125,8 @@ static const struct {
 	{ 'Q', "SGI Tezro Rackmount", NULL },
 };
 
+static int ip27_brick_type;
+
 static bool __init ip27_has_graphics(void)
 {
 	nasid_t nasid;
@@ -145,6 +150,7 @@ static void __init ip27_set_machine_name(void)
 	brick_type = l1_read_brick_type();
 	if (brick_type < 0)
 		return;
+	ip27_brick_type = brick_type;
 
 	gfx = ip27_has_graphics();
 
@@ -165,6 +171,52 @@ static void __init ip27_set_machine_name(void)
 		gfx ? "with" : "without");
 }
 
+/*
+ * A Fuel (brick type 'A') and a deskside Tezro ('9') have L1-driven
+ * front-panel LEDs, the Tezro also an L1 display. A blinking red LED,
+ * with the white one off, marks a panic.
+ */
+static int ip27_panel_panic(struct notifier_block *nb, unsigned long event,
+			    void *ptr)
+{
+	l1_set_leds(L1_LED_RED, L1_LED_BLINK);
+	if (ip27_brick_type == '9')
+		l1_set_display("Linux panic");
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block ip27_panel_panic_nb = {
+	.notifier_call = ip27_panel_panic,
+};
+
+static int __init ip27_panel_init(void)
+{
+	struct platform_device *pdev;
+
+	if (ip27_brick_type != 'A' && ip27_brick_type != '9')
+		return 0;
+
+	atomic_notifier_chain_register(&panic_notifier_list,
+				       &ip27_panel_panic_nb);
+	if (ip27_brick_type == '9')
+		l1_set_display("Linux booting");
+
+	pdev = platform_device_register_simple("ip35-leds", PLATFORM_DEVID_NONE,
+					       NULL, 0);
+	return PTR_ERR_OR_ZERO(pdev);
+}
+arch_initcall(ip27_panel_init);
+
+static int __init ip27_panel_running(void)
+{
+	if (ip27_brick_type == '9')
+		l1_set_display("Linux running");
+
+	return 0;
+}
+late_initcall_sync(ip27_panel_running);
+
 /*
  * Prefer ttyS0 at the baud rate the IP35 PROM recorded for its console
  * UART in the KLCONFIG header.
-- 
2.47.3

