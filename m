Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395067;
	b=0lxZE6HA7OuHq8EUC0gJ3kRwzg3UgAvUKpfwzJS0BKutbjP+D9a1CO3krpSzgHanTYtD
	 ELFtuRJMZrp6KSnrf+eXxmPis+e731Te3FF2HpZSldQ4uu6TXqlTBYGAE7MAYFuDdilXQ
	 FVmic99aBEL/rX7lPfkS2lXLNU95rGYxwdqZS5Q+61opQK7+rFvb/zG40+xikSruXfvjX
	 T3cMERnnLK1LQe26iP3RzPzu6Cxf9lt2iJAkZMkS1PIM4R2dlMHqf+cvTbzaHwuuoVpPL
	 PlAYJRZVJa11EfxmR+l11A0lPSy8xvxEG+D3qaWc4SZjLuZBxLAx+AqhsFGCgDs2ZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395067;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-CMAE-Envelope;
	bh=Ln0U2rUTFCMATVtM8A4k7vd+1gO2PvreW9szxYat9EE=;
	b=f4Uk8SGIu736qLZCQgCDZ4EWb1Oq6sF//hjsyZDC2TbRrphdglHfutWd5Gi3j8TW/87S
	 FcEuGxq2qUPxRWawhHKghGgPXGbqWpPv0xkNHMALdIHXhLVF2p7ySrMebVF3b9zCWcQbQ
	 WgrtC4cPlF5QeCMOlJRLPnJTFVJF4ENnrBZ5wlUzf2fJIhYzfGW6g1LSnTNMiqNueM0eh
	 P1EDXIpMoThg3hQu5vo5aEg3fdpgJTXouK01z31naMFb4Mk7wo5YPtmauP7OcTXfAtpkB
	 MpPMbOvmXJkAz2yIzL5Iq+a9dXb9FKC/UrKW2mWvB/28P3HTx4tVELlMgTnc9/htcag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=PjdnvikI;
	arc=none smtp.remote-ip=62.149.156.131
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C438606A320
	for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 18:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C438606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=PjdnvikI
Received: from [192.168.1.237] ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id hsh3xtdhbV5J9hsh5x0D5Q; Sun, 27 Dec 2026 19:10:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1798395007; bh=velUy/yb9FWBg0b8OJoqhouQydwavGKoKHB8pZVRzBk=;
	h=From:Date:Subject:MIME-Version:Content-Type:To;
	b=PjdnvikIXjb+NXdKmhwM5vdODKVHrX8s+z3PGFnkvcusvvyRMbfS8uuJDccWzfabr
	 I4B7KRSmJL4mznHad1aBl3TeULxYke47zx1Zhl3w+7hvMMVqG5q7RjU9/A6ciUJkM6
	 BwLQBYo4nHzSPrwPbdX6O3OOUaYMPUJznuqT8G7boW2hnkJThrhZD2D3GhGLrHkdAZ
	 IvbVpbJyCUauNg9mhxHIr4uNbm/CTOS2MXhl04xXRpn3Up5oDKfZBaVtODZj/C7Vdl
	 wdyTxVM8WYr4Ma8ZdBK7rvTOFGhDBrduSbz/SueFjXjKdlWjkPvPiVr8iuphhYvXaD
	 Z+ujoPUF5EHcw==
From: Alessio Ferri <alessio.ferri@mythread.it>
Date: Sun, 27 Dec 2026 19:10:09 +0100
Subject: [PATCH v5 5/5] MIPS: dts: bcm6362: add the integrated WLAN
 backplane
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-bcm6362-wlan-v5-5-4c40ce5a2666@mythread.it>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
In-Reply-To: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <zajec5@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Jonas Gorski <jonas.gorski@gmail.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 Alessio Ferri <alessio.ferri@mythread.it>
X-Mailer: b4 0.14.3
X-CMAE-Envelope: MS4xfHjY9ZVeDAVVn3NhxvQDqcFnmsrMaFQyOeJRX1M4RIsaEOmokxQfTVJu3I//85pF9MaNhOfpyj6SSeq6URkDhT3mE01WPqYgaXHWGR+d1LNZ8I83Cnc7
 a30DOgNZJJf7fwGMO7omPCnEUJWALujJxSlsuqa589sJJoIKPGDHV0o7QjBYpMQ1qH8WzK61VUBW5l9wx0DKnmfUQ7SrxPDx/6mzXtxJd/TcExoQeRhiKZGM
 owoE25QgAfHsUV4MWtTGtUGnjVSy72vlYRSyakxwJu2/w38qzGjx9ea8n3iyNuXj3fYVm60LJV+rBhEiH8fOinYRuzYpfPBU9zH0/YSojrHdBK9Jojr2AKyk
 Nrj3QaT0GlCEiAYy/67L4zscbHVzutP5GlFhlTbIr22sGizP5m31iPn64FklpVxLGi+2C2GqOdz95+SHi2abhlzFM8RWYxpRoCOt3Nh39VRCWQeeLyhwjfsf
 ozpT/+QCmOk4KP1Z2ovsOQT/zQDQ935HEJ7/bv3zxPttifYS24CsIjYt1nnJPiazrHNslUnceXqqsFrIc+hea7eqHWCB5+ztDuYkHQ2I1Hmov7+6QhjFQEjV
 EZBmq76gqQibkBWMTxSd850lgxtxW9vu7D/x60H1mf+PAA55+o/kkGGP2ZqIHkSFhH5jshvIaABxxwkeM+BdNZOA5bC9rck8gSqEcAelopCSqQ==

Describe the bcma backplane of the integrated WLAN macro,
with its clock, resets, power domain and the interrupt of the 802.11
core. It is default disabled, boards having the WLAN need to
enable it.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
---
 arch/mips/boot/dts/brcm/bcm6362.dtsi | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/arch/mips/boot/dts/brcm/bcm6362.dtsi b/arch/mips/boot/dts/brcm/bcm6362.dtsi
index d74021925c53..c6de39588840 100644
--- a/arch/mips/boot/dts/brcm/bcm6362.dtsi
+++ b/arch/mips/boot/dts/brcm/bcm6362.dtsi
@@ -261,5 +261,25 @@ usbh: usb-phy@10002700 {
 
 			status = "disabled";
 		};
+
+		wlan: bus@10004000 {
+			compatible = "brcm,bcm6362-wlan-bus-axi";
+			reg = <0x10004000 0x1000>,
+			      <0x10007000 0x100>;
+			reg-names = "chipcommon", "wlan-ctrl";
+
+			#address-cells = <1>;
+			clocks = <&periph_clk BCM6362_CLK_WLAN_OCP>;
+			#interrupt-cells = <1>;
+			interrupt-map = <0x00005000 0 &periph_intc 7>;
+			interrupt-map-mask = <0x000fffff 0xffff>;
+			power-domains =
+				<&periph_pwr BCM6362_POWER_DOMAIN_WLAN_PADS>;
+			resets = <&periph_rst BCM6362_RST_WLAN_SHIM>,
+				 <&periph_rst BCM6362_RST_WLAN_UBUS>;
+			reset-names = "wlan", "wlan-ubus";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1

