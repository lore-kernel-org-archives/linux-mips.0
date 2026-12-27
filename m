Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395016;
	b=ZFA2w+UEqgM2vMBVapO9ype3pdQEwWw4Mf1TDaRZyPh94aYj8Yg+u0DWxNqQ3OXCCDaQ
	 yedQ81yWCQILyn8fAzNy2Dx+NwOxeqrkkpIojg+JogiEShl4HoaBa48lp27AL6lgt3YdR
	 dFK9jLyqY158P+vvlpNagwl40VMbQvpRc9QKMXrKSSVuf005vSAUTj+suqJ8X+tXzj1kv
	 3jv3J8ksik2R0utf49rQz9rLe6zTpDXfixSZ78sUdIcN8KdHcUG40vPNBYI1Yhy5+3z3w
	 mgSS0b13L9dy6l9vMfJ+QTCBC1dJjU/koxJPgrztu/LMyzEUomEYKaaVjojL+BxC5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395016;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-CMAE-Envelope;
	bh=cGRPCpE4h9lBBOmB9BQeYNdRtfiygIkbj5uSCuKKn2o=;
	b=qGy1w82LWOwg0ofovOcakkyuReVDVvk8YzJYq/SpaS632R1iDei9Ctu7IZe7TS8hMr+u
	 BeD5Vz3zQ1S6WbKl7qvaZZKVdTlpXBdbmpzCVleYZJQtBWItAxdbX0i43Op53OdLW3GYn
	 IciKEmZx8IQIDWn48xnvjpi6LilWyf0p+AP8zRSP2nTYGGjT++6qzDEtmtkYyLGmav02/
	 hmPrVigpjI5ZZjaORZqIcfz3ecJvb2qbuHJyBV3ufXTgMuyuuthMwjkcH3bcXUPCMa2WG
	 1HLUgx8fU4H+ptKf9eoU4BJQjdHlpyhHCdqjTSmuXUkbRD0G3LxD7n1d4Vl3sucd0hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=aNw1FXvQ;
	arc=none smtp.remote-ip=62.149.156.131
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D40B606A323
	for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 18:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D40B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=aNw1FXvQ
Received: from [192.168.1.237] ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id hsh3xtdhbV5J9hsh3x0D2x; Sun, 27 Dec 2026 19:10:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1798395005; bh=gZEJH2dS/S6NkYlRaiFNGEVmSWPdYsmIZSnP3OWRf7g=;
	h=From:Subject:Date:MIME-Version:Content-Type:To;
	b=aNw1FXvQ3TXRpie8fs++OrtlcbpQQsKYh7GTh2sdDc/FB0FZDwHotJ2ZkSHOx3S7+
	 ehFXoFZXP0HFhT4chyh0l6yTTcBcJmywIVFZbf/onpfU2KCxjLyV50cCNmqXZ3ub4J
	 F6v1ssHtBxCsKJFZJ8DSDHkIyLC4NtxeoGgVEuZ1geFXr7ahoqikP1ZkS0xpcXxz6d
	 av/uoOPm6IlhTZ4xtaNymPLOEtACXbeaY/IzZcPvbrS+uTKDoXw1MQYPOVkYtkfJ++
	 2LHDFXH14or580IktZ5RfncyovzchdmLXT54hks8sWpijWrgRBnoBCxe9pLwtPeV6X
	 ztLjic2LAf4nQ==
From: Alessio Ferri <alessio.ferri@mythread.it>
Subject: [PATCH v5 0/5] bcma: support the BCM6362 integrated WLAN backplane
Date: Sun, 27 Dec 2026 19:10:04 +0100
Message-Id: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33OTWrDMBCG4asEraswM/pLuso9SheyRooFsR1k4
 yQE372KCy0Jpctv4HmZuxhjyXEU75u7KHHOYx76OszbRoTW98coM9ctCMgiIMomdFZZkpeT7yV
 r7VTDmCiCqORcYsrXNffxWXebx2kot7U+4+O6hsDQXnrm59iMEqQjIk3OuWR2h2Pn82kbhk48Y
 jP9BOon9IKpYu0MsXcR9js6dLepLdHzNk/fXP1yBP3CVeVRW2OpIR/wD67/47ryBIDJsjMc1DN
 fluUL0VxGGWkBAAA=
