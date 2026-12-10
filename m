Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933833;
	b=aBAO51vGqMkqLF4CuE+DiJ5UkofwE4s1QDUJiWtjyq8KRjQ69oq32NAWFA8hF11Ivil1
	 lZgtarlNRUzbYuzQcAONwWApdxUBZ9CFtmCcMCtsQ7k7IRQgtPSix6dEU3qEO52QQsxZi
	 kVsU09wVb+vHxtXBkapSevKMAzgda0UlU/fiPDAThtHG6YW42Ugm7icbnOBjo+G/mMfiv
	 g44zMWFWsrEf8jcQ3EtmvrLh1j3AZL4Cxm05Nea+qn+gosp/NuBuOfNrhVVFY8p1oiSnS
	 0sN9n0IxtUKbeH+IZq3LorMRdEchi3Ah3THnwmnlv5viJFBxXfZgUttv1lVJs7WF5bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bzQXM0wV9ofrEM71Qj5dzlQvzUhG9nXQp4abTb5n1Ac=;
	b=zZkOLjuVqZSzFEc0rOIawOze20Yiijxi/CR111PrM73pHSdwLojvzzz03OoSYtjsRFEo
	 vW/7rsZZw6Gri/lregm5DOqsZyI0SrpWPgQn5Yh9ij6LtlLEGSU/tK3YBDp+0qWIbiSf5
	 qtigb2Wg8Mh43Kjg/8AMa6RDF4RRT4UP/zjlyc+bKgYS24oLybDExkAiymx5/rGk9T2Nx
	 4ELHu2UNQQn3BP6/5cfdEUfIwELbjRqx34lVbBajksxX6Zw2WhaWUw5I1isePIyApEBDz
	 q82y3JEHhtNw5x1V7uVP+t9O/FSPCAr9CHRY3iRtXeCoersGmMrFA1QxI+jkK0Y6JKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kaOAin/o";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D85606A32D
	for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 20:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D85606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kaOAin/o
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so409274c88.1
        for <linux-mips@vger.kernel.org>; Thu, 10 Dec 2026 12:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933832; x=1797538632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzQXM0wV9ofrEM71Qj5dzlQvzUhG9nXQp4abTb5n1Ac=;
        b=kaOAin/oQo/IxR32vUM3M9Pwts0EJ2YNetH0oEoOp568W9vNrESp3OPHK0RHweyRgh
         QYp4tR5KDviH2slbK213t/9ReKDjXN18i4fo5fKmDf5A0JyEQW3To3q0LyK/02W3KrBx
         VkAvo73BoWq45Y6sPes/OWVC6MYeXzMiV64ieC5lCREDTnxckJTecxMALeX1swrmZect
         hUKkRRH7byc19w5ONaLqLxK32EMTs/OjLGH7xD+vv0Mm0u5zMg89vNy/uzPxhkklmD7b
         4s4JXqBj+X30AfTiCRK4yXHIeSLxWQYF2keo5FjgVZru5jo/CsEAPZyO0SjMpN71GDms
         vysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933832; x=1797538632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzQXM0wV9ofrEM71Qj5dzlQvzUhG9nXQp4abTb5n1Ac=;
        b=B5irhlylFWbKuGz3S6KcMsX7iL3eMxIp7JSwNl36bh6MmiHL7cUk/Lvh3gGygI1Yj4
         VCeWPa8AVcMR2+oncrcsjsJyPesBS8rbFWuoXEQen0g8bCFf99MGQscpv0ddJo1h61Nc
         xJei00stNKTo2M/KqyP8R5Rg9UEpDLCmmAfAfF7A5xOyJALN6rTBqHUEPrIWyrXa21hP
         xIh8lYe0ntBx7FGU4vlJfC9bgNgiZ13BYf/C4HiD1OEoRm7QUjFCMXusGzEpDskj0qbg
         +0vo+kzNQFGolzznVclWlD4qKPDkK4SD3t5WOXYe5BFDnUpRd8smnsuCnbXlyJSLBGbC
         BjUA==
