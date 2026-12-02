Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210451;
	b=T3Wys08eJMvBnfO3b/4ZugujYEWqPkG/9K/L5NN/BW2wM4L2/u9MxIti1hptkNwlV2yt
	 e40zwCscbGPg/EMX6dKA8w7krTnKWM5QT23+UkidTd6qKwPnKYtGXzVIKZb2NPR8PXV0C
	 WvdWgN1Hc7mZzUmu3PuxyrWlORjxF9jO8bYD5iFAi7BKRc9LHXiTgDfMMB6k4rITMAxzm
	 8cOzADoxtyGhouRnOWLL9C0svi3TkJa/FHHqDPmW9t5zy6znMTirkVlpr+OERV2Jn7jYn
	 8HGIJ8rUUsCw7Q44BkzLX2TjQgq1qw8unzXVP2mv9Uvs0A0cV9J9wyn4knqlz/dduYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210451;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:X-Original-From:Received:
	 X-Lms-Return-Path:X-Change-Id:X-Mailer:Content-Transfer-Encoding:Cc:
	 From:Subject:Message-Id:To:Date:Content-Type:X-B4-Tracking;
	bh=FV8o8J3LZIb2rsWPc1/4VA3fA6AnX5MZopC0cI0P/48=;
	b=fgUA1WV/emS976xym8coT71DdRE3SOXAMD1dCjX/t8Sy+Ut9BUBfD7uDk0J2cyss01xb
	 iIB4g5qIiCCo6Ynq+ADKp9pm1wMtlkH+60b0rET0GwJ+/BtvhzxoHUWXmJOYEID1xP4WU
	 vqp48d94eXzgw9tGkxSz6H6LU6+kiCDbpaESKXJ0RuNvcPASAYmVSfzwAvjeuY2fetPhr
	 IWhPJnkoQr7q2SKooM6zJCV+jC9CiT36bSuw3vMPh3CUiFu53CudaTDPtgxInFBB7/dlQ
	 F6tqS93dtKANoqAUOZdnfE//6iyK/JYoifyZq51ifa9ywekRj/zVkJSOZT4POIf4Ihw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cipunited.com;
	spf=pass smtp.mailfrom=oss.cipunited.com;
	dkim=pass header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=HXPgQx4Q;
	arc=none smtp.remote-ip=209.127.231.58
