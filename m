Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750577;
	b=LHARnVMU2AtF+67EQ91loYhIDBN7FJpFv7H3GOB9s2AS3qBIoDbrZ2DctD9sGm1RiEVr
	 eK2hZtwZUloyxY1DaaG3bBqgIZGmwUb8HRRp79IjV374X/ESA81eQmnl7QJHs/FO9DqcO
	 o6l575TMBLxHyKPQXaI4MRA1ZrK1xewaKQchJgaoQtTVoSVVwYU5IdNGFwzjXlO1lKzBS
	 vt3Rx9t6Zgr5HC0NI7hZUTETdPoR6fkm/JlW2X25StZyaRuzg0+HabooZy4WCC1+9bf3O
	 ETgI9fMQjzONJiB3D3O9UueDTPC7X6g/I4ao43ZZivuVVcEMDh3hYXvg0rKPGIGHW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r2QrUozmYe09ELn3oEk72fspIZXjdtH0+yYM9J1w+Z0=;
	b=Vo7LB7XejFfHr/zAtQiy0x4MMuQ1wXa6UlDBJ9mk5T0OWc3Ztrz8+5jqP7w669f7IH1R
	 YrC1vX7YOql5Jj6g8Ax9NLg54780RA9El9q3eU3LhsZ+HitKayQMa4tU8k9HrBf5OMGVf
	 BNYuKGAQuPeOj/fvRfmE9+Dv1rrUerZJ3PGPL/WECtYnlmZN1T47ug3T4zjln6X+Wpwxd
	 8yUa9IP1HKCbiZmeXkFQZQf7NPLOadlkEr0Z8pB41r6KVsozefi9xxt0icKTSYnDgUV1L
	 8gp0501qWJrE574TulHZusO82V3oyckEhp8QsvGcFOzbAf6QRdRlyzJPtn22et+gRHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAfvF0fu;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13ACA606A68F
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13ACA606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GAfvF0fu
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38abd922fc3so13258403eec.0
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750576; x=1799355376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r2QrUozmYe09ELn3oEk72fspIZXjdtH0+yYM9J1w+Z0=;
        b=GAfvF0fuswYdq0OlSlZ94xsUIyG5fyeI8g9b8o0xZLXz5e6bm6DsmTSnT0F4s1ftQY
         ru7kHMOn8deLeOjjG/i7KKkri5SMenupeTOSY8pgh6npL2+1TJMLUBX/tg6OXPz3OrFB
         Wbg0scpoXmVwX988QQVy9fbPxvBNybElLKsohmocbwP7OFhBWVxEMHxks0ehz62K8cFA
         hf5yE6fXjIjrgcfrukCus2pyr3nm6iy1k+4uhzCjWHLW3IEw6xzzmstwK4D3UQ13RgHC
         WwWm4JS9g7zp+z1jbAoSfkiU/VSI3wbyGbi4EtiwaheJcJnnboDqxMuUr8QQB+D1atLx
         hY+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750576; x=1799355376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r2QrUozmYe09ELn3oEk72fspIZXjdtH0+yYM9J1w+Z0=;
        b=y2CLaZaW/BHHZxjPmQ3EELXETo7GJHsK38Gsp6MO5nudzjRAbGQw4B/R9eM8I+aGpI
         rHLsjuSHeUZsP1VlH8qYjwkjT5BxXvSdH1vJFenUV6pjWIbimeyB6YPCzxspDU9XwCEl
         kZk+7lU6k5zuvNQECCZcCE1vpD9Jj19PqyLvxQXVeDmSyXRE6uJnevZ7DTaXU4jfsRgz
         07LOtb+h/eZf8ahyTOFUyC/wweAK6SoUSfYrb1T3/19fb3+TTbbxC+JmDxUvCZZVm841
         w1CTvWOAFSmuB8oDyB9RbXMZtTPuDrMc/xPwmlpX1k0in/D8vn/s43OE7leMEafQyc2H
         Od4A==
