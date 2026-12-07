Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676136;
	b=FLoYOXlpBGiVbdHWA4hjmTh4RzWHAi0p/kuWsMEGOfYXC7zeQUeLMRctatDQNlV3JTsn
	 I14TCRr53BOMWOIpcJfxFfAZygAlSZr/6g7Ln6VxjqC8GMOLqHzbImqoB4hnZ+MDBtzAk
	 b6fbFckLailr3+DNjkk9PV4eN+xD7wosyAHpKCqSRmAIpRZeqj92tJ63WS9qznFZDkIPS
	 q4CThzFKibnFPiWItfSxH+17Emcs/qk9rm6Kx1MFTuWKQgFRd5l4chDKVD6YPuA5nX+0y
	 kNQ/zp39H7dwcAYn80ehP2oIrbd90NTozPOwO0xu3bHfUYMfjxZTKBUvB2pMW2qgKBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yg/lECzAHr22usjgr0gH6OU8M8b0u46bUn8o8V/OVZo=;
	b=EAClrrVc5vdAMnwyyGvPJKPyYUyTdMaPYwwHA7LTj4wZ2ulkqE8oLpFVK62LX+aKMm6w
	 H3lGDRxVSh+DuxDafY0YWdHX8rHEh6lYZs+KO/sfCkqDJxek5tzjxkWJHVa9G4/pWeD/9
	 tVOH6wiE8C4Zt6RwYAV+wDnh9q9gJoiUcRR6vdQp7lxAgV+8ukGTZA+Bak1aodepR49s7
	 26LFfaHicrOTbQgFPbwJea9iXhBhh5//hEPEIyfL23900M47Nnz+iOqz9YzJwlHtIelBs
	 NZGpIiWm52VWgHz2BUcvVhGTug8uT7Qd5gmDOzFE1kyomqXJ39oEd96towZW8cGq8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM1YkfoE;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08EC606A6B1
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 20:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08EC606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM1YkfoE
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f066274caeso21615095ad.2
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 12:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676132; x=1797280932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yg/lECzAHr22usjgr0gH6OU8M8b0u46bUn8o8V/OVZo=;
        b=uM1YkfoEgsWchix+JK7v6xqcBufTK2/+HwmVtzd3YdUtToTru8jK4/l+5ZpohWeRsg
         SLB/wlsJkBUR94NR1e9T0MKGHZG7ZkqjBFJTMuq1G1CPuIfwadF5siCebwVwoE9gAx0V
         opyahmVGX0yFsxD/ezvV9F0R9wrlrpU6acM6spghYcK7QNtmponuHtzvEcZyfEAYMq1I
         lx/UM/xx5VL+EkrrOkbPcumrh0pvWsgiqAUb4SzUKgUOa2YBPDk8Av3A2lOrl4zblpA4
         2iiG2zBhfIJN9fzCID9eAea1zVHu+tp0cBK1G378PNn8QZseyP9fEI/6WSdUkZ8PGHUW
         cr7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676132; x=1797280932;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yg/lECzAHr22usjgr0gH6OU8M8b0u46bUn8o8V/OVZo=;
        b=NiuVT7+xehDwoMOssm3wi4TecBpKIeyQuZ1wy0b/mkmA+o1ia9D0wbZOs3ONKjqfxM
         Rd9MYy8N72Gjof7uqvV8C/IL978987mzNEhBDbloG+AJy717HYa5fVoiGyF5IQmG0RGd
         6KAAJBtwp+gK719DPHvbWdfZYr1UxnJYcDoRzoW5SHByYhytk0KDHoZ/WeHTWN72j6ls
         2DcLCgLMetWnGe4hAdiMWq1QNBu3TGrVylmZGP1g7xe4XAVvm3QgoARaZ/+4zkr5o9cJ
         m49dlfsx/yi4i6/PI3/HjUEMg3SHZQBsXyiUkat/snSh7HJ3PIFHyaM8+0K6sCldT+2K
         fqvA==
