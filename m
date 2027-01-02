Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798890748;
	b=aWfv7bfYfOt7/aHaS7WuLL6eHYRO6f3y8m8tH6uEf5Gdd4BPGeUD7EIoj4nGDIHQh3tC
	 H6Zf1sNMIIy94DQPukoNtO7h7txFMtWR5uZNXOMvjpW6nRNQ3xEiBC9wqU+4L0jzevXTF
	 mewljmT5CgfMfAfO/wMuXJ+mcfgP1QRVJKLJBJ0z1ggMwo3rUgAJj1EjVXnusaQQo1YYL
	 21S0jPe/uzwfECheOMpzyJgiGmkR3hVKjLj/VzTXnxrs8AXj3EtHlLtEG1Cb2saSxCD9O
	 SOLfM+26MhInlZGNT0C+MCUJUYwcxkKWF/e8IfXvVqDOlEzVyt02bEdpTpmNkflH3nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890748;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=oS1ioqJ9rvfa6JhAy4HLs7318i5HSQMmbD8o8yw4UH8=;
	b=2VJkFq2NWk1zt5ch9YBzq/zkXCaUs4k6M3T1O335IOIAzECSElsW4cxGpsnzWtWVDjW6
	 aJor/eZ6QVJEJ+XF4opr333r5Mx6+JNa5438dA3JUHp8ua5TBUjfGMxK+KMRfc18JRSAF
	 LvcNEehAQqayen6gfT8F4f15+Kd2uAgg33bHciRR1CxSlYo4q9GKJC60qLoxmSaADMl+W
	 6TgCsNFHfX9xJNnjbPaAFy43JCOIf2qz+KVUS9nieUGvDCrR1A4xbW9LYBPOyVI0eoft3
	 D14KviJZ+7j+BhZbzyFjQKuAhP7bgHcm0UX5h9LqEOkFQ9Z5H9yPGQe6/vpWtY/KNEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZBCOCbfl;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Y6DFjovY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92C3606A683;
	Sat,  2 Jan 2027 11:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92C3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZBCOCbfl;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Y6DFjovY
ARC-Seal: i=1; a=rsa-sha256; t=1798890725; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=k5v7STbTLcCParjy6qOCcsETUwCnPm4RK8AsLmgvxSiSOYvROABpmTwdkfK4PHzRq/
    cR6Fq5SFkBtqYif2bIbnzOPU3VP5QaRVvuMONqMukm70+TaB5uLWu67cwqopl2/mVLve
    /SxjD8y2fvD4gaRNKA/3hwmw1pbCE7gXtLTkmcdU3SAGgJT41uXz0myiO3p5bsN9HebR
    4kfxL9wX6KR8Wy4gtFFo4p3pax0Zwr8RHSjs9oR/7p3xm9mNfTj9aJlHMK7tJ+Vn8gb+
    4yAaJ8vbSFg6m62jdAAJjTJpe5YR31xV1hTIC+Ld21dz9c/CrAA77pxc3CL5zBFdoRTU
    OjXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798890725;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=oS1ioqJ9rvfa6JhAy4HLs7318i5HSQMmbD8o8yw4UH8=;
    b=K08TNb31J6dnTTUV66pfCDtHsvF4bkFYRGvx5Yu8YP12PIndLpk/2wZkhuyuufhL2B
    ilIkRBqiDNcL+xUSzxeuWu279kq6Hahz54HJ2blh2BJG1ifxI2Eg4WXQqQanp1apkwiy
    qSH3u4euwHfmccdYgMxQva8qTbUOF/Ci+Rpv0Hcui4R1iwAuGxOqvWn6GorTxjGz9Lkc
    vSj79AS2LCe9Jlb5TcfX0xHckGTV5WO78wPgx9lYyqNHbHJs3hD/tMNbcySns5FpGTHx
    DO4t0/hlLaFdsO05+45nF2lrG/eJQkHQSNKt0dCWQZYvIoIIErITlf5KgBRBJwUwpNA6
    faTQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798890725;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=oS1ioqJ9rvfa6JhAy4HLs7318i5HSQMmbD8o8yw4UH8=;
    b=ZBCOCbflkuUYJ2ySChaIYIyPIpya25yYwNPcQmQAl0TfEt6cpBDuFcdE8oUAV/hDYq
    arNNDYWuLh5yT7/enMVvg4aINlycTyyXqQ62zD1lHrTTs3iHm1dz/iypC5fqXusSAjmL
    zg222xegsNBZvmIibJeQ5ugNCBO/BaUkoE6M1Cb9d9PJuPt9qECa7yzZaVEedEA1dX2C
    2nPMUwB2ChxgFZdHknKVQzojN3A9TH5eAFxpiecRmoyEBvOklEWqz/r8vVLq5qQdftJm
    wR6gUVHwcX66rXOAmpYkzRi6HRVmmubUbjaOebYIerc0W0NrQDWiiSGsocrGgMEjmV98
    m4Ig==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798890725;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=oS1ioqJ9rvfa6JhAy4HLs7318i5HSQMmbD8o8yw4UH8=;
    b=Y6DFjovYMVmUJgpdJqE/Qs1pE6gee0ATawAaPtE7BbVNAdy2zX4+fD5zO71eEsmJmG
    AkBsd3rWFYz138QD5XBw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT3JoMlciNqkzxR41k5ii4txT+ptKTqQ34TR1d"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a302Bq5WnD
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
Subject: [PATCH v4 1/2] dt-bindings: clock: fix indentation of constants for ingenic,jz4780-cgu
Date: Sat,  2 Jan 2027 12:52:02 +0100
Message-ID: <f6266ecbac0e99c19b86b1c9ed188d048ac4cf8d.1798890722.git.hns@goldelico.com>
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

Add missing tabs to align clock ID values at column 41.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---

Notes:
    Changes in V4:
    - reduced commit description to 11 words as requested by Krzysztof Kozlowski <krzk@kernel.org>
    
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

