Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026165;
	b=bAnqSBmG8ti6qE3PoKXrhAnO8C3dOUpibz5OTLuut3nzey90rUygugHKYsIGl/hO3B0s
	 iqPXwI8+rgA4drZ7iaupsmKCqHWnPCtHHyoGp+WtgXWAxxLWnB1nZ5dVUKvqxgeee7yKF
	 kXJlmUJjd44HZHkkGXbWFmhQ9oqLlMDoTT7ITwNNBo7hyewjuChBA/qKU22Fy3BexxDqb
	 4S2XDTAeRq67EQYIreYWKL9ukB7xF+6/ItRaZHmmU5VN4KhSYm30P76iC10LPi0+jSnZd
	 zB8LcRnSJ3t6H4ARaq3UDIF2h4IosxC1XMS5S1/DGEJaN/p4ONFiZSyMQyhSOB1LJAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Dy/Uo2i2PCIoK4ecgTz6fQHxI3ppGwVgF48o7aK32wU=;
	b=XQFih0S9fB7HFTPffvdM5XPbzqbunkNS49sot52gZbkh7duwrb0TqBOzkrPRRv9+T+Rd
	 6s+mTHwh4yP27z+bTbmdIEORWE6IjVHmhc87m9c7c+o61hP4n8HU5Xit5u7PdW3ROQ7JH
	 iGeapwKnay8KB4TQwgTLVgoHqvZBcqj00tNsyfBuh1kR56bwM7KHpok6EHhHGFv63Eqcm
	 ddRp+59UnDUw1/1cifvLRg1xvwaYkiXn0nxPS77ABFgVAN8uS+aO+Q2qI4aFtYP9573Sy
	 T8mDyNltlCqgEVtTBB5XItV8ZgYZ5wut3k7xLsc6gE5m2JDGKQaMsGpcj5sCoNT78lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/n05rja";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022B1606A680
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 21:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 022B1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/n05rja
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso1963977c88.0
        for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 13:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026164; x=1797630964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dy/Uo2i2PCIoK4ecgTz6fQHxI3ppGwVgF48o7aK32wU=;
        b=N/n05rjaqnWTGZlsyjMRM7wTzd1O7QzsjQEBi+CLMmQYCIqYHiDfRN02AVhcndKAvc
         M/Vg7iwS8uFPJerKeWcFpMjildavbnnSPjQsoo+3ICcEa2v9ZQGOmKhxTwMsBJc+/5PI
         aJh8D6SvVHEmHcjK4kCbU9V4F3/dK+qU7sybmQIUEaVSZHNrGkL8VOBW4/zFmbEE+cXQ
         Aev8zW4UPFN2XHCo435QjDQ3I3Qi3RfUvqCKEyHcUcqDXGQwKmFHwgaTPClV2HDRkcvl
         tBdYP55MflgdXaG7mUoDsVF0VISPtBn6GmNn3q06lqdJVBpQZrdy31yvTQSDzrIKfzJ9
         L9Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026164; x=1797630964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dy/Uo2i2PCIoK4ecgTz6fQHxI3ppGwVgF48o7aK32wU=;
        b=va/x+ihTXq2H7GGZGFlmZySNg1H+VtzEorxvDK6XtivbSJIdP1UGrE+AOqSSsmstf9
         uF1hGMi6XkLWaIhbLAPVJqFwYV+p2nqDCR4nSJ2AgxV9AlrhsA+q1RSH8hzoMaOYhK8z
         wvZsdE5hDlUQnCFmkVWNwf/3xZ2oH/Gu9mxsXjgPcyBob7fNnIItwapQiPio+Zg1Iq0C
         7X0xJzTEDfCXj24wDhnhpLA40rHI7KH9LRP9stJtPwihTPVjvPbakfBRoQP5v+7KE+3K
         EnazyVuoeD8sxwk/OsOq0NC3aWJYJmYmJjuYTtFkXZA408zB4no2Ebr8yEsWE0JtbMWX
         O57g==
X-Gm-Message-State: AB4q+uFIVl2xiJ1ZnZlybD3g1HS4J2nfuuxl9wzB1D/7BYiSX7rfn5l9
	PwEO+wTNssm8fxxza0M81Bo25c+aJbl/yw2Klg6aLyBIt47JUYGthjMActEscw==
X-Gm-Gg: AZFdTZczNHRcfZbVXiAlzyHl8G66Tvt1epB4fDWpAvHtJGmDd8108QLUJ9H8VjHrHWk
	bDOWtMt0GtaEMOHV/5/ZMzgioqBPqZKUmokSYeGw3GOoSKHhgiF6Pz9Ij4hCA4QbZEcnDoJPzDt
	5vZsPWy+y1ekUZ7QkRkucbbEeFgEdBKMlriLJjPfx9ZlRWsGOu3UPgAP9jwsqKoi79KsH6mS/rn
	OyqhhDTxXsla8+qot+/PdJLOtjXR8pKhifXWurpvyE0He3QMht3KV+t7T1XEtlRP/u2LXj4dnB8
	BBa7C2zJLN4vGXk0mQIpqzmXnD++xohEX1fkTKHYj/PMaiTK78J1zVLot9xTJfnjsFv1jN6F3jT
	BZ6FlmyIeach8laMZzYC6fPLhmsSU6nSHwqn5JwRMX3zLX+gTDPxAzrZGdSIkXomVU2iqe78eYB
	z2MqUxxuG6mN1w2qDmmHc3vYwM54Bwen/SZ7XSwzx2FBZ6DjWgCdADzvbTN9BTK1uxm2eKskJBu
	6N3/WIHWxAWXBnfncHWz1NGMpRN8zg7FqrS32H01mkuzozsJY7puT3TaUvj5ocaMR+MUQLyUXsS
	5L5RLq8K
X-Received: by 2002:a05:7300:7c0d:b0:375:50d9:474e with SMTP id 5a478bee46e88-389f61e2d1cmr53474eec.4.1797026164117;
        Fri, 11 Dec 2026 13:56:04 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f3986562sm1327180eec.22.2026.12.11.13.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:56:03 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: [PATCH] MIPS: Cobalt: Make cobalt_board_id __ro_after_init
Date: Fri, 11 Dec 2026 13:55:59 -0800
Message-ID: <20261211215601.3401308-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Past the PCI fixup, nothing ever writes to cobalt_board_id, therefore
make it read-only past init.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/pci/fixup-cobalt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/pci/fixup-cobalt.c b/arch/mips/pci/fixup-cobalt.c
index 00206ff52988..80bfcdf89233 100644
--- a/arch/mips/pci/fixup-cobalt.c
+++ b/arch/mips/pci/fixup-cobalt.c
@@ -141,7 +141,7 @@ static void qube_raq_galileo_fixup(struct pci_dev *dev)
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_MARVELL, PCI_DEVICE_ID_MARVELL_GT64111,
 	 qube_raq_galileo_fixup);
 
-int cobalt_board_id;
+int cobalt_board_id __ro_after_init;
 
 static void qube_raq_via_board_id_fixup(struct pci_dev *dev)
 {
-- 
2.53.0

