Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798553172;
	b=NmSoLZ70V3qY5bOl8+eletb7kFYU+Z26IDJ+utmDecsv/jKr48aypc/zm1IVoNTc7X/x
	 VZYO4X0HiWV7ZSnzngrQQZov/DNSv6v3hHJM2ZriTEYbBwTyWUMfSObY/CPVjGZPNP+O7
	 h6lWuhiXYhaK/UvcTihWuzxmqkeCD+Kj9xqfd+S7DUzb+VM2qAut9rUAi/XsLg6Eivnni
	 igxmPir9wbp7THnjCYEzI5Xt6JSfiS1ibIFC275ZfZE8BbT+YwDJwF30PvBWf8i4cuAsB
	 GrJnnXNsvgXIW9lAP9wJaQZ+uKZ7PxFVuPEuQX5hahmwwBxgHTQnMVButopCu0widYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553172;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=LrD9VpX66JQKSQVcLfXH6+ln4JimejoCiq6ec7WWhsQ=;
	b=0NVTapsoTJzNWvZJtC814wCJyfq3wH77Tan2oUJCN7SMcQ02pk6EL0DfImhfhl4kWQ2A
	 dmmZulpGv1GV3GehQEqGVqN5Ma1R+P8Mm95vTcp0kUVD6OG3dKxO4dssHaWrJ37orHxEw
	 FjWms3q1axfi3KDeQEwD4/E1LCpCeCJ7YpvemVunCv3QnjdjJWKMLHatVh+7VyCnj0NPy
	 evYJsx8xViEq5dvHfqTl5Q0N6lbjAuOcVeXxc/ImHohXpXOAYIHwHfXe4XugvPxE27JpW
	 rHspl4sdj9pcgeP4mERUsE5GN0flhIzKZ8+z2zbiYSkhpU2BD6ImIb2IhF0Io5sgutA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=LagdSwMB;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=sKyQT5QH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B79606A682;
	Tue, 29 Dec 2026 14:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B79606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=LagdSwMB;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=sKyQT5QH
ARC-Seal: i=1; a=rsa-sha256; t=1798553156; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=RJrbRnAi9p8a2a98oKx9Ohetd82PdwfrvKBUOuFwwrIdAXLfp1NojFUidXxQ1Dlcsc
    nPFS5nig4K1A+M3RQwy8S6VpM0r7B236DDFqxwdJaiK90u45gyG8IPoA0+kZY4aGE9uN
    vEE1BBZQiia8TryAN4/vVkXJP+ts90o2S+XEzvRcQ6jVzdaWSBJAcH3R8fo4YYPMiG/y
    bKsmkv7Mw3ozcBWTtjWZIyP+ZNw4Hk/YywPLh6Tep/pBIhcF789q2m8sMtHDxbq+e50P
    LraqmI0ctDu66IyB7C7qGdy6SD7szybqoC31dB9cfIXeYR/8ZftoBGyQOc35MEXcIEMu
    I4EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798553156;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=LrD9VpX66JQKSQVcLfXH6+ln4JimejoCiq6ec7WWhsQ=;
    b=E9MaeYSZMHSb9xH94aJd9uXEaMdjxd3AbhmaLh4Lurslt9RvVBVRvLU/DCa1xNxcEl
    4D1ZTtr4Hud+B8P3lYmv2Y+CGbMER0rCFxYlw9sHt46FGDe04JPq5HnF/xEE5vZ3OYYo
    eAWlGYG8VEyTX10TFgD+viHFH/OPdZs6QibA4nl1q0irIo2wT5U/SZSsHVXgcYsbq7X+
    pmoPFX9xk6UErcuSnJxegkIh2Wq4FfKQwiFOcayKALEWAR+OuXj+MdWs3B/4QOYnBcKi
    4Co/EM2wiDiak/UtW5rZ/AjyQzrGpRCSwuQXU4rcOU7k6xd5zVAT67AqtAjVukXcAZGQ
    EtGA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798553156;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=LrD9VpX66JQKSQVcLfXH6+ln4JimejoCiq6ec7WWhsQ=;
    b=LagdSwMByMRNADvYVm+RsyRxn8/PxV9QyKu/mEwdFl8ul8GIMqJ7HqEbVsq+eGWyQ+
    kx+5g1AhX7nAUQZbD6dnQ7gMbqNY6CM4eDJptNySpTh+DBlq3muLUhXmdHKPjclLoAAB
    ZrZdMC9Esupin7JsLpiPV+R2GEeNieVThIygZY9ViTeUCR8eUYOuaMMraj4ToGK4EoVJ
    6T6r8gWbMwQUzK5wYH7m/3vpQ8YkULdiy2bV2CeLhAlOEOmlrWTNbau4vrA9TAg+sY7O
    nOH6ydAui2OqGTSn5ThPFpQrHlvWroK6owv2snOXeWjwm0kTimZN2xhza3WQhMbpPmIG
    VrhA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798553156;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=LrD9VpX66JQKSQVcLfXH6+ln4JimejoCiq6ec7WWhsQ=;
    b=sKyQT5QHFIobmMxaVT4P1q38120qR/vA1RRBCqlQTmvplJNE79Vqpvtf9rSA1mRP3o
    3hqh6dGJ9e9ul2t6euDw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQjJoIz8iNe8CKH4TnbbHXqbn6HKUkBilNjYdb"
Received: from 088fdaf6-6098-4e36-94e2-bde39a2839c8.fritz.box
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BTE5tM2N
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 29 Dec 2026 15:05:55 +0100 (CET)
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
Subject: [PATCH v3 2/2] clk: ingenic: jz4780: fix indentation of constants
Date: Tue, 29 Dec 2026 15:05:53 +0100
Message-ID: <f16407f365b732d1ec747f0cc88a32a4abb25862.1798553152.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1798553152.git.hns@goldelico.com>
References: <cover.1798553152.git.hns@goldelico.com>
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

https://elixir.bootlin.com/linux/v7.4/source/drivers/clk/ingenic/jz4780-cgu.c

and

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/clk/ingenic/jz4780-cgu.c

show different alignment of constants for jz4780.

I've checked the actual source using 8-character tab stops, as specified by
the Linux kernel coding style:

git show v7.4:drivers/clk/ingenic/jz4780-cgu.c | expand -t 8 | \
	awk '/^#define / { match($0, /^#define[[:space:]]+[^[:space:]]+[[:space:]]+/); printf "%2d %s\n", RLENGTH + 1, $0 }'

This reports that most values in upstream code start at column 41, whereas
some start at column 33 or 49.

I.e. the indentation of constants for jz4780-cgu should be fixed in source
code.

The patch adds the missing or removes extra tabs so that all clock definitions
are consistently aligned at column 41.

So the misalignment is present in the upstream source, independently of how
web frontends or text editors render it, and should be fixed.

No functional change.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---

Notes:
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

