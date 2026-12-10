Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914580;
	b=N7aXZ1S47SARcVPzfq1hAvbX6xDXy9M3oaFP31jFGiDgaoNszIdeaMyrMthUTeRrEN/L
	 GCssKtzHVzTkEAWpku2cHOELk0qFOsvjA7wZe5QPhQu9vXg/Q5yoSaajMu40uyl6olvrt
	 8njDrZQb/VAvy8VKvxmWWo2LJjc7axdJOUga9qGnxwqovQWAOfDZ0Y2oU+4PTZo4g0SOT
	 FfUZHvA+MWsXNLgFdF82BIL6Xg5OHYHASVGxhWkYA0u+THImkw1yLfGfX1YjaO4t3T2tv
	 ObrWqvT9fQkFEwyfB7q01iqsqo3D8bwijpW4tQYhBdiXrIRgWIpy1j++HAlK1guFQgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=+02HxWMY13Yxi6Dw4EH9WLFx/4nBp9t1q+n1OuI5GZU=;
	b=Ls1B3ut1BqtZBHg3EeTJ7xIUjQ0xhqe0P3/U9xqBMIag4jx3TBkLCdqG8AT0TWtbn3vI
	 nfse9kuE9OFuCIKFwWTa/nhtyPtHI7v5YOdiz5jQZ2ozNTi7LNX2J6hkQZNkoteAtnRqV
	 lAy0sKotZzNGdD4x1N9z2D6MuNnWUNutWcZYxDfA4Im3um7tu0G0eiv7Ryvq7zfjbb6O2
	 c6p8S5aEZhDx0TSuuPmLYSjFADKJ1E0LbU5dp+BZUr1lYDsuHv7aDnh8qCoYTOpS63h7S
	 uPcbv7CY/ZPUGrajZ+MKsOQPyD6QdsJI4jLUkjR32bVg2fSvmGJqxqnkD6RZfQ4Tkmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtYse4Wr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 200C5606A338;
	Thu, 10 Dec 2026 14:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtYse4Wr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6236C1F00A04;
	Thu, 10 Dec 2026 14:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914579;
	bh=+02HxWMY13Yxi6Dw4EH9WLFx/4nBp9t1q+n1OuI5GZU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UtYse4Wrh7U1OuqAhEEhZhI0n+j+8Uhvraop5TZT7Yq355Z9sVy3WQ9S5XT/U4k7+
	 /PZI8dznMJEL9dEf5Wvb1CHWtRcuSemUPszz2+MzYMcVUkUapPTzEDw20jynhJJxlq
	 XiLpZPFPzpHLWJ8gjgotiz5jjHkWlCGSKr37v9zjeYovDdYMItrocRF8hdt7v4CCcP
	 NKNHrMLsgDU+pjlhNGGAqqwRGrOVP3Lcsd38AkIKEsg7p/RM+a+bamnx+yjjSRmMSH
	 xSMxvGN0q72inn2+OO2upkdBPst7BlOY0ZImoXssqOTXOksirODXJajNpM9Gk8QOu6
	 iAt6deD1Hpvvw==
Date: Thu, 10 Dec 2026 09:56:17 -0500
From: Brian Masney <masneyb@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rosen Penev <rosenp@gmail.com>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, Nicolas Thibert <nithibert@gmail.com>
Subject: Re: [PATCH v6 0/7] clk: add a driver for the ath79 PLL controller
Message-ID: <axq9kcEs0W_YzvEF@x1g10>
References: <20261208232309.156415-1-rosenp@gmail.com>
 <axoGL6B8q5x8Teko@x1g10>
 <CAKxU2N_t+w_R2oCh0bZrd-evK7UYrC9LSuSeKXP1KDedMrNsJg@mail.gmail.com>
 <axpuHB45Zt7yZZoj@alpha.franken.de>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axpuHB45Zt7yZZoj@alpha.franken.de>
User-Agent: Mutt/2.4.3 (2026-10-09)

Hi Thomas,

