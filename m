Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961216;
	b=pT/56eM6AG21s1AqDEx/Ijdj8Uea1itnjv2L3yPKrj1+LQust9wxO/NRXN3dSy6hN/54
	 VYxZZHfqtGh2dJ3zX/V0FHKXpfxdzgL89BvV+qxkUvP99iVDBMa5HVMA59XUOQffSVtWy
	 VCRMef4dFUyqMZthS6Nf/XYHtCKQuWE5wcnYYE+Yy4CqX8ftp/ESgYTl6xR7zGdM0/zCo
	 6nKGJqMva+bMaFY4kA/tc7+q6FtHsFHtDw12qRpucXN/M5pdVX0T1lCb1fP+jEfJZaj5P
	 39+kdJH1jhoy7oFeXAHZeHFKST/KvIZ+ZcgBwR+41hcSbpt+F40qEM8FR8un06isZDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961216;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aueaH1AKFkDJdtdeOHDC21WViuowYizxurnPQxGwN60=;
	b=lmQu4/8K02Q8Rr+/58KTXJnbIdhx5iSTN7MAFpGNPPq6zgN2W0XDX32Cez9IIYbpZKIz
	 KaWegqovr+JGycfKJBH8b3lcnDT4oJjYDCdEwZXtKTkLH0XZXeSjyaG55I6HPIpi4SwdO
	 LwaFsyQ0MccRrzJDfmx4BTBmZHzHV2oIS9HZcpbwUQBYCkJwe7rjNz1WQ3WwjD/ea8tZ+
	 msREEtebZu7OgsCk7QlYTXfn8/yaR5QacZCxfMkPS0AMK7LqQJ3UOvQyAvBlY8VFciBQH
	 j3cbtbgdHcsIIiZtpW9FRyQiBzy1J/teGYZBXz/Y5GnY5MCt8cPEtq3GjyoyKy+uf3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5Z1bz2X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A66606A33E;
	Fri, 11 Dec 2026 03:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5Z1bz2X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796961216;
	b=NoYk9YfhO9+uzETU/HSDAEKRKygidH1+7YVOYmcZcFLFW8vTXPZFdJjRqw56v/v5wECa
	 G/D9xLYzdin9z5ZZEqsV7wM7aX0C2981drWa6vS9IYHvyZwtfFzfm8iUE+BsMCy0bZyet
	 0Uk/pUvlD6i2PJRSn3KhRYhgJbifNe0U1uSUxevSFtNv5gYsvL7cf19/m4pi0i5Rv6JfK
	 woDX3E3zWBiH0E9iZ8COucCPu0IsgQ1JU4GS6hg+QnqvQT9mZT2bnEGJEQgyMhY7V0UvG
	 /JYG5ucKx0HEJV0sV9FK2bPlfVXY/NtMI9zTRoKjR7krua37nZhLbBUgaBqvRu+2Vlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796961216;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aueaH1AKFkDJdtdeOHDC21WViuowYizxurnPQxGwN60=;
	b=YHlWzlJhyC7AGlESBo2KTmW8Yupwpllk4gLWGzgsocXwENjGPzCU1xv+IrZ612FspiBq
	 3pkvDae9eRJEo/zIHiPVP1nkysATcVNjGdwkNpMW4zYQUN7VnSMljvppPFJFc5ToCrr4S
	 hpAXaL87WPDB87wbHigTdyQ76zsXq98xro6o51Ce6eD7pjrphWuYh05l+M/Jcqfq3RtE/
	 3sNQNDC+O508kXk/GCd1nbQLzfNt7+8X0Rsm8iTNxroJaEqY5d/JWNWoAs/K8+uNcXMXn
	 f91vPJjFdK7+liPhbH6mvlGAKEjrboFR2w2k/75pFUUiA5fKYlPbi+TSvk9Dx/nVh7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CCA2C1F0093B;
	Fri, 11 Dec 2026 03:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961216;
	bh=aueaH1AKFkDJdtdeOHDC21WViuowYizxurnPQxGwN60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O5Z1bz2XVrbW4lX+0PLFFuwsObx7onOHzrxCIMBQ3OQ2Vty9yIJj5ijBlv1VEgQac
	 I28ZBN7y89KPBdCVwobW76US2xv6D46VRjk7g5unIMyYYarZTMOPcgYSj43qDiDrvd
	 M69rablu6rI6PvmIXQJtxeId6jrNoqp/arEdSByYtudidr4G4eXm6roJ+JnCC1R+2O
	 0STKmR2HnbXwDmC73PdU44R16K9ZRcKnvo50vdFCymCSws7DoKMd36P5A2A4kcjkhb
	 HWyVC5Mdzi3yF2jur1uJrFQQ+NQKDZ1u4FINEFCvl2BsikbEY5Qe8IBEYxA+DZ6eoa
	 90YiSlC2wy6tQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57D1D524A2;
	Fri, 11 Dec 2026 03:53:34 +0000 (UTC)
From: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>
Date: Thu, 10 Dec 2026 22:53:31 -0500
Subject: [PATCH v7 2/6] dt-bindings: clock: Add Siflower SF19A2890 clock
 manager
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
Message-Id: <20261210-sf19a2890-sysm-v7-2-5a360dda8091@telaak.dev>
References: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
In-Reply-To: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Chuanhong Guo <gch981213@gmail.com>, Yao Zi <me@ziyao.cc>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796961213; l=4233;
 i=joseph@telaak.dev; s=20261104; h=from:subject:message-id;
 bh=P+UbGiHgz0HCQ03MSo+o+CZrCwU6pMT+s7pwDfeyed8=;
 b=/sJULJQm1zKna4mS5L9vrrGJtZLbBIisKU1kjAcsrBr6k4QR3Nghc3lC7SnIE22hBHZDWPCxa
 wKgladNwyEXD9/mbEkPcBQA2KlF3hDSYrWkYn2QW4lVFCbUR+CGb6I4
