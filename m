Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552821;
	b=LW/V6o5rEolHqScuT/ceo9O0ZqZocQMYoc5jz6GgJ935JpLuxNpddL2664KndAZoQduL
	 a42FtBEvwn8OsGfW2fYd0HvSyFfjw03/w23topGpEe46djNLHmWQzgm973oz2QqjtR9nK
	 G4cq3XHQ93Llbm865RLLs+ZOXe9G/5JqWYW59Y2LFLb+BiHfIRYiYDRwmYUjsX2Q3mZLA
	 D842r2MFf20TkMDfRzoI21hPV+tCJtoMEMHxOq7Bzn5DSJEfn30vRiosTe/ySDkCsv5am
	 alcUkGoI9dHzpDfM+HgVv3buGH6s9OdnsgFYs6AdFZAuEZ1bFIeyrlk2C70jGc1MMMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552821;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=a0IzY2+Xyu7H6E4Al9nt3A9T4GfsPasOKS+cuYCUqGc=;
	b=tM6QWRkpTPIv9+GCz0U1gCB95YYDV3iBMYLE7XeJLsUBwuMLjFmUXwTujtqLFQiVr4Ls
	 FXUD1/r+xDkuWo3wTydmxBmtnC8FqSEznssq7E+osz0uq4701i2gGoWu+BYN7SORKCHwN
	 RoLkUFTYKxtgcB3d0u1NpytZjBz456di8O14lXXQC8l/lHl5OvmPkNalmWvUJvre9Vpdb
	 4KXrE9GrhLdxVmk28Y6s6VajYr9vZIhnhi8OZNytP+CEp4SYfBBOZEMdV5AgoNaIt0ddh
	 0fMWq+88TMAh6OaUIfON3JFqZFZaGGNKQf+FWPs8Ai9pauqi4sHCTW7WWHXHlJ/+qyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=afn6wbcW;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="xM6CA/lh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED1D606A335;
	Tue, 29 Dec 2026 14:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED1D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=afn6wbcW;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=xM6CA/lh
ARC-Seal: i=1; a=rsa-sha256; t=1798552804; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=BRR/s7hKZyyxs1i3IKHwWAtj7tKHEBtEHKwA6Jy8YDXp10TpzlVObO/wrz9DQGTtb5
    SQt1KKS+qNQoI6LJmk08yWJI36Iv3X1/pESyAL3xOzht6ecDw2uqJRq9vmIeQaNx/a7R
    VMe0gS7n3ICup+rk3gJe6DdRcQt97mZruFWuq6iKtYpIOQdjpR0BYM+bJszpUr6AsgNl
    sm3EQ/js9hqMFXejvn5xF2Mw4sohp/z29qSdlYTgUTTqSex/stZMlCCsj3uYgK0bWcdN
    bW/IoYsom/jqqhlkRgKFhJlH15iLvuxCuQaPXQ9lkOqV53LP9CITTkPYN7HgXkrljMIj
    x6rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798552804;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=a0IzY2+Xyu7H6E4Al9nt3A9T4GfsPasOKS+cuYCUqGc=;
    b=PLzJcojaEpiKZAxiuzbxTgMnHtUstE7oJyCR4C9f0PBhSw49cZvkLybVs8geaMcKIE
    7VzVqy2sW7uhQ4VeWLO0QxbWMZlpZlL21X87zhdG/++ZisJCsVa+s3kGNSsGVDZClVvh
    6Lwe0HhaJS8urZiZYtumrTqNcfLE37DMuVATd47RsN9PaGBy1C2fxdE3zTHZh0+Uj2kM
    PYwZ53pyhc9nBnbSv9Q/qXKXJ/K92CV2uXorHJhq/dDBr6MH2UdTYrJqdVJ/NXD38t+l
    nt7QNcKye5IhVktCz+d5qTEy2WmiaFV0vcmxPR3jc/CgCyGEfj5MLoFg9QSJyIwe4Txx
    nCDQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798552804;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=a0IzY2+Xyu7H6E4Al9nt3A9T4GfsPasOKS+cuYCUqGc=;
    b=afn6wbcWu2JttueVUS7Mw9VHD3P/MTuicRrgTZpyH4F080uYool3vrsq97mrWb8tTZ
    sA9K0ES+eIko0Jz5DFbysn2x/M+ln/6CsJzxdyJw7C7KcWeJqnuK5tUTmbCNeplkqhHs
    aofP1EkRQJmoCLgCE27LZgSuGQIEOyJPWZjfS4k/6X0aXMz/bcJ18fQvNcCs1luUVNss
    37yC16OxArfl4WDrMvCdMChWEtr1cDvo7ZOWNlBRprmNoVid9H0Gl4NX2zYWEfFlG51F
    mQzpLa6lEByNW0gL+zQ01Ln58KMLjRkeUDCEeAR1JNnJSpknyYYS4ZpuamQrzUnS/bMz
    MztQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798552804;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=a0IzY2+Xyu7H6E4Al9nt3A9T4GfsPasOKS+cuYCUqGc=;
    b=xM6CA/lhB6fjbsC4vCqLXNCDf6lrucCQM+QxBGkn7kuTEZeiCYwYQnYTb43K1p9Nuw
    sDQAVeJioqz2dxUvLDCg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQjJoIz8iNe8CKH4TnbbHXqbn6HKUkBilNjYdb"
Received: from 088fdaf6-6098-4e36-94e2-bde39a2839c8.fritz.box
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BTE04M1J
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 29 Dec 2026 15:00:04 +0100 (CET)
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
Subject: [PATCH v2 2/2] clk: ingenic: jz4780: fix indentation of constants
Date: Tue, 29 Dec 2026 15:00:02 +0100
Message-ID: <1fc4f4c8513939ef7b90231ad66b4378c0dc0348.1798552801.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1798552801.git.hns@goldelico.com>
References: <cover.1798552801.git.hns@goldelico.com>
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

The patch adds the missing or removes extra tabs so that all 75 clock IDs
are consistently aligned at column 41.

So the misalignment is present in the upstream source, independently of how
web frontends or text editors render it, and should be fixed.

No functional change.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---

Notes:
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

