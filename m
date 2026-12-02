Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210458;
	b=rJFwcDdl9hiNZZhrcPXneY7IPiMOF0/HODJ0M/WWS6ZIsjFxXqy8dOUsNeemRdnLCAgc
	 baT6RWOoHliUph7DmtSGbGyhgbUniQWRFCti6C2jnOC8x5IylF/iZ4ffPMLUTNagjCSQZ
	 U/CWBmLm6lfJ+83+ULc/gHwjVua9kz+T/quuPpouV3qPXK43PRLhOMk+FrJtBDaZ7oIr2
	 ttudcz6n+k+y57VJuoGcbErmhwg0yYsT7kUDanhQqzNiHP3AaBkxwF/aReeTBKJ2vRddO
	 yZFvwd13NFGQIYovt3hzDwRYc7vbxtyv0hqqSNEJZQ+yewf0sTSz3QOpOs8N7hI8AdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210458;
	h=DMARC-Filter:DKIM-Signature:Received:References:In-Reply-To:X-Mailer:
	 X-Lms-Return-Path:Message-Id:Cc:Subject:Date:Mime-Version:
	 Content-Type:To:Content-Transfer-Encoding:X-Original-From:From;
	bh=mtwwajPpqg/zxcqtDguf1Ns1Knn2F2De5uB/L6qRdD4=;
	b=i0jn/Fz9j7FIKsIOcfaJMS6fFT5S9AkjCNdOWIAbdtYWNobOh/snzc3OmBG2u7fby/N5
	 OsA6R/qy/maVgmxqhUClfTWPGrA2CePsXIHF9qPsMUrkByqBZ97o6pLCf88rRMx3emS+j
	 ge/oSbpSNJretNSkapDPzaIMsE6ue45OLRRmtmlZkz5sWcj6kf6XquDN3vUe3uBxC42UH
	 /L15mP33THTg1sF1arlrxM+aY1Lt7ydLZODFb9WsFk1kzuir4R/S8KZM0rhKnuVS0aeWY
	 NF/eZHB1SOHMaddCKz97oqEcOfxc5URU+u+mLsN0JovpcUmeFm7UBdN8g14ZBJlWvog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=cbhwNIXa;
	arc=none smtp.remote-ip=209.127.231.20
Received: from va-2-20.ptr.blmpb.com (va-2-20.ptr.blmpb.com [209.127.231.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6718606A33C
	for <linux-mips@vger.kernel.org>; Wed,  2 Dec 2026 11:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6718606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=cbhwNIXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796210453;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=mtwwajPpqg/zxcqtDguf1Ns1Knn2F2De5uB/L6qRdD4=;
 b=cbhwNIXaZ7mtFYsJ18THCDYCTibJYnDMD1ZEiw7ybumqnM2iWcNwO8EygETJv1xHlYqlwV
 AfVygErD+7J4QhBy72Q8yE3zYloB1byzdpWdv7sOw0l8pLoYDeiyAHAmd3dgKDJwXCKPa/
 kx+Ow88OMatnrtz7ZqED6FU8DrF44Gof294sdD5e/QmIy16V5tAZZoDKNL8xeERHL+TKgF
 oJuNUCbLdSTbC7xEiLuRDB0pi5XxcPzPnv6dGFHvscG95G1pXiIeJv7WbqtnPLIlcOu2Ul
 rFZMbUfPtwR9V5VmImwpciL9QVTvra2tG4LUiitgPhp/PTwqsvBgOLd+RQKiVA==
Received: from [127.0.1.1] ([1.192.71.178]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 19:20:49 +0800
References: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
In-Reply-To: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
X-Mailer: b4 0.17-dev-ce4c1
X-Lms-Return-Path: <lba+26b0fff13+888c2c+vger.kernel.org+rongrong@oss.cipunited.com>
Message-Id: <20261202-mips-ls7a-wdt-v4-4-4f98cc1fa3ec@oss.cipunited.com>
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, <linux-mips@vger.kernel.org>, 
	<linux-watchdog@vger.kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Rong Zhang" <rongrong@oss.cipunited.com>
Subject: [PATCH v4 4/7] MIPS: Loongson64: dts: ls7a-pch: Add miscellaneous clock node
Date: Wed, 02 Dec 2026 19:19:55 +0800
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Keguang Zhang" <keguang.zhang@gmail.com>, 
	"Wim Van Sebroeck" <wim@linux-watchdog.org>, 
	"Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Huacai Chen" <chenhuacai@kernel.org>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
From: "Rong Zhang" <rongrong@oss.cipunited.com>

The Loongson-7A has an internal clock source for miscellaneous
peripherals. The clock source is nonconfigurable and has a fixed 50MHz
clock frequency.

Add a 50MHz fixed-clock node with label "pch_misc_clk" to represent it.

Reviewed-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
---
Changes in v4:
- Move `compatible' on top (thanks Yao Zi)
---
 arch/mips/boot/dts/loongson/ls7a-pch.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
index 1a0484fa2a96..1369f4f65a93 100644
--- a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
+++ b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
@@ -1,6 +1,12 @@
 // SPDX-License-Identifier: GPL-2.0
 
 / {
+	pch_misc_clk: clock-50000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <50000000>;
+	};
+
 	pch: bus@10000000 {
 		compatible = "simple-bus";
 		#address-cells = <2>;

-- 
2.55.0
