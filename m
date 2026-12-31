Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738920;
	b=SY8yGz/6f5flcaqGjEE5R9UQS4O3JFGhk9KnsVobgtAZhLGlWW2n6zBc6Zywg/Exhs+g
	 XUJjX/cWH5eXqVkJU9PJeRLAnBqG86RWG9S6eGJdOX3vNvuzIoZEaUuLPemHz6EEA2VxW
	 gm6fMYjhbCH3AXoNWZPzb73Z1aRhzpG/BGenNDHUnc1B2f7cBUdQooCJZJr7Be54lxEfY
	 yNULqUqb09Ui5OLBj8kGGbyi7s0DOI4zEDzpe3yvY93gSORbnym0FS/sbN+CO6NZrKcb6
	 jeNxBIH+HrsP0PWqYHUsmG/13gl0OfpUXobcIFH5jfjLCm2hSJpu2Vh2k/J5F015C5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=strOp2u6tmLfYfunV/fmsGloGgdCML59MHJ6VvGChqY=;
	b=q/UNaANt5NIwn5wcwruKxEtRDeJ2W4L2zLLS7f/YMkRfm6hAQMCO+aC8ofi3Qcu6L39a
	 Gt00uvJ9TjvCRHf6YRanqS7u9KpSVJxdMhBqO8RHyqJN4+ug8uciua74NNdD0cubSO5Uu
	 J4uDM8bTHNCGNWzJCqyxHg6Ly17Jn/n6roVFIssLjzlODHD4wjEwZIeARdA6gLgAu/N2C
	 VvqZglXn3VVdJIFHwVGROqYHJpGTi+VdUvmWcZZ68V2UzzPoxjf0g3gLp0iNTmjt11hF1
	 iFWYAfihgnYqtnqJmuVKA6GWp/dMBr6xdnysASWvNNv20OFsAqM3TomD0VBBH/dk0Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GycLr5pe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC32606A31F
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 17:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GycLr5pe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95501F000C4;
	Thu, 31 Dec 2026 17:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738920;
	bh=strOp2u6tmLfYfunV/fmsGloGgdCML59MHJ6VvGChqY=;
	h=From:To:Cc:Subject:Date;
	b=GycLr5peeuc8aeHiogwcTYw6KubU/MNuxUvqYDmJtPxTZIJvwp/iTJgraCdbg9Ta/
	 KqwgM5xrctX+17+lzR21KAw1uzy7f8QpjSCTMPFQdg0KaWwKc/b7CWujT0eXN/tOJL
	 L1JDbHz7sAGOB9HVVv1+aLuPx7fzNfO84XYjabSiVTrpyK952XkxPuNpfigKss3BMT
	 xP9WqXK3p6kAUfo/evBCGEijB3LNns9BKlYl99QUK/agd5LSghrm9Vtzt4pGMAxhm+
	 hBC9OhMu8ZsI0uIq/vzPEYkCsx3EnoITd3pE2qzWLh/bXJtaTHOC9NT0f67319Ikbd
	 biZeeUP/nyULw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	Maxime Bizon <mbizon@freebox.fr>,
	Florian Fainelli <f.fainelli@gmail.com>
Subject: [PATCH] MIPS: bcm63xx: Register only the named board LEDs
Date: Thu, 31 Dec 2026 18:41:56 +0100
Message-ID: <20261231174156.15134-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

CVG834G names one LED, 96358VW2 four and seven boards none. For the
first unnamed slot leds-gpio drives GPIO 0 low and then fails the whole
probe. Pass only named slots.

Fixes: e7300d04bd08 ("MIPS: BCM63xx: Add support for the Broadcom BCM63xx family of SOCs.")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/bcm63xx/boards/board_bcm963xx.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/arch/mips/bcm63xx/boards/board_bcm963xx.c b/arch/mips/bcm63xx/boards/board_bcm963xx.c
index 71628dac6c26..bf86ac384b5e 100644
--- a/arch/mips/bcm63xx/boards/board_bcm963xx.c
+++ b/arch/mips/bcm63xx/boards/board_bcm963xx.c
@@ -856,6 +856,8 @@ static struct platform_device bcm63xx_gpio_leds = {
  */
 int __init board_register_devices(void)
 {
+	int n;
+
 	if (board.has_uart0)
 		bcm63xx_uart_register(0);
 
@@ -899,10 +901,20 @@ int __init board_register_devices(void)
 
 	bcm63xx_flash_register();
 
-	bcm63xx_led_data.num_leds = ARRAY_SIZE(board.leds);
-	bcm63xx_led_data.leds = board.leds;
+	/*
+	 * Boards name only as many LEDs as they have; an unnamed slot would
+	 * make leds-gpio drive GPIO 0 and then fail the whole probe.
+	 */
+	n = 0;
+	while (n < ARRAY_SIZE(board.leds) && board.leds[n].name)
+		n++;
+
+	if (n) {
+		bcm63xx_led_data.num_leds = n;
+		bcm63xx_led_data.leds = board.leds;
 
-	platform_device_register(&bcm63xx_gpio_leds);
+		platform_device_register(&bcm63xx_gpio_leds);
+	}
 
 	if (board.ephy_reset_gpio && board.ephy_reset_gpio_flags)
 		gpio_request_one(board.ephy_reset_gpio,

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

