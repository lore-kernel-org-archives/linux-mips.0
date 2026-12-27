Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395016;
	b=nlL+w7KkVtm5T0oVaZ9xu4JbJ6NVDLhQMRQaf2BkdePJJ47mc5dmFd4i52pRNIA8auH7
	 WrxFt8VUTfDd+gkIk/oujB21jxSz7n6nJBFN25c6oLO/TlIC+V8GDz6pM0Xr380TlNexz
	 Db3bW2dBiF3rxi7hKaMsq1lrlcDiqWfyrOuQaBoURgzBkP4UeqlHMrzgIAamWxYFeYNGX
	 NxT1qz8ayoeBEzR2rey37hQpo2fv0XuIa1IZo5cYcxwpZ+RHvAiLaY8CdUnlmEJqGzD+v
	 +lDyMDfxsmdYCpYnuBbfFsLRAT7+9jcyBYZpK1sR0lWj2XNGr3caNtpb9v1W3N3qSkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395016;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-CMAE-Envelope;
	bh=OuEQOb1HJS2VXPXvJU7Idp+XK9DTGXCxGNyZQvhWhEo=;
	b=S9s41jZYgABdHbKZ8JxtlY9sXbAEh+upsSbmKkGnRGeDZNYqZfXJcR2Cw7aaPEAr2Cmq
	 3S5vx4zgR0/7wxAybNGMpwbXx+ffz82ENFxJbm9bQyBDF9zk/pKOOUEUwhe+uzvR5v02a
	 JHQEvbQ18IgQacbKdwscAtAsyrmPKPNmIIfBlJwiSyEVvstrU4TNRm5KhQv1D4tSjJHa6
	 0EpRgGhmfcQRmsFnh+caEms1zPVfvKDypZ5AT2w4vNxOA1Tzc3jwBYOFSkUEgG5iwMxto
	 HeGj+voonBcI8n6fXm85Z2TjUXdzfSyIemi6O4FZ+IsCfEsuFNM961O9q1HBuExCFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=EnAgaq6q;
	arc=none smtp.remote-ip=62.149.156.131
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3AE606A321
	for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 18:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3AE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=EnAgaq6q
Received: from [192.168.1.237] ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id hsh3xtdhbV5J9hsh3x0D3H; Sun, 27 Dec 2026 19:10:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1798395006; bh=C8gLH4HmbcrLt1zfeHXXRFVX7sKLEO7R1PT7/P0VIeo=;
	h=From:Date:Subject:MIME-Version:Content-Type:To;
	b=EnAgaq6qTjF4WXiXZ69MLuH2qnpGBXQ2psEs/SCRTrk0oIEsmBKrH2Pu1+BR6hgtp
	 c4eBeQaKZsZLZWi6O5mmtvpTpcMQtEB7PmxmyXsBp8PZ8nivQjLch+J8EEI8Ryb7zS
	 MP7zKx3rgqgLwxe5/kMCxK24oby53dNZZWU1UkxxdeZs4q4bMSQ+dvAYFGGBAfkHEE
	 NtnFR5YUBfOaHlGiQ0JiPjTBE8oXdNNrvU4tWXxorTe1A9t641TFO3rT6zK0QI+rM8
	 3oFQaA4yVRLtoRn4wBCBg4as3XHOUJwBv/+g3crU36UsnLRuMVtBKAFqcQHF/m4uBF
	 J/FB2mMdQarTg==
From: Alessio Ferri <alessio.ferri@mythread.it>
Date: Sun, 27 Dec 2026 19:10:05 +0100
Subject: [PATCH v5 1/5] dt-bindings: bus: add Broadcom BCM6362 WLAN AXI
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
Message-Id: <20261227-bcm6362-wlan-v5-1-4c40ce5a2666@mythread.it>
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
 Alessio Ferri <alessio.ferri@mythread.it>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-CMAE-Envelope: MS4xfDXwNvwYM1+YMjRXdNbL+Q4NolcaliyG2GWkNV40DsgFBvN5HCPqSCp+29XF5IRmBg6i13VKjMR/Hyb9oS5PoacnHWE0D9mFj9fQT81pf0KFWZLO21h6
 xt3/WH5UpbLcGOZSFyNOzutVNDdTDSEsnNr64IPp2Qg/SmZtjekUFZqZQ4auih8yR0G1bDlNiqC0BF+/WukpU70oZffY0JflmYQCWCgfhf10qPPi1EX6vlRK
 U5A/kErTtCihewbje1oMllVuDs7HGuMf7c6MJpCkxD1nRFvYjVGapmoxZjZizlH4l4iS7M76Ou+U6WrVm3ZUbUs0+EwsqbZrJipBBuxcFSBqoY4TRZ/hwXaO
 b8U5z5XzYbMhyOSXhixhd5UDur8zXflwtoCMZx/7UxalthLA/fHllRypJbymuxXvL8of6zstWb8hjRph6cUNKiryH7nMi+QYxValc4DqYtn1k0Ak/swY7x8g
 3/gSFiw+4pkU5WewmasK95Jgl8lm+hoEwy9s26qwLGo3I174vHIKwb5e2rnnh+pVC4umZHgqFQ93mWq8Pw0RjnmelptRbkTIk876817CURMzLTxdw7LINyOV
 mkUk7WcNjICp1ABFxt9RByi4v+vP0uq36c8Ne/AOK4nxtz1gJDSvx+LS38aolu3L085sYuvLhmKlPvQHDU4zTJT0/FUI9SRUGRg7A3tN5H7K3MvoZWHe9ZTD
 BHZ+V15V9UWNj0k3dlHHMhiWjM+pGVTN