X-Forwarded-Encrypted: i=1; AL+hErF/pH7muRM0CJHUEchpRp3XeGa/lVWUEK0KaY5IYXv6wIe0ceV755xyy+jvrc2vWFyOQVR1ve5F7aE4@vger.kernel.org
X-Gm-Message-State: APuU4Z8LYZz8A0aJSJsCaUGGrg+FqQc8dxgwpbcIOMhT4oRBpxZIfKQ7
	I4jID7ZXHtnEpSdDSHDfpk8GHPZUDyX6Cx3wi9BqniGfdntM8LAo6p8O
X-Gm-Gg: AZFdTZdbAVzrfNU5xtdvn5W8uDahf48jaHtoMJuCSZMxM30Hn8JprnEuNp67HAIjChK
	3u9GAKThdk2bI7cGHgby/FL8oOWenYfhKHrCdhlh4ISvwUSeayuTTStuPtmmeTw/Yw/kp+1x0aO
	pp/XEvQCqr7PWcjXfHrx0DbrwzGmPpgU5GjnCAHk52qz4+9Dm1c7JhYCiL8d71WwJAawKuxhrAv
	IsCf3b4gJPyjbI0MxWu/gNeEc/mMSbYlM6bZXnmM+Xuo0uYGOtSVAqgh+0PPaPD7CqumRmNls4b
	QPzUQ9TIgHZLJ1EH+htsYBTkn4qDiHTRdBDrADTsseLutMA91y5royUBzJn5Ap70SWnvU42Hcxt
	mzPL/3bo266PqWrjolpNr+S00RNHHC5x0xJlyrjrACEvss8gFV+VWLh95uj2hVqU2Lw6f1eui5l
	1EF3MKHLguW1fX6S1FX954QdFOZDmXB/wBl9b0H4Hr+MJzPfLHKlJSzZNK3SO52SU2u6Dtn8CtQ
	JF1MMeVO/CibNCuzy5kET+7yjr0ZBcxwNt8pOA/WT/iuKco1/y3+U2pFjqy5M4pJwSyDZ8Hkt6g
	dqigdkuhScHWrkug/F+Bq7wbioLqtr2mpm2mWuShqQAM8rlBGDyFGjxDIQK17xnRxISdzXVFTf5
	NjLMU0x8aH+UhfZKGzO8w9uRVRFa96FZpAFglVm0QYJpl5KKlb0TYezs0FO+6BEVvG0yL+jvNDJ
	t13Q==
X-Received: by 2002:a05:701a:cc62:20b0:1b2:6eef:3f32 with SMTP id a92af1059eb24-1b614e06fb0mr538155c88.37.1796933831887;
        Thu, 10 Dec 2026 12:17:11 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:11 -0800 (PST)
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
Subject: [PATCH v7 0/7] clk: add a driver for the ath79 PLL controller
Date: Thu, 10 Dec 2026 12:16:41 -0800
Message-ID: <20261210201648.76083-1-rosenp@gmail.com>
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
returns -EPROBE_DEFER for them. clk-mt7621 uses the same scheme. The
CPU, DDR and AHB clocks read their rates back from the PLL registers in
recalc_rate, with the reference clock as their parent.

Patches 1 and 2 move the two remaining non-clock duties out of the arch
clock code, so that it only uses its own registers and the clk API: the
QCA956x timer interrupt workaround, and the reference clock that is read
from the bootstrap pins when the device tree has no rate. Patches 3 and
4 drop ATH79_CLK_END, which is not ABI, from the binding header, and
patch 5 adds the UART1 and PCIe PLL clock IDs. Patch 6 adds the new
driver, and patch 7 removes the old code.

