Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552821;
	b=pbIU4yfxxuwU3L1Sx6MUhVgdG9doLAfg7bjShIjcGlp6pHJeREZnf+gFY+SS0RHUVrU/
	 phfa0F/JtxBOwu6TV0sEWRULgRzgFZLZinmjDim++jGZp35bnSEkxAh6x71UuuMEdBwD1
	 wixYTR3Q2H+EGiVtfBOYm8BiQnqGhSL93LQffavRTGjz6R8ctETkHA1K6EYnpOUT+79UQ
	 f2sCJCQ43+XteJSMaZivSc92Ed5+2mwqwE+wuMMYwTupQagI2rTmsh9njEAuGQWlnXOXN
	 QhLfWTewubjyRIF5YWsKMACJmH/jh77/PqAk+bqNH9jgMA34NNR+16zkVfmMc3vbo2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552821;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Qrn5XgRZJTr7zMI5PatUOdkQmHrJ1cP+BHNip2sQ4FI=;
	b=SibRVL3EFroaNR1orSe3G8Du0CkJ8CLoU6Au9TVaJ2HRj6Tuv8Wuz1MPxTpgrncKYGZZ
	 tEJemb4vV8xP/tvnRE76mq8ATg3gF+rLuCbLY2lyu6XnhAUiGvbTwQaMzV9z0zhmGZyVn
	 kabVeDRLMPtDKDQ2nRYWdjJLM87i9fL5zVrDn9s33WGGJ7v8iyqgMSoO44jwb/ScBmRMW
	 wCXEF3v/cYyJ1FFufyj005g1PouEBWPzCvifni6jJL8VPJnT3TezCOQhUMoLLdut7410k
	 7z0RLwg8U7NXKO0NZs8a341+hZ8ehCyzKrLOEFBRRkNpOo3K3ZbHK5hh1jTOZkQuq5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=KCL0kIWo;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=MVIkkyJW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7EF606A31F;
	Tue, 29 Dec 2026 14:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=KCL0kIWo;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=MVIkkyJW
ARC-Seal: i=1; a=rsa-sha256; t=1798552804; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Z7JgFi4V6vALfJXGjSGdY/NUVGMWViVCtUjNOqjqu+e6u237+Y7Vicio/wrUFGn9nc
    T9XK3YamZRv7/xOgMAfn9JCaf9ND0VCBOPvWC/Oihr/D2Hqe0wUWorNlBCRR+CCn3/vD
    QWphlvT2sRxFDjxL1WGWi2Bh0ujGegQ7XJRva6TuRXu/5bDyODf8T2CYYk/1XAz9FoTu
    fYx0+cJXx6MwG/rAblalorkDt9pd+fiOwaiVUw+Q4wgECWLE66vcy4SXyNOtqi0lKome
    Ug0z9TmNde4fGZ1FPSugamkRzNCNR6Fd1yMm8Za/q//XcC/StrJFJalesT8R5u+Z2FT1
    GfWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798552804;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=Qrn5XgRZJTr7zMI5PatUOdkQmHrJ1cP+BHNip2sQ4FI=;
    b=LHaL9cE3PaFZ0jQ5dUyFLGbGDxpG2/2yKX2Qkl/EG+EQTGEPZDtia5k5ngB6SVFb3Q
    IRq7duWVkv4G9m38et0CI6oYChlZ6uis+ows98FVlfWsuwogKYAlOuEZgaGcC17BzAy+
    1QvNk6JK7pjnlbg11n4baLyqscXebkaVfL7yse8sHwyLqlUpWwiAbadLXKWPr5V1f80U
    S9a8+oXjXF/F3qaE+oADFCKlPmzl6XXNHnh8bDMxZnVnRfjPa4R8bDsPO3wq128xKaAy
    x02YI0R1t/tcpv6B1wwde3pKJKXX2mi/WfnisuMNXNoSrMgVW+ueQPeSm40WGMAgzemC
    090A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798552804;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=Qrn5XgRZJTr7zMI5PatUOdkQmHrJ1cP+BHNip2sQ4FI=;
    b=KCL0kIWoG1qNkb6m7RPDgkW1W5iEbXgb9Q0D9oGaTa/m8+RiogqY1tgh/adB6+vadI
    mbmI1ppsM8fO8uAl4GEMJct9JFWM2Vvn55aDuahcjKQI8lyXO6v9VCfxKB5JJVY8DpUD
    ahO4U6JVfGPd75VaYvl+afiTtbV2WVOz8Jh/2dPUSrwNBWqCRWMUnXjloU0ZFITZSmER
    efEb1KpgrUlDJ76jx8SHWhLzwHMGVOhyz6iRxEYHQNYn6TQvp4VlB933Ur1aGsdkaxSP
    VOS8uk2y/9D3jYO4g/32ZFn6MXLJelfsWlOQVCoDVD6S8C2XMkBIdauEI2WysQTwzJ9X
    P0TA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798552804;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=Qrn5XgRZJTr7zMI5PatUOdkQmHrJ1cP+BHNip2sQ4FI=;
    b=MVIkkyJWOLPMG3VmBbDToXuEXb/Zef8fJqEsS3pIPpZwgZA35mNYIaAF/tyxcGOkGR
    EqFKTrv36dFpYBZx7OAg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQjJoIz8iNe8CKH4TnbbHXqbn6HKUkBilNjYdb"
Received: from 088fdaf6-6098-4e36-94e2-bde39a2839c8.fritz.box
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BTE03M1I
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 29 Dec 2026 15:00:03 +0100 (CET)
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
Subject: [PATCH v2 1/2] dt-bindings: clock: fix indentation of constants for ingenic,jz4780-cgu
Date: Tue, 29 Dec 2026 15:00:01 +0100
Message-ID: <daa62f1765709db5826339c5a4fc431192235aad.1798552801.git.hns@goldelico.com>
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

