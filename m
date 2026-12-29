Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798553166;
	b=eVadaY7ip+KU1zFZPdsjyYasj911EZBnlB8+lZUWNe0x1wHZFBDAYlMdIAcSdmF1Ei7r
	 hJQPb5PzWMUrUDsH044MHo7QDGmnYMPcpaCeVKSEa7VQEwj7XoCJpU6VhSz9M4n/FdMuS
	 RLKSowYq+XaVmW+H5F2tdjNFdxSpfoe58YThI3gaBah1qaQF3QwOYE2GRi6366VISgbR+
	 PSQwKAZVaEJt5c2nfbfEBOvIn1WwsnlxEIa6LlnsP3iGqoD950L4Zo1zgk1UOA3s1On7M
	 klFFvx/fYMhi2vtTP/qR5+7Si+n8dW68uGus9P9JUYGK46H9BJSIhkJZK14l0yNZwtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553166;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Qrn5XgRZJTr7zMI5PatUOdkQmHrJ1cP+BHNip2sQ4FI=;
	b=A1uvcG30cFPNEy5x/COD5R5KihZ8fsSFJ4YLelTfCLfGo7fmXXPfdg/pL6VuO2LT6+nL
	 Cq+fnffXsIvzDTKKbBjX+Xl+wTf49uyp5I4chZY/ufSG+uZqItMt3iT/fijOHOPIaOF27
	 AF/i0oi4wZy2xe83Q02qz1m1kVgm/LNUmZV/b1Rwo91NjI9E4EYXLNz4vPj7f4M4e5kZ9
	 Uk4MZ9cZ/q9DsPWajMOGXP5nrKeg5NYS3IjuF8r4Mi+wdwVsVNmeoq0A9I2FAdmPpGKk2
	 bh5O0GcGijFKpT5NzNLDlKn6/sScyhSW23gVkaqyD/fuyYZAPf8tJh/+wv6F8XCtTxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="t2g/LPWm";
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=IBjMB0Ss;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0017B606A68B;
	Tue, 29 Dec 2026 14:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0017B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=t2g/LPWm;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=IBjMB0Ss
ARC-Seal: i=1; a=rsa-sha256; t=1798553155; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=hAsGw9CILUMv9WjNbSBeZ0cbpOBYfvSs6PBLhgtNZInjdO6yOQkmEAj7B2GZCLanbL
    Rmiqga/wRb1pPtvO458TAYhwV2gkZmSXWMc+LQ54wU5CjuhaRGon8v4sltnmERt2stvx
    rUcSlN7o7RltoT8jmCGqcEckJeUI+m2WFyfdIZeRMQgqmfP8d70yvHledqSjIJK583CH
    p99nF/uzEVbvkFfV5VQdFfbrirWzjpeXmKk9ukkH5d7EQrQRXlPu6YaTSRs2bizQzRiJ
    tZ5GP4kmKdxoUDrYktNHHcN9+i3lWARbwQRNhYXML47WnBnvveLzuKlRPjJNHrpmM0wI
    kVlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798553155;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=Qrn5XgRZJTr7zMI5PatUOdkQmHrJ1cP+BHNip2sQ4FI=;
    b=GpUXDm9q3IzI6b0U4K6WXlVffpqiaAILmmo/eLt7MYO4pvivs1enH3cFOniDgrpAa4
    6Ope887KOWX8BpvS+NM4R36NHqQ4ou7qCiGndrYX/ZmNbtrv+97LMeZVqWyHVWglDC8N
    IlWAfgVRTi4LOsI5olfA90C254ZtgEpyF+GEaMKewDQTpmWv9S1axqObd3OjXxFngOiM
    v8FFI47IC9bmSWorG5SjdkT5vZta38j+vOAg/2IvzmcbpxA8CvthBPy9cll9e5CN+7YT
    pXNz8ElqoRzMwzoiaLHcF+dO7SBR1PLVl5RVuxE62dKu+08vYQAjnikDLgpfqQADHvV1
    ac9A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798553155;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=Qrn5XgRZJTr7zMI5PatUOdkQmHrJ1cP+BHNip2sQ4FI=;
    b=t2g/LPWmxNBIOeRYCksxUbneQz4EO+bzL9zll1fPeSesqQhMgFVRbDM/dteCqRLXgd
    w4XHzWLBgM0bifAa2bYPl7k+cc6Rrf67b5B4HhRcvsmHPE3sCGvtDyvGwDJLIYf/RuO8
    ix9fwsgRYHLo2FRJGkPe4WbdAMsUpBI9ppfCKD/MIFtmy7KWHQt4toA/y7YCrcooQpz+
    msS7RtM1Cw9U58dvzhjYyacagUAuPP4MzavqLhLZ4v6HnGsL9T8i8Zht2yKwDLUCp9Hz
    n6bZRNBN2ndt/VBEOsOnlVHLx9KWqrmK4TZEPche5ivZujGfLLgFx43yz2jL0o0+eYJk
    wUwQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798553155;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=Qrn5XgRZJTr7zMI5PatUOdkQmHrJ1cP+BHNip2sQ4FI=;
    b=IBjMB0SsNxkuNpadBoA6yMXVj6T9ZjAbDTAhRIH03VutpXeC4h/GffgLVwZxdGUEMO
    tmGnyYMm+VCM2xALKsBA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQjJoIz8iNe8CKH4TnbbHXqbn6HKUkBilNjYdb"