X-Change-ID: 20261011-bcm6362-wlan-d4473bd1f2e0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <zajec5@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Jonas Gorski <jonas.gorski@gmail.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 Alessio Ferri <alessio.ferri@mythread.it>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-CMAE-Envelope: MS4xfKZTA2sig9bQeeKwku28U6dg5ZUAOLQiRx3mt08f3HpxkbVjtiDnr/TCMXh+AunjNWTH4jBib5oZ6aEUnGeQgY/82xqvmp3D97OYRG1K/4U6ET9sYhWg
 rjKYLuvkyiwS/IzKa/6LgPMSiceoxN5AhS98V426/XPUc2VLAZEGKNHEl1IW8YEcPSqrFsyyBrrMaSN/EuKPi1nRvfxXtc1QVTjE0WCWtM1M5308k6QTMIZN
 M1cSVH6b0DJXOH3jhbgCazWErnJQbhzJ4Vs921Yfo1AonTL2YdUu2TgDOnp1XozVZ1ywcpNVPMjKIF4moRg9Qp1IGzzKVmVGhmBqu2WhpHnDAl5fO4qEIop/
 UyPywPQAMPKCppFyYSS+hPp+7Vr5VLE9+cluT91nw91qlJqT4fNspQMER8UvVMUkGr56/YHM759ukIXaITXOSnH2tqrCP55sZWY8ncNFicadnku75wfLobi9
 97d+YtXBce3F+Vk07EXrq8y27uj44dDI0JxGvnubnG3MWAqA9qWZRFTWnI3WfcRrOfdMIEmAx6cETJac9FE1BWi07+fAh13Ao2qrHSmTptNUAe5i9SIkybhT
 cT0dsomr/8+GdcyRDytuOz1LiE9nK55evPw/IU3wf93M+LAlqfcUJB7HfVzdtd8bw2RAPps0KUPBqhYCMiC4HoXCRh6f1Jf3zjJjFdhtLgxRlZy9OxgjwcFK
 mUvS5iOCIIIBPCQutzo3V5fDMhmjqYDc

The BCM6362 integrates a WLAN macro (802.11n core) on its own 
bcma backplane. The backplane differs from the ones bcma supports 
because: 1) its registers are big-endian, 2) none of its cores has 
a wrapper and make bcma loop crash, and 3) the macro has to be 
clocked, taken out of reset and enabled through a SoC-level WLAN
control block before the backplane can be accessed.

Patches 2 and 3 add two opt-in bus flags to the scan code for the
endianness and for wrapper-less cores. Patch 4 adds a dedicated host
driver that brings the macro up, provides big-endian ops and emulates
the agent registers on top of the WLAN control block. Patches 1 and 5
add the binding and the SoC dtsi node.

My router run with this series backported to kernel 6.12, and has a 
bcm4352 and the integrated wlan targeted by this patch; bcma scans both 
without problems, both chips transmit just fine. The bcm4352 is pcie and
has a normal backplane, so the changes are tested as non-breaking.

This is a small module and i have plenty of hardware to test it (3x 
6362), I am able to maintain it as long as my hardware allows. 
It is also low risk: the flags that change the behaviour of bcma are 
opt-in and it is "complete", at least for the 6362.
Further code is only expected if the bcm63168, that i also have in high 
numbers (5 routers), requires it.

Proof that it scan and works (macs edited):

bcma-sprom bcm6362-sprom: patching SPROM with 38 fixups...
bcma-sprom bcm6362-sprom: mtd mac X
bcma-sprom bcm6362-sprom: registered SPROM for SoC bcma [bus]
bcma-sprom bcm4352-sprom: patching SPROM with 35 fixups...
bcma-sprom bcm4352-sprom: mtd mac X
bcma-sprom bcm4352-sprom: registered SPROM for [1:0]
bcma-host-soc-bcm6362 10004000.bus: bus0: Found chip with id 0x6362, rev 0x01 and package 0x00
bcma-host-soc-bcm6362 10004000.bus: bus0: Core 0 found: ChipCommon (manuf 0x4BF, id 0x800, rev 0x23, class 0x0)
bcma-host-soc-bcm6362 10004000.bus: bus0: Core 1 found: IEEE 802.11 (manuf 0x4BF, id 0x812, rev 0x16, class 0x0)
bcma-host-soc-bcm6362 10004000.bus: bus0: Core 2 found: SHIM (manuf 0x4BF, id 0x837, rev 0x01, class 0x0)
bcma-host-soc-bcm6362 10004000.bus: bus0: Found rev 6 PMU (capabilities 0x084C2806)
bcma-host-soc-bcm6362 10004000.bus: bus0: Flash type not supported
bcma-sprom bcm6362-sprom: requested by SoC bcma [bus]
bcma-host-soc-bcm6362 10004000.bus: bus0: Using SPROM revision 8 provided by platform.
bcma-host-soc-bcm6362 10004000.bus: bus0: PMU res mask pre-write: min=0x0000005d max=0x0000ffff
bcma-host-soc-bcm6362 10004000.bus: bus0: Bus registered
bcma-pci-bridge 0000:01:00.0: enabling device (0000 -> 0002)
bcma-pci-bridge 0000:01:00.0: bus1: Found chip with id 0x4352, rev 0x03 and package 0x01
bcma-pci-bridge 0000:01:00.0: bus1: Core 0 found: ChipCommon (manuf 0x4BF, id 0x800, rev 0x2B, class 0x0)
bcma-pci-bridge 0000:01:00.0: bus1: Core 1 found: IEEE 802.11 (manuf 0x4BF, id 0x812, rev 0x2A, class 0x0)
bcma-pci-bridge 0000:01:00.0: bus1: Core 2 found: ARM CR4 (manuf 0x4BF, id 0x83E, rev 0x02, class 0x0)
bcma-pci-bridge 0000:01:00.0: bus1: Core 3 found: PCIe Gen2 (manuf 0x4BF, id 0x83C, rev 0x01, class 0x0)
bcma-pci-bridge 0000:01:00.0: bus1: Core 4 found: USB 2.0 Device (manuf 0x4BF, id 0x81A, rev 0x11, class 0x0)
bcma-pci-bridge 0000:01:00.0: bus1: Found rev 17 PMU (capabilities 0x10A22B11)
bcma-pci-bridge 0000:01:00.0: bus1: Found SPROM revision 11
bcma-pci-bridge 0000:01:00.0: bus1: PMU PLL pre-write: ctl2=0x00000c31 ctl3=0x0000100e
bcma-pci-bridge 0000:01:00.0: bus1: PMU res mask pre-write: min=0x000007fb max=0x000007ff
bcma-pci-bridge 0000:01:00.0: bus1: Bus registered

