Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395016;
	b=jL9PWqDZe4qRb6Z5wdotm9M1D6T6aPadI0C75SVW2jd23ckd7kfniIPtov1BrDtGjQNx
	 yU3+H2IVg33rkjN7NdRu1J2zGt/WePe59OeRfiJR3dHYGJovgjX+/2gtgkv/AHCIVYJze
	 1cCzh7dWFrcc5GxnYky7I7EASfPGpcuhMeQbS+i+U8BuUi0/M3TPxyJpjk5VnZCWsjq0S
	 bgYq0DPMRxwOFJYQ9sfQ0HEh6/vlNEjnZ00xFxSQDkSpWR1/Q4XeCoFrV4Mh3M7eUi1rG
	 R6mqVj+toGbYnojcY0yp7fNEUFGv4pRUuxi2YglKDR1KbRUH+D1OLsUK0QMBru8es0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395016;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-CMAE-Envelope;
	bh=aoo9mdaOFF4ZOI3gaffGTEAe2ExL0f2bS41OQDQgIiY=;
	b=eEmiUJSUVIioRTWn0Rct+e8+YQ+NZT7/tRA553ZQpLpvWvqPC4Z6ebkRiqu1RN7vlLKV
	 oWLH26dAzhLj2aVlkeSTgoCj4dJ8Z3vKWGNo6np8OTf9qgPnoWrJG7tdEs81e4rMC2TnS
	 awNnP8L34dY1gFXcFFmP+PuYHQA2BhlWMyEyBlVhpkpaUEL4Z6NcbMwqVW/Mz173OXgR3
	 vOSRuD24ekfKqOc1QAA9GX4ED2vMguOYNJ4iiWXg2Xg24dvXmqIribqkumNojzgD5BswG
	 wQ09O7WbOaFQjxYjmfkok83fnC8ZH7jjqOx9DARzruMQ/EQAjNy1fKCkjIEDOQ9Sing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=aMJV9KOf;
	arc=none smtp.remote-ip=62.149.156.131
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC335606A32E
	for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 18:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC335606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=aMJV9KOf
Received: from [192.168.1.237] ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id hsh3xtdhbV5J9hsh4x0D4a; Sun, 27 Dec 2026 19:10:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1798395006; bh=vYKMGoOhOgirfJpXklDtNWc6sas5FyWAaGDA8rPR02c=;
	h=From:Date:Subject:MIME-Version:Content-Type:To;
	b=aMJV9KOf0gMiLLI3zzt24A2nUYDEiC6beW+jjpxqmIiUfRgCEuvpFxZeP9V0zzSQW
	 5VSgRcLx5PD7sPb6LXDF7M7CZVcscqA3t9ikvwScH+POIcMWf7r1d+EjpWPFULiwBG
	 SeSK2nvhY/IrfWbkVdQolleCfgFIwhN6kw78jJMT40S19R2QyO7+oI5gZZ2cEFSbDL
	 D1pnw9TurC+Ifgv+BQPytwLtY8ftfFGm/Fv/epFHbrcHZqSYTYRiyf/XZxJqSBQcma
	 v3OKBkB+XM7/MA8Nwt5jUrIWKI7TsMc8mY1iFIyYT86mIAM4pfFphwomYs+PZEe9WP
	 NL+WWKrd23mKA==
From: Alessio Ferri <alessio.ferri@mythread.it>
Date: Sun, 27 Dec 2026 19:10:07 +0100
Subject: [PATCH v5 3/5] bcma: scan: accept wrapper-less cores on
 wrapper-less backplanes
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
Message-Id: <20261227-bcm6362-wlan-v5-3-4c40ce5a2666@mythread.it>
References: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
In-Reply-To: <20261227-bcm6362-wlan-v5-0-4c40ce5a2666@mythread.it>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <zajec5@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Jonas Gorski <jonas.gorski@gmail.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, 
 Alessio Ferri <alessio.ferri@mythread.it>
X-Mailer: b4 0.14.3
X-CMAE-Envelope: MS4xfDXwNvwYM1+YMjRXdNbL+Q4NolcaliyG2GWkNV40DsgFBvN5HCPqSCp+29XF5IRmBg6i13VKjMR/Hyb9oS5PoacnHWE0D9mFj9fQT81pf0KFWZLO21h6
 xt3/WH5UpbLcGANzMiXKneMZzjk4Eqhrh8HAHpBaqu1OS2O7kGRK5KY1aOeoxadKnOm+ZXjmAs4bHA1FpsETJncKMWUwPK58hgntjZXkMcDKIxnoET5EiXtx
 MG77Gm4Eyb1ssZjdGqdJ7DjpAFBUwC/3FUWU6JJMvXJVzzVFQpUSABXb2P1hQP4RWKteXRbNvAXZCs01DKe9v3jAqq5pisWxFLHBFdnvK/c1lCbF6T9HGCac
 WJCBWXEMg4frfHiydNKgbuyqvyHEIKMJRzRG3MmAg9GO3w0gb1ddX61jal0IL8gRJUrMYrC4l6sP47nC0FfqtIKHFgpovZtw17bO3O9yYyhnzVyef0u0MAXI
 ulBhYNPMnEZBQlxxQw8JDpU7TzbFV11k0KC2+LVOaxj6jk/KFZbjRy8ffMjcsdVPKGvCcUi/2cdmlU/Hpd+tiljNdjgQnDrl7RiXMEbAb5Pi95aSgWQkBchF
 gWvzCJ9J6JIM8V8fa3Ei4DPuoKtJE1gLqoCLGxd4Y+fOHLu43r7Txe96TVKNwgA/687usXQJn8VrpXKvnx6Q7jPZGWSeGGNT/Jnfv9YMUUdKeQ==

The scan drops every component that publishes no master or slave
wrapper in the EROM (NMW = NSW = 0), apart from a few known cores,
because without a wrapper bcma has no agent registers to gate and
crash. Since usually bcma is loaded early, it ends as a loop-crash.

Some backplanes, such as the integrated WLAN of the BCM6362, have
no wrappers on any core. ChipCommon and the 802.11 core are gated
through a SoC-level register block owned by the host driver, whose
aread32/awrite32 ops emulate the agent registers, and core 0x837
needs no gating.

Add a wrapperless flag to struct bcma_bus, set by the host driver
before bcma_init_bus(), and accept these cores without wrappers when
it is set. Other hosts keep rejecting them.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
---
 drivers/bcma/scan.c       | 6 ++++++
 include/linux/bcma/bcma.h | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 983a62ddeebb..ef880b635971 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -318,6 +318,12 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 		case BCMA_CORE_GCI:
 		/* Not used yet: case BCMA_CORE_OOB_ROUTER: */
 			break;
+		case BCMA_CORE_CHIPCOMMON:
+		case BCMA_CORE_80211:
+		case BCMA_CORE_SHIM:
+			if (bus->wrapperless)
+				break;
+			fallthrough;
 		default:
 			bcma_erom_skip_component(bus, eromptr);
 			return -ENXIO;
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 7ab2b21e7238..5dcf877e2872 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -365,6 +365,8 @@ struct bcma_bus {
 
 	/* Backplane registers, EROM included, are big-endian */
 	bool big_endian;
+	/* Cores have no DMP wrappers, the host ops handle agent accesses */
+	bool wrapperless;
 };
 
 static inline u32 bcma_read8(struct bcma_device *core, u16 offset)

-- 
2.56.1

