Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033780;
	b=fNkYSNT+RTRXt6MVK94QfftPRbmX8Rv1AMfy82Y6Prxzbk4Xlmv//CNh/MjsS8AlW8Ne
	 v2aIDW50ZcOSz2SCGsb7AXX+3gBfUtfS6gcf9qSOGrfDnC5SBl9loLhLY/u1W3RQnA2XK
	 teIOXsZVhhaFPlpT+338Mo6uN8geBkkgXMIMv3l+yDtvJk+H9Qp40tz7aGDxE4M0eSc4+
	 O264NxXYo/wjcDN6vUbKE0v2EOPcX+WuK40ctW3LEUKYqqTAxB2JmxeP7wwPyZWpn13wa
	 GuQ/3GKODz2PFlH7ah9JgfB7Na3jmxj+FCtK4SH7otdFrwPpnol3j7CGneV5uW3+d3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SarsPb2kad9V1CfcyLobGPclFF4ZRMPZn8NRfKA5j7Q=;
	b=YLGDTragFa93sy221P/HKT2vSgurFzFAp+G0QYKGDPmJBrFR7xcnBHRhB8yXdDPSn0c0
	 zJzjZ+WdCVRZcRs8B8z0atySpga50BCpsLT5g+JvXDpEPzlg2i2I4jC4dvmrkBezgKFUW
	 zesDo74R5p5+olVKhOsCANAlC7IWDD3SLGJABkbTqnWSK1DEVsAS2IWSSp6rxl7IFrvj5
	 Ydk1LRvSZ5GgAwlDrJ1vt4qRDsKSwhnNNS8RFpyWsnzhMufnctEjM7OKnjzGZklafsUI/
	 mj5WBPLTRy9ZIJlz5DG/gSYgi4IJ91kPa/lkIWQwVNkXL9jHorVmfws3CWP1hqxEipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpUniUdd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C91C606A31A;
	Wed, 23 Dec 2026 13:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpUniUdd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 003371F000D9;
	Wed, 23 Dec 2026 13:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033780;
	bh=SarsPb2kad9V1CfcyLobGPclFF4ZRMPZn8NRfKA5j7Q=;
	h=From:To:Cc:Subject:Date;
	b=BpUniUdd797kMtABT+u6lganlfUnXF9PSMB/0VumX3uh1ACEqNQ+k/k2oiljadWwP
	 J5JUKglxHzyacLPjb0hmGw2kpiERIB10B4DsxSvmh57ti/853NgBhv7adH9M0dhMjq
	 5IaVp2TU5uMO+WFvpamLqfk/DOj4xzgPPif0V31F1+HTomS/XF+Xj1+Evpc22R6QZs
	 X6cBqc0xsPuRPfxWuzmyiSZHVMHlAvXCUNMPBW+x3q4LsiBRhxZsKVoZLuLSgm+7fT
	 aw3TQYThtv1o02fBaKG63JDA98ZCkHEOZDEFf/XQssCmik5yZyyDxBrxv9uyRo0ddm
	 5te9RZWW8IF7Q==
From: Imre Kaloz <kaloz@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev
Cc: linux-mips@vger.kernel.org
Subject: [PATCH] staging: octeon: Support in-band status on SGMII ports
Date: Wed, 23 Dec 2026 14:49:36 +0100
Message-ID: <20261223134936.8473-1-kaloz@kernel.org>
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

An SGMII port with no PHY in the device tree, such as an SFP cage
holding a copper module, can only learn its link from the SGMII
autonegotiation in the PCS. With managed = "in-band-status" such a
port got a fixed PHY that never reports link.

Power the PCS up at open and take link, speed and duplex from the
link partner's SGMII word in the periodic link poll instead.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/staging/octeon/ethernet-mdio.c   |  2 +-
 drivers/staging/octeon/ethernet-sgmii.c  | 41 ++++++++++++++++++++++++
 drivers/staging/octeon/ethernet.c        | 23 +++++++++++--
 drivers/staging/octeon/octeon-ethernet.h |  5 +++
 drivers/staging/octeon/octeon-stubs.h    | 27 ++++++++++++++++
 5 files changed, 94 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/octeon/ethernet-mdio.c b/drivers/staging/octeon/ethernet-mdio.c
index 569e4aba38bc..7801501f7ce4 100644
--- a/drivers/staging/octeon/ethernet-mdio.c
+++ b/drivers/staging/octeon/ethernet-mdio.c
@@ -144,7 +144,7 @@ int cvm_oct_phy_setup_device(struct net_device *dev)
 		goto no_phy;
 
 	phy_node = of_parse_phandle(priv->of_node, "phy-handle", 0);