The AHB clock now comes from a platform driver, so its users can see
-EPROBE_DEFER. ath79_wdt used to fail every probe after a deferred one
with -EBUSY; that is fixed by commit 77b43f77df61 ("watchdog: ath79_wdt:
convert to the watchdog core"), which is in linux-next.

Tested on a TP-Link Archer C7 v2 (QCA9558) with an LLVM build. The CPU,
DDR, AHB and reference rates (960, 800, 266.67 and 40 MHz) match those
of the old code. The serial console, both GMACs, the PCIe PLL with a
QCA9880 behind it, and the WMAC all work, and no devices are left
deferred. The debugfs clk_summary, consumers included, is the same as
with v2, and stays the same when the clock-frequency of the reference
clock node is removed. These results are from v3; v4 only changes the
QCA956x rate calculation and v5 the QCA953x one, which the C7 doesn't
use. v6 was booted on the C7 again: same rates and clk_summary, no
deferred devices, and the PLL and watchdog drivers bound. v7, which
reworks the driver, was booted on the C7 too: same rates, no deferred
devices, Ethernet, ath9k and ath10k work, and the watchdog resets the
board on time. The clk_summary now has pll_ref between ref and the PLL
clocks, and pcie shows 100 MHz instead of 0. The other SoCs are not tested on hardware. For each
SoC the rate calculation was compiled in userspace together with the old
code and fed 2 million random register sets. The results are identical,
except where the old code overflowed 32 bits with register values that
no real setup uses, and on QCA956x, where v4 fixes the upper fractional
part of the PLLs.

The series is based on mips-next, as it is to go through the MIPS tree.
mips-next has commit ee9a78f4e103 ("MIPS: ath79: qca953x: use the mean
CPU PLL fraction when dithering"), which changes arch/mips/ath79/clock.c;
patch 6 carries the fix over to the new driver and patch 7 removes the
file. The series also merges cleanly with clk-next. Patch 6 adds a clk
driver and needs an ack from the clk maintainers.

Changes in v7:
- Rebase on mips-next instead of linux-next, as the series is to go
  through the MIPS tree.
- Follow the clk review guidelines (review feedback): register the CPU,
  DDR and AHB clocks with a recalc_rate op that reads the PLL registers,
  instead of fixed rates computed at registration. Take the reference
  clock from the "ref" input through parent_hws of a 1:1 "pll_ref"
  clock, instead of of_clk_get_by_name() and __clk_get_hw(). A zero
  divider gives a rate of 0 instead of failing the registration. Give
  the PCIe PLL the reference clock as its parent and a rate of 100 MHz,
  and explain why it is CLK_IGNORE_UNUSED. The registers are now mapped
  once, by the early setup, and kept.
- Point out the ath79_wdt fix for deferred clock lookups, now in
  linux-next (review feedback).
- Don't force synchronous probing of the platform driver (review
  feedback). It is registered at arch_initcall, before the drivers that
  use its clocks, and probes synchronously unless driver_async_probe=
  asks otherwise; and since the ath79_wdt fix, those drivers cope
  with -EPROBE_DEFER anyway.
- Restore the PCIe PLL register when a prepare times out, and count an
  update in progress as not prepared (review feedback).

v6: https://lore.kernel.org/linux-clk/20261208232309.156415-1-rosenp@gmail.com/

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
- Restore Krzysztof's Acked-by on patches 4 and 5, which are unchanged
  since v4 and lost it in v5 by mistake.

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
 arch/mips/ath79/clock.c               | 688 --------------------
 arch/mips/ath79/setup.c               | 119 ++++
 drivers/clk/Kconfig                   |  12 +
 drivers/clk/Makefile                  |   1 +
 drivers/clk/clk-ath79.c               | 866 ++++++++++++++++++++++++++
 include/dt-bindings/clock/ath79-clk.h |   4 +-
 8 files changed, 1009 insertions(+), 691 deletions(-)
 delete mode 100644 arch/mips/ath79/clock.c
 create mode 100644 drivers/clk/clk-ath79.c


base-commit: da9099470a6f50142bdeecec6cd8922e58286fa3
-- 
2.56.1

