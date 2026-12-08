Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772195;
	b=LqjddanhK5tCS6PE5boLGCk2DMKeQEuitqA62d6If2fYEu/6jA8KX+IRbJlfZRdrkAuE
	 RlHLYV8TDAXk6vRI9O2PCdKHFDI0k9317mVtv0yGVeG2wt3Y0KfILQv8hPdZwn1vcqqNJ
	 MujnjlVXyAB68Nz08tRIjSIGOsaEB+yy+/QoYD92TakT6B0HHg61JYnbutUbDxF0oQyDa
	 D6yTyCEva+F2TJ6EEZrJ2tjOLISqEtWDuMNlJJiy/4+nmlY/CPDxRWUk8sSThDvSYhxEg
	 Qle9SWQdCOxT6vhbQnYoAq4MtHSbx/uvTCc3VE44zRfOX9W2NTZjhu/SuAGKTamSyxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hD+yHwRM/R8H3ac48/+c+58ljphU8TweXgx6F3FuTl4=;
	b=ssCORUz19mqwNGuZA1rHcC9a1ybe5ukk9FzK7hxhbFKcEsp2LTLlr/MqpDH21jEZ6u2p
	 yB8awCGjCYfYXRr9lSHCmdwRp9apKUq9E9xhOUDsP3RsKEIZSz0tzdIxBkrU/xaedHKMW
	 e/SMzQrcPTcDBtYbJClzD/O5hZIXAPqDfomrulvqejZOxQHqmW7hiQP6IIus+vZnYO2mc
	 0b5EcQMa/IT6OJNilJVquMsdDhS3kOcwwK6EiAZhYmfReTmcS5yHT8OajcMfyuXALcx2F
	 mk/dYLvIxa4dACJlHpTEjBmc4bW+9vdk1ekHWrE4fKmxvo12KopZkhQfdnqQtWm5Smg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdK6nsX1;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B7C606A32F
	for <linux-mips@vger.kernel.org>; Tue,  8 Dec 2026 23:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B7C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdK6nsX1
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so80980a91.0
        for <linux-mips@vger.kernel.org>; Tue, 08 Dec 2026 15:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796772194; x=1797376994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hD+yHwRM/R8H3ac48/+c+58ljphU8TweXgx6F3FuTl4=;
        b=UdK6nsX1Yo10qd6CVsAmwub5NMviq0g1KJda3uFHn34bGxptgvl3/VZ9muI2Nljoz5
         Bz51jF91tW0lgOoEgJ/FWvTe7R+A7xZLwqZOG9i38pR/J92WqsP6uqbzSbURxfqbruxV
         jZQiJehDWPTt71Xdl/15WjSHa8dlO9ON2SMU8UAtK8++4ek0+QwacBjRhxxO8JnSv5yM
         f1JVJqKfO0t/P8b1tABa8CuPRiDlzHPDNdMykOdjLgM74G2apUQ+4hTz23Ln90ZuDm7J
         nkQN4wJsxg5Hdt08v2kjQ27lBrOB2A8C68vPDo1+8+dr60KtsAMAa35NPXWwjzM07Ce9
         q2/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772194; x=1797376994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hD+yHwRM/R8H3ac48/+c+58ljphU8TweXgx6F3FuTl4=;
        b=d4qa1bR7fbvlJUsqLQrLmSbc5iZBnRcCtPw3Mp+maOMjKf4R5Y7APqu3y+zrBim/mU
         +PVnJpJc0UhOsb7Cqg9hl/XLXX3eZIf1kj7ca+QdWr/RbzihlvLgJU/5420odvWO9A3Q
         WkveUKlWmXyN8zTMz0VBn8qfLZucGfV4IV1tGakikNK22BKkYsoGsGmVxGAdItuSJe9o
         +b3u8cJ8tdYPKBTGwyySkGmuDK/vcXNCmRrCOhSOxg8MoD1wzOHzxZf6bzBFMqfXNGWk
         KaFXa0Qdu/NnQqyXq0pMcax6V7ccYtnxPRfjTNLBckaC42Bc9KylzOLMi/hUMyZ/mMDT
         2/nw==
X-Forwarded-Encrypted: i=1; AL+hErGyuNMV+ZwQ/Dg+zQtKhlTK6Q5rFjHjSVjoZsuvNb2ajmX6Cuz05GRpZSIqjkTqJ1Cf1+TwQJx11tPA@vger.kernel.org
X-Gm-Message-State: AB4q+uF5GrS2lZkHHxEAtI4/zDlLmg4KPZSfsx5zXtKLAn6hbpaxBHRr
	iM2qw6DwL4lOt4MuOPo4+0Ln+etknQ2iUt9TtcbGLI2gyFyPf0VhgozM