X-Forwarded-Encrypted: i=1; AL+hErEX9qmbbnF2rYV6H0rFiasK/2myeHzjTe3g03sNEsXpl1Fn7M+5LGY3Y8WRTCg/ahj1GHlPM9wR1bLt@vger.kernel.org
X-Gm-Message-State: AB4q+uGus5DCAV1uemZ7agSX8Yz4/LTg9t2UlG/ovk83N5xTnsrB//fq
	THuXcwEeaATKDtDuInqIJp/7D5F1SUXi1DlMcTMNBcrLeqdUuKM1NhPn
X-Gm-Gg: AZFdTZez91kJ2O/eDbG27q4hPzvzBzwVF3zqTkfLAX2N6tAcfC7xUviJkDwev7ZOFIi
	BPLmTI0K4QtDRCMSdU41PHlCVV+c60mtBfVQCquGXeFwS50WsKQ7Au0/XFyDrF7ZblxSE7sqn3y
	wRnV5gstZShWzDzE5i+hvNYk44Ilek84bC8beRm8DiW1uZMjEtIkXjMQqdP1lGxm0QMDqOwXznM
	ChbEhtNRGncC8gYpMj8nlTwhRVwpqJA1sVYys6pISlk8D79sNNiLmpqJ1TUvAFIRW6vSydGdf90
	X+oriit1dIIXgDa5j+FUB+NMK4GszuuqHfqEOPuO0jqz/DgobywbNlJ/cS9UM/4XkNvKqsJ6MXh
	0NqxazLHyUGM8VGH/yNEk/rdh3Gx5Ul6XCaKMOtoacq8qnNEHIdCJPkvnHrHz8+L1U7I43Yl/X5
	sGm5NlP52IX7ROJJjMVd559obQjDyGPYGMEiTzjSw2pbOYE8uGZWU1sUd+dLrrl6as45r9mvOT7
	MrocraN2KPjV2fXlUbMCxqs+TfJfEQLdbjdeeZDCOcVkQoxYt2yN6fTmvnbMwEoOgSlu3n9th4v
	tXrGJpGs3qfK3cZ3ij9tWn1P0CCRS9j/eFOAtv9Db14NLVJPEPTe2/0ZSFLnasM9dW9/hc3ln5R
	9wUZNRP1M5+2ypTKyCa2Ih9GQdbycwJVoNNkjPH1zvaNHMthmD8fYCVvKP9Whd3x0e2fDdoXW7J
	gzYg==
X-Received: by 2002:a17:902:ef01:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f1ba275078mr117415085ad.62.1796676132043;
        Mon, 07 Dec 2026 12:42:12 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:11 -0800 (PST)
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
Subject: [PATCH v5 0/7] clk: add a driver for the ath79 PLL controller
Date: Mon,  7 Dec 2026 12:42:00 -0800
Message-ID: <20261207204207.55818-1-rosenp@gmail.com>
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
use. The other SoCs are
not tested on hardware. For each SoC the rate calculation was compiled
in userspace together with the old code and fed 2 million random
register sets. The results are identical, except where the old code
overflowed 32 bits with register values that no real setup uses, and on
QCA956x, where v4 fixes the upper fractional part of the PLLs.

The series is based on next-20261207, which has commit ee9a78f4e103
("MIPS: ath79: qca953x: use the mean CPU PLL fraction when dithering")
from the MIPS tree. That fix is to arch/mips/ath79/clock.c, which patch
7 removes, so patch 6 carries it over to the new driver.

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
 arch/mips/ath79/clock.c               | 688 ----------------------
 arch/mips/ath79/setup.c               | 107 ++++
 drivers/clk/Kconfig                   |  12 +
 drivers/clk/Makefile                  |   1 +
 drivers/clk/clk-ath79.c               | 805 ++++++++++++++++++++++++++
 include/dt-bindings/clock/ath79-clk.h |   4 +-
 8 files changed, 936 insertions(+), 691 deletions(-)
 delete mode 100644 arch/mips/ath79/clock.c
 create mode 100644 drivers/clk/clk-ath79.c


base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
-- 
2.56.1

