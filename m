Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796745393;
	b=1cahQwcmVgr32uVgx6rmj2473f7HjKNnDGEwXinobJwU28Fal1SR5Mq0PqvazRgSzEGQ
	 h7icCfz6iy45sGL+iHytPdIkTkZKlr7TuwebCytkmY1K/XeS1d2W4eayFGFMMWcB8l3Vt
	 A9crOr5Xa+kBRovW7wuUY0q8ovS76D2bELseM0R+1Q3eO3hb3iXth60tZI1DjmiaqQMtX
	 DGv6AwcU+G9rHoN7fxQpTknHs37MbBcu4U4Ok1JL9yRXL1PBfKKET9zM3aH7QSDDzdPao
	 7xPk5k0uiGvuudKxQtZGzXo6H/+SqDBkuPuCN18kN+/kGJCv0+aR850jEekNKzYV75Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745393;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=JmiFaCR5Wg+8o1rrWBIuj9Z8lLQwFDyowR8kOqOWcSc=;
	b=iFOiNkFHyzFNcWarDUmd1APpPMcEdKJXsrKFU+fWmJir6hzE8YaMW7Pl95tlL9facWIo
	 IW98GB6YXRAB3ERohoA9OVl19lI5rur+SXHl5WYqvPx4uH2q3mCLTi6C/DPKHhzMejjda
	 l4WRV7+k+VGEkD7ke93s76ojQzGGpb1VyDB34gi6VP2Afd7ap55GUa7+5o7kjPxJ6RCYo
	 KK+gZWwZ3VEeIW1ljSdc/JE/ni5LliEGBxenDPkbmJknpaiHfmAsFjJm4DKxUBQurd1T2
	 Tv++mvoUmAN0csXO+E+4QyrOXLkc0GabHamN6dWjgVdVqvzW5rTtEmPiIKFeD7wMEoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UDsK3ewf;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=HyeJaqNw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D027606A31D;
	Tue,  8 Dec 2026 15:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D027606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UDsK3ewf;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=HyeJaqNw
ARC-Seal: i=1; a=rsa-sha256; t=1796745381; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=g7vLxzIy7oPPz5gnCOQhFOwpTV2zIdYHSPA8AAfZi7e52fnS40CG2Og6nr6aHCY4fy
    klVGUVCnGPM29ibjcmjv+HphFaKaunOoEwR6/S+UorNbdiSI96b+M8/POJAAaXKW6l1J
    A76NnoaNxutT3Dis1qSL372XFouYQdyPex7x8WlUUAa63LKsRaX1qvZQIBNvWa7szd1m
    QZbyjJIb0Grqfm8zISJJNKWfNq/inZgvDzfjmK+SOde3YAhnp0u8pU3+iLDDK82eQoOV
    d+JQhGBZIhUhh996IpEGnZtmZ+Kk/aJGViSUPHjYD7TMNSh+4XbwGTNAmkYf76tkvDUa
    RZjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796745381;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=JmiFaCR5Wg+8o1rrWBIuj9Z8lLQwFDyowR8kOqOWcSc=;
    b=gYQ92HTbTkMu/sDI4EbjiMz24QjPR0OqPlnZlR4zLBmJAXZDxz56WdIrMYc0CEI0wL
    tUhb7Hunqfmakxc/ivnZ1VbkvDMsAIoFR67MmafzVxiHfBMHP7YnfiWUZFOXMq24ot//
    7V1m1hBk+36OT9qt4lzS7twYKL9j2A9bCM2x1eVzpI8rYbHl+0Uhu4wyTWrsA8Ddr5+O
    2MoZbHK8B9D8q82SutTiNikLgGLd7Q/BQH+r65HLZ6xvygKW4QnwLhi9LKPz3+DUCVe2
    QXh6My5uQgcTso7o4sW/kaQPQqYiE56lOSsnRl0DtpE9CinnQ+yewv0XqS0QYEbkSh/x
    7IjQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796745381;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=JmiFaCR5Wg+8o1rrWBIuj9Z8lLQwFDyowR8kOqOWcSc=;
    b=UDsK3ewfxFtrCtRkQrt2tzNbu4gll27r7iJkdHTqC2OJcM5f4J4vgStaxyRerq72M8
    m8pVdtDKqabnjDGAOmt4dxOuLaXmwCRyMnSxOEAo32tlNPiU4c4J6a7LcILafDJjtwPX
    IKuVnR1DSWqt+gsyjZEeWaCuy+DUA5iArYqyFuc2mXVi7seobUs/HznQ1mzR1UitjqY5
    mKKBaumqUUbyZj+sAfovqBoUnn/TIB5+kSUn9FGjH5kWa9CWjr4ipwcFolcIXVamfYmI
    bfkm6e1TgEJIcGB+YaCCmhDo52B0Wt0mR9um3aps9ZE2ibXBrFo538jVWqAsKokyk8Tl
    ICbQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796745381;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=JmiFaCR5Wg+8o1rrWBIuj9Z8lLQwFDyowR8kOqOWcSc=;
    b=HyeJaqNwZnIRZSWurR3SrpltKYjIhK9P6i78+I0AFEHOLJ0x8+lK9gbV6LHA60s7XT
    28kYBoUHJ3waloGKlpCg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8FuL3tT
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 16:56:21 +0100 (CET)
From: "H. Nikolaus Schaller" <hns@goldelico.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	letux-kernel@openphoenux.org,
	"H. Nikolaus Schaller" <hns@goldelico.com>