X-Forwarded-Encrypted: i=1; AL+hErGb3VXNhbLRCh6eN8aRQPUz4KEl3qfHWZW5yDDReELtfmgR7kR0BcuFRG07S7nrOQqWBPYz4UC3/VWK@vger.kernel.org
X-Gm-Message-State: AB4q+uGu47wBWHKZEgAJ8diBAZFGYgZ1vUBgtpoOK9Ke0s02yhqZMVvv
	8dUjk0IT87XScVrpLVdDIkKR9kQutA8xbt9LAXfR2MP2UgxDaBnzJpXB
X-Gm-Gg: AZFdTZci/Kej5Q3j9kOcGg6ri1pllFkKlSgBRPgvY9iBtPJz6fw28L/atn0zHux7EU+
	uWjI013f7uOB/9lHAJTnZvhLFfTLBRB2jOiUdqEfpBiciojt8H4j8DTOLAt6MzXfqYYvzTTsLBJ
	vatp/VoY+wimX2UP782CqS/ELogXeMH+rfVWFdrvpXyd59H4pNdJTlEWtRqHs+qd+6JgcoRA2uB
	PNu/WFNDQCcgDqA6U8iFqgSePvinxLyJ4owviXybjlUEz58hfZINO6r8z/pyplVj2m6iQe91Zt9
	N65h5vAbQer/Qf+vv/E60vNHbSOfwiSHLg87B3A1tj76GAhbPZOlIJmq1FCZ3ZYbGuySpPL8X7R
	MFQG9RsPIRK85n03XiJzeMfdhkmBW1WM6Bh08vkhvFerv0S+W4QVmOYLkE5qW64cvs3ufIcLS2/
	rKMoAFQYi6SiB18O/Zz274sefbzdlOsVKMDQ444o2j//obNH3Mmzw9kpDjIBkw21+y5UE6+ijqS
	RD6okPELrTxc3c30zgRlbEtfHqQYyEEXSifeLRN/wVmluVPWjsawFSdAcm6WgOPaPAjOun32wcX
	2ymvMKLvadk3tloOBGBGoNQMYKNy65rJ+mw4SDqMaAZETi/34NY=
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr40886521eec.2.1798750576066;
        Thu, 31 Dec 2026 12:56:16 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:56:13 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 14/15] net: au1000: stop the MAC before PHY suspend during system sleep
Date: Thu, 31 Dec 2026 12:55:18 -0800
Message-ID: <20261231205519.1376908-15-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

MDIO bus PM can power down the PHY without a link-down notification.
This can remove the MII clocks with RX/TX enabled, the same ordering
that hangs the MTX-1 on reopen.

Manage system sleep for the attached PHY from the MAC. On MTX-1 the
PHY is at address 31, but probing address 0 can give a spurious
response. Let platform data exclude that address from the scan so
an alias cannot suspend the PHY independently. Leave other PHYs,
including unattached ones on statically configured buses, under
normal MDIO bus PM.

Parent the MDIO bus to the MAC. An independent PHY's resume can
turn the MAC clock back on for MDIO after the MAC driver resumes.
Gate it again at PM completion if the interface is still stopped.

Detach even a down interface to block opens across sleep. Drain the
IRQ, TX and watchdog work before stopping a running MAC. Propagate
PHY suspend errors in both cases, allowing a PHY to stay awake for
WoL. On failure restart a previously running interface here since
the PM core will skip its resume callback.

Remember whether the IRQ needs enabling. A close during sleep cancels
the restart. If restart fails, keep the device detached until another
PM cycle or close and open. Replay filter updates missed while
detached. A down interface restores its PHY on the next open.

This depends on "net: phy: support MAC-managed PHY startup and suspend"
and "net: au1000: keep the MAC stopped until the PHY link is ready",
including "net: phy: preserve the link state on a failed status read"
and the LAN83C183 recovery fix. The close path relies on the clock
check in "net: au1000: restore receive filtering before enabling RX".

Sashiko AI review identified the sleep ordering and error paths.
The sleep hang was inferred from inspection. Host tests covered WoL,
unattached PHYs, failed suspend and restart, and close during sleep.
OpenAI Codex assisted with implementation and testing.

Fixes: 0f0ca340e57b ("phy: power management support")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/alchemy/board-mtx1.c                |   2 +
 .../mips/include/asm/mach-au1x00/au1xxx_eth.h |   1 +
 drivers/net/ethernet/amd/au1000_eth.c         | 135 +++++++++++++++++-
 drivers/net/ethernet/amd/au1000_eth.h         |   4 +
 4 files changed, 138 insertions(+), 4 deletions(-)

