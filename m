Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643617;
	b=Ur6KchDWGo2teaK+JlE7khTAh0e+K0qdtb7Ef1qNoxNlNKPsqvUIY/7yMG5+ovcKRUfV
	 EeRnNxr0GdWrR1sLGRzOIs9xOhgrG3LM9R897lqbNREzmy8MS4UdVV8Jr1xsDYCp0xOO0
	 i7PMhhLdecHjWN6U4vONrwe8+x92/Xl4EBDR8ClEQZ6/Us4/pt/dQIGDXir/9eITrZyso
	 oannfgQZeYWIa6K5FFFOQ8oYVRDxegwNZbUD3wyzDnoTSopzW4RPAULN5JsMIjqC8K/dE
	 8dQgfpi1ZdTdwmfrmc21xzRuZG2adK2tzCZbCkRlyOu74SRbNWad7wvobKb9IkBduxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nlo3aMUTYUtlSRAzSRZXo+QbL7rQYfieUL/M2GNuTA4=;
	b=nFS3TqxVlfnuGMu5GHrl8UvldFA/S5ylFx4wNAUsJX2bKpYtugOwB2axpP3EYi0ndy0s
	 tqO0uDiqGbEUeOztb60Sfw/ls/B8xg/Zp+YfTNdEOngdX4Npw9Pk0aH9todASOIUb/vEd
	 uKM9lnxoAK5+AyrSHLzQyT5HAsyGxsGN+bRqGyDEnTHavLvrJTlQsTnInlh6tt35vQHDt
	 cneXcjXfk9ggi6QpjHLOEm+AZNfBv+/1DERW7VV6GX6Xc6q2A8kfFxEZkTo+3CsrdpOgJ
	 D89G3JThWvax+DimV4w3XGiFoBf9sQMLCGc7QBL3n/ApGN1LCGSrIeSE1te4UebzoEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kfjzT/01";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A13606A696;
	Mon,  7 Dec 2026 11:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfjzT/01
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CAC51F00AC8;
	Mon,  7 Dec 2026 11:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643617;
	bh=Nlo3aMUTYUtlSRAzSRZXo+QbL7rQYfieUL/M2GNuTA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kfjzT/01BxGoRZJ3ZmzF33FRqDJiBx9hdBWbMyKC00UaPPuwCYpagyIuy74oD5KVz
	 k161TFih+mcBaW6MImmAll44qVSldHMkhkKwTPrgQ+jRYx1KLx580reGIOiJ5ocECN
	 JjLrnLkDDfUzwpD5D/ab5xTb0ZHLQbtvikj2DpfFFpQbX5AEXUHFhy/YAthIcniheS
	 u8zhQzEm3P6xA4vvVCp11E3wsUTPWWQ/sTOhO7GNqiASQg5+aXUQCloy7Sfn8lsMcZ
	 wVhWuTgRCR4iAUXgxkRMufbL4VKlE9GFemVqVJAQPq15RdUgYDFYCPw1uKjuzHJMPG
	 oyeOutYI+NC0A==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 13/30] MIPS: ip27_defconfig: enable the IOC3 MFD, its cell drivers and tg3
Date: Mon,  7 Dec 2026 12:39:27 +0100
Message-ID: <39294b17ea2ca313748813e584277d3016554fea.1796598827.git.kaloz@kernel.org>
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

CONFIG_SGI_MFD_IOC3 was unset, leaving the MFD core out of the built
kernel and the existing CONFIG_SGI_IOC3_ETH=y line unsatisfiable, since
that driver depends on it. Enable it with the 8250 and PS/2 cell
drivers, and enable tg3, which drives the Tezro's Gigabit Ethernet.

On IP27 the IOC3 sits behind a Bridge whose probe defers until its
1-wire PROM is readable, so also enable the SGI 1-wire master and the
DS250x slave.

Fixes: 0ce5ebd24d25 ("mfd: ioc3: Add driver for SGI IOC3 chip")
Fixes: 5dc76a96e95a ("MIPS: PCI: use information from 1-wire PROM for IOC3 detection")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/configs/ip27_defconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/mips/configs/ip27_defconfig b/arch/mips/configs/ip27_defconfig
index ac885ff5b712..4c8abe4611b8 100644
--- a/arch/mips/configs/ip27_defconfig
+++ b/arch/mips/configs/ip27_defconfig
@@ -140,6 +140,7 @@ CONFIG_ATL2=m
 CONFIG_ATL1E=m
 CONFIG_ATL1C=m
 CONFIG_B44=m
+CONFIG_TIGON3=y
 CONFIG_BNX2X=m
 CONFIG_ENIC=m
 CONFIG_BE2NET=m
@@ -219,6 +220,7 @@ CONFIG_RTL8180=m
 CONFIG_WL1251=m
 CONFIG_WL12XX=m
 # CONFIG_INPUT is not set
+CONFIG_SERIO_SGI_IOC3=m
 CONFIG_SERIO_LIBPS2=m
 CONFIG_SERIO_RAW=m
 CONFIG_SERIO_ALTERA_PS2=m
@@ -229,6 +231,7 @@ CONFIG_SERIAL_8250_CONSOLE=y
 CONFIG_SERIAL_8250_EXTENDED=y
 CONFIG_SERIAL_8250_MANY_PORTS=y
 CONFIG_SERIAL_8250_SHARE_IRQ=y
+CONFIG_SERIAL_8250_IOC3=y
 CONFIG_HW_RANDOM_TIMERIOMEM=m
 CONFIG_I2C_CHARDEV=m
 CONFIG_I2C_ALI1535=m
@@ -250,6 +253,9 @@ CONFIG_I2C_PCA_PLATFORM=m
 CONFIG_I2C_SIMTEC=m
 CONFIG_I2C_TAOS_EVM=m
 CONFIG_I2C_STUB=m
+CONFIG_W1=y
+CONFIG_W1_MASTER_SGI=y
+CONFIG_W1_SLAVE_DS250X=y
 # CONFIG_HWMON is not set
 CONFIG_THERMAL=y
 # CONFIG_VGA_ARB is not set
@@ -260,6 +266,7 @@ CONFIG_LEDS_TRIGGER_TIMER=m
 CONFIG_LEDS_TRIGGER_HEARTBEAT=m
 CONFIG_LEDS_TRIGGER_BACKLIGHT=m
 CONFIG_LEDS_TRIGGER_DEFAULT_ON=m
+CONFIG_SGI_MFD_IOC3=y
 CONFIG_RTC_CLASS=y
 CONFIG_RTC_DRV_M48T35=y
 CONFIG_UIO=y
-- 
2.47.3

