Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643638;
	b=Ao6jCb/hfK4pA9XgtXJypn+x6cvKj21VPjIiJYxjhMHWlE6DoTu+G2KAFDCJB4+qmyqk
	 cr4bpmVZiVB8aJ1eUJykRFnbOc20Yz9ffIm1A/lW3Pk/g8td3Vb/JssDXhJz51YKpiZK/
	 x/RjV2HSWo8/RWx/tdUE2ZrYd3j92YtZp0Tj+X5D5Uvo6lyVXpMcNlmIZXO1GhWr+sw2Q
	 DwjHi14zd/JjBlxQo3994tjkeJLD+aCqAPqFJiRbwPFXis3ipiaR259VZmAjafqOG/V89
	 G8MnCmUShwur/QY2YWiRDYapsxbN/Dfofkzrz6mzGI1zIA1xFQxHQc4Hu7tS2vSzsgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=irBCHTYxyG1J2uG/CJ2EslkUu5qtfIwI59Tf9PpItcI=;
	b=p5Mm3+WbLKfGr7s9Lx+wpXngbtyEsSk6aew9BLpn6mLWmbRp9HrRFolIDrdINVFv/dbj
	 FOXhSTxOqAGbe9a08VGaPhC8jebF0chYeRT4qvRXb2grZ0ze+9OuP5Ioo5PQiAGTbhDfG
	 gKk0Xu1ZmfW+iPt0QtGp4f/UQWFdIxmr53b6WmmBnTo1DQjM6SLm+eZvFV4SpzGVDt2hS
	 gl8ONoPmHD7Q/tacKHGBgBDJR01UINqV+bdQZDHqYH7jK5txU2MAo+OSWtp3JNiQ44RfJ
	 YX9zbx7rkmSwig7QKAUclsfgcU7DjeuLuKgBd6L66mspTYz2TgiEUt2/WeJU9JjU4Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr1niajc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCAF606A699;
	Mon,  7 Dec 2026 11:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr1niajc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B74B1F00A1A;
	Mon,  7 Dec 2026 11:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643638;
	bh=irBCHTYxyG1J2uG/CJ2EslkUu5qtfIwI59Tf9PpItcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nr1niajc8+PUg9Fr1/tWG2At7XTjmCUURdJ5VnyEs4DsE6DzNiSlNHVgn+sF/mzDq
	 Eb+I2eiz0BonPgHh5+PSEEptuphP07WBIbaeYwJcV5IWeprjynHXLFR9BktmGIQPfL
	 Dc6z9fmNHv+EL3E+1KL+m2YXdeQC53MAjyM22Wz/0gVJLPWnfxvMwzbZPnRGfW6ws8
	 afXh4pagSBjMGpwKQRpEUvDDZNPJvG00V7bn4rVSoIxQ6vnGd+HpBiafEX7bKcr8U5
	 v56CVqNhYIHlYqWOF2aNQpbU0Zi/NyT3wHYyInp99JSd8g7LiFjYfP0Pwk39MJ/nWI
	 c1Ynbe+Waq9Dw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 25/30] MIPS: SGI-IP27: register the Odyssey graphics widget
Date: Mon,  7 Dec 2026 12:39:39 +0100
Message-ID: <99c0933c7319e5d14e106f053c13e6e582207600.1796598827.git.kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796598827.git.kaloz@kernel.org>
References: <cover.1796598827.git.kaloz@kernel.org>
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

The Odyssey (VPro) graphics widget is a direct xtalk widget with no PCI
bridge in front of it, so it needs a platform_device of its own rather
than piggybacking on bridge_platform_create(). Its register aperture is
the widget's small window, and the sgi-odyssey DRM driver binds it.
The driver programs the board with the widget id of its master hub,
passed as the u32 property "sgi,master-widget".

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/sgi-ip27/ip27-xtalk.c | 39 +++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
index 123e96fc214c..922a3fdd43e8 100644
--- a/arch/mips/sgi-ip27/ip27-xtalk.c
+++ b/arch/mips/sgi-ip27/ip27-xtalk.c
@@ -7,9 +7,11 @@
  * Generic XTALK initialization code
  */
 
+#include <linux/err.h>
 #include <linux/kernel.h>
 #include <linux/smp.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/platform_data/sgi-w1.h>
 #include <linux/platform_data/xtalk-bridge.h>
 #include <asm/sn/addrs.h>
@@ -25,6 +27,9 @@
 #define PXBOW_WIDGET_PART_NUM	0xd100	/* PXbow */
 #define BASE_XBOW_PORT		8     /* Lowest external port */
 
+/* Odyssey's register aperture, as sized by the sgi-odyssey driver. */
+#define ODYSSEY_REG_SIZE		0x00410000
+
 enum xtalk_bridge_type {
 	XTALK_BRIDGE,
 	XTALK_XBRIDGE,
@@ -180,6 +185,37 @@ static void bridge_platform_create(nasid_t nasid, int widget, int masterwid,
 	return;
 }
 
+static void odyssey_platform_create(nasid_t nasid, int widget, int masterwid)
+{
+	const struct property_entry props[] = {
+		PROPERTY_ENTRY_U32("sgi,master-widget", masterwid),
+		{ }
+	};
+	struct resource res;
+	struct platform_device_info info = {
+		.name = "sgi-odyssey",
+		.id = PLATFORM_DEVID_AUTO,
+		.res = &res,
+		.num_res = 1,
+		.properties = props,
+	};
+	struct platform_device *pdev;
+
+	memset(&res, 0, sizeof(res));
+	res.name = "sgi-odyssey";
+	res.start = NODE_OFFSET(nasid) + (widget << SWIN_SIZE_BITS);
+	res.end = res.start + ODYSSEY_REG_SIZE - 1;
+	res.flags = IORESOURCE_MEM;
+
+	pr_info("xtalk:n%d/%x odyssey widget: reg=[%pa-%pa]\n",
+		nasid, widget, &res.start, &res.end);
+
+	pdev = platform_device_register_full(&info);
+	if (IS_ERR(pdev))
+		pr_warn("xtalk:n%d/%x odyssey platform device registration failed: %ld\n",
+			nasid, widget, PTR_ERR(pdev));
+}
+
 static int probe_one_port(nasid_t nasid, int widget, int masterwid)
 {
 	widgetreg_t		widget_id;
@@ -203,6 +239,9 @@ static int probe_one_port(nasid_t nasid, int widget, int masterwid)
 		bridge_platform_create(nasid, widget, masterwid,
 				       XTALK_PIC_BUS1);
 		break;
+	case WIDGET_ODYS_PART_NUM:
+		odyssey_platform_create(nasid, widget, masterwid);
+		break;
 	default:
 		pr_info("xtalk:n%d/%d unknown widget (0x%x)\n",
 			nasid, widget, partnum);
-- 
2.47.3

