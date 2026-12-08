Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796745393;
	b=ljyNK6CwN44OH6H2jdByxNc1tgI14tbq2h47s6fpxDbjZOHKW3EgjvsnrJS3Hw6WVgO1
	 lKPxGEOmwvJoW/tdfhnc+Xh3MKwWHiM329KEWb2eKwhArejb4ot3cGIgCcDxtLcgrIPC9
	 9Loet+qPoOuq1NW1iV30/FHCE5mj741jmMFhFzM2j3TMZHAAJCdpAFaNjHPw5Gpk0T+/L
	 XbntY8NLHxv08JR6YYgWwko9QVVDTOgtFKlSTDyEqRDp+s/V9ZOd4kD7kcoBhYekACJ4V
	 z7M6eEALYH6asLqEHyGNnYO6YtTGHSSAUcICP3OABjpenulQj8/6ZEUjsO+maEj2AzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745393;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=q25H2CWZ/7HhH0yRoXxAQSn69YaCjJwjpANZk0Ee15c=;
	b=lsJ23UQOj4+w7GsF0x0cgw13Oq6ek83ybtH44+SEmwlQjG4sYGNsgNoZ798asmz4L0qB
	 y1Ud41eVpaE+1aHxSBKwJgtsOyZzMjFNup6pdXqAwuybOEyY8/zXAr5ESDRMNlyXYFENI
	 qqq+iVPaVadPvs8LAinLh+FvKS3O78+iOc8KEP4CD13nSxefsjD+mVDwf/HmtSbwsJc1H
	 /HOuoT7r+AkfcqLCjUBrV1pjv1vYkj/g5S8NFHuGRd+E89jLW/Ywn5QBLiFEV4GpCtku5
	 qx4oGWHd0PTwPagWo4XPprCVSbj09zWHS5tHmVygx6swbirj+P1yLp6A+1Ac8jsdGzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Xu6faSbb;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=AwiaH0d1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737FE606A32F;
	Tue,  8 Dec 2026 15:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Xu6faSbb;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=AwiaH0d1
ARC-Seal: i=1; a=rsa-sha256; t=1796745380; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=lQSywcGeDzguGxz3Nlqt6l5k9AQWk+cYpt9cNlOJqfMzDVkx6Fg66hEVQqdM0s+ZGE
    BxtpKJCXjLjViokxhoSvgDmBTiZlB3+v/XeMe1b3A69215EMgsZt6gvEztTrnduB4xra
    6RZ5JEbtNVDsrfKnV0BsQrPPvHsEtr5p9byIwJvafbtARq0IqVMvDLzhYCD358V4kLIA
    wIGqLuOlitHUnYj9eytdj1je+QfzoI08Jx3x+2BDQfofrDwGw1wkANUCKLHPmoIsXBq7
    5OldU9p8h4HjV5ZPd+avt7Xyvx/QZvJXWSAkY1UR4xNEQSA9HS6twThNPEZPiSzJ9nh0
    kGAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796745380;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=q25H2CWZ/7HhH0yRoXxAQSn69YaCjJwjpANZk0Ee15c=;
    b=F/1BQs+/35YE9acL4H2eBi7zHkNW1rFh4Ye8Yq6s6al0lnAwBLPSV65L6YJaTfjYAD
    hlaeLwXWmspH8SyVD1s6NltgwoPO9oi4QOmVfF41XqO/Lsj2YDJMxzO8YC7xq3+WSN85
    hy4C1XpwwftCtyWJ5v8AK5Y9g2Rd+PK0cnGWGBWsFSRmcTcnrxRZyOBxn/O8Wifr3MhJ
    RlXSJu6pOmxC90gw2Xj46oST83O3geszk+sjtwl7PEAk2O1gzbS0XtFPl3iLw+OlYQ8k
    uUfa8J2wJUDPHcAgIEhdsBEb1vY49JRpiZxye2GRLRZHvGw+UOU+PisjyhlQt0KO9K16
    EghQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796745380;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=q25H2CWZ/7HhH0yRoXxAQSn69YaCjJwjpANZk0Ee15c=;
    b=Xu6faSbbqh9SYAsbqDNZx9nVd+oSXI7MZDbkZ4qJDAkfIC7DEWLM1MiEk54n1EK3Sn
    gE8OB9EjH2fxHawzSpU9NUHUAZl+TdM2cDLIOILaezokHJdyXsWQZiuM227SGFmYQrcF
    SiP8DsqtW26pUTXAWBQTv10hBYW+Yf8O0BMhmKvCxiZ+Tqrn2oWx5NLdXbFziooiBomE
    0W8Ab6yO3bPoQ0REiBoqsGSDWbbGO0h1Q5at0RHyuwZiSrCNXTImkIjbpAhQ/KIWMZzh
    Nkj8Emv8/dna+P1b4dnDFKWUzRluneCIsaJIacFDyL4X1O0N6dSWhPlclf07W71M4E1/
    d+wg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796745380;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=q25H2CWZ/7HhH0yRoXxAQSn69YaCjJwjpANZk0Ee15c=;
    b=AwiaH0d1V8CemuwKgrXoH61XwKMYYY+mJ+aZGZx5uPoAgZKp+bgGmsiujHOSQNagP+
    KmMCEnAyxZmRzd+/5YAA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8FuK3tR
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
Subject: [PATCH 0/2] clk: ingenic: Clean up JZ4780 indentation
Date: Tue,  8 Dec 2026 16:56:17 +0100
Message-ID: <cover.1796745379.git.hns@goldelico.com>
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

PATCH V1 2026-12-08 16:56:19:
Independent formatting corrections; no functional change.

H. Nikolaus Schaller (2):
  dt-bindings: clock: fix indentation of constants for
    ingenic,jz4780-cgu
  clk: ingenic: jz4780: fix indentation of constants

 drivers/clk/ingenic/jz4780-cgu.c              | 50 +++++++++----------
 .../dt-bindings/clock/ingenic,jz4780-cgu.h    |  6 +--
 2 files changed, 28 insertions(+), 28 deletions(-)

-- 
2.56.0

