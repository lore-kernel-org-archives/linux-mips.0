Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581466;
	b=HKSZAMi3QEik816HGowQd4bHZ+mhdqxT8liGrMaWTS/SPK3Le/4fNkmx3OQKP3b/tkiF
	 mEUH3PA7GcPiJ0uZWLzQH3bXbt8Rm2RBFvY57+gBzI1CIjnQUfN+YJjgcGPrmciE3nkJw
	 KvuWrt0G7GNn1LVKXFq4QzlDcaqZP22qGUHKaosFMBkXtG0imPOEfL/8/BT6eNm+k4jtA
	 XarqRFvfFkOC0xtIpee7sw1rH5RC4Ytzm/ZfIbTAPij4NpbhI+OJOujT3oGk8xc32yH3p
	 E9bjTj6VIBzl1xiGiRsrlQdZAkm/47dsbcsq5X8qgfi0UMq4KAzpwDI2C2yX/ofWDfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6c1fDvQBxPTjRaLjsWocsXGEmUtIG/R/P+MMWVNIE7I=;
	b=vbVOpKz2G1BguNuxXPuUyTVgM6hOO7fejjBsemZpBm76ascIYpItuEy2G8siDbk93LNt
	 navXubjOVeGZ5FYe6rC8Ntg4gWhienj40eDUzNMKSrRgKJ7sf/6sZf9K7m5TSbK/x3RMb
	 SnbSeJ90vRHJSk0IYPQYD0q1tud5CU++m55xnuBJ0ojRm8n8J4FqeE9eyu0oqppKrSKr1
	 pmIUZlGREJAdH+IWoC7jP73lLrI/prJY7Gzo+XAXfS43s/a2tjeaNNza0ZNmSpQVXgJ6w
	 vpKe42FMOtVcyluThePHFD32Cu71ak7RZn9czBTgu55+6REWoARVz96HQ+ao+PnGVxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1ufRSVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0498606A331;
	Fri, 18 Dec 2026 08:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1ufRSVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D68421F000D9;
	Fri, 18 Dec 2026 08:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581465;
	bh=6c1fDvQBxPTjRaLjsWocsXGEmUtIG/R/P+MMWVNIE7I=;
	h=From:To:Cc:Subject:Date;
	b=i1ufRSVzuD/GeuIFBHM1SwXEl7i3jiqKYAjbaOmMFH1aQVfScbBaTn8GwUjNf+T4o
	 ZREhhKKp5UCulawJXvmFxMjUP4jBHwS3vbA1DFo3cgzwU7iTclNNNfkz6XCyPTfP97
	 atL6hGiDlAb5vFoPgdilMoN5P2bbhjLgwDZ203oD6JPrfyJj8BXnDqudeFqPDv/xCU
	 qZAGB1FBHbk8xIJiyG94JtYt/w06BbIAqQtz/BPi+JYfs1Fdu6TENRFWsc9yAwJ5uR
	 Pz2S/44+W4B2B8/PtcA3QMk3t12iW1LXmX9DbpunQv2yhspv/S+5BolR8cAFiPGt1g
	 y29VkY/o2eW8Q==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next v3 RESEND 0/2] net: sgi: ioc3-eth: two changes for the IOC3 on SGI IP35 machines
Date: Fri, 18 Dec 2026 09:10:57 +0100
Message-ID: <20261218081059.25332-1-kaloz@kernel.org>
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

These two changes prepare ioc3-eth for the IOC3 of the SGI Fuel,
which sits behind an XBridge and has no MAC PROM. They were part of
the IP35 support series, which hands the IOC3 window addresses; its
next version attaches the MAC property. Neither side has a build
dependency on the other.

v2 was tested on an SGI Fuel with the IP35 support, where the address
comes only from the property, so the new order in patch 2 is not
exercised there.

---
Resend of v3 on current net-next, no changes.

v3: https://lore.kernel.org/netdev/20261128155146.2836-1-kaloz@kernel.org/

Changes in v3:
- Patch 1: message only; it now says that window DMA takes its
  attributes and RX barrier from Device(x), where no in-tree code sets
  them, and why ERBAR stays 0.
- Patch 2 reads the device property before the 1-wire PROM, and its
  message names the board.

v2: https://lore.kernel.org/r/20261116102115.27574-1-kaloz@kernel.org

Imre Kaloz (2):
  net: sgi: ioc3-eth: apply the DMA attributes only to 64-bit addresses
  net: sgi: ioc3-eth: take the MAC address from a device property

 drivers/net/ethernet/sgi/ioc3-eth.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.47.3

