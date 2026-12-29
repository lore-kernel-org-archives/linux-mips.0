Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552827;
	b=aHNgQPqEBh3/P9XCmyOm3vbCMcLvWQalT0L4ma60WLWEjEzCWR/MRmWd1ZwuHvinRG5z
	 wumOpKGoVHkWoLadH9SwRWyu1v59/JDPC2cHZbV5ALXSUES19gPuf8Egox7TbuGrqz/BL
	 C38jA4x3TJ86ir8BlMrsRoiWWv3KcmRs9hNOUotOqUy0jL0X/D8zx0wKyVBypTvwYTQMf
	 GA01Lz9NyfYMmWcnRihEv+pYZCe7RLWIDxjyEijOtl/ZuYpd6mRuAmSr6DgpGva55RlaM
	 X7SHLZsCu7bZID+Oi7172KJvSFx7FmcJsvVyrfXJtBO0wwlbu1TbcqS+OWc9MdGFlDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552827;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=GBxRGWcDDtNLwEL9030txtjb5oRg76guuw4PaNHektA=;
	b=421WSxcp1C0hh63VH7+/3kLpusecMIqWXLw7fw271BobYsxBPyECYrmma/EgkGRys/2s
	 u7HFfbIPWlLleKeEI2oGpKwbJCsVNjIrrQCsQASHOWrfeNhx5OUL97Y+RY9be4vABjCmc
	 LQJ89/Zozky2b7Di8ta7Fg5sqSWPdWHM4br4iaBGKn6WxZWlYqUzmHDUNhIjGzPAJzZAb
	 sYeFPGPc6xdz7tvFpaO0Q6PUsf+tWCvaNuad9McmjGQmKPuKH2TjaD9AFLdTxLE6X7JRO
	 WEHnwaKfg64Q3weKRa6zxt5d1OmNGZkHVXWVgik6XilytGNtqqejKdWYueSYlfyoBzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="q1oE/gCo";
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VmhKe6gy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0047A606A68E;
	Tue, 29 Dec 2026 14:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0047A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=q1oE/gCo;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VmhKe6gy
ARC-Seal: i=1; a=rsa-sha256; t=1798552803; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=rgmM2LqFYf1ZElieBc7FvBuYlQCjjHt6sRZX1ISYWncz+yq1+8W6PZzWJYw942HES6
    BbelwyZmKS48wSxGROTv39TNJsoetvV9wJJYkIr+q04CIPP/RT96yTrc+SA/mDmnZBJ2
    Le/bwm6l3ujLb2flUnyQn2d8g98nItvPRIpdBGxXCn6QOgkuSTVUHQHTTCGsprKCz84v
    bKlDexdweDvBRH5Hc178gL/FSexLCcLW3s4f42Y22Kc9K/3/JGG4Eas1IdCJ6Q/OVkVI
    l+vNCBU9fT9vSTOM1M2WPvcSZ1YSUAac6Tcqp1yqfAr7KrbiZQUNSkLwuT8zBJWeNaRt
    tMxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798552803;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=GBxRGWcDDtNLwEL9030txtjb5oRg76guuw4PaNHektA=;
    b=HLi0yvsx+gM7TgmCMe/YD4pv5172gDtUwba4fD5sbrn+91sAWhTRcUyFZ81LEWV1V7
    fKFByYOUeqkAep728k3yRo7jwRSGPVYvFe8eNhSn1THa91pi/tLCE7H14rf8AS0oUSTr
    qLvJ849xOjZ7gKYZyilYAD0AyJpLIsviiTIQw/he8rIdNAY6Es46rCsQJsWihhVJERJ9
    kpGnYHdW22ALnyApB052eCFtwBziGP5/WynYkBOuDL0YcYX6f6AbLAs6nDKfXY46efEE
    fIV0jsNFrd7LXB6+vv3o3dzHYQXsJg7ABvFaGd8V71+F9pngecOzOWh+PtuAHSAr/ufa
    poyA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798552803;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=GBxRGWcDDtNLwEL9030txtjb5oRg76guuw4PaNHektA=;
    b=q1oE/gCo/w2umMTOEMJ17/lvd5zWkH/BDIurcPoo9Lxu1RnZfwT88xiUvxz1ViHUmj
    h36hJSofJfnXTDVFb1sxKhwxUPh0pacGyoQ1WCwiA6HS7+9QOQUeMKhKMDe4Riu6l8sM
    9R2sDSAf5xQLbztIYcI5KCV419Koe61RpNkx3oVGGj0Cp24p7cCbnO3VC6dXgxaNiTfi
    maZgqsK6nLCPaEvZO1SF1To5UMCqpVSCPWMiKkzonbBgXOZJA026aXBAa2tQqWDp/ZmN
    koo+wQ0pQ7Wbs5xE+2yybvLp4BAdUORDU5n7qdUXrhiiPmV5I51m2Msq5Bywgz2dMDc8
    X9tg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798552803;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=GBxRGWcDDtNLwEL9030txtjb5oRg76guuw4PaNHektA=;
    b=VmhKe6gyqElAruIvvDkYydnF25G6kX7vzxC80eRXcLVlQRvDqoErVx950qYgnTxLKs
    1M0glTnEkO5a8ohvd7CQ==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQjJoIz8iNe8CKH4TnbbHXqbn6HKUkBilNjYdb"
Received: from 088fdaf6-6098-4e36-94e2-bde39a2839c8.fritz.box
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BTE03M1H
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
Subject: [PATCH v2 0/2] clk: ingenic: Clean up JZ4780 indentation
Date: Tue, 29 Dec 2026 15:00:00 +0100
Message-ID: <cover.1798552801.git.hns@goldelico.com>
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

PATCH V2 2026-12-29 15:00:01:
V2: 
- added a detailled commit description as requested by Krzysztof Kozlowski <krzk@kernel.org>

V1 2026-12-08 16:56:19:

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

