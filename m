Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671275;
	b=tWIdTe7oxR8iG+tsARgqEmpOYEXB7kvhLIvjINdL2iheIImAeZNHKwk3HEcApGqAMC6R
	 kWbPJ5XF29U1HCuQrGn9h4F6cmUojRNCI0HUwrbn0SwfQCp1ROHuY6eUqAUtr9r6ev6rG
	 XIZCMHUbKEPjMDJx/C4PnFx7JGLKv3IUM27mcrjxxwyyYaIt3bqBAKt2YMNbSyCZFAKyO
	 8H/W8Bf3pGy+Bj5xcD6TM9BhCNv7E0mS1zVsAhx36FkngjvC53EuoByfoh4gkRJiF4vK7
	 y1oCly+yUB59c1HexVR51890WfdgvBJI9cP43sVatzB3dB16JaenNa976PKLQ53VEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yq3V1E/SFwVpmnyvjpiehFUVU6hfx8qkR/Dyp7B6gK4=;
	b=BJCoZxio/u8pmv0KclgfTC0ouzMWWxZL+2Hfqc+Yl/Hv77cLLV06X+ElzPDmrV/XH4Wx
	 EQXE7+/MyYDx+CphItysZm+PuV7h17XQIalq09dtURNNdHqFQ4aElvsPPT3SbG9CxZk5B
	 lztR9HMG2ZbRTx6fYvMpt3z5Nm+/E8sW3xarJV9WcIce57gWKBeEsG2cfv2RDxmVHg/cH
	 id8EZNOhkVuK7JMRr6/Hig+Kch/6IjfNDSo7ynS1aogFNOQGf1hpwbe5bm0HxDw019Zyz
	 t8Gjqzc83edZVQl0WuYxec3WAjOGW5LbtL/SWDntirghFaP5pTb2zH5SbXaTy6vTbKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSkF+DOu;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A512606A333
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A512606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSkF+DOu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so33845865e9.1
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671274; x=1797276074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yq3V1E/SFwVpmnyvjpiehFUVU6hfx8qkR/Dyp7B6gK4=;
        b=aSkF+DOu2cq+sCXu5aNFBCIgASP9cFtJ7bQ8iJRG9lclUWSt/SyP0H65nMWduAVd+P
         JknFnVB+NLypU5qG3TSlPj88eod2CMscEP3uRdjww5kYNN9k4jDMwTBz+TeQPplXpaSK
         A7T5YtuzyEOYnHeJT66XElEKsyrYI3V/EOor8LGaBY5bAc4xYCubZ5KvMqLY1ZFhv2RV
         HW3m+e8K3SIvdkm7n+06I7Kp3Avev49bxGQDoRnwUbzlfq1/RJzhydvKEmoy8VA96zEH
         bwoxpm9haOBej8XfuDun5fDrQ+u9udX52A1m4Hu5uE5vpMcxvHa0PbXhD+mHicjXj9f0
         fjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yq3V1E/SFwVpmnyvjpiehFUVU6hfx8qkR/Dyp7B6gK4=;
        b=DMqCd0d0Ko7+rSiohGhh5+ZBzxO8xf/bKkyvGrEg94tk3AV/YaSVtJJs6+du0TKnHs
         w8Tp2UQE2nITX3tWcYpxzsh/nk3vvgQGXobsGaJ83xKD32skoDNlx4KXXs/5RbVEl3RK
         isXu+7t4menZ7lOHFmxhXcmpqQ4p+W5EW70xXetaYCI+ufzq0TKj++CLiY7gF5HW9ehE
         dq5nxdEBXtz9mnUcbtzGcc42IFLzyodMP8+EOVP6IHYUrlmS2/1ZbFT/fkoFdschncal
         dwoWbQBryg+6cU+5fBM5x7afikhlUnSx8DOhPPuxUyqruQduvYUm9yZbGa/vz1eiHl6T
         3HUg==
X-Gm-Message-State: APuU4Z8k0UC3U3HRV7D+bl/S0tT60ssrBBysR/1lSuqT/OTpLRBBj9fo
	FepytUtEOZfGRLK8kTmOtewaQMe/8SgVX/CuGe8LrcI3N8wn61sUM2HS