On Thu, Dec 10, 2026 at 10:17:16AM +0100, Thomas Bogendoerfer wrote:
> On Wed, Dec 09, 2026 at 06:11:46PM -0800, Rosen Penev wrote:
> > On Wed, Dec 9, 2026 at 5:53 PM Brian Masney <masneyb@kernel.org> wrote:
> > > On Tue, Dec 08, 2026 at 03:23:02PM -0800, Rosen Penev wrote:
> > > > The clocks of the Atheros/Qualcomm ath79 MIPS SoCs are set up by
> > > > arch/mips/ath79/clock.c, a CLK_OF_DECLARE driver that registers every
> > > > clock before the driver core is up. This series replaces it with a new
> > > > driver in drivers/clk.
> > > >
> > > > Only the reference and CPU clocks are registered early, with
> > > > CLK_OF_DECLARE_DRIVER(), because the MIPS timer needs the CPU rate from
> > > > plat_time_init(). A platform driver bound to the same node registers the
> > > > DDR, AHB, MDIO, UART1 and PCIe clocks. Until it does, the early provider
> > > > returns -EPROBE_DEFER for them. clk-mt7621 uses the same scheme.
> > > >
> > > > Patches 1 and 2 move the two remaining non-clock duties out of the arch
> > > > clock code, so that it only uses its own registers and the clk API: the
> > > > QCA956x timer interrupt workaround, and the reference clock that is
> > > > read from the bootstrap pins when the device tree has no rate. Patches 3
> > > > and 4 drop ATH79_CLK_END, which is not ABI, from the binding header, and
> > > > patch 5 adds the UART1 and PCIe PLL clock IDs. Patch 6 adds the new
> > > > driver, and patch 7 removes the old code.
> > > >
> > > > Tested on a TP-Link Archer C7 v2 (QCA9558) with an LLVM build. The CPU,
> > > > DDR, AHB and reference rates (960, 800, 266.67 and 40 MHz) match those
> > > > of the old code. The serial console, both GMACs, the PCIe PLL with a
> > > > QCA9880 behind it, and the WMAC all work, and no devices are left
> > > > deferred. The debugfs clk_summary, consumers included, is the same as
> > > > with v2, and stays the same when the clock-frequency of the reference
> > > > clock node is removed. These results are from v3; v4 only changes the
> > > > QCA956x rate calculation and v5 the QCA953x one, which the C7 doesn't
> > > > use. v6 was booted on the C7 again: same rates and clk_summary, no
> > > > deferred devices, and the PLL and watchdog drivers bound. The other SoCs are
> > > > not tested on hardware. For each SoC the rate calculation was compiled
> > > > in userspace together with the old code and fed 2 million random
> > > > register sets. The results are identical, except where the old code
> > > > overflowed 32 bits with register values that no real setup uses, and on
> > > > QCA956x, where v4 fixes the upper fractional part of the PLLs.
> > > >
> > > > The series is based on next-20261207, which has commit ee9a78f4e103
> > > > ("MIPS: ath79: qca953x: use the mean CPU PLL fraction when dithering")
> > > > from the MIPS tree. That fix is to arch/mips/ath79/clock.c, which patch
> > > > 7 removes, so patch 6 carries it over to the new driver.
> > > >
> > > > Changes in v6:
> > > > - Make COMMON_CLK_ATH79 impossible to disable on ATH79, so that
> > > >   COMPILE_TEST can't build an ath79 kernel without a PLL driver, and
> > > >   make it depend on HAS_IOMEM (review feedback).
> > > > - Take the early provider down while the platform driver fills in its
> > > >   clocks, and register it again, so that no lookup races with the
> > > >   update and orphans of the new clocks are reparented (review feedback).
> > > > - Register the platform driver at arch_initcall, so that the DDR and
> > > >   AHB clocks are there before the drivers that use them probe (review
> > > >   feedback). The ath79 watchdog, which got stuck at -EBUSY after a
> > > >   deferred probe, is fixed in a separate patch to the watchdog tree.
> > > > - Register the reference clock from the bootstrap pins only for an
> > > >   available fixed-clock node without a rate, and skip disabled PLL nodes
> > > >   (review feedback). A PLL node without the clocks property, which the
> > > >   binding has always required, is reported and not handled; the commit
> > > >   message of patch 2 now says so.
> > > >
> > > > v5: https://lore.kernel.org/linux-clk/20261207204207.55818-1-rosenp@gmail.com
> > > >
> > > > Changes in v5:
> > > > - Rebase on next-20261207.
> > > > - Use the mean of the dithered QCA953x CPU PLL fraction in the new
> > > >   driver, as commit ee9a78f4e103 now does in the arch code. Not tested
> > > >   on QCA953x hardware.
> > > >
> > > > v4: https://lore.kernel.org/all/20261114234222.88337-1-rosenp@gmail.com/
> > > >
> > > > Changes in v4:
> > > > - Fix the upper fractional part of the QCA956x PLLs, which the old
> > > >   code computed as (hfrac >> 13), always 0, and follow the formula in
> > > >   the QCA9563 datasheet. NFRAC[17:5] is not zero at reset, so rates now
> > > >   differ from the old code on QCA956x (review feedback). This part tested on
> > > >   Archer C7 v4.
> > > >
> > > > v3: https://lore.kernel.org/linux-clk/20261111215729.10683-1-rosenp@gmail.com/
> > > >
> > > > Changes in v3:
> > > > - Register the reference clock read from the bootstrap pins as the
> > > >   provider of the reference clock node instead of with clkdev, so that
> > > >   its other consumers, such as the AR933x UART, find it and fw_devlink
> > > >   doesn't hold the platform driver back when the device tree has no
> > > >   rate. Drop the clk_get_sys() fallbacks (review feedback).
> > > > - Wait for the PCIe PLL update to finish after each write in unprepare
> > > >   too (review feedback).
> > > > - Add the UART1 and PCIe PLL clock IDs in one patch (review feedback).
> > > > - Drop ATH79_CLK_END from the binding header instead of growing it, as
> > > >   the number of clocks is not ABI, after moving the old clock code off
> > > >   it (review feedback).
> > > >
> > > > v2: https://lore.kernel.org/linux-clk/20261110013646.1582970-1-rosenp@gmail.com/
> > > >
> > > > Changes in v2:
> > > > - Post the new driver as one patch, instead of moving
> > > >   arch/mips/ath79/clock.c to drivers/clk and cleaning it up over six
> > > >   patches (review feedback).
> > > > - Register only the reference and CPU clocks with CLK_OF_DECLARE, and
> > > >   the others from a platform driver (review feedback).
> > > > - Describe the SoCs with match data, and read the CPU, DDR and AHB
> > > >   selection of AR934x and later with one function.
> > > > - Keep mapping the AR934x SRIF block from its fixed address. It lies
> > > >   inside the wireless MAC registers, which ath9k claims, so it can't be
> > > >   a reg entry of the PLL node.
> > > > - Drop the clkdev registrations, which have no users.
> > > >
> > > > Claude Code (Claude Opus 5.5) was used while preparing this series. It
> > > > wrote most of the new driver from the old one, together with the
> > > > userspace test of the rate calculation. I reviewed and tested every
> > > > change and take responsibility for it.
> > > >
> > > > Rosen Penev (7):
> > > >   MIPS: ath79: apply the QCA956x timer workaround in setup
> > > >   MIPS: ath79: move the bootstrap reference clock to setup
> > > >   MIPS: ath79: stop using ATH79_CLK_END
> > > >   dt-bindings: clock: ath79: drop ATH79_CLK_END
> > > >   dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
> > > >   clk: add a driver for the Atheros/Qualcomm ath79 PLL controller
> > > >   MIPS: ath79: remove the old clock code
> > > >
> > > >  MAINTAINERS                           |   8 +
> > > >  arch/mips/ath79/Makefile              |   2 +-
> > > >  arch/mips/ath79/clock.c               | 688 ---------------------
> > > >  arch/mips/ath79/setup.c               | 119 ++++
> > > >  drivers/clk/Kconfig                   |  12 +
> > > >  drivers/clk/Makefile                  |   1 +
> > > >  drivers/clk/clk-ath79.c               | 823 ++++++++++++++++++++++++++
> > > >  include/dt-bindings/clock/ath79-clk.h |   4 +-
> > > >  8 files changed, 966 insertions(+), 691 deletions(-)
> > > >  delete mode 100644 arch/mips/ath79/clock.c
> > > >  create mode 100644 drivers/clk/clk-ath79.c
> > > >
> > > >
> > > > base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
> > >
> > > This series doesn't apply to my tree, and I don't know which tree the
> > > commit 065bc586f60ad077f3887e9d1ebf3b8b9600aecf is from.
> > linux-next
> > Turns out, it doesn't apply to clk-next since it's missing a commit
> > from arch/mips . I'll just include it in the new driver.
> 
> having the same patch in two trees doesn't sound like a way forward.
> 
> As this series also touches arch/mips merging via mips-next might be
> the better option.
> 
> Brian, if you are ok with that, I need your Acked-bys for the clk parts.

Yes, once the clock driver is cleaned up, I can provide an Acked-by so
it can go through the MIPS tree.

Brian
