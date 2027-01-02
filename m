Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893285;
	b=XfTbBRz0Mp/JsGo3kosmqkaMbRmrsnFnZvHC8n2CczYwvEhjVwpMlZI3Y6t1L1L5dpCy
	 L4LBDvvubTxG2wN9pS/UOQiZezOkppRSn7P1O5JuYuyynFwMpDLxBalgLUqvDtpuu/2Jj
	 LMIgVZwxgwzfvRMPZmb/+2glmSmDFKakGiie+6KG7cwrs9z1Pbh1bQimgSuTrjHFuaGyf
	 Vr9day+CD1nZPeKUhUSYXCAMww0vBmG0TbV6lQ/wusmENyg0yjvypSBmrz+4UPvjqcK9n
	 v1IscSqBLMUdtKLa6KN0TmV9xSPVNlojxyabsZOW/vqKJxjUF9z7wVmbZ0rg4vr3tRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=XabgI4PuOeTGUID7zVo5UT05lJgz8Qxu3IH5Ywn4nYo=;
	b=NhImJaD2hL3s7fj/UE2IWL7bOaY73dpWW3uBAJcLifqijWlcoXvEzAQEgSIyqD9swF0F
	 d5B56YkFYS0yj1kGLp1G4Ok4TdJoggn643iKnug7tsKams9uUcBJ7o+/wfSZ/tdWBRHf5
	 0BlP8jhkyizKEOKNHOiwPTN8I1qxysH4By30SEGFphfgUMphYDLCf4JOUwJWJsVvwflH1
	 t6EKoH5PmCN4xf/NfxhiM3Uau/DG6A095AN5fbXAX9kFbAn28/mOwMhC5N0+7twn9xGwm
	 Ud9lqFuK+8ZAMaOfrC5PSEb1fKLtsaLtpYFwidXzLyfTa4tqF1A7rFoFgbXDqnPOfEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuJCF6IG;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060DB606A31F
	for <linux-mips@vger.kernel.org>; Sat,  2 Jan 2027 12:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NuJCF6IG
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so3386500f8f.0
        for <linux-mips@vger.kernel.org>; Sat, 02 Jan 2027 04:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893283; x=1799498083; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XabgI4PuOeTGUID7zVo5UT05lJgz8Qxu3IH5Ywn4nYo=;
        b=NuJCF6IGLNVwEgNWEc5IsnqSsUe2VJpr3lSe+jeTLTw29+gqWHuvyerdxOnH2Dcvn4
         jeFVqFlzhmXLTx4chu4A9oRhYVIXWM/ewkqXM8sRyQIU4rnQ4FaFN5CmCxISwzs39JFu
         1NyQrAVBCOvEHH2yIwYSyhQe/9+rpmnLMreFdIdE44lEPNsY+JUAVIjEVD4k5dfVhZMz
         fwZASyOKnNvm7dd53zzg6cXJAYTzxQEm2PMK+EDFWzb/jTUtVfNYmi9GyE0hH+Mhevb3
         rV962j+pVwAsUj0XpAQ7+rvYHdLLnqlITCmJXVSR39KQDpHFWSfANuH5GCe91DVG0lw8
         u7AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893283; x=1799498083;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XabgI4PuOeTGUID7zVo5UT05lJgz8Qxu3IH5Ywn4nYo=;
        b=pqviviXu/HxYiAQ8fEvNSJejo+KzdaiGIs/6/9vwFQNktSYoL5Qb3LFqwDnE+8/CzF
         RNvoXOZ5CX2uh9qN+BvD5/nAKWaE7GZvji5TYrI7DrdmTj4iijGMW9FEU4co9M7VW60+
         t5SGvG5gt3p7zYweVkeMZFj5R2j0Kt5d82jhKL+Tn8vRtyO1yIMq3bzlbkAvc4R/Yjjb
         WXxI5MOTnzRvqQIZg2XGCFKCHtbFmbBmOnE8nvEjTjTlgKLzVdzBnknjyTkkEwv+NTss
         Os1KqiNdDYtgN3XEdz9kTNNq7SRLJ+uqdMIefsOSoaZ+mPoryMxa85LlBqDqRHNgYRaA
         oi5g==
X-Gm-Message-State: AB4q+uHwN/aD7cwIaI3Meg9uuce2goeMde7RNUVB/X7LECLtuL2Ozwpq
	lQiEAJocJOE8MumBjTi9tMQGCe9RLtAlBH/xiuXEmoK5EYKTlXqyUpJc
