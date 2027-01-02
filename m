Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798890748;
	b=QrAMR0qBmXA23mpUepXetNZdciL3sHHXd1VZ4EpZNDN2wzwPX/N1VWYgH2BAZF+6ufiv
	 SPhQIrIVj5B8DeWvGYNcB3lgUwFzJ08p2p8yp+sm8hCP2wiRTbaI0iyrINZ/+jFQm+22Y
	 RpJypDy0cticId6lBiJghbgjlevQHWnkXzQ6zcoM3GPxhwHRJSle4RCB0zMBVByzIDx+0
	 6DNrdt6qkBnvic9egQC0Ku/wR9AF3P+uZfaXktr1ppql50Z+BJxN8PVf1Lon/HXKbc8n6
	 WZeembdhwj68+SDNrSJIp5rFbF2Szch5OXX8rFuLpnOlT1M3IqxcjCB22V+IlGmzEdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890748;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=NxsazdK0Tvtymtnu2Ft+Xn70P+u5mAcUOIfGsou/+5s=;
	b=DJ2UTs7T8D9JbbCBX7KbnP7hqTqK72TJGhi+DM31ti4/O1tPWsKc6DfdSDYiaHkBibfG
	 b/BZAeiyhUHRmwHJ7gRB295fxv7X5BEPetjnUHBCVGFt3MDjP9kR7JN7zZjPRL2+95Nxb
	 lCKonomzopfEQ2j41e0HSyYxgwgbln57y4ZD76yTOqSUyP7y68xLqGqGqvHZEtcGaXCwx
	 lQcpGXXWBj5kMMY1MEfJY9jmLf8QertXxuN5qNrD3Z3emh9ovrNFgxDFYFUaqKsKI4U1a
	 X0zL1M1mfBP3G3RwEsbYBcSjSxImUwBveE6j023gADLiJ83L2Ywfl0BC1bWd+pGMp2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=kel7vNsj;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=YKe+xt+g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECF8606A684;
	Sat,  2 Jan 2027 11:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AECF8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=kel7vNsj;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=YKe+xt+g
ARC-Seal: i=1; a=rsa-sha256; t=1798890725; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=qXduYewcCaPFvKby6tWJJBV56RJBBogHHF/LEGnCcEKwgRYNe5z/1e7LYAzIK9UAA2
    dZ/X80nNVzuqirBNUBiKMQTzjfVOWDjGKH90xg1NCyudzm6oZVQtNCRDacjT3gH2D22J
    FZJN7GEZ+/KZ1r9CLp+UN0J8RMb6YIumSElUH/3UPG806QP68pD62l/XNS47+tBpUKCV
    p1m54cOFMz+elGXeHdaaNP086vUxwnzm1zat0yiv30iwLHNY+mWxolJm0O+UJpb4/M3X
    tq4LuwhJBf8ocn8QQO7W5UTwMeFQcxYAgSH4fTkA2a1xWmQAxa2hBgzvxT3SNaKtb1DG
    LyRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798890725;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=NxsazdK0Tvtymtnu2Ft+Xn70P+u5mAcUOIfGsou/+5s=;
    b=tZVVLHzlRe7L0+dUo7+EA/O6CkzlcZcwPEQ0N/oaFlO+8ZWX5QbU7ogenHfp2J+LHx
    12TPC7JFFcwrjFzawtPcHksbSackMQIMQq9cMnrZMWDbNj+ebWc805l/FXzwIUViT8RD
    Ur31mVZEHfdR3zZ7DgN/S0KSRvQ8bdOPIx1BDh92sVAylvwAV6FBCifRslKFUrAbLqom
    E+8SCcKD4Z1doE8XeKgDLtV8qGlSXwpLC09vrqaumxPiTbrt8aGDw9fN71LYJQVtyqNB
    flDVOCElZzWQz4CyjBxVRywvcvTZJJVCU15ymrDTDWaTEW780pqWqolZCvYxqMV0hpYp
    4sVg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798890725;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=NxsazdK0Tvtymtnu2Ft+Xn70P+u5mAcUOIfGsou/+5s=;
    b=kel7vNsjqbSmLzsbArxJsXYs92y1RT4lBUFjOaIcm+65IkiRZYo5QIGZgz/NrGBGpX
    iqbXnYUTHFulAcbTV737UmzwBoczVT2OQYABmlFsgFMA3Grla547mA/SEvWd5OJZRvAq
    bBWX0/Djf4xzaMHHr1S11o2daKnRjkhe3UIXhh6xOWHflt8YwWaK+WQNOcZsq38MsiNJ
    T9XiRqup311riuZ1xihdC4FX3cM/TAgLmAxooqrTxOJcH1kEefaVcWodN3it4huZo9hL
    dWs6ftudvd7i6A26EIOmH7/P7G03mN/+og5fc9WeXsEzd2xgB4a52zjb1HrfoadYAeyH
    3T5A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798890725;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=NxsazdK0Tvtymtnu2Ft+Xn70P+u5mAcUOIfGsou/+5s=;
    b=YKe+xt+gFIXoZz25VYGHPqLEsRm5seGJHRkMHO3UQVBk2V7VzgZ1v5nNfjUdkzyd13
    c/0kWwTlOZxX45vRHyBA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT3JoMlciNqkzxR41k5ii4txT+ptKTqQ34TR1d"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a302Bq5WnE
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 2 Jan 2027 12:52:05 +0100 (CET)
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
Subject: [PATCH v4 2/2] clk: ingenic: jz4780: fix indentation of constants
Date: Sat,  2 Jan 2027 12:52:03 +0100
Message-ID: <bfd04e591521d2e5d40c3ee683f5867e75a19e54.1798890722.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1798890722.git.hns@goldelico.com>
References: <cover.1798890722.git.hns@goldelico.com>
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

Adjust tabs to align register constant values at column 41.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---

Notes:
    Changes in V4:
    - reduced commit description to 10 words as requested by Krzysztof Kozlowski <krzk@kernel.org>
    
    Changes in V3:
    - fix a false claim about the number of constants in commit message
    
    Changes in V2:
    - added a detailled commit description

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

