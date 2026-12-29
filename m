Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798553167;
	b=EUeA/nSGe7UNty9DRqBgBUb2YEiS2f0RzQsyAl4hHGdsFJEUN7N2996S/RRg2z8vSEJ0
	 f54LL0CHx/r6U7ZfC1pE+evG0jBnkXqfSDJDQvyYULyKNbuE2jo71UNI4IhFGqB66QOza
	 b4B3Df4Gz4PYC0MHwlK3blXasWGjygNnceVgEmYEfmapSmdEhjZ7BiAtDv5fhAG69PIkG
	 J5Mp/1OcTAuqCQiRzw5/HF/bSVP/VDO/ZxzDG+DK6JkLuPZssFN4aoJbW5ZeuzH05rYLc
	 /66B27yCXL8NaNK5CFFp35RzwQhucaqqqUXDV1wMgAPqy7JmD5OHCDrPry/75CT8KTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553167;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=2OIhLND34jPrTC/pFkPYrzBNYIBXgG2bQKmwvRxKaME=;
	b=LgtWJ08jvSg3481v4JDIBeE8nw7Ml1qutoH7KB1gI0H8/+9Rv1OiRfJcxEaAs/s//UPC
	 o6fUvXxAOLFj/7wpXrW0hhkAbnaRvOuR9lAzpAeqRrsHFLiuRs2JO7OnYRxczLKOlbqMP
	 g6UdGc0lRH/E03nDT3pJk9XUn3ssvZoc/ZixjLXPjep/kPryt6Zog9fDjDI8hTR3oTG8c
	 nKCpasjPkFJjDLqFTSoGA6JOJHZqGXIkn9rMRR97GsWTyOh80AiqIKIhg8y5PN6P1BLdE
	 pXkKrwMnzmArGoB6eTJRtbNyPywtp48Ax22zzqq2xv1/95NVkoWkNjH7Gxk3zRxaPUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=b0Qj2dOI;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=zSwDWcc0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B20E606A686;
	Tue, 29 Dec 2026 14:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B20E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=b0Qj2dOI;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=zSwDWcc0
ARC-Seal: i=1; a=rsa-sha256; t=1798553154; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=bNvPRytz9bX2rW2UkpjC9UppJti8ppNtIAor3GBwtK65pYoVKrOi9a66uY+t+CD9dK
    xrw+RnJjjOL2bGfrEKFbGZQaXIydSGGq4m+mfe3RAtarF9GR5yYx6G89W/B7Rk7J7LCJ
    0HPSfNLKqsBkeSSaoj7likR2jOJEddARwgN9ZwT6VPv5hE9MQuGoE9LOlslTptFI5pbu
    Z5QvQ3oFZRM2htgBF+KkHeLs67QIX3YMtMI+CjU8b2C4Dgi25b4RHD+uIGxTYNQ6QLQU
    to26ke3eR13Jt1jvuef6NUx2rAXdtDmsaTk2UP9b8OuTBUA1Sb4MaoKySY6syei24VWM
    68IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798553154;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=2OIhLND34jPrTC/pFkPYrzBNYIBXgG2bQKmwvRxKaME=;
    b=tO3La9gFQ8dZ6vgBDs9GbcRCYBMcX7kAIoLNiNwkpvS0lv86nY1pWVRoxg91EZ0zPs
    3XMTeXAq4ij3oQ6sy2Zx7aSss2tmXjdkSznY4/zcCg+eki1m2S8pUyfAPqAZk5Ks6Mlu
    9egDv5QhOOXeZ1+zwiVxKHbAKnwKmK+W7n4fcz68EohEk3fEPb6WPnvCtHifZIFMU6mP
    qVLb5/MVcWQhhWqe/s24qAl8haOCDbAEiJFtpYR4YijJpjexnq3+JQc6iFAqRxSe5guV
    sw/wh6DJTUIlfMvRN1Y75jyu1NrP1BP6EFLAX7dZVPgSOzKmFosz9sFBs7xF5LvzmXZ0
    NcJg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798553154;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=2OIhLND34jPrTC/pFkPYrzBNYIBXgG2bQKmwvRxKaME=;
    b=b0Qj2dOInnFPlPbKYhPQgPxTQx+AtfGlOxfnYlE975Prl4sEio5eVHH26BeBbK7zH+
    +Kwfl9smEPCsp6NBj06trBWWUrX9562JU0V5jLFiiWkHTjMTtyE1U3ud6N8V/By/DtX4
    1TTH6OQlZOefrADO644Bd1C2S0ljcJcJO7p1DH6MhPi1iLvg7VGetBY/XWTi+y1ADdog
    /qb4tioIxoUyIMntWJlyR+S9GKdZfS+LYBaWIQbB1S2kFfWwUa7WthPizGptRFmDSfjd
    KtaiZv8hCIzwOBechz5Y1IZ4dAZnW+4fNAhPOfGcQMVc+/NN6pXMsU+4Tjit2clzzYvQ
    3eag==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798553154;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=2OIhLND34jPrTC/pFkPYrzBNYIBXgG2bQKmwvRxKaME=;
    b=zSwDWcc0COqch1fasbC435JXBqVdSTQ1Meauq+QX566RdB39ruaozoRt2DToRIaEI4
    D5+CpVLy5W9JXgpSXzDw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQjJoIz8iNe8CKH4TnbbHXqbn6HKUkBilNjYdb"
Received: from 088fdaf6-6098-4e36-94e2-bde39a2839c8.fritz.box
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BTE5sM2L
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
Subject: [PATCH v3 0/2] clk: ingenic: Clean up JZ4780 indentation
Date: Tue, 29 Dec 2026 15:05:51 +0100
Message-ID: <cover.1798553152.git.hns@goldelico.com>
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

PATCH V3 2026-12-29 15:05:52:
V3:
- fix a false claim about the number of constants in commit message

PATCH V2 2026-12-29 15:00:01:
- added a detailled commit description as requested by Krzysztof Kozlowski <krzk@kernel.org>

PATCH V1 2026-12-08 16:56:19:
- Independent formatting corrections (tabs) for misaligned constant values
- no functional change.

H. Nikolaus Schaller (2):
  dt-bindings: clock: fix indentation of constants for
    ingenic,jz4780-cgu
  clk: ingenic: jz4780: fix indentation of constants

 drivers/clk/ingenic/jz4780-cgu.c              | 50 +++++++++----------
 .../dt-bindings/clock/ingenic,jz4780-cgu.h    |  6 +--
 2 files changed, 28 insertions(+), 28 deletions(-)

-- 
2.56.0