Received: from 088fdaf6-6098-4e36-94e2-bde39a2839c8.fritz.box
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BTE5sM2M
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 29 Dec 2026 15:05:54 +0100 (CET)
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
Subject: [PATCH v3 1/2] dt-bindings: clock: fix indentation of constants for ingenic,jz4780-cgu
Date: Tue, 29 Dec 2026 15:05:52 +0100
Message-ID: <daa62f1765709db5826339c5a4fc431192235aad.1798553152.git.hns@goldelico.com>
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

https://elixir.bootlin.com/linux/v7.4-rc4/source/include/dt-bindings/clock/ingenic,jz4780-cgu.h

and

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/include/dt-bindings/clock/ingenic,jz4780-cgu.h?h=v7.4-rc4

show different alignment of constants for ingenic,jz4780-cgu.

I've checked the actual source using 8-character tab stops, as specified by
the Linux kernel coding style:

git show v7.4:include/dt-bindings/clock/ingenic,jz4780-cgu.h | expand -t 8 | \
	awk '/^#define / { match($0, /^#define[[:space:]]+[^[:space:]]+[[:space:]]+/); printf "%2d %s\n", RLENGTH + 1, $0 }'

This reports that the values of LCD0PIXCLK, LCD1PIXCLK and EXCLK_DIV512 in
upstream code start at column 33, whereas all other clock IDs start at column 41.

I.e. the indentation of constants for ingenic,jz4780-cgu should be fixed
in source code.

The patch adds the missing tabs so that all 75 clock IDs are consistently
aligned at column 41.

So the misalignment is present in the upstream source, independently of how
web frontends or text editors render it, and should be fixed.

No functional change.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---

Notes:
    Changes in V2:
    - added a detailled commit description as requested by Krzysztof Kozlowski <krzk@kernel.org>

 include/dt-bindings/clock/ingenic,jz4780-cgu.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/dt-bindings/clock/ingenic,jz4780-cgu.h b/include/dt-bindings/clock/ingenic,jz4780-cgu.h
index 85cf8eb5081b7..d8bab9fe71a4a 100644
--- a/include/dt-bindings/clock/ingenic,jz4780-cgu.h
+++ b/include/dt-bindings/clock/ingenic,jz4780-cgu.h
@@ -31,8 +31,8 @@
 #define JZ4780_CLK_VPU			16
 #define JZ4780_CLK_I2SPLL		17
 #define JZ4780_CLK_I2S			18
-#define JZ4780_CLK_LCD0PIXCLK	19
-#define JZ4780_CLK_LCD1PIXCLK	20
+#define JZ4780_CLK_LCD0PIXCLK		19
+#define JZ4780_CLK_LCD1PIXCLK		20
 #define JZ4780_CLK_MSCMUX		21
 #define JZ4780_CLK_MSC0			22
 #define JZ4780_CLK_MSC1			23
@@ -85,7 +85,7 @@
 #define JZ4780_CLK_DES			70
 #define JZ4780_CLK_X2D			71
 #define JZ4780_CLK_CORE1		72
-#define JZ4780_CLK_EXCLK_DIV512	73
+#define JZ4780_CLK_EXCLK_DIV512		73
 #define JZ4780_CLK_RTC			74
 
 #endif /* __DT_BINDINGS_CLOCK_JZ4780_CGU_H__ */
-- 
2.56.0