X-Gm-Gg: AZFdTZfhrvbbAmHYSu1Oc051gewQW5SmsXjYZCd1XHxs7eBHmPckb8AGa5dXoYaT53K
	Mho3bjVKNATcVwuQtoWV2bD+dDayhU4WW2cAyAEaSmFn61OSB6BlkYrnz1DE3OSpRRkuyJA+Esr
	g45tXpHdttERTSQE6jXTEZV1UEAVBh/Bxa+IFBpbPjPaliJ4U04YGMNWsGrhtGUK0eaTisy3JGt
	Qt6878j2KKPQqUGjo33es29FUGPk14FxRf2xdvAORNYGoUkfYA+vkB23HoqWPPEV1LY8+gnzwvJ
	hLqLZAYhNZNj6wcY9uu/YnREx3DZX48L/Enef/E5H2G6ieC5O4XTfucF8JU1cQAwDjAz4eZ17fA
	cmn1hndLjToSLilGQ0tITYFHf58tfmVc4R6IKAeg2HYGRdroZyMz7M/Hi80eCrWSr33Hk8DBJSa
	BrJrPsYm4rqm9NT3oaU7A8FWbI5KQTucOFYhutjn6c97Ptcu7m7jYK/es62Od+FnTpd2pPiG+P9
	6wT5BGeCtSWq8VjcpmYEdTFlq2VWXFlgvk862z9VMyS1gk0wxhgxVcbFNNYh71SL7e/jnSrfQyQ
	Haab6yCq3Jaj2XtIewnByE8ypuzqJNOe6C6gEFRJBMHP5Gr3+zr7+v9+ef9tnrtrda3LWcijeFv
	5je3yBQ==
X-Received: by 2002:a05:6000:4555:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4effbcc8e12mr37556710f8f.17.1798893283278;
        Sat, 02 Jan 2027 04:34:43 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm80114907f8f.38.2027.01.02.04.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:34:42 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Sat, 02 Jan 2027 13:34:37 +0100
Subject: [PATCH] MIPS: rb532: drop 'korina_device' structure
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
Message-Id: <20270102-rb532-drop-korina_device-struct-v1-1-4239b6c52afd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NywqDMBAAf0X23IVkW1/9FZESk9UuhUQ2Wgriv
 zd4nMPMHJBZhTM8qwOUv5IlxQL2VoF/u7gwSigMZKg11hDqVN8Jg6YVP0klulcommfMm+5+w9b
 289Q/XNdQB6WyKs/yuw7DeJ5/bACT2XEAAAA=
X-Change-ID: 20270102-rb532-drop-korina_device-struct-719fb94a8628
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The platform specific device registration code uses a 'korina_dev0_data'
variable using the 'korina_device' structure as its type. However, since
commit af80425e05b2 ("net: korina: Only pass mac address via platform
data") only the 'mac' member of the variable is used as a platform data
for the respective platform device, the other members of the variable are
not used at all.

Since only the MAC address is needed, change the variable to be an array
of unsigned char containing the MAC, and use that directly as the platform
data. Also drop the structure definition, as it is not used by any other
code.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/include/asm/mach-rc32434/rb.h |  6 ------
 arch/mips/rb532/devices.c               | 10 +++++-----
 2 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/arch/mips/include/asm/mach-rc32434/rb.h b/arch/mips/include/asm/mach-rc32434/rb.h
index dd9d4b026e62..41a62d16aec9 100644
--- a/arch/mips/include/asm/mach-rc32434/rb.h
+++ b/arch/mips/include/asm/mach-rc32434/rb.h
@@ -46,12 +46,6 @@ struct dev_reg {
 	u32	timing;
 };
 
-struct korina_device {
-	char *name;
-	unsigned char mac[6];
-	struct net_device *dev;
-};
-
 struct mpmc_device {
 	unsigned char	state;
 	spinlock_t	lock;
diff --git a/arch/mips/rb532/devices.c b/arch/mips/rb532/devices.c
index a6e3dc11298b..4527acf63daf 100644
--- a/arch/mips/rb532/devices.c
+++ b/arch/mips/rb532/devices.c
@@ -8,6 +8,7 @@
 #include <linux/kernel.h>
 #include <linux/export.h>
 #include <linux/hex.h>
+#include <linux/if_ether.h>
 #include <linux/init.h>
 #include <linux/ctype.h>
 #include <linux/string.h>
@@ -91,9 +92,8 @@ static struct resource korina_dev0_res[] = {
 	 }
 };
 
-static struct korina_device korina_dev0_data = {
-	.name = "korina0",
-	.mac = {0xde, 0xca, 0xff, 0xc0, 0xff, 0xee}
+static unsigned char korina_mac_address[ETH_ALEN] = {
+	0xde, 0xca, 0xff, 0xc0, 0xff, 0xee
 };
 
 static struct platform_device korina_dev0 = {
@@ -102,7 +102,7 @@ static struct platform_device korina_dev0 = {
 	.resource = korina_dev0_res,
 	.num_resources = ARRAY_SIZE(korina_dev0_res),
 	.dev = {
-		.platform_data = &korina_dev0_data.mac,
+		.platform_data = korina_mac_address,
 	}
 };
 
@@ -362,7 +362,7 @@ static int __init plat_setup_devices(void)
 static int __init setup_kmac(char *s)
 {
 	printk(KERN_INFO "korina mac = %s\n", s);
-	if (!mac_pton(s, korina_dev0_data.mac))
+	if (!mac_pton(s, korina_mac_address))
 		printk(KERN_ERR "Invalid mac\n");
 	return 1;
 }

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20270102-rb532-drop-korina_device-struct-719fb94a8628

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

