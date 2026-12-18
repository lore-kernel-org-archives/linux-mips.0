Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581468;
	b=Mc6shRUs/NkcVSjwPz5VtaZ/IIWPBC9CgDbSDCIqmeYGFeVSrn5e+vJxRoKvOikaaV4W
	 TSnCp8mnQk601tBCM9E9re9lfZOPlL1ca1zGkGLWnsdWbfBwS7TrHZ+mE1Jzj2qpXT3MZ
	 5ye9qjSymfAB5EaKOCMINnPXshfbYqcnClsl82ReZFM/y/NMD1oljhsLG5Wf7ABP74S3E
	 wbTdK0FkwHsa3H8PnYA8/k0vGh4hrcB7an5Ch+orm52d3lofSJY/vh5cokrDpjtMw2hnZ
	 jbjozZQF0gKBnST0EzSKfju6tuEnHKUOxAOf3z9BacKc4MZehDbcUvt5QTV0i4t1xGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tjx5dv6uZvb/vwb5KAE4Frc1aGB1S5NoGcd2IXe8W+g=;
	b=hgLoQGWQAhPKm14ok1XLRNoHodCkmbZe+gx//p3Pm4lyxFVEVehuwyJfDLYq1dXco+WA
	 DMiIyD00hpB8cX3kXaTwUAWoQVTNzcNdCMlmpqVucbMeJseg9ZWfGhlQxk5endGbiViji
	 jjfZNKhoiHHeP7SFOnoXyaQ36bfcZ+kRuHVFhDLtDO7FwcQ50SkgmdgB/dTAR4Uddq0Ns
	 CVixpsi6Wah1gYqDjJAhoPd5u4ifr6lsjRilv+dMl8SbywAWKjmxSQ0tf/XJO3+d3kEur
	 9WGJXG9OfURp5JWiIMSnVbp8xmH9SGDEm3tzu6lBhS+HLFmrVYmCgJYvVgg6Q30F80g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POdGJQLD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE85A606A32E;
	Fri, 18 Dec 2026 08:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POdGJQLD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8EF1F000D9;
	Fri, 18 Dec 2026 08:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581468;
	bh=tjx5dv6uZvb/vwb5KAE4Frc1aGB1S5NoGcd2IXe8W+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=POdGJQLDDL9fPVtuPjBI5KFQJoTdVOBh0Sqy7mMEIj3S3mKkCU64dcQXrA87nQGWv
	 mlAx1W19QjSbRaR+cCZAuuu28uM+hcwg7NvA4Lq29VVoM7gFDw8iE/L0jxrwcSW1yO
	 UiXzLNtVjgOhC0ZKXemubSwNV/g9Oeb6+hg4+87NKTSncK5W64rT7E+cVYVrW14Iak
	 BJa7+PHCScTpdzdldUmZqMr4FwGOA1rU8iNywLesKndCIqy+cEf7NcXq/FYFPV5u9V
	 b2ZofCj2RpcuUNQukdd/Hlb4JmDkqnaaZEiIipwjJ+YYncC8h8ZUAsJy2obp7oJx6a
	 2DLQ1Dtlmr0fw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org
Subject: [PATCH net-next v3 RESEND 1/2] net: sgi: ioc3-eth: apply the DMA attributes only to 64-bit addresses
Date: Fri, 18 Dec 2026 09:10:58 +0100
Message-ID: <20261218081059.25332-2-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218081059.25332-1-kaloz@kernel.org>
References: <20261218081059.25332-1-kaloz@kernel.org>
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

A Bridge 32-bit direct window address carries no target widget, so
DMA attributes OR-ed onto it aim it at widget 0. IP27 and IP30 only
hand the IOC3 64-bit direct addresses; IP35 will hand it window
addresses.

DMA through the window takes its attributes and barrier only from the
slot's Device(x) register, where no in-tree code sets them. ERBAR stays
0 for a window address, as its upper bits would make the last RX store
a widget 0 address.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index ee284a4f75ff..8ea6a54d6da3 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -152,19 +152,37 @@ static inline int ioc3_alloc_skb(struct ioc3_private *ip, struct sk_buff **skb,
 }
 
 #ifdef CONFIG_PCI_XTALK_BRIDGE
+/* A Bridge 64-bit direct-mapped DMA address carries the target widget in
+ * bits 63:60 and the DMA attributes below it.  An address in the 32-bit
+ * direct window carries neither, so attributes OR-ed onto one form a
+ * 64-bit address aimed at widget 0.
+ */
 static inline unsigned long ioc3_map(dma_addr_t addr, unsigned long attr)
 {
+	if (!(addr & PCI64_ATTR_TARG_MASK))
+		return addr;
+
 	return (addr & ~PCI64_ATTR_BAR) | attr;
 }
 
-#define ERBAR_VAL	(ERBAR_BARRIER_BIT << ERBAR_RXBARR_SHIFT)
+/* The RX barrier's upper address bits follow the same form. */
+static inline u32 ioc3_erbar(dma_addr_t addr)
+{
+	if (!(addr & PCI64_ATTR_TARG_MASK))
+		return 0;
+
+	return ERBAR_BARRIER_BIT << ERBAR_RXBARR_SHIFT;
+}
 #else
 static inline unsigned long ioc3_map(dma_addr_t addr, unsigned long attr)
 {
 	return addr;
 }
 
-#define ERBAR_VAL	0
+static inline u32 ioc3_erbar(dma_addr_t addr)
+{
+	return 0;
+}
 #endif
 
 static int ioc3eth_nvmem_match(struct device *dev, const void *data)
@@ -727,7 +745,7 @@ static void ioc3_init(struct net_device *dev)
 	readl(&regs->emcr);
 
 	/* Misc registers  */
-	writel(ERBAR_VAL, &regs->erbar);
+	writel(ioc3_erbar(ip->rxr_dma), &regs->erbar);
 	readl(&regs->etcdc);			/* Clear on read */
 	writel(15, &regs->ercsr);		/* RX low watermark  */
 	writel(0, &regs->ertr);			/* Interrupt immediately */
-- 
2.47.3

