Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210453;
	b=FtiTYjWNwr0RZxDzmg1JyQ8a1NakQznvnFeMtaiZIqVBH1RxHhlqTcqvbT43jB8bvqaZ
	 ZSVP9j8Ja9g5zDjekDUZZO2Pl9XElaz+VMppDtk+NNjxQ7F2DyLzfKn/J2MrENBobUc/Z
	 WSi5LWEySmBTn1TbussaRBlO7wVmIXU74kpFCJ7Rve7fQ9RjtXkguHw5JWDQ/6ASAL2O6
	 CiDOSdx4OYOF5iqXdY9RqQjNmzEaw+hsPgwiuYz/SG/7GDnZZjJWOJyT+cELClSQArJq8
	 cV14tlkGRU2OGn3bfzOtZ/kkmjr/oYqBa3aTyE+z0CoslomWWT5+80XToMbe36mKOFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210453;
	h=DMARC-Filter:DKIM-Signature:Cc:X-Original-From:In-Reply-To:Received:
	 Content-Type:X-Mailer:From:Message-Id:X-Lms-Return-Path:
	 Content-Transfer-Encoding:To:Subject:Mime-Version:References:Date;
	bh=haS4pNMIbV0FeZB0f+udav1mKC4zCxBB23/t2ZQ+5w0=;
	b=xq9iTvlwvzOYOyJsAcRVzhFJDuYMtFyMBSTWQ3NHX/gW6q9JLrbL/rzyywutVg2qn6fF
	 evy8ndp8OxoSOKY+85/AHBl4d5PYLJfKcnEo2OZPW1CQGD6YGpeiPqJdT7tlRACxh714l
	 c440Y23NQh9pvkWNR7neephwPOgntVlaIZAoYRN6IWz+DUJwADtfLZ6U1RGBLEh1BfaCg
	 Rv5TcN2Hz9C97w38nms7piVfm6+LCSUNaBr1LREGNGbFnyEcYgKQpU6QBHNyB7zUxHiuX
	 Z/ZlgN9z3tShGYOeGqGJt3/xxaTda5cotzyZZWTdtXEshJCBtmfqRPAdzxIsss2Y3hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=lgJI89U9;
	arc=none smtp.remote-ip=209.127.231.41
Received: from va-2-41.ptr.blmpb.com (va-2-41.ptr.blmpb.com [209.127.231.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FE8606A6A5
	for <linux-mips@vger.kernel.org>; Wed,  2 Dec 2026 11:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FE8606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=lgJI89U9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796210448;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=haS4pNMIbV0FeZB0f+udav1mKC4zCxBB23/t2ZQ+5w0=;
 b=lgJI89U9+TUxUNbUYXdVsChB+sRIpA152jjdZDBukxV6yX4i6UV4ueJGz/dFw/0MbPGgnO
 NaLsqeeWkgli63G5+zWGqfFUUkRzgvTS8SrvmmGZPrNaYZRWoa0FrVsw89us2ZTcx9QCKU
 btghTSDpQ4dr/dyrfxC8i8/LnFeJpjiff3QLS38//veTXYa5jGs0vSpTztmB4otmwXlvaz
 iWckWq/Sbktl7BiWFbHp1rfvGhU73SKQMIZh6lluLAd8IR2L9vLUI9P8Ww9wxk9ji5PbF5
 S+IgEMo236PPNlXCn1mPjILBkwxVKuUA7NhF6JqlLEBoFalmWfHr64NiR0lWfw==
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, <linux-mips@vger.kernel.org>, 
	<linux-watchdog@vger.kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Rong Zhang" <rongrong@oss.cipunited.com>
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
In-Reply-To: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
Received: from [127.0.1.1] ([1.192.71.178]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 19:20:45 +0800
Content-Type: text/plain; charset=UTF-8
X-Mailer: b4 0.17-dev-ce4c1
From: "Rong Zhang" <rongrong@oss.cipunited.com>
Message-Id: <20261202-mips-ls7a-wdt-v4-2-4f98cc1fa3ec@oss.cipunited.com>
X-Lms-Return-Path: <lba+26b0fff0e+63cc74+vger.kernel.org+rongrong@oss.cipunited.com>
Content-Transfer-Encoding: 7bit
To: "Keguang Zhang" <keguang.zhang@gmail.com>, 
	"Wim Van Sebroeck" <wim@linux-watchdog.org>, 
	"Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Huacai Chen" <chenhuacai@kernel.org>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>
Subject: [PATCH v4 2/7] MIPS: Loongson64: dts: ls7a-pch: Add missing #address-cells to pic node
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
Date: Wed, 02 Dec 2026 19:19:53 +0800

The pic node of Loongson-7A lacks an #address-cells property, causing a
lot of dtc warnings about them falling back to 0.

Add the missing #address-cells = <0> property.

Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
---
This series will modify ls7a-pch.dtsi here and there, so I fix the
pre-existing warnings to make me more comfortable.
---
 arch/mips/boot/dts/loongson/ls7a-pch.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
index f304f99946f1..71d4c882d3f6 100644
--- a/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
+++ b/arch/mips/boot/dts/loongson/ls7a-pch.dtsi
@@ -17,6 +17,7 @@ pic: interrupt-controller@10000000 {
 			interrupt-parent = <&htvec>;
 			loongson,pic-base-vec = <0>;
 			#interrupt-cells = <2>;
+			#address-cells = <0>;
 		};
 
 		lpc: interrupt-controller@10002000 {

-- 
2.55.0
