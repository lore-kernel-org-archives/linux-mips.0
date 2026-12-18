Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616949;
	b=sGbXCcAATY4N/9PCo1qFdmhsdv1qYl05axq7Ktitbl0bU/x5KnkRcIhpQ3Vn3XsKNYWT
	 ciyJJQmrKZVS29onLcDtTKdDJBGY2huYTfYN37oOlFqWPI4RAMVxlGCzsVVqHsOMXjH5x
	 bueKOcpAWwu0byyPHgw3ew6/rf4wX22k9Iyd4mnUIxS/FVQp83yD2f5wgWRvQL6dg9JeW
	 f6WHm54W6MfP1FubJEtWHb8OhKfUUxK7+q7V/b1RuaIqOZQpkKzJAwJ9WIlH/YVC7HPxk
	 u+JVBLi2peicRFH3/H/m5rVBr0YIJ4EM5jdHY1jTaIt/UDeIk7vyw9lCp2VQZwj6sIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EsjBoXBFOz0/i/51JG07Zpt/9G+oIlOK262qprzBt1w=;
	b=V0QT5tiF6XuYIMFguQTJsbulz2oHB7iftgcWqsaWSEOPn60EQGqBfgWTPYdHD0KEJTHV
	 eR80OCwhGCQq2aaRRwhIvcs6c7p1xLVLgboXGZ+t0OjC3QBrx0lEymz0dgyie4NMcZNWu
	 wo6h3uoAxiA5XCkBLhKMXO1znkbOuDAwe+etdyboaaQ40N2uZ8cmOFn60EAIxinOYYsJg
	 Dei+Gl0jdeUxtJYvLFU+mFZype366sSSaBi0/wCrGKPE+F05VOdBBvwHlb1aW9qoOZxhW
	 3oTnvq2H5NinxWNFV0MWd4nfiOnWPdPZMv+e8iDSfTmtbcWSpVvLcoASr4zBT3o/TtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hal5jqby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED04606A331;
	Fri, 18 Dec 2026 18:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hal5jqby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35711F000D9;
	Fri, 18 Dec 2026 18:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616948;
	bh=EsjBoXBFOz0/i/51JG07Zpt/9G+oIlOK262qprzBt1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hal5jqby2+ynezwoS4Pbzq9SMzRfNkBW6Z2ZBEqO/Z8abq7rk5PiGZZRKCz4VA7DX
	 HIY8dokE9Hv8BszKJZM1PI2iWbuMfGBAYFa9Q0oOPigJyDtONTQQleM8dCNRGplqZK
	 OHRZxHYEMFwAKSuQUCqoCQhiSb8hOvcDGZfgGuEjh61PsmvyG0bCOohyHNZfqVZ0Bd
	 78rtgV6rakC7/IpVz60aDeswbJYQGfSeLW44pSE4LTtdtEU+v6GNX7tNRzCoJMHqOn
	 YnOqhcLHJmSkF3ccJe07AtfRLIn90bjDZ2/9y7QGXPSLYKOIAYJyRF23HgoxUV3Agt
	 1KLdFHSQ0TtFA==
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
Subject: [PATCH net-next v4 12/14] net: sgi: ioc3-eth: bound MDIO waits, scan for the PHY only in probe
Date: Fri, 18 Dec 2026 19:01:45 +0100
Message-ID: <20261218180147.6721-13-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218180147.6721-1-kaloz@kernel.org>
References: <20261218180147.6721-1-kaloz@kernel.org>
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

ioc3_error() and ioc3_timeout() rescan for the PHY. On an SGI Fuel
without this change, a reset spun with IRQs off for the 2 s an MII busy
bit was forced, and with no PHY answering, phy_id -1 reached the link
timer.

Keep the probe's PHY and bound the waits.

Discovered by an AI code review agent. The busy bit and the missing PHY
were faked by a modified kernel; with this change, the longest MDIO
spin was under 5 ms and the PHY was kept.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 34a568a244be ("net: sgi: ioc3-eth: Remove phy workaround")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 31 ++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 568a05efaba3..f0aeeaee548c 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -33,6 +33,7 @@
 #include <linux/mii.h>
 #include <linux/in.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/ip.h>
 #include <linux/tcp.h>
 #include <linux/udp.h>
@@ -256,6 +257,14 @@ static int ioc3_set_mac_address(struct net_device *dev, void *addr)
 	return 0;
 }
 
+static int ioc3_mdio_wait(struct ioc3_ethregs *regs)
+{
+	u32 micr;
+
+	return readl_poll_timeout_atomic(&regs->micr, micr,
+					 !(micr & MICR_BUSY), 1, 1000);
+}
+
 /* Caller must hold the ioc3_lock ever for MII readers.  This is also
  * used to protect the transmitter side but it's low contention.
  */
@@ -264,12 +273,15 @@ static int ioc3_mdio_read(struct net_device *dev, int phy, int reg)
 	struct ioc3_private *ip = netdev_priv(dev);
 	struct ioc3_ethregs *regs = ip->regs;
 
-	while (readl(&regs->micr) & MICR_BUSY)
-		;
+	/* The mii library takes any value as register content.  0 reads as
+	 * no PHY and no link, and adds no BMCR bit to a read-modify-write.
+	 */
+	if (ioc3_mdio_wait(regs))
+		return 0;
 	writel((phy << MICR_PHYADDR_SHIFT) | reg | MICR_READTRIG,
 	       &regs->micr);
-	while (readl(&regs->micr) & MICR_BUSY)
-		;
+	if (ioc3_mdio_wait(regs))
+		return 0;
 
 	return readl(&regs->midr_r) & MIDR_DATA_MASK;
 }
@@ -279,16 +291,13 @@ static void ioc3_mdio_write(struct net_device *dev, int phy, int reg, int data)
 	struct ioc3_private *ip = netdev_priv(dev);
 	struct ioc3_ethregs *regs = ip->regs;
 
-	while (readl(&regs->micr) & MICR_BUSY)
-		;
+	if (ioc3_mdio_wait(regs))
+		return;
 	writel(data, &regs->midr_w);
 	writel((phy << MICR_PHYADDR_SHIFT) | reg, &regs->micr);
-	while (readl(&regs->micr) & MICR_BUSY)
-		;
+	ioc3_mdio_wait(regs);
 }
 
-static int ioc3_mii_init(struct ioc3_private *ip);
-
 static struct net_device_stats *ioc3_get_stats(struct net_device *dev)
 {
 	struct ioc3_private *ip = netdev_priv(dev);
@@ -528,7 +537,6 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 		return;
 	}
 	ioc3_start(ip);
-	ioc3_mii_init(ip);
 
 	netif_wake_queue(dev);
 }
@@ -1150,7 +1158,6 @@ static void ioc3_timeout(struct net_device *dev, unsigned int txqueue)
 		return;
 	}
 	ioc3_start(ip);
-	ioc3_mii_init(ip);
 
 	netif_wake_queue(dev);
 
-- 
2.47.3