X-Gm-Gg: AZFdTZc1U6B/gTIS/y/tTxWApL6bmPMqw5EtJzmN0wahxEP6nMY2r7Ci/TMLJFGubHu
	Ay+AhVQrMuwS0OCYXBYbR4+YT01fK1gb7/poaY7DYNZGs0hxXQ+1n82lmOc6AY7uBHL9+rpgqrf
	4S3a5QHgsK2FJD7WsZPUUWAQ8KnQDQfSWPhXSJRujcG4weQrEU413VZowo0ch3gslPC1q9E6B4F
	88LIjC4LbIvcd0Z6V3opDCrEg8Gr/OOEot9AMwOyoSq56qf0hCCinBqt85R8N+rBJ740TZ40sis
	y8nUEGCgWCF2Lz1FKsTg1ek6qwfDMwX//XSxs77xStx1WQByUYObzee079M1IGM3BlZPjr53lCz
	9DigOZ3FfvIeEiSmrNwREMYDUcOmrYHpFAIMDlneEgTcNIJyQqWgI9PKX2FLJIq16wNR5IkUhhp
	lMQeiFYh2VGk1cmdjwwKfguayfbYExjEENGa3J3Bcyij8uOG3pUUMlbuekY4gCDT+fYB8WdgLgO
	Nner0jurdRd9zeWljzFSCsH03yH1vWOKPVO6H91yw/kLXIFQyw/OtJt0+zSltXsV+GrEbmLI2mG
	6yXTK3WEX+KSLG6xB+rBK5JpdKZg03LidSsTJksmOQd2q+pd1aMWnzxmjpAosA/Da8k/MvcD8tN
	33nou9YfqErscyukXTVyQ/hRnNrIaQojHarfb6Tykt3S328J5jqcRLLzc/TwC8ENYLzCKv9t+T7
	9OIg==
X-Received: by 2002:a17:90b:55c7:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b86f6dacf7mr1071913a91.27.1796772193884;
        Tue, 08 Dec 2026 15:23:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm218265b3a.5.2026.12.08.15.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:23:13 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Nicolas Thibert <nithibert@gmail.com>
Subject: [PATCH v6 0/7] clk: add a driver for the ath79 PLL controller
Date: Tue,  8 Dec 2026 15:23:02 -0800
Message-ID: <20261208232309.156415-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The clocks of the Atheros/Qualcomm ath79 MIPS SoCs are set up by
arch/mips/ath79/clock.c, a CLK_OF_DECLARE driver that registers every
clock before the driver core is up. This series replaces it with a new
driver in drivers/clk.

Only the reference and CPU clocks are registered early, with
CLK_OF_DECLARE_DRIVER(), because the MIPS timer needs the CPU rate from
plat_time_init(). A platform driver bound to the same node registers the
DDR, AHB, MDIO, UART1 and PCIe clocks. Until it does, the early provider
returns -EPROBE_DEFER for them. clk-mt7621 uses the same scheme.

Patches 1 and 2 move the two remaining non-clock duties out of the arch
clock code, so that it only uses its own registers and the clk API: the
QCA956x timer interrupt workaround, and the reference clock that is
read from the bootstrap pins when the device tree has no rate. Patches 3
and 4 drop ATH79_CLK_END, which is not ABI, from the binding header, and
patch 5 adds the UART1 and PCIe PLL clock IDs. Patch 6 adds the new
driver, and patch 7 removes the old code.

Tested on a TP-Link Archer C7 v2 (QCA9558) with an LLVM build. The CPU,
DDR, AHB and reference rates (960, 800, 266.67 and 40 MHz) match those
of the old code. The serial console, both GMACs, the PCIe PLL with a
QCA9880 behind it, and the WMAC all work, and no devices are left
deferred. The debugfs clk_summary, consumers included, is the same as
with v2, and stays the same when the clock-frequency of the reference
clock node is removed. These results are from v3; v4 only changes the
QCA956x rate calculation and v5 the QCA953x one, which the C7 doesn't
use. v6 was booted on the C7 again: same rates and clk_summary, no
deferred devices, and the PLL and watchdog drivers bound. The other SoCs are
not tested on hardware. For each SoC the rate calculation was compiled
in userspace together with the old code and fed 2 million random
register sets. The results are identical, except where the old code
overflowed 32 bits with register values that no real setup uses, and on
QCA956x, where v4 fixes the upper fractional part of the PLLs.