The BCM6362 integrates a WLAN macro on its own AXI backplane.
Unlike the backplanes covered by brcm,bus-axi, its cores have no
wrappers: clock gating and reset are driven through a separate
WLAN control register block, and the macro needs a clock, two
resets and the WLAN pads power domain before the backplane can be
accessed. The backplane registers are big-endian.

Add a binding describing the ChipCommon and WLAN control register
blocks, the clock, resets and power domain, and the interrupt-map
used to route core interrupts, following the brcm,bus-axi
convention.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
---
 .../bindings/bus/brcm,bcm6362-wlan-bus-axi.yaml    | 109 +++++++++++++++++++++
 1 file changed, 109 insertions(+)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bcm6362-wlan-bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bcm6362-wlan-bus-axi.yaml
new file mode 100644
index 000000000000..c27efd719989
--- /dev/null
+++ b/Documentation/devicetree/bindings/bus/brcm,bcm6362-wlan-bus-axi.yaml
@@ -0,0 +1,109 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/bus/brcm,bcm6362-wlan-bus-axi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Broadcom BCM6362 integrated WLAN AXI backplane
+
+maintainers:
+  - Alessio Ferri <alessio.ferri@mythread.it>
+
+description: |
+  The BCM6362 integrates a WLAN macro on a dedicated AXI backplane
+  (bcma), whose cores are discovered at runtime from the backplane
+  EROM.
+
+  The cores have no DMP wrappers: clock gating and reset of the
+  ChipCommon and 802.11 cores are controlled through a separate WLAN
+  control register block. The backplane registers are big-endian.
+
+  Interrupts of the cores are described with an interrupt-map, as for
+  brcm,bus-axi: bcma looks up each core interrupt with the core base
+  address and the core interrupt index as key. The node has no child
+  nodes; #address-cells only sets the size of the address part of the
+  key.
+
+properties:
+  compatible:
+    const: brcm,bcm6362-wlan-bus-axi
+
+  reg:
+    items:
+      - description: ChipCommon core registers
+      - description: WLAN control registers
+
+  reg-names:
+    items:
+      - const: chipcommon
+      - const: wlan-ctrl
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: WLAN macro reset
+      - description: WLAN UBUS interface reset
+
+  reset-names:
+    items:
+      - const: wlan
+      - const: wlan-ubus
+
+  power-domains:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#interrupt-cells":
+    const: 1
+
+  interrupt-map-mask:
+    items:
+      - const: 0x000fffff
+      - const: 0xffff
+
+  interrupt-map:
+    description:
+      Interrupt of the 802.11 core, keyed by the low 20 bits of the core
+      base address and by the core interrupt index.
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - resets
+  - reset-names
+  - power-domains
+  - "#address-cells"
+  - "#interrupt-cells"
+  - interrupt-map-mask
+  - interrupt-map
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/bcm6362-clock.h>
+    #include <dt-bindings/reset/bcm6362-reset.h>
+    #include <dt-bindings/soc/bcm6362-pm.h>
+
+    bus@10004000 {
+        compatible = "brcm,bcm6362-wlan-bus-axi";
+        reg = <0x10004000 0x1000>, <0x10007000 0x100>;
+        reg-names = "chipcommon", "wlan-ctrl";
+
+        #address-cells = <1>;
+        clocks = <&periph_clk BCM6362_CLK_WLAN_OCP>;
+        #interrupt-cells = <1>;
+        interrupt-map = <0x00005000 0 &periph_intc 7>;
+        interrupt-map-mask = <0x000fffff 0xffff>;
+        power-domains = <&periph_pwr BCM6362_POWER_DOMAIN_WLAN_PADS>;
+        resets = <&periph_rst BCM6362_RST_WLAN_SHIM>,
+                 <&periph_rst BCM6362_RST_WLAN_UBUS>;
+        reset-names = "wlan", "wlan-ubus";
+    };

-- 
2.56.1

