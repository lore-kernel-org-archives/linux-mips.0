Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796745398;
	b=Qetqfif40suMy2hfIDCfMJEwAkYz+9HaDFhoZ0N+9qk7nLW3xTTzSIfg4Eb2XUjCDfZ0
	 lNX4arM9gIYhOQaEEu9D7b3x3yxr1UbawA64XZqJYezwbJRSHQrZxfJtZNmuU4ZdMpmGY
	 MDMatRNGirKBdSYNVU5hURV53MyJRPI30DyfZGfPTK3Y8tjVg4iJ1nhJcJdZyKcUWMVwx
	 HWUlYl+k/bimGL2FzNucmxD+/4Xhdv54chw49dcthZBpjvbnJ/Sb4ef1tGt5Va8fEMwlc
	 U5/9V8YZEQf9fPsTxEe1RHeTkCIC8dNN1Z9yhMLOQ/SOJzJTAxNjkZcqF4YFyKIIjig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745398;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=ZOzEVztu/nN06wRUuCqw2vAuppay/mGuv+/LFdargyc=;
	b=F/zizbrNSFuRODm9TGirtnirt7H28TPjDdWINjYpV6eRrVrS8bnsb41+NidHhbUFH40c
	 JduT2sVrnq4d1jOFNVRpWr8ug6KEQ+wzQQiCMIuqwCShcDoPyET0/zdYDMybLc1OfQMvn
	 nIa603abTwT/oDwHRrbn0AW/B5zfO2ij6jPfy9SSmTtR/9NV7ws2zodwmChPI/VC0TbFG
	 AE1Rs2Bpg47KBLIcNNhAtzNCxJpGUTT/zmMWb5wVoDqWgS4gZIjOjc/lpPZnH0RiLUHBt
	 2oBuM4rB817o6VRxWv2fiDeidO36eJBwgrim49z3ULqs1t6mrKeEpt8Mg9/gShUERdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=l2mKJf8B;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=g5TPeKcY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814DC606A31D;
	Tue,  8 Dec 2026 15:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=l2mKJf8B;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=g5TPeKcY
ARC-Seal: i=1; a=rsa-sha256; t=1796745381; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=UarSDU624GiR0ghIYsZ8BrMh/8MJKosSAv/UIQTmqX+TrAzLC41pO7V/u0ODoJDuZ2
    N9fMgfyMazRnFVSWHlpT9Dxy4kDCqTYqdoulPAAz34AAmyvlvTFJbQPa/OJyu6zUxFcL
    mChqvMpFroLV7HMMUtsUMITXGXkEYECpeQEADNhYkzILqYjc+mOB1qk6oZ9pOkIop3dX
    QPyrvWY0FytPeGYqTRxM532lyJ0ruMtXU4QSj4UDxX1+CMsS5t9zIQ3T0/Q7HGBnOUC9
    vp1EUku+uQ29TyFn+/ngguEHKdab+6/MGImy9yiuIq4t+WSiwHXEaSL56PBYGHLBOBoZ
    sWTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796745381;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=ZOzEVztu/nN06wRUuCqw2vAuppay/mGuv+/LFdargyc=;
    b=gnYEoovfLWJzrEtUIbZlnOyJaJBjsIdg3OGLEAOW4isk+uicJ12n8o1L5PAlT3JgUs
    zdviOXsaYPociMsYvQKbTO99yCVj7H9BCIL9DdLvr7jA9aJyzOSPB4eA1xQgP9psoaK3
    Z7ikFkzk0pvPmNNgzwokAU6EaWs3uuQjShOFLqcTb0OR6VZivY1h3LbHnadZvSxOyo2e
    lyNtoTnc/xrfIXx6zeFPOD4sYh61Zzla2ulr3CiTRrt9nhNznSlrUZ9lKExqp/lbTINi
    Q4hrlhQyNN23/eqBBzX9TJnJkybVAfktnKwLyEqPCiK9dAhskbMF0a5mMM1KIXBDbrxF
    V0Ag==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796745381;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=ZOzEVztu/nN06wRUuCqw2vAuppay/mGuv+/LFdargyc=;
    b=l2mKJf8B5VtD/oT6ceZppwibP8Y/aHZhcC0kpVXl2D5MkYUhmFr+bbk2xx0Kkzn7wn
    CHp/PoJA/XZeLKNIUqctJtApczJDFoTKkk5HVdOp3Qevc08EL6QUCwrWRHeNoyhpPwdx
    4/e0a6so4SxrprfYKIYKeq1sqZQnsS7fK3ny4PM/YrnDXQD6wWppC8XBhSVAdOhS7oB+
    iW4BZMl9LaHcLVZ4wWZUqV6thpWwFYRxm2yDfUiVTXkrmc8ctp6m+UlqMoM+S/muAB8i
    O48ZGp9qbbo0MrhIGg5OAvi+/zV+jQ27oW+9svz4WiVr6sVjfwlHpFmyQPZg519BrCxD
    3OLQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796745381;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=ZOzEVztu/nN06wRUuCqw2vAuppay/mGuv+/LFdargyc=;
    b=g5TPeKcY5jwWzIr4CSQtVWOg5VnXHXYajwZoqvwQgSsGrOkL0T2LOw8j/txZgvOTxJ
    3c/CgP8ix9NiPAaMR7BA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8FuK3tS
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 16:56:20 +0100 (CET)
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
Subject: [PATCH 1/2] dt-bindings: clock: fix indentation of constants for ingenic,jz4780-cgu
Date: Tue,  8 Dec 2026 16:56:18 +0100
Message-ID: <1a80f89b9697cf188bde2909312d45c372ab0bc3.1796745379.git.hns@goldelico.com>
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