diff --git a/arch/mips/alchemy/board-mtx1.c b/arch/mips/alchemy/board-mtx1.c
index 88c20c0ca96d..ec14b0adf3c0 100644
--- a/arch/mips/alchemy/board-mtx1.c
+++ b/arch/mips/alchemy/board-mtx1.c
@@ -315,6 +315,8 @@ static struct platform_device *mtx1_devs[] __initdata = {
 };
 
 static struct au1000_eth_platform_data mtx1_au1000_eth0_pdata = {
+	/* Only address 31 is wired. Ignore the spurious reply at 0. */
+	.phy_mask			= BIT(0),
 	.phy_search_highest_addr	= 1,
 	.phy1_search_mac0		= 1,
 };
diff --git a/arch/mips/include/asm/mach-au1x00/au1xxx_eth.h b/arch/mips/include/asm/mach-au1x00/au1xxx_eth.h
index 9d1c8d5ed4a8..7f7b65691347 100644
--- a/arch/mips/include/asm/mach-au1x00/au1xxx_eth.h
+++ b/arch/mips/include/asm/mach-au1x00/au1xxx_eth.h
@@ -11,6 +11,7 @@ struct au1000_eth_platform_data {
 	int phy_busid;
 	int phy_irq;
 	char mac[6];
+	unsigned int phy_mask;	/* MDIO addresses to skip when probing */
 };
 
 void __init au1xxx_override_eth_cfg(unsigned port,
diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index b6cac062d16c..65d05d2c7b97 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -32,6 +32,7 @@
 #include <linux/interrupt.h>
 #include <linux/netdevice.h>
 #include <linux/mutex.h>
+#include <linux/rtnetlink.h>
 #include <linux/etherdevice.h>
 #include <linux/ethtool.h>
 #include <linux/mii.h>
@@ -40,6 +41,7 @@
 #include <linux/crc32.h>
 #include <linux/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/cpu.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
@@ -581,6 +583,7 @@ static int au1000_mii_probe(struct net_device *dev)
 	}
 
 	phy_set_max_speed(phydev, SPEED_100);
+	phydev->mac_managed_pm = true;
 
 	aup->old_link = 0;
 	aup->old_speed = 0;
@@ -1032,11 +1035,12 @@ static int au1000_open(struct net_device *dev)
 }
 
 /* The IRQ and TX queue must be quiescent before resetting the rings. */
-static void au1000_stop(struct net_device *dev)
+static int au1000_stop(struct net_device *dev, bool for_pm)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	struct phy_device *phydev = dev->phydev;
 	unsigned long flags;
+	int ret = 0;
 	bool wait;
 
 	if (phydev) {
@@ -1053,9 +1057,14 @@ static void au1000_stop(struct net_device *dev)
 			usleep_range(10000, 11000);
 		mutex_unlock(&phydev->lock);
 
-		phy_stop(phydev);
+		if (for_pm)
+			ret = phy_stop_for_pm(phydev);
+		else
+			phy_stop(phydev);
 	}
 	au1000_reset_mac(dev);
+
+	return ret;
 }
 
 static int au1000_close(struct net_device *dev)
@@ -1066,12 +1075,126 @@ static int au1000_close(struct net_device *dev)
 
 	netdev_work_cancel(dev, AU1000_WORK_TX_TIMEOUT);
 	free_irq(dev->irq, dev);
-	netif_stop_queue(dev);
-	au1000_stop(dev);
+	if (!aup->irq_suspended) {
+		netif_stop_queue(dev);
+		au1000_stop(dev, false);
+	} else {
+		/* Stay detached during sleep, but allow ifup after a failed resume. */
+		aup->irq_suspended = false;
+		if (!aup->pm_suspended)
+			netif_device_attach(dev);
+	}
+
+	return 0;
+}
+
+static void au1000_multicast_list(struct net_device *dev);
+
+/* Restart a running interface on wakeup or after an aborted suspend. */
+static int au1000_restart(struct net_device *dev)
+{
+	struct au1000_private *aup = netdev_priv(dev);
+	int ret;
+
+	ret = au1000_start(dev);
+	if (ret)
+		return ret;
+
+	enable_irq(dev->irq);
+	aup->irq_suspended = false;
+	netif_device_attach(dev);
+
+	/* Replay changes made while detached after au1000_init(). */
+	netif_addr_lock_bh(dev);
+	au1000_multicast_list(dev);
+	netif_addr_unlock_bh(dev);
+
+	if (dev->phydev)
+		phy_start_resumed(dev->phydev);
 
 	return 0;
 }
 
