Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.10.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732590;
	b=DdVS1cW+N35YZ5yDSkdEkPgcDYCEznu7AICqJylN94+vusUC1xnEcItPV3zNZW/IAm+b
	 F5YwMAfnyKHXyhFkuvxEUEmatYXJIWrzyV9TsENPZYbnVG9WAzym65XdyDSLTtuWiIkmR
	 GWUMLNCgHYTIrvT2G1/1K9Zwb4qT9nEf1yduqFSgq7f6CCxDOBRZdZXH/aSANnPBs5bTY
	 +rZZfiNwFtd6iqETPHs7X4Nvhi7hyYC9J98+2tCng8og31iztOiNFGERqhHC6WGgYYbVz
	 jtHC0ti0JilakcaGrabPFxs2Ef5Op8Ct98VvFHs7uxTi6EgI8czcLUSaWBYeDF4zgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732590;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YmFg13Z3svXClAmEHM1447TpdbJpyAOVseloftRuyP4=;
	b=0qzvvdp20c+mheD69kME7av+iJGiOjZanDxaVhhL0OSRmgTRTl/5wbwTSCqH6OOD6kK3
	 Csd873szoXbf13Gtskv75RHbR47hPgbL9d+LyxvTSEWSTTkJfkGBFZ4YEOCyqzg1/o/fn
	 h1wDfKcVTJtdj7GEJJQNfs0o9kQYSw/rD2nHMcQUV9wj96YBmtxn1C1DpA4YeJeibdLmF
	 /G8k0kwAKuu3BdwaBCZNUMTU4vTeSLm1Qk75zr8fkdT+xmrlx49DeoOSLDSFWSALTXTKP
	 0A6SkfNDa0vHjkWV0jhhrNCvNfyld7V++CcUf06LNTnAFCu6OxYhUdVLPJcYhtyvhoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zz.de;
	spf=pass smtp.mailfrom=p5.zz.de;
	dkim=pass header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=YaF7+xO4;
	arc=none smtp.remote-ip=94.130.10.27
Received: from pax.zz.de (pax.zz.de [94.130.10.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59222606A31F;
	Thu, 31 Dec 2026 15:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59222606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=p5.zz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zz.de header.i=@zz.de header.a=rsa-sha256 header.s=mail header.b=YaF7+xO4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zz.de; s=mail;
	t=1798732580; bh=0H7AAeftCgtlTZ4beGH6HIM+MUNSHK0qU8oZvisZJCM=;
	h=From:To:Cc:Subject:Date:From;
	b=YaF7+xO4mglxoa0VXv9+CWeIumctkEoUGGW+4b9BMiQvOH4GGqqkJALzC/fBna73p
	 C0b50XzEvuSlavF8pTpMB29Au7wKgYlAOBOZZC5qU3RCMeAtpSHivlU54RsoInMFEY
	 H7XcfB7kpZYfE5LiLHInOiazhBqjOBLKNmRXEJc99ZXTNszmmQTxpYtW87/V4Tarvg
	 OXSFXRYNhrWCG6RgM+7GWoaO/PRA0GO7N70RNazos/0zxYVp5nWzg3fgQLmIxsGH1L
	 NZB6D2HaRmXa2bvxWsMXc6aCkHoVyYYa6YRBd+53ngcl+aJCi+FuG5DZym92jBD+AL
	 1rgpMlJnoD83w==
X-Virus-Scanned: Debian amavis at pax.zz.de
Received: by pax.zz.de (Postfix, from userid 10)
	id A45EC1201B0; Thu, 31 Dec 2026 16:56:20 +0100 (CET)
Received: by p5.zz.de (Postfix, from userid 1181)
	id 12F4C500217; Thu, 31 Dec 2026 16:56:18 +0100 (CET)
From: Florian Lohoff <f@zz.de>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] gpio: octeon: CN73xx support, NIC225E temperature sensor and eMMC
Date: Thu, 31 Dec 2026 16:56:14 +0100
Message-ID: <20261231155618.2201289-1-f@zz.de>
X-Mailer: git-send-email 2.47.3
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

The boot firmware of CN73xx boards describes the GPIO controller as
cavium,octeon-7890-gpio, which the kernel does not know. On a LiquidIO II
NIC225E this leaves two devices dead:

 - the eMMC, which fails with "Invalid power GPIO"
 - the SA56004 temperature sensor, which is switched to the PCIe host by
   a GPIO and has a GPIO interrupt

Patch 2 adds the controller to gpio-octeon, which makes the eMMC probe.
Patch 3 switches the sensor to the card and drops its interrupt. GPIO
interrupts are still not supported.

Patches 1 and 2 are for the GPIO tree, patch 3 is for the MIPS tree. They
do not depend on each other to build.

Tested on a CN7360 with this series on the base commit: the eMMC is found
and the sensor reads. The test kernel also had "MIPS: octeon: three fixes
for Octeon III" applied, as CN73xx does not boot without the PCIe fix
there. The series does not depend on it. An earlier version of the driver
change on v7.4-rc7 also works on two CN7360 and two CN2360 cards, little
and big endian. CN78xx and CNF75xx are not tested.

The patches were developed with the help of an AI coding assistant
(Claude): finding the cause, writing the code and the changelogs, and
testing on the cards.

Florian Lohoff (3):
  dt-bindings: gpio: cavium,octeon-3860: add cavium,octeon-7890-gpio
  gpio: octeon: add CN73xx, CN78xx and CNF75xx support
  MIPS: octeon: enable the temperature sensor on NIC225E

 .../gpio/cavium,octeon-3860-gpio.yaml         |  4 ++-
 arch/mips/cavium-octeon/setup.c               | 32 +++++++++++++++++
 drivers/gpio/gpio-octeon.c                    | 34 ++++++++++++++-----
 3 files changed, 61 insertions(+), 9 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.47.3