-	if (!phy_node && of_phy_is_fixed_link(priv->of_node))
+	if (!phy_node && !priv->inband && of_phy_is_fixed_link(priv->of_node))
 		phy_node = of_node_get(priv->of_node);
 	if (!phy_node)
 		goto no_phy;
diff --git a/drivers/staging/octeon/ethernet-sgmii.c b/drivers/staging/octeon/ethernet-sgmii.c
index d7fbd9159302..095cbf3df1a9 100644
--- a/drivers/staging/octeon/ethernet-sgmii.c
+++ b/drivers/staging/octeon/ethernet-sgmii.c
@@ -18,9 +18,50 @@
 
 int cvm_oct_sgmii_open(struct net_device *dev)
 {
+	struct octeon_ethernet *priv = netdev_priv(dev);
+	union cvmx_helper_link_info link_info = { .u64 = 0 };
+
+	/*
+	 * The PCS stays powered down until a link state is set. Setting
+	 * the link down powers it up and starts autonegotiation, with GMX
+	 * held down until the poll applies the negotiated state.
+	 */
+	if (priv->inband && !cvmx_helper_link_set(priv->port, link_info))
+		priv->link_info = link_info.u64;
+
 	return cvm_oct_common_open(dev, cvm_oct_link_poll);
 }
 
+union cvmx_helper_link_info
+cvm_oct_sgmii_link_get(struct octeon_ethernet *priv)
+{
+	static const int speed[] = { 10, 100, 1000 };
+	union cvmx_helper_link_info link_info = { .u64 = 0 };
+	int interface = INTERFACE(priv->port);
+	int index = INDEX(priv->port);
+	union cvmx_pcsx_anx_results_reg an;
+	union cvmx_pcsx_sgmx_lp_adv_reg lp;
+
+	an.u64 = cvmx_read_csr(CVMX_PCSX_ANX_RESULTS_REG(index, interface));
+	lp.u64 = cvmx_read_csr(CVMX_PCSX_SGMX_LP_ADV_REG(index, interface));
+
+	/*
+	 * The partner word carries the link state of the PHY side. The PCS
+	 * keeps completing autonegotiation and link_ok stays set while that
+	 * word reports link down, so only the word's link bit and fields
+	 * are used.
+	 */
+	if (!an.s.an_cpt || !an.s.link_ok || !lp.s.link ||
+	    lp.s.speed >= ARRAY_SIZE(speed))
+		return link_info;
+
+	link_info.s.link_up = 1;
+	link_info.s.full_duplex = lp.s.dup;
+	link_info.s.speed = speed[lp.s.speed];
+
+	return link_info;
+}
+
 int cvm_oct_sgmii_init(struct net_device *dev)
 {
 	cvm_oct_common_init(dev);
diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
index 8b519b7b4585..eb1cbb4a44b8 100644
--- a/drivers/staging/octeon/ethernet.c
+++ b/drivers/staging/octeon/ethernet.c
@@ -464,6 +464,21 @@ void cvm_oct_common_uninit(struct net_device *dev)
 		phy_disconnect(dev->phydev);
 }
 