X-Gm-Gg: AZFdTZfRrSvsrx3M0zSDqaYeF8ljyjxCWOc5LOMAL63SGbyYPicsyLdsGy6jde4TkXO
	RHTXe9lXy50nnemGzuxfBLfFbMhGw9Q/+UQYDOMkD2gHYrUtd2ueGuOx6saOz3eO95ZRSFHCjm7
	659rJzio2gfsA/sV693FAXMzmj+PSleMM77e/lMfk8mL0e3VmnEofYT+uTWU050GK9xnuTIsKCS
	pKgeZg5MFt+HhrouiAn9O17t+qfcMBKjhxtrP+2yF7XESvu+bXFEQT/sc9BbeXcZ9Ms0L8VyRwp
	txuYwL7bFByY64T94E0CAsNI7mnP/quot0/IxlsGPoPB2QCUYtxinfOIVRJoF/CGWIoqE0S6sYF
	+jVZxZpKlNfcGWud2udktdqavT0rTBjMdpk4299D8ZJIaTp/GQIEQkc/arLfIPIdL2x+5X4WBFi
	lafFw3zh+3t0s4ouhF6BuraQcrJ7Zf4gahS6aN4oD25LxbBB0PlAh8Ns7jN+2t/MWlztgGbVsMA
	8rD7aO8pu7OPD9M47dwqJIYQDvj5AfRCKdqgq0VAyCzV5hdKVFCFls7nukLkTS/UOw8Ihgi1TzN
	xXMLJd+cwmLgGvIeNM/kosZRQd5CS6poGXAD7Q+21rwYK7Yv6bhqrg==
X-Received: by 2002:a05:600c:859a:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc05e3b5b8mr19067805e9.33.1796671273880;
        Mon, 07 Dec 2026 11:21:13 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm27182850f8f.53.2026.12.07.11.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:21:13 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	miquel.raynal@bootlin.com,
	linux-mtd@lists.infradead.org,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v6 1/2] MIPS: Octeon: flash: allocate the map per device
Date: Mon,  7 Dec 2026 19:21:11 +0000
Message-ID: <20261207192112.1839696-1-orgads@gmail.com>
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

octeon_flash_probe() fills in one static map_info for every "cfi-flash"
node it binds to, so a second chip select overwrites the phys, virt,
size and bank width of the first while that MTD device still uses the
map. A probe whose do_map_probe() finds no chip also keeps its
ioremap() mapping and still returns success.

Allocate the map with devm_kzalloc(), map it with devm_ioremap() and
fail the probe when no chip is found or the partitions cannot be
registered, so the mapping goes away with the device. mymtd was never
read; drop it.

The driver has no remove(), and the mapping is now device-managed: a
sysfs unbind would unmap the flash while its MTD device stays
registered. Set suppress_bind_attrs to rule that out.

Fixes: 7f481716bc90 ("MIPS: OCTEON: Use device tree to probe for flash chips.")
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v6: no change. Sent on its own for mips-next: Miquel took v5 1/4
    and 2/4 into mtd/next (916a23c3ce2d, 4e5457fcbc14).
    v5: https://lore.kernel.org/all/20261126085906.814373-1-orgads@gmail.com/
v5: add the Fixes tag (sashiko); join the split pr_notice() string.
v4: new. sashiko flagged the shared static flash_map against v2 and
    v3 of the next patch; v3 left it as it is in mainline, this fixes
    it first.


 arch/mips/cavium-octeon/flash_setup.c | 51 ++++++++++++++++-----------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/arch/mips/cavium-octeon/flash_setup.c b/arch/mips/cavium-octeon/flash_setup.c
index 66d173b57..d69249acf 100644
--- a/arch/mips/cavium-octeon/flash_setup.c
+++ b/arch/mips/cavium-octeon/flash_setup.c
@@ -18,8 +18,6 @@
 
 #include <asm/octeon/octeon.h>
 
