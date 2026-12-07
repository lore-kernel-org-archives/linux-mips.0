Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644211;
	b=G7RiXEE3no36rquH55GknYk5pzE+7rKba/9SNuP6Deukiy160oeqBSP+HwZXIDaAmOjM
	 CbGgQmcy3ARQbYXYZHM9G6oCCYUM0bSW3Rl/+SWqPTZHPVcpK1A/Afb9zgQ4me5ZZszZ1
	 YPrcoAjNNJvVjZIeSv27OVY8lcXSWn4BoOKcpiSvUpTNTHokEQ0yQ5WiCPU81p7Pez/6a
	 0f5liuQ9y7GFmhNJsXA+1ObRkca7NrHsyrVwQ55+CBn0n1ZM0vlUmE4yffDa2LgbfHVhV
	 zIq1jLoNAWIQXCw7xlmAWvdyPGJNZX+M22Hh5XTHHBmxogxw4lo2hDMpXS73iu3PoLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIrvLYkt2qVzuYFmAKCfItdFpMWap6/gmx21FBzDrOk=;
	b=MBDTgvfj6wNKAbKWLfDIxr31Kr9gKggsE9mY1tQW9FC5qYo9m5CsPi2pXfGLroIBcuFY
	 oy+Q2qp9ayi3pnrK14xTOnqhGd7LPwBzXtRnRU8z/2s59hqW7LaB0AXD0AMkEeqJG1bin
	 OMSBglJPx09ux3OeYzRhZtq5nTke9pZLV5KY4j5I+bOGE7htYPyS/zsHJUM12Aq7/nT6G
	 4rmRvpWUs5ytWqf6qgiWNadQ+gD8V3GVyDzimCH0O1qUah1AKEwXSWaod5MWUD9KfBnOV
	 AjNo86u4NkTXnLwNvZdmJjAx102nXbS8s8DugJNRk+Lb4V0P1p8aKWqPb97QzPz0yKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZp+HJFS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA40606A31D;
	Mon,  7 Dec 2026 11:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZp+HJFS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7B051F0093B;
	Mon,  7 Dec 2026 11:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644211;
	bh=AIrvLYkt2qVzuYFmAKCfItdFpMWap6/gmx21FBzDrOk=;
	h=From:To:Cc:Subject:Date;
	b=GZp+HJFSg471GK7Y8BxIO5e8qm3ib0LR0R2g/BRg29JFndCVBf+8udNN2Hc3mEdIj
	 rEKbD0+IIF9pz4uDLmWnGG9nhALmaKuJOQr+Xu3gfg8flgmUsahNJq7FPYBaBsDBE0
	 AzK4l2XHOeDCe6c036f7azaecZsel1/1J2wlaNupjqPQKIcMAxrZOrbjkZvHp38M6W
	 +awTOsPETHS0KMyeAHPMX2WhUI6fzum1TjFn+Ck1xBMQENeQq4U73IC8rVV38s/Q+O
	 hkWWSz61jVkx2KMP5x+1K1rpioldmGbvg9CiR5Fm0l4914/CKgbbVRe/GneWuVwJeg
	 3kijhgAP4TsPA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next v3 00/13] net: sgi: ioc3-eth: error reset, locking and DMA fixes
Date: Mon,  7 Dec 2026 12:49:52 +0100
Message-ID: <20261207115005.32526-1-kaloz@kernel.org>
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

Thirteen fixes for ioc3-eth.

When the reset in the error interrupt fails to allocate RX buffers, the
handler goes on to process TX completions on the emptied ring (1), the
old RX buffers are freed again at close (2), and the queue keeps
feeding the dead TX ring (9).

The shared IRQ is requested in probe before the state its handler uses
exists and outlives free_netdev() (3). Probe arms the link timer before
its last PHY reads and sets up the link after register_netdev() (5).

The link timer reads the PHY without ioc3_lock (4), ioc3_init() waits
for it in hardirq context and an error reset stops it (6), and only the
timer writes ETCSR, which EMCR_RST resets (13).

ioc3_close() stops the chip without the lock that ndo_set_rx_mode
takes (7), and ioc3_rx() runs unlocked while ioc3_timeout() may free
its ring (10).

A failed RX refill recycles an skb with skb->data moved (8), completed
TX buffers are never unmapped (11), and the reset paths rescan for the
PHY with unbounded MDIO waits (12).

Tested on an SGI Fuel.

---
Changes in v3:
- Patch 6 (v2 patch 2) also clears the RX and TX enables in ip->emcr
  in ioc3_stop(), so the link timer cannot turn DMA back on after a
  reset whose RX buffer allocation failed, as reported in the review of
  v2 patch 2 [1].
- Patch 4 is new, for the MII race reported in the same review.
- Patches 1 and 2 are new and fix the same allocation failure path: an
  oops in ioc3_tx() and a double free at close.
- Patch 5 is new. Probe finishes the PHY setup before registering the
  netdev, and the link timer is armed only in ndo_open, its first run
  setting up the link.
- Patches 7 to 13 are new, for further bugs found reviewing the
  driver.
- Patch 3 is v2 patch 1.

v2: https://lore.kernel.org/r/20261128154953.2664-1-kaloz@kernel.org
v1: https://lore.kernel.org/r/20261116101934.25910-1-kaloz@kernel.org
[1] https://lore.kernel.org/r/willemb.1d854c02a7876@google.com

Imre Kaloz (13):
  net: sgi: ioc3-eth: stop handling events after an error reset
  net: sgi: ioc3-eth: free a partial RX ring when allocation fails
  net: sgi: ioc3-eth: request the IRQ in open, not probe
  net: sgi: ioc3-eth: hold ioc3_lock for the link timer's MII reads
  net: sgi: ioc3-eth: finish PHY setup before registering the netdev
  net: sgi: ioc3-eth: do not wait for the link timer in ioc3_init
  net: sgi: ioc3-eth: stop the chip under ioc3_lock in ioc3_close
  net: sgi: ioc3-eth: allocate the RX refill before consuming the skb
  net: sgi: ioc3-eth: stop the queue when an error reset fails
  net: sgi: ioc3-eth: take ioc3_lock in the interrupt handler
  net: sgi: ioc3-eth: unmap completed TX buffers
  net: sgi: ioc3-eth: bound MDIO waits, scan for the PHY only in probe
  net: sgi: ioc3-eth: set ETCSR in ioc3_start

 drivers/net/ethernet/sgi/ioc3-eth.c | 127 ++++++++++++++++------------
 1 file changed, 75 insertions(+), 52 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.47.3