br-lan: port 5(phy0-ap0) entered blocking state
br-lan: port 5(phy0-ap0) entered disabled state
b43 bcma0:1 phy0-ap0: entered allmulticast mode
b43 bcma0:1 phy0-ap0: entered promiscuous mode
hostapd: phy0-ap0: interface state UNINITIALIZED->COUNTRY_UPDATE
bcma-host-soc-bcm6362 10004000.bus: bus0: Unknown spuravoidance settings for chip 0x6362, not changing PLL
br-lan: port 5(phy0-ap0) entered blocking state
br-lan: port 5(phy0-ap0) entered forwarding state
netifd: Network device 'phy0-ap0' link is up
hostapd: phy0-ap0: interface state COUNTRY_UPDATE->ENABLED
hostapd: phy0-ap0: AP-ENABLED
hostapd: phy0-ap0: STA Y IEEE 802.11: authenticated
hostapd: phy0-ap0: STA Y IEEE 802.11: associated (aid 1)
hostapd: phy0-ap0: AP-STA-CONNECTED Y auth_alg=open

Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
---
Changes in v5:
- Rebased on v7.5-rc1, no changes in practice
- Collected an Acked-by sent in v3 from Conor
- Link to v4: https://lore.kernel.org/r/20261104-bcm6362-wlan-v4-0-f001f6d75dc3@mythread.it

Changes in v4:
- Incorporated Philipp Zebel suggestion about reset handling
- Link to v3: https://lore.kernel.org/r/20261104-bcm6362-wlan-v3-0-e46562b2ac12@mythread.it

Changes in v3:
- Restricted interrupt mask
- Link to v2: https://lore.kernel.org/r/20261012-bcm6362-wlan-v2-0-4752da7e0982@mythread.it

Changes in v2:
- Replace the drivers/bus bridge driver and the host_soc platform_data
  quirks with a dedicated bcma host driver, drivers/bcma/host_soc_bcm6362.c;
  host_soc.c is left untouched
- DT: describe the WLAN backplane with a single
  "brcm,bcm6362-wlan-bus-axi" node instead of a bridge node with a
  brcm,bus-axi child; add the node to bcm6362.dtsi
- Drop the "SHIM" naming: reg-names "chipcommon"/"wlan-ctrl",
  reset-names "wlan"/"wlan-ubus", bus flag "wrapperless"
- Split the scan changes into two opt-in bus flags (big_endian,
  wrapperless)
- Move the MAINTAINERS entry to the new driver and binding
- Link to v1: https://lore.kernel.org/r/20260529-add-bcm6362-wlan-v1-0-722242777f58@gmail.com

---
Alessio Ferri (5):
      dt-bindings: bus: add Broadcom BCM6362 WLAN AXI backplane
      bcma: scan: support big-endian backplanes
      bcma: scan: accept wrapper-less cores on wrapper-less backplanes
      bcma: add host driver for the BCM6362 integrated WLAN backplane
      MIPS: dts: bcm6362: add the integrated WLAN backplane

 .../bindings/bus/brcm,bcm6362-wlan-bus-axi.yaml    | 109 ++++++
 MAINTAINERS                                        |   7 +
 arch/mips/boot/dts/brcm/bcm6362.dtsi               |  20 +
 drivers/bcma/Kconfig                               |  12 +
 drivers/bcma/Makefile                              |   1 +
 drivers/bcma/bcma_private.h                        |  15 +
 drivers/bcma/host_soc_bcm6362.c                    | 423 +++++++++++++++++++++
 drivers/bcma/main.c                                |   6 +
 drivers/bcma/scan.c                                |  10 +-
 include/linux/bcma/bcma.h                          |   5 +
 10 files changed, 607 insertions(+), 1 deletion(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261011-bcm6362-wlan-d4473bd1f2e0

Best regards,
-- 
Alessio Ferri <alessio.ferri@mythread.it>