+static bool cvm_oct_inband(struct device_node *np)
+{
+	return !of_property_present(np, "phy-handle") &&
+	       of_property_match_string(np, "managed", "in-band-status") == 0;
+}
+
+static union cvmx_helper_link_info
+cvm_oct_link_get(struct octeon_ethernet *priv)
+{
+	if (priv->inband)
+		return cvm_oct_sgmii_link_get(priv);
+
+	return cvmx_helper_link_get(priv->port);
+}
+
 int cvm_oct_common_open(struct net_device *dev,
 			void (*link_poll)(struct net_device *))
 {
@@ -494,7 +509,7 @@ int cvm_oct_common_open(struct net_device *dev,
 			netif_carrier_off(dev);
 		cvm_oct_adjust_link(dev);
 	} else {
-		link_info = cvmx_helper_link_get(priv->port);
+		link_info = cvm_oct_link_get(priv);
 		if (!link_info.s.link_up)
 			netif_carrier_off(dev);
 		priv->poll = link_poll;
@@ -509,7 +524,7 @@ void cvm_oct_link_poll(struct net_device *dev)
 	struct octeon_ethernet *priv = netdev_priv(dev);
 	union cvmx_helper_link_info link_info;
 
-	link_info = cvmx_helper_link_get(priv->port);
+	link_info = cvm_oct_link_get(priv);
 	if (link_info.u64 == priv->link_info)
 		return;
 
@@ -887,6 +902,7 @@ static int cvm_oct_probe(struct platform_device *pdev)
 
 			case CVMX_HELPER_INTERFACE_MODE_SGMII:
 				priv->phy_mode = PHY_INTERFACE_MODE_SGMII;
+				priv->inband = cvm_oct_inband(priv->of_node);
 				dev->netdev_ops = &cvm_oct_sgmii_netdev_ops;
 				strscpy(dev->name, "eth%d", sizeof(dev->name));
 				break;
@@ -910,7 +926,8 @@ static int cvm_oct_probe(struct platform_device *pdev)
 				break;
 			}
 
-			if (priv->of_node && of_phy_is_fixed_link(priv->of_node)) {
+			if (priv->of_node && !priv->inband &&
+			    of_phy_is_fixed_link(priv->of_node)) {
 				if (of_phy_register_fixed_link(priv->of_node)) {
 					netdev_err(dev, "Failed to register fixed link for interface %d, port %d\n",
 						   interface, priv->port);
diff --git a/drivers/staging/octeon/octeon-ethernet.h b/drivers/staging/octeon/octeon-ethernet.h
index de27fae47931..5c19ceefa62b 100644
--- a/drivers/staging/octeon/octeon-ethernet.h
+++ b/drivers/staging/octeon/octeon-ethernet.h
@@ -28,6 +28,7 @@
 #include <asm/octeon/cvmx-ipd.h>
 #include <asm/octeon/cvmx-ipd-defs.h>
 #include <asm/octeon/cvmx-npi-defs.h>
+#include <asm/octeon/cvmx-pcsx-defs.h>
 #include <asm/octeon/cvmx-pip.h>
 #include <asm/octeon/cvmx-pko.h>
 #include <asm/octeon/cvmx-pow.h>
@@ -63,6 +64,8 @@ struct octeon_ethernet {
 	int imode;
 	/* PHY mode */
 	phy_interface_t phy_mode;
+	/* No PHY: link state from SGMII in-band autonegotiation */
+	bool inband;
 	/* List of outstanding tx buffers per queue */
 	struct sk_buff_head tx_free_list[16];
 	unsigned int last_speed;
@@ -94,6 +97,8 @@ int cvm_oct_rgmii_open(struct net_device *dev);
 
 int cvm_oct_sgmii_init(struct net_device *dev);
 int cvm_oct_sgmii_open(struct net_device *dev);
+union cvmx_helper_link_info
+cvm_oct_sgmii_link_get(struct octeon_ethernet *priv);
 
 int cvm_oct_spi_init(struct net_device *dev);
 void cvm_oct_spi_uninit(struct net_device *dev);
diff --git a/drivers/staging/octeon/octeon-stubs.h b/drivers/staging/octeon/octeon-stubs.h
index 555bfa91dc32..b0f145eb0ffe 100644
--- a/drivers/staging/octeon/octeon-stubs.h
+++ b/drivers/staging/octeon/octeon-stubs.h
@@ -28,6 +28,8 @@
 #define CVMX_GMXX_PRTX_CFG(a, b)	((a) + (b))
 #define CVMX_GMXX_RXX_FRM_MAX(a, b)	((a) + (b))
 #define CVMX_GMXX_RXX_JABBER(a, b)	((a) + (b))
+#define CVMX_PCSX_ANX_RESULTS_REG(a, b)	((a) + (b))
+#define CVMX_PCSX_SGMX_LP_ADV_REG(a, b)	((a) + (b))
 #define CVMX_IPD_CTL_STATUS		0
 #define CVMX_PIP_FRM_LEN_CHKX(a)	(a)
 #define CVMX_PIP_NUM_INPUT_PORTS	1
@@ -1172,6 +1174,31 @@ union cvmx_ciu_timx {
 	} s;
 };
 
+union cvmx_pcsx_anx_results_reg {
+	u64 u64;
+	struct cvmx_pcsx_anx_results_reg_s {
+		u64 link_ok:1;
+		u64 dup:1;
+		u64 an_cpt:1;
+		u64 spd:2;
+		u64 pause:2;
+		u64 reserved_7_63:57;
+	} s;
+};
+
+union cvmx_pcsx_sgmx_lp_adv_reg {
+	u64 u64;
+	struct cvmx_pcsx_sgmx_lp_adv_reg_s {
+		u64 one:1;
+		u64 reserved_1_9:9;
+		u64 speed:2;
+		u64 dup:1;
+		u64 reserved_13_14:2;
+		u64 link:1;
+		u64 reserved_16_63:48;
+	} s;
+};
+
 union cvmx_gmxx_rxx_rx_inbnd {
 	u64 u64;
 	struct cvmx_gmxx_rxx_rx_inbnd_s {

base-commit: 75ac49dbd67ae4054bc6e9ec7174b1fa9f0372b2
-- 
2.47.3

