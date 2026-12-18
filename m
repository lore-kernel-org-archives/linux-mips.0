Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616913;
	b=jWQIdDn1tN9g2rBYWvp1wHxf0uCf9W+ciswoUHAHVHfvSkyzMA0RVFr/DBbL2Ed0jfnu
	 DICwb9Ph1ZiND5qkhMLxyyZt3dsLdVii9hiD6NKj2HEYuk6Wj7IFokjTkJ/KW8rNU03fb
	 m7qFq2iXLpx8gthfmuVYeVPjFetIfIrJo6/cBk4LDFjxzQNz6GKxysn7oFksKAPQLJ6Nv
	 FhTzMgeBHb+k+Uzrh8rRiWnhimw8k2skyzGb5JeG5BJ34rrnBYtbIWz0If98caGncfgJn
	 Udc/TmUewKl2RG9H0jGaR1pv2wFAUcG2I5nMbxkDfhpH43ZRqZ0PImsABc8M4rXii2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IU1UJaCoT+F2YuWldAQgceh9PeEIeqWBzEKnciPIk1I=;
	b=0xl0TtF4rKH+md+svGNSrgFE3oRj9UVbAILsb9w2P5t4Vc/IXP9C5QA59d7IivHdNIP4
	 eVFCfImcjx4xisbHHZmf36/cpnHdoRB/P7cyJCo9p29GPZKB5g4Ez6NcrxXALgOVTdXKo
	 gh9p2XJj0mq1afMsItTACoH5wWWTsH0WyT2SD3AGCBFIazml05Jq/4YWQ0CPBQFgry1sV
	 yqsZ+/JqUulXLFIjn+LdUqMZXD36JOrhn1JzgNXThl6V4kMzWVmTyWOLoq4DiHv8Cz6yb
	 xuXklZPl4Z4M5eFw/c3h8UviMoCfrlJoWC18s82z+W6Uwczj+qe1U7/MVAXJEiv6t7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/OBYKqu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C720606A32D;
	Fri, 18 Dec 2026 18:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/OBYKqu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775FF1F000DA;
	Fri, 18 Dec 2026 18:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616912;
	bh=IU1UJaCoT+F2YuWldAQgceh9PeEIeqWBzEKnciPIk1I=;
	h=From:To:Cc:Subject:Date;
	b=M/OBYKquZme01W5fOqmmsHjlCesaie8/RII1D5MzHLfPykUajSUbs+kRM5kNgYznN
	 8hi+BCki4k3uQhmQy7dq/gkYE6wTLJdv0HBtQkbJ+RkNzNBnYR4zBKBblWHyYBDG0u
	 NMdPB7LX9iumYchk2FtZb1wQ+ytk/QnVVGr0OrRSE0En80gtsgayWWX+QKo+6fY1Wu
	 VvsQNGSJKENiECLe00k7auaJBIVs6nQILTTQ4+AkI2VKK2+HxwdZ55ZZ7Dw3ExQmfE
	 4nRjCgVWIegSfikg7haMdYJqigNbNJSyfTGSE2uJZvJjHlDZVVMeu243tzjqlUQwTC
	 7A1//hmtJ+vxg==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next v4 00/14] net: sgi: ioc3-eth: error reset, locking and DMA fixes
Date: Fri, 18 Dec 2026 19:01:33 +0100
Message-ID: <20261218180147.6721-1-kaloz@kernel.org>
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

Fourteen fixes for ioc3-eth.

When the reset in the error interrupt fails to allocate RX buffers, the
handler goes on to process TX completions on the emptied ring (1), the
old RX buffers are freed again at close (2), and the queue keeps
feeding the dead TX ring (9).

The shared IRQ is requested in probe before the state its handler uses
exists and outlives free_netdev() (3). The handler always returns
IRQ_HANDLED (14). Probe arms the link timer before its last PHY reads
and sets up the link after register_netdev() (5).

The link timer reads the PHY without ioc3_lock (4), ioc3_init() waits
for it in hardirq context and an error reset stops it (6), and only the
timer writes ETCSR, which EMCR_RST resets (13).

ioc3_close() stops the chip without the lock that ndo_set_rx_mode
takes (7), and ioc3_rx() runs unlocked while ioc3_timeout() may free
its ring (10).

A failed RX refill recycles an skb with skb->data moved (8), completed
TX buffers are never unmapped (11), and the reset paths rescan for the
PHY with unbounded MDIO waits (12).

The series targets net-next, where v1's patch 1 was applied as commit
944841b8af49 ("net: sgi: ioc3-eth: set platform drvdata in probe").
It stays on net-next, where v3 was reviewed.

Tested on an SGI Fuel.

---
Changes in v4:
- Rebased on current net-next.
- Patch 3 stops the chip before free_irq() in ioc3_close(), and
  ioc3_error() leaves it stopped while the interface goes down, so a
  shared interrupt line is not left asserted with no handler.
- Patch 9 also wakes the queue under ioc3_lock in ioc3_timeout(), so
  the wake cannot undo the queue stop of an error reset that fails in
  between.
- Patch 5 turns the carrier off in ioc3_open() instead of probe, so the
  link timer also sets up the duplex when the interface is reopened.
  A reopen that kept a stale duplex was reproduced on an SGI Fuel with
  a kernel modification that set the PHY to half duplex while the
  interface was down. The MAC stayed in full duplex before the change
  and followed the PHY after it. The message also says why
  ioc3eth_remove() drops timer_delete_sync().
- Patch 14 is new. ioc3_interrupt() returns IRQ_NONE when no event
  enabled in EIER is pending. No reproducer exists, as nothing else
  shares the line on the Fuel.
- Patch 1 comments that EMCR_RST clears EISR.
- Patch 5 prints the SSRAM size with %u.
- Patch 8 counts the dropped bad-length frames in rx_length_errors.
- Patch 10 is rebased on the change to patch 3.
- Patch 11 no longer marks ioc3_tx_unmap() inline, and the Cc: stable
  tags are dropped, as asked in the review of v3.
- Patches 2, 8, 9, 11, 12 and 13 say how the fixes were tested.
- The whole series was regression-tested on an SGI Fuel with link
  down/up, driver unbind/rebind and ifdown under ping load. Kernel
  selftests were not run.
- The other review comments on v3 are answered in its thread.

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

v3: https://lore.kernel.org/r/20261207115005.32526-1-kaloz@kernel.org
v2: https://lore.kernel.org/r/20261128154953.2664-1-kaloz@kernel.org
v1: https://lore.kernel.org/r/20261116101934.25910-1-kaloz@kernel.org
[1] https://lore.kernel.org/r/willemb.1d854c02a7876@google.com

Imre Kaloz (14):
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
  net: sgi: ioc3-eth: return IRQ_NONE when no event is pending

 drivers/net/ethernet/sgi/ioc3-eth.c | 149 +++++++++++++++++-----------
 1 file changed, 89 insertions(+), 60 deletions(-)


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.47.3

