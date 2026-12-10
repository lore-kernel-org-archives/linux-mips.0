Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.218
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897287;
	b=32xoxaEwFZp0YZfE011FR4D63MBIovCYENyQw//IbQLGDU5mHpb7yhA9A3FuqTnGw7dY
	 IObPUWhS5wyMJfTTHFQkapTiDUzZ0x6sVLL0cuTzzYOQbvSsSF3pnAy7VP1Iykb29adAK
	 gBp2iEP8OJ7UStayU7ZRm+a6UD83GfWBfQiWsIfMrjsi3AUCQr4rxO9g0ByDG4yR+jBOI
	 YOvzvSAbpggQk79+wnSM6JwfIsKRV7Y9VGnYQ8or5AG1X5p8v0SH43X9aOy7GrR9aopvQ
	 UofH8D8pWejGqw6xzDmXrUEeguhlYf7+GDZQIjKlIlXsayBM1Z6yBIqXo1kU5cd1oWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897287;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=AtsvbSzfRX4BZMQq0C7UZ7gLkyQmsI2X1TlJFx1r7+A=;
	b=bA7W0oQ0oigUQW1wEktMGbEQsVRWpEy3VerIhs25BPsDgYJCc9d66tSxBOGpfyc/cgzf
	 V9NeCIbqQMtrjy/AIhTy/KuUOWXrJN9GxVL6T0ljo+fm+JCrAcPsa3vSTJry3Txmo4v5O
	 e2yBrqHLJKvU9+/ZlFPHfkOYgAF/ytKm1Hl8IAXuUEimDlHZx+pVm7vDhfYGHKJf8gveV
	 2mwzVMKj9IanyGZR1E9f2HXjN632iwecaLy3nyVw9RVRs/jas8prrUgI11VmbZFlAnp3h
	 Ktw6us59VZlh33TaSNz0lxSCaJk0hJ8VNcL5Ie07kNOMbJJGe/f668wquSlZccu4e6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Wfe0fBqf;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=7ikcLfT2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.218
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382CF606A32D;
	Thu, 10 Dec 2026 10:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382CF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Wfe0fBqf;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=7ikcLfT2
ARC-Seal: i=1; a=rsa-sha256; t=1796897268; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=l+HsGOK6TQ8+JWGKy4tgMxhFmXE0OHmVM8pIaJlwFYCyCy+8F2rKpY1DGxe+nHvzIx
    7uQsswxzOEgjf77c6WDHuGWFqUkn6Uj5A98t4jAzpzdSPVpZLxT/sQqdak1wvJx7yK7K
    ILXSvs/3wo0rvTqlwbm0hPyAYkJFOQdniomPwIQMteFdn095FbHquF1Zy9f7NDnLTDHo
    2owKRZcDCceqCE/otti6x2MuyOnkpN0PgxriIkXxyp0Zocd3C5lUDBZ6dqNG3feVztMC
    BGzjAVaDorKOzKgGavRy6nks71OO7wp7lrKt5yeFPsuVW7w4wxFi+jqKTtbScKfo6RzY
    4WuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796897268;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=AtsvbSzfRX4BZMQq0C7UZ7gLkyQmsI2X1TlJFx1r7+A=;
    b=X42l7AUxjeqbRIKHAZ41Lkg0qugem8UMQbobMdaKw1mLgJ7iycknjvhIwN1hugxX0C
    NRLs2wpS//e64NKGiDIc5C967oxxDMfCCOUAOZXItC+Bps/zmWT9i41LSTxPqy5Ngdi2
    0VYsm7zt4LhMUdqJtdoJsmudvxTqlG7Q7kDcOV2L7N8zYZjIW4wQZfNIOcEkmXCaLkW7
    GI+B5UzZDl5elBLA6xlMUoquHmPhnlurm+uZNx3EcAmuuy9HUs/YzRsR0+GPgTQZQFub
    fjXPTJafsypzVlqAekus7gkZfoGn5nBekafWClpQC1Hsp9OUUz1Kc8F5ekoPMUKGcbqL
    7d7Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796897268;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=AtsvbSzfRX4BZMQq0C7UZ7gLkyQmsI2X1TlJFx1r7+A=;
    b=Wfe0fBqfvDbMmR67nB5L6/NgbCvj/ji5qzZFcGzhMbo10p4fc8G3njPDhRWGchYx3O
    GcU0nyo4E0SL8XeWK2FoQIjjy1/i8cXO6OVASDdMbTeL4dUJf3TLubvL8cF+Shem5jrC
    9PLvcTOFDG0TaCVW5guHhjVSbzY6yN/FZvyQqjxEIC2Rp2tN4lMnEXi+5oPpO/E2o5RN
    U3QgUmbPy+T/kI8/JsikPoTyjIKwgTXvaK4GuKN5VBjyIf92gb+tRqP2D1TBgpKDLwxG
    4N2MRvtHvwiKXp3WiHuHRwesxTqfKs6y2Gws6B3A30oDYQmXqD41nUlMkmcmOujVB5h3
    wYlQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796897268;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=AtsvbSzfRX4BZMQq0C7UZ7gLkyQmsI2X1TlJFx1r7+A=;
    b=7ikcLfT2ejPLh25YruaIbgH4PeWU8yekEGYoZ16eAoPviYN4slSHy3GHuh191xyPHH
    II3DXTvGJpHgn7O8jBAg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQj5pZn8iNhl/NHsjO9Re0/20l/7JnG3uOSY9y"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BAA7mBuA
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 10 Dec 2026 11:07:48 +0100 (CET)
From: "H. Nikolaus Schaller" <hns@goldelico.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	letux-kernel@openphoenux.org,
	"H. Nikolaus Schaller" <hns@goldelico.com>
Subject: [PATCH] pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group
Date: Thu, 10 Dec 2026 11:07:44 +0100
Message-ID: <13f36888f308127fdfb0ab44d568bc484369a4ba.1796897263.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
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

PD21 is listed twice, leaving PD22 (MSC0 DAT3) unconfigured.
Correct the pin assignment according to the X2000 programming manual.

Fixes: 943e0da153703 ("pinctrl: Ingenic: Add pinctrl driver for X2000.")
Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---
 drivers/pinctrl/pinctrl-ingenic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2d..37d2443f5625f 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -2886,7 +2886,7 @@ static int x2000_ssi1_ce_c_pins[] = { 0x49, };
 static int x2000_ssi1_ce_d_pins[] = { 0x76, };
 static int x2000_ssi1_ce_e_pins[] = { 0x95, };
 static int x2000_mmc0_1bit_pins[] = { 0x71, 0x72, 0x73, };
-static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x75, };
+static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x76, };
 static int x2000_mmc0_8bit_pins[] = { 0x77, 0x78, 0x79, 0x7a, };
 static int x2000_mmc1_1bit_pins[] = { 0x68, 0x69, 0x6a, };
 static int x2000_mmc1_4bit_pins[] = { 0x6b, 0x6c, 0x6d, };
-- 
2.56.0