X-Developer-Key: i=joseph@telaak.dev; a=ed25519;
 pk=oQI+UfddlZ0wK2ac4WKOGNjUl1ZEN8j9ZVFSqEDoNP0=
X-Endpoint-Received: by B4 Relay for joseph@telaak.dev/20261104 with
 auth_id=1404
X-Original-From: Joseph Telaak <joseph@telaak.dev>
Reply-To: joseph@telaak.dev
Content-Transfer-Encoding: 7bit

From: Joseph Telaak <joseph@telaak.dev>

The clock manager of the Siflower SF19A2890 holds the SoC's PLLs and
the muxes and dividers that derive the bus, CPU and peripheral clocks
from them. The peripherals' own gates and resets are in separate
blocks.

The header is Chuanhong Guo's, from his SF19A2890 branch, and keeps his
license. It drops the count at its end, and names the NPU clock
CLK_MUXDIV_NPU_PE, without the _CLK suffix that no other clock has.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../bindings/clock/siflower,sf19a2890-clk.yaml     | 57 ++++++++++++++++++++++
 MAINTAINERS                                        |  7 +++
 include/dt-bindings/clock/siflower,sf19a2890-clk.h | 27 ++++++++++
 3 files changed, 91 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/siflower,sf19a2890-clk.yaml b/Documentation/devicetree/bindings/clock/siflower,sf19a2890-clk.yaml
new file mode 100644
index 000000000000..9b72f14c2bd9
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/siflower,sf19a2890-clk.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/siflower,sf19a2890-clk.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Siflower SF19A2890 clock manager
+
+maintainers:
+  - Joseph Telaak <joseph@telaak.dev>
+
+description: |
+  The clock manager of the Siflower SF19A2890 holds the SoC's three PLLs
+  (CPU, DDR and common) and the clock muxes with dividers that derive the
+  bus, CPU and peripheral clocks from them. The peripherals' own clock
+  gates and resets are in separate peripheral clock and reset managers.
+
+  The clocks are defined in include/dt-bindings/clock/siflower,sf19a2890-clk.h.
+
+properties:
+  compatible:
+    const: siflower,sf19a2890-clk
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: 12 MHz oscillator
+      - description: 40 MHz oscillator
+
+  clock-names:
+    items:
+      - const: osc12m
+      - const: osc40m
+
+  "#clock-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - "#clock-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@19e01000 {
+        compatible = "siflower,sf19a2890-clk";
+        reg = <0x19e01000 0x800>;
+        clocks = <&osc12m>, <&osc40m>;
+        clock-names = "osc12m", "osc40m";
+        #clock-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bd762641de1d..45e28b15355e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25818,6 +25818,13 @@ N:	sifive
 K:	fu[57]40
 K:	[^@]sifive
 
+SIFLOWER SF19A2890 CLOCK DRIVERS
+M:	Joseph Telaak <joseph@telaak.dev>
+L:	linux-clk@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/siflower,sf19a2890-clk.yaml
+F:	include/dt-bindings/clock/siflower,sf19a2890-clk.h
+
 SILEAD TOUCHSCREEN DRIVER
 M:	Hans de Goede <hansg@kernel.org>
 L:	linux-input@vger.kernel.org
diff --git a/include/dt-bindings/clock/siflower,sf19a2890-clk.h b/include/dt-bindings/clock/siflower,sf19a2890-clk.h
new file mode 100644
index 000000000000..94bbebd0c1cc
--- /dev/null
+++ b/include/dt-bindings/clock/siflower,sf19a2890-clk.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
+#ifndef __DT_BINDINGS_CLOCK_SIFLOWER_SF19A2890_CLK_H
+#define __DT_BINDINGS_CLOCK_SIFLOWER_SF19A2890_CLK_H
+
+#define CLK_PLL_CPU		0
+#define CLK_PLL_DDR		1
+#define CLK_PLL_CMN		2
+#define CLK_MUXDIV_BUS1		3
+#define CLK_MUXDIV_BUS2		4
+#define CLK_MUXDIV_BUS3		5
+#define CLK_MUXDIV_CPU		6
+#define CLK_MUXDIV_PBUS		7
+#define CLK_MUXDIV_MEM_PHY	8
+#define CLK_MUXDIV_UART		9
+#define CLK_MUXDIV_ETH_REF	10
+#define CLK_MUXDIV_ETH_BYP_REF	11
+#define CLK_MUXDIV_ETH_TSU	12
+#define CLK_MUXDIV_GMAC_BYP_REF	13
+#define CLK_MUXDIV_M6250_0	14
+#define CLK_MUXDIV_M6250_1	15
+#define CLK_MUXDIV_WLAN24_PLF	16
+#define CLK_MUXDIV_WLAN5_PLF	17
+#define CLK_MUXDIV_USBPHY_REF	18
+#define CLK_MUXDIV_TCLK		19
+#define CLK_MUXDIV_NPU_PE	20
+
+#endif /* __DT_BINDINGS_CLOCK_SIFLOWER_SF19A2890_CLK_H */

-- 
Git-155)