Subject: [PATCH 2/2] clk: ingenic: jz4780: fix indentation of constants
Date: Tue,  8 Dec 2026 16:56:19 +0100
Message-ID: <df70a885971d17033198ee2d97a51e0e886027f7.1796745379.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796745379.git.hns@goldelico.com>
References: <cover.1796745379.git.hns@goldelico.com>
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
Content-Type: text/plain; charset="us-ascii"

No functional change.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---
 drivers/clk/ingenic/jz4780-cgu.c | 50 ++++++++++++++++----------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/drivers/clk/ingenic/jz4780-cgu.c b/drivers/clk/ingenic/jz4780-cgu.c
index 1e88aef7ac0f3..7fda387848947 100644
--- a/drivers/clk/ingenic/jz4780-cgu.c
+++ b/drivers/clk/ingenic/jz4780-cgu.c
@@ -19,8 +19,8 @@
 #include "pm.h"
 
 /* CGU register offsets */
-#define CGU_REG_CLOCKCONTROL	0x00
-#define CGU_REG_LCR				0x04
+#define CGU_REG_CLOCKCONTROL		0x00
+#define CGU_REG_LCR			0x04
 #define CGU_REG_APLL			0x10
 #define CGU_REG_MPLL			0x14
 #define CGU_REG_EPLL			0x18
@@ -55,31 +55,31 @@
 
 /* bits within the USBPCR register */
 #define USBPCR_USB_MODE			BIT(31)
-#define USBPCR_IDPULLUP_MASK	(0x3 << 28)
+#define USBPCR_IDPULLUP_MASK		(0x3 << 28)
 #define USBPCR_COMMONONN		BIT(25)
 #define USBPCR_VBUSVLDEXT		BIT(24)
-#define USBPCR_VBUSVLDEXTSEL	BIT(23)
-#define USBPCR_POR				BIT(22)
+#define USBPCR_VBUSVLDEXTSEL		BIT(23)
+#define USBPCR_POR			BIT(22)
 #define USBPCR_SIDDQ			BIT(21)
 #define USBPCR_OTG_DISABLE		BIT(20)
-#define USBPCR_COMPDISTUNE_MASK	(0x7 << 17)
+#define USBPCR_COMPDISTUNE_MASK		(0x7 << 17)
 #define USBPCR_OTGTUNE_MASK		(0x7 << 14)