-static struct map_info flash_map;
-static struct mtd_info *mymtd;
 static const char *part_probe_types[] = {
 	"cmdlinepart",
 #if IS_ENABLED(CONFIG_MTD_REDBOOT_PARTS)
@@ -71,6 +69,8 @@ static void octeon_flash_map_copy_to(struct map_info *map, unsigned long to,
 static int octeon_flash_probe(struct platform_device *pdev)
 {
 	union cvmx_mio_boot_reg_cfgx region_cfg;
+	struct map_info *map;
+	struct mtd_info *mtd;
 	u32 cs;
 	int r;
 	struct device_node *np = pdev->dev.of_node;
@@ -85,6 +85,9 @@ static int octeon_flash_probe(struct platform_device *pdev)
 	 */
 	region_cfg.u64 = cvmx_read_csr(CVMX_MIO_BOOT_REG_CFGX(cs));
 	if (region_cfg.s.en) {
+		map = devm_kzalloc(&pdev->dev, sizeof(*map), GFP_KERNEL);
+		if (!map)
+			return -ENOMEM;
 		/*
 		 * The bootloader always takes the flash and sets its
 		 * address so the entire flash fits below
@@ -94,26 +97,32 @@ static int octeon_flash_probe(struct platform_device *pdev)
 		 * access 4MB.
 		 */
 		/* Use this name so old part lines work */
-		flash_map.name = "phys_mapped_flash";
-		flash_map.phys = region_cfg.s.base << 16;
-		flash_map.size = 0x1fc00000 - flash_map.phys;
+		map->name = "phys_mapped_flash";
+		map->phys = region_cfg.s.base << 16;
+		map->size = 0x1fc00000 - map->phys;
 		/* 8-bit bus (0 + 1) or 16-bit bus (1 + 1) */
-		flash_map.bankwidth = region_cfg.s.width + 1;
-		flash_map.virt = ioremap(flash_map.phys, flash_map.size);
-		pr_notice("Bootbus flash: Setting flash for %luMB flash at "
-			  "0x%08llx\n", flash_map.size >> 20, flash_map.phys);
-		WARN_ON(!map_bankwidth_supported(flash_map.bankwidth));
-		flash_map.read = octeon_flash_map_read;
-		flash_map.write = octeon_flash_map_write;
-		flash_map.copy_from = octeon_flash_map_copy_from;
-		flash_map.copy_to = octeon_flash_map_copy_to;
-		mymtd = do_map_probe("cfi_probe", &flash_map);
-		if (mymtd) {
-			mymtd->owner = THIS_MODULE;
-			mtd_device_parse_register(mymtd, part_probe_types,
-						  NULL, NULL, 0);
-		} else {
+		map->bankwidth = region_cfg.s.width + 1;
+		map->virt = devm_ioremap(&pdev->dev, map->phys, map->size);
+		if (!map->virt)
+			return -ENOMEM;
+		pr_notice("Bootbus flash: Setting flash for %luMB flash at 0x%08llx\n",
+			  map->size >> 20, map->phys);
+		WARN_ON(!map_bankwidth_supported(map->bankwidth));
+		map->read = octeon_flash_map_read;
+		map->write = octeon_flash_map_write;
+		map->copy_from = octeon_flash_map_copy_from;
+		map->copy_to = octeon_flash_map_copy_to;
+		mtd = do_map_probe("cfi_probe", map);
+		if (!mtd) {
 			pr_err("Failed to register MTD device for flash\n");
+			return -ENXIO;
+		}
+		mtd->owner = THIS_MODULE;
+		r = mtd_device_parse_register(mtd, part_probe_types,
+					      NULL, NULL, 0);
+		if (r) {
+			map_destroy(mtd);
+			return r;
 		}
 	}
 	return 0;
@@ -131,6 +140,8 @@ static struct platform_driver of_flash_driver = {
 	.driver = {
 		.name = "octeon-of-flash",
 		.of_match_table = of_flash_match,
+		/* No remove(): the map and the MTD device stay registered */
+		.suppress_bind_attrs = true,
 	},
 	.probe		= octeon_flash_probe,
 };
-- 
2.53.0