Received: from va-2-58.ptr.blmpb.com (va-2-58.ptr.blmpb.com [209.127.231.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE601606A32A
	for <linux-mips@vger.kernel.org>; Wed,  2 Dec 2026 11:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE601606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cipunited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cipunited.com header.i=@oss.cipunited.com header.a=rsa-sha256 header.s=feishu2303200042 header.b=HXPgQx4Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2303200042; d=oss.cipunited.com; t=1796210443;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=FV8o8J3LZIb2rsWPc1/4VA3fA6AnX5MZopC0cI0P/48=;
 b=HXPgQx4QbNsavrWlvyj9lQmg6jOp2RbxYgnAQyTFAQfZyFImWILjZ5VP5RJemZxlqryY8D
 qGkEh9aWzSzOpJTd3de1UIGQ3xvLjtprB9uCoqcMfCKmeoShWbb7WZsooLDNN9TWqWFd1l
 VFLeR5efstsyePvbfZ37auc67G7VX0nDsumZHQRc9pwS51lhm835CFK/w4yE4Z0Nnr78xD
 awNM+U/RcU2TKABMNsIOpaQANmbbxVB6Xzkis6QsRIjMHqXJIRW4zkqcE+7Dw44yXHs7RC
 +xCekiV9nqmTiJB9IHpLHeyU3VZjDEo+7PE9UUYXQQEsDP51VmPgAAhjQeKZIw==
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Rong Zhang <rongrong@oss.cipunited.com>
Received: from [127.0.1.1] ([1.192.71.178]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 19:20:41 +0800
X-Lms-Return-Path: <lba+26b0fff09+94a8b9+vger.kernel.org+rongrong@oss.cipunited.com>
X-Change-Id: 664fad58-mips-ls7a-wdt-1e614643b33d
X-Mailer: b4 0.17-dev-ce4c1
Content-Transfer-Encoding: 7bit
Cc: "Rong Zhang" <i@rong.moe>, "Yao Zi" <me@ziyao.cc>, 
	"Icenowy Zheng" <uwu@icenowy.me>, <linux-mips@vger.kernel.org>, 
	<linux-watchdog@vger.kernel.org>, <devicetree@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Rong Zhang" <rongrong@oss.cipunited.com>, 
	"Conor Dooley" <conor@kernel.org>
From: "Rong Zhang" <rongrong@oss.cipunited.com>
Subject: [PATCH v4 0/7] MIPS: Loongson64: Add Loongson-7A watchdog support
Message-Id: <20261202-mips-ls7a-wdt-v4-0-4f98cc1fa3ec@oss.cipunited.com>
To: "Keguang Zhang" <keguang.zhang@gmail.com>, 
	"Wim Van Sebroeck" <wim@linux-watchdog.org>, 
	"Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, 
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, 
	"Huacai Chen" <chenhuacai@kernel.org>, 
	"Jiaxun Yang" <jiaxun.yang@flygoat.com>
Date: Wed, 02 Dec 2026 19:19:51 +0800
Content-Type: text/plain; charset=UTF-8
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNwW7CMBAE0F9BPmOUtZO14cR/IA6xvSlblSTKh kCF8u916AVF7XGkmTdPJTQwiTpsnmqgiYW7Nodyu1HxUrcfpDnlrBDLpk6V11fuRX+Jq/U9jRo IocTSBmuTypt+oIYfL+90/s1yC58UxwVZGheWsRu+X4cTLD1lCoMAUKzsCXSh9+hD8BUYQ3jsR HaR+1vLI6Vd7K5q+ZjMu2LXiskK+TokDKZxLv6n2HfFrRWbFUPeN44gYaz+UuZ5/gHO00VJUAE AAA==

The Loongson-7A has a watchdog compatible with the one on Loongson
2K0300. It uses an internal 50MHz clock source of the PCH, which is also
shared among other miscellaneous peripherals in the PCH.

Add a 50MHz fixed-clock node with label "pch_misc_clk" to represent the
miscellaneous clock, and migrate existing miscellaneous peripherals
(namely, ls7a_uart*) to use it rather than clock-frequency.

With that, add "loongson,ls7a-wdt" compatible to dt-bindings and the
corresponding watchdog node to ls7a-pch.dtsi. Afterward, enable
LOONGSON1_WDT in defconfig to make it work by default.

Tested on Loongson-LS3A4000-7A1000-NUC-SE and Lenovo KaiTian M530Z.

Since the series modifies ls7a-pch.dtsi here and there, it also fixes
the weird semi-dec-semi-hex style in ranges and reg properties and add
the missing #address-cells = <0> properties to interrupt-controller
nodes.

Signed-off-by: Rong Zhang <rongrong@oss.cipunited.com>
---
Changes in v4:
- pch_misc_clk: Move `compatible' on top (thanks Yao Zi)
- Link to v3: https://patch.msgid.link/20261117-mips-ls7a-wdt-v3-0-2e88f7e1d6c5@oss.cipunited.com

Changes in v3:
- Do not add #address-cells to the lpc node (thanks Sashiko)
- Strip applied material (rebase on top of watchdog-next)
- Link to v2: https://patch.msgid.link/20261113-mips-ls7a-wdt-v2-0-e8abd6b2f77c@oss.cipunited.com

Changes in v2:
- Add a fixed-clock node to represent the clock source for miscellaneous
  peripherals instead of introducing a new clock-frequency node (thanks
  Guenter Roeck, Conor Dooley)
- With the above change, "loongson,ls7a-wdt" is now compatible with
  "loongson,ls2k0300-wdt" (ditto)
- Replace pre-existing clock-frequency nodes by utilizing the new
  fixed-clock node (thanks Conor Dooley)
  - Suppress warnings in lefi_fixup_fdt_serial() when the UART has a
    clocks node
- Fix weird semi-dec-semi-hex style addresses and ranges (ditto)
  - Also fix pre-existing ones, as their context (clock-frequency) is
    touched by the series due to the previous change
- Rephrase commit messages (ditto)
- Add missing #address-cells to interrupt controllers, as its absence
  causes a flood of warning when verifying my changes
- Link to v1: https://patch.msgid.link/20261110-mips-ls7a-wdt-v1-0-968bb85122e6@oss.cipunited.com

---
Rong Zhang (7):
      MIPS: Loongson64: env: Don't warn if UART has clocks node when fixing up FDT
      MIPS: Loongson64: dts: ls7a-pch: Add missing #address-cells to pic node
      MIPS: Loongson64: dts: ls7a-pch: Use hex in ranges and reg properties
      MIPS: Loongson64: dts: ls7a-pch: Add miscellaneous clock node
      MIPS: Loongson64: dts: ls7a-pch: Bind UART nodes to miscellaneous clock
      MIPS: Loongson64: dts: ls7a-pch: Add watchdog node
      MIPS: loongson3_defconfig: Enable LOONGSON1_WDT by default

 arch/mips/boot/dts/loongson/ls7a-pch.dtsi | 49 +++++++++++++++++-----------
 arch/mips/configs/loongson3_defconfig     | 54 ++++++-------------------------
 arch/mips/loongson64/env.c                |  6 ++++
 3 files changed, 46 insertions(+), 63 deletions(-)
---
base-commit: df146790ce61af674924e65a80b71a98484cfc7a
change-id: 664fad58-mips-ls7a-wdt-1e614643b33d

Thanks,
Rong
