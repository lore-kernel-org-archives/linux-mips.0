Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798890748;
	b=iTp+AzKmW4FoJ1dVzUxj0+eRHT3N9M9B8b3hU544RUt9dgpFO+5292IfZrnCOLkREDGl
	 xUqncyeyEzewCS+mh0VqADBGcwgqckb4eQCTUzlUtUBVStNMLBL8ExgZwVeQz+Dacumm8
	 YPt2cTD3v8kQfGPpnd+kadzhdKu3kA9h5KT/iUtyP8/5ZtU9JKiSXkNgzMNp9Ings98xI
	 j+2v3fuirMaqEVXo52VS9HljQ0dGQYF00eM44IWCMN2HmxkCTjkC4WKU5BeVr1l9IEhLU
	 dt/eo53/p34W2nbUaEhmK1CRLfgS+8XxXXyn7n5AV39BvG9WU66XNX3Aq7iNon6iNDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890748;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=Fc37j7bY3IzhnNreSs6+up+2J0th6AwyjDqqpHQ4eeo=;
	b=nqB9kg244QDBfp2BgA4TIkRn1zGR0qaRgaUKZZlkO7A2+uREdu9fY4w4SYUd3Lt9CBWb
	 MGyhHQMS6yzXDgH0Vu5c9zmE+TyQLn0K9zh9onQlZD/srD9xBAYsyzMZ2vPw4ErA0YgYg
	 XGOSPgJmRAmqa+Zmtbwq+f2KgLycPibASxgqEXzssjChJbYyf4o5RvgJ6V+uPNMn92Jva
	 yfaYxmiQfESsrn+6strkofsvzNglJbDJVH0PFsfMzFZ/0wm6rucVukwwe+Ga+cS5ur1d+
	 t1PRYnReuWiv8RMhmMnPsbiXU518PvhuYxSn1geIBfFjZWuHigJipOmNrfU9c1OUUHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JsapEgL2;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="60tYJjn/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3094606A31F;
	Sat,  2 Jan 2027 11:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3094606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JsapEgL2;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=60tYJjn/
ARC-Seal: i=1; a=rsa-sha256; t=1798890725; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ShQWs0BltOr0R7u9TQ1oib9c7mopmJ6Ulm78F57eFZ6PPPwpJGSh7A+xAqm9iEHlUb
    GEoR4idbT/Swca3y172Qa1Ie0TPwuEc3BZZt9vzT+wfa1g2rS5jbmatt+KHgu/Nlzi4k
    pc3J962Rp4P3b386ixViKlmGzgLbEvHeIuNhx/WgT99X3GqSKnpZXxkxco6tcy7iTqiV
    jmfh05+Te8+nozDeZ3mXMeqYx1M/6cQhEm64DdL44HWRAdCMFsJXEWNkJrMe/nFScTiR
    Pkf74yRV/eYwNKRDl239eMAg9RBg580JHIwxoEWC8F2zXZwiixNFfDFqITSgGVMubyGg
    kVqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798890725;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=Fc37j7bY3IzhnNreSs6+up+2J0th6AwyjDqqpHQ4eeo=;
    b=Yn3/ExaPQeXSdD6cYW/V+TW9OnLsTIKcnsYHS6RmmD7LBv1biWZ328batzPTIOP+Rz
    FcEEvELRUQlOsA0z0hkaKedjrsKz/daXRL3WgqUnGYU0qQA1EjRUGtuGpwPluLHGQjwp
    l0EL9AOUtA9NGSyMZh24Xi+hslUNV5hRklkC5LF1m2KgdIsUMq1VZ2q4HIdnPADagebm
    qbNu50RjRw5p627sPzMVhjEjbgIpz6B0+7f+LRkjwbF8CnIHtrkn7BkfU6yzhkRLJ7kl
    oa4Xp+nCv1s+5rRmeEDMScNzMXnmr94Q/iLz9jf+LUF3BDWRvmp3nCZ3uErQYK0FU/Um
    fRsg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798890725;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=Fc37j7bY3IzhnNreSs6+up+2J0th6AwyjDqqpHQ4eeo=;
    b=JsapEgL2MXiFBzpTmOTwVnyrciCBz9kEwp5WACNe9R6c5K4kJp6D3FcGnIzeZdU+Z5
    HUy0CodTEzLr/BNOJVInaUBCku88nZh9K0Nqa5V6XIbMJ3bnirTmqcjjh/tiO+APYCXL
    GDV6JVkcmZ7Ke5AkVFEwOYVjZ7XiTCFN5PGaJI9mY814cdosYHzG2Lg8qvg2Qr9LlgqP
    oARMjEQzzb5y0+MBgKsPPIKymbzQX8Q58b66N9x1B67dKhoHbJtyqN6ibGNEO7MZ2Y+A
    j4jIJsJVd/4RWFdj8toaVOyzydqZJBojAALpZEhQqxlAd6FtUsICUc+ZZFl2OBFgsm+T
    Lmow==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798890725;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=Fc37j7bY3IzhnNreSs6+up+2J0th6AwyjDqqpHQ4eeo=;
    b=60tYJjn/4qikglva6KXh8lq7aHukIutlBQ0L+H3j+/mbmpUL3E9Ly7HbBQeGqDZ9D8
    tymAjkwrA3F1BBLkkOBg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT3JoMlciNqkzxR41k5ii4txT+ptKTqQ34TR1d"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a302Bq4WnC
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 2 Jan 2027 12:52:04 +0100 (CET)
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
Subject: [PATCH v4 0/2] clk: ingenic: Clean up JZ4780 indentation
Date: Sat,  2 Jan 2027 12:52:01 +0100
Message-ID: <cover.1798890722.git.hns@goldelico.com>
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

PATCH V4 2027-01-02 12:52:02:
V4:
- another attempt to satisfy expectations about commit message 
- no functional changes.

PATCH V3 2026-12-29 15:05:52:
- fix a false claim about the number of constants in commit message
- no functional changes.

PATCH V2 2026-12-29 15:00:01:
- added a detailled commit description as requested by Krzysztof Kozlowski <krzk@kernel.org>
- no functional changes.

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