The series is based on next-20261207, which has commit ee9a78f4e103
("MIPS: ath79: qca953x: use the mean CPU PLL fraction when dithering")
from the MIPS tree. That fix is to arch/mips/ath79/clock.c, which patch
7 removes, so patch 6 carries it over to the new driver.

Changes in v6:
- Make COMMON_CLK_ATH79 impossible to disable on ATH79, so that
  COMPILE_TEST can't build an ath79 kernel without a PLL driver, and
  make it depend on HAS_IOMEM (review feedback).
- Take the early provider down while the platform driver fills in its
  clocks, and register it again, so that no lookup races with the
  update and orphans of the new clocks are reparented (review feedback).
- Register the platform driver at arch_initcall, so that the DDR and
  AHB clocks are there before the drivers that use them probe (review
  feedback). The ath79 watchdog, which got stuck at -EBUSY after a
  deferred probe, is fixed in a separate patch to the watchdog tree.
- Register the reference clock from the bootstrap pins only for an
  available fixed-clock node without a rate, and skip disabled PLL nodes
  (review feedback). A PLL node without the clocks property, which the
  binding has always required, is reported and not handled; the commit
  message of patch 2 now says so.

v5: https://lore.kernel.org/linux-clk/20261207204207.55818-1-rosenp@gmail.com

Changes in v5:
- Rebase on next-20261207.
- Use the mean of the dithered QCA953x CPU PLL fraction in the new
  driver, as commit ee9a78f4e103 now does in the arch code. Not tested
  on QCA953x hardware.

v4: https://lore.kernel.org/all/20261114234222.88337-1-rosenp@gmail.com/

Changes in v4:
- Fix the upper fractional part of the QCA956x PLLs, which the old
  code computed as (hfrac >> 13), always 0, and follow the formula in
  the QCA9563 datasheet. NFRAC[17:5] is not zero at reset, so rates now
  differ from the old code on QCA956x (review feedback). This part tested on
  Archer C7 v4.

v3: https://lore.kernel.org/linux-clk/20261111215729.10683-1-rosenp@gmail.com/

Changes in v3:
- Register the reference clock read from the bootstrap pins as the
  provider of the reference clock node instead of with clkdev, so that
  its other consumers, such as the AR933x UART, find it and fw_devlink
  doesn't hold the platform driver back when the device tree has no
  rate. Drop the clk_get_sys() fallbacks (review feedback).
- Wait for the PCIe PLL update to finish after each write in unprepare
  too (review feedback).
- Add the UART1 and PCIe PLL clock IDs in one patch (review feedback).
- Drop ATH79_CLK_END from the binding header instead of growing it, as
  the number of clocks is not ABI, after moving the old clock code off
  it (review feedback).

v2: https://lore.kernel.org/linux-clk/20261110013646.1582970-1-rosenp@gmail.com/

Changes in v2:
- Post the new driver as one patch, instead of moving
  arch/mips/ath79/clock.c to drivers/clk and cleaning it up over six
  patches (review feedback).
- Register only the reference and CPU clocks with CLK_OF_DECLARE, and
  the others from a platform driver (review feedback).
- Describe the SoCs with match data, and read the CPU, DDR and AHB
  selection of AR934x and later with one function.
- Keep mapping the AR934x SRIF block from its fixed address. It lies
  inside the wireless MAC registers, which ath9k claims, so it can't be
  a reg entry of the PLL node.
- Drop the clkdev registrations, which have no users.

Claude Code (Claude Opus 5.5) was used while preparing this series. It
wrote most of the new driver from the old one, together with the
userspace test of the rate calculation. I reviewed and tested every
change and take responsibility for it.

Rosen Penev (7):
  MIPS: ath79: apply the QCA956x timer workaround in setup
  MIPS: ath79: move the bootstrap reference clock to setup
  MIPS: ath79: stop using ATH79_CLK_END
  dt-bindings: clock: ath79: drop ATH79_CLK_END
  dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
  clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
  MIPS: ath79: remove the old clock code

 MAINTAINERS                           |   8 +
 arch/mips/ath79/Makefile              |   2 +-
 arch/mips/ath79/clock.c               | 688 ---------------------
 arch/mips/ath79/setup.c               | 119 ++++
 drivers/clk/Kconfig                   |  12 +
 drivers/clk/Makefile                  |   1 +
 drivers/clk/clk-ath79.c               | 823 ++++++++++++++++++++++++++
 include/dt-bindings/clock/ath79-clk.h |   4 +-
 8 files changed, 966 insertions(+), 691 deletions(-)
 delete mode 100644 arch/mips/ath79/clock.c
 create mode 100644 drivers/clk/clk-ath79.c


base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
-- 
2.56.1