-#define USBPCR_SQRXTUNE_MASK	(0x7 << 11)
-#define USBPCR_TXFSLSTUNE_MASK	(0xf << 7)
-#define USBPCR_TXPREEMPHTUNE	BIT(6)
-#define USBPCR_TXHSXVTUNE_MASK	(0x3 << 4)
-#define USBPCR_TXVREFTUNE_MASK	0xf
+#define USBPCR_SQRXTUNE_MASK		(0x7 << 11)
+#define USBPCR_TXFSLSTUNE_MASK		(0xf << 7)
+#define USBPCR_TXPREEMPHTUNE		BIT(6)
+#define USBPCR_TXHSXVTUNE_MASK		(0x3 << 4)
+#define USBPCR_TXVREFTUNE_MASK		0xf
 
 /* bits within the USBPCR1 register */
-#define USBPCR1_REFCLKSEL_SHIFT	26
-#define USBPCR1_REFCLKSEL_MASK	(0x3 << USBPCR1_REFCLKSEL_SHIFT)
-#define USBPCR1_REFCLKSEL_CORE	(0x2 << USBPCR1_REFCLKSEL_SHIFT)
-#define USBPCR1_REFCLKDIV_SHIFT	24
-#define USBPCR1_REFCLKDIV_MASK	(0x3 << USBPCR1_REFCLKDIV_SHIFT)
-#define USBPCR1_REFCLKDIV_19_2	(0x3 << USBPCR1_REFCLKDIV_SHIFT)
-#define USBPCR1_REFCLKDIV_48	(0x2 << USBPCR1_REFCLKDIV_SHIFT)
-#define USBPCR1_REFCLKDIV_24	(0x1 << USBPCR1_REFCLKDIV_SHIFT)
-#define USBPCR1_REFCLKDIV_12	(0x0 << USBPCR1_REFCLKDIV_SHIFT)
+#define USBPCR1_REFCLKSEL_SHIFT		26
+#define USBPCR1_REFCLKSEL_MASK		(0x3 << USBPCR1_REFCLKSEL_SHIFT)
+#define USBPCR1_REFCLKSEL_CORE		(0x2 << USBPCR1_REFCLKSEL_SHIFT)
+#define USBPCR1_REFCLKDIV_SHIFT		24
+#define USBPCR1_REFCLKDIV_MASK		(0x3 << USBPCR1_REFCLKDIV_SHIFT)
+#define USBPCR1_REFCLKDIV_19_2		(0x3 << USBPCR1_REFCLKDIV_SHIFT)
+#define USBPCR1_REFCLKDIV_48		(0x2 << USBPCR1_REFCLKDIV_SHIFT)
+#define USBPCR1_REFCLKDIV_24		(0x1 << USBPCR1_REFCLKDIV_SHIFT)
+#define USBPCR1_REFCLKDIV_12		(0x0 << USBPCR1_REFCLKDIV_SHIFT)
 #define USBPCR1_USB_SEL			BIT(28)
 #define USBPCR1_WORD_IF0		BIT(19)
 #define USBPCR1_WORD_IF1		BIT(18)
@@ -89,13 +89,13 @@
 #define USBRDT_USBRDT_MASK		0x7fffff
 
 /* bits within the USBVBFIL register */
-#define USBVBFIL_IDDIGFIL_SHIFT	16
-#define USBVBFIL_IDDIGFIL_MASK	(0xffff << USBVBFIL_IDDIGFIL_SHIFT)
-#define USBVBFIL_USBVBFIL_MASK	(0xffff)
+#define USBVBFIL_IDDIGFIL_SHIFT		16
+#define USBVBFIL_IDDIGFIL_MASK		(0xffff << USBVBFIL_IDDIGFIL_SHIFT)
+#define USBVBFIL_USBVBFIL_MASK		(0xffff)
 
 /* bits within the LCR register */
-#define LCR_PD_SCPU				BIT(31)
-#define LCR_SCPUS				BIT(27)
+#define LCR_PD_SCPU			BIT(31)
+#define LCR_SCPUS			BIT(27)
 
 /* bits within the CLKGR1 register */
 #define CLKGR1_CORE1			BIT(15)
-- 
2.56.0