+static int au1000_suspend(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	int ret = 0;
+
+	rtnl_lock();
+	if (netif_running(dev) && !aup->irq_suspended) {
+		netif_device_detach(dev);
+		/* Drain TX after the last IRQ that could wake the queue. */
+		disable_irq(dev->irq);
+		aup->irq_suspended = true;
+		netif_tx_disable(dev);
+		netdev_work_cancel(dev, AU1000_WORK_TX_TIMEOUT);
+		ret = au1000_stop(dev, true);
+		if (ret) {
+			int err;
+
+			/* The PM core will not resume a failed suspend. */
+			err = au1000_restart(dev);
+			if (err)
+				netdev_err(dev, "restart after suspend failure: %d\n",
+					   err);
+			goto out;
+		}
+	} else {
+		/* Down or still stopped after a failed resume. */
+		if (dev->phydev)
+			ret = phy_suspend_for_pm(dev->phydev);
+		au1000_reset_mac(dev);
+		if (ret)
+			goto out;
+
+		/* Block opens until resume, including on a PHY-less MAC. */
+		netif_device_detach(dev);
+	}
+	aup->pm_suspended = true;
+out:
+	rtnl_unlock();
+	return ret;
+}
+
+static int au1000_resume(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+	int ret = 0;
+
+	rtnl_lock();
+	aup->pm_suspended = false;
+
+	/* A close during sleep may have freed the IRQ. */
+	if (aup->irq_suspended)
+		ret = au1000_restart(dev);
+	else
+		netif_device_attach(dev);
+
+	rtnl_unlock();
+	return ret;
+}
+
+static void au1000_complete(struct device *device)
+{
+	struct net_device *dev = dev_get_drvdata(device);
+	struct au1000_private *aup = netdev_priv(dev);
+
+	/* An independent PHY may have enabled the MAC clock for MDIO
+	 * after our resume callback, including during suspend rollback.
+	 */
+	rtnl_lock();
+	if (!netif_running(dev) || aup->irq_suspended)
+		au1000_reset_mac(dev);
+	rtnl_unlock();
+}
+
+static const struct dev_pm_ops au1000_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(au1000_suspend, au1000_resume)
+	.complete = au1000_complete,
+};
+
 /*
  * Au1000 transmit routine.
  */
@@ -1369,6 +1492,9 @@ static int au1000_probe(struct platform_device *pdev)
 		goto err_mdiobus_alloc;
 	}
 
+	aup->mii_bus->parent = &pdev->dev;
+	if (pd)
+		aup->mii_bus->phy_mask = pd->phy_mask;
 	aup->mii_bus->priv = dev;
 	aup->mii_bus->read = au1000_mdiobus_read;
 	aup->mii_bus->write = au1000_mdiobus_write;
@@ -1538,6 +1664,7 @@ static struct platform_driver au1000_eth_driver = {
 	.remove = au1000_remove,
 	.driver = {
 		.name   = "au1000-eth",
+		.pm = pm_sleep_ptr(&au1000_pm_ops),
 	},
 };
 
diff --git a/drivers/net/ethernet/amd/au1000_eth.h b/drivers/net/ethernet/amd/au1000_eth.h
index bf384756707c..f384fb7b13c8 100644
--- a/drivers/net/ethernet/amd/au1000_eth.h
+++ b/drivers/net/ethernet/amd/au1000_eth.h
@@ -85,6 +85,10 @@ struct au1000_private {
 				* (req. for mdio)
 				*/
 
+	/* Protected by RTNL. The IRQ stays disabled on resume failure. */
+	bool pm_suspended;
+	bool irq_suspended;
+
 	int old_link;          /* used by au1000_adjust_link */
 	int old_speed;
 	int old_duplex;
-- 
2.53.0

