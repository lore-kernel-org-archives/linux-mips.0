Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987958;
	b=0NN4X06PNhXDq0tSyFNZhwXORZrWrZ8ahaHRP4aoG9jkI3dB3VpD1AzJiK/izsr/8ZHh
	 LKyRZsN+njQ9ItIsXnG4vcglN/KojG1ZZ4fiaXf15kd2tGTvrap+5SHMCAfXIoqi/Zrhg
	 kRu+oyF9MJX/kbdegqJvdvbTbf1Avdt8awbNns9KY8HYmaJh/kdnI5+Ve0Z70hd1pvs9F
	 vJ/306Drkceaq+O5wXCped1tFcrg5QeoyKpWJ+kGdv5eGyoGYvHQDg7qT3ebAX6ZsxTT+
	 UdHpcnSQiHyiJQJdUTZtrqsaPDZSmZU2Dzjs6JCKA9WioriVEwtscdrbtep20AG2S3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987958;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2Lmo6fQ4NKG1XbAV5fUdEwQkgXzkEM42y6ohIm1Ilrg=;
	b=B+tmHWTtUNPeBcvD/NnFgJH37y8c/dh3abCfS8PWKLgEbJdYSZ0uUPe4yL3VLj7KpAu/
	 j3D0ByU346J/PRoiCeSY6jojI3Mj0RRUxlXtBpoU9KVFCTBVK4rWJRqj/LzKo8ZxKo6Qd
	 Nyk56wNBwxkptmnNhplFNHIQj9WgY4qhmLKXjbnmfwMtmaFn5UeEq0dQRWmdO1NaBv292
	 BU8riWZVNZeOeODssk+MHs9fiBXlg/Bt+yOuUo60y6M5+LI6HPF2QB2QrUhVO8rsnLtM3
	 btQkJARAsEXBO6Ooq7yQa0BWePYuBO5AphZvwcVGJ2EAHF8lejJFxx0G2mbFFcjju/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68D1606A698;
	Fri, 11 Dec 2026 11:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68D1606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id D3032100456; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 976ADC0E24; Fri, 11 Dec 2026 11:47:23 +0100 (CET)
Date: Fri, 11 Dec 2026 11:47:23 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: joseph@telaak.dev
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Burton <paulburton@kernel.org>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>, linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v3 0/5] MIPS: Add support for the Siflower SF19A2890
Message-ID: <axvUuymNFq7C2FXH@alpha.franken.de>
References: <20261126-sf19a2890-mips-v3-0-1f808d38ab37@telaak.dev>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-sf19a2890-mips-v3-0-1f808d38ab37@telaak.dev>

On Thu, Nov 26, 2026 at 02:21:28PM -0500, Joseph Telaak via B4 Relay wrote:
> This series adds basic support for the Siflower SF19A2890, a MIPS
> interAptiv SoC (two cores, two VPEs each) for home routers, and for the
> GL.iNet GL-SFT1200 ("Opal") travel router built on it. It boots to a
> shell on the PL011 console with all four CPUs up.
> 
> Patches 1 and 3 are Chuanhong Guo's patch from January 2025 [1], rebased
> and split in two: patch 1 adds MACH_SIFLOWER_MIPS, patch 3 the kmalloc.h
> override. Jiaxun asked then why it does not use MIPS_GENERIC. It does:
> MACH_SIFLOWER_MIPS selects MIPS_GENERIC and MACH_GENERIC_CORE and boots
> through arch/mips/generic, the way MACH_REALTEK_RTL and MACH_INGENIC_SOC
> do. What it avoids is MIPS_GENERIC_KERNEL, which selects
> MIPS_L1_CACHE_SHIFT_7 and takes ARCH_DMA_MINALIGN 128 from
> mach-generic/kmalloc.h, so that with DMA_NONCOHERENT no kmalloc cache
> below 128 bytes exists. The interAptiv's L1 and L2 lines are 32 bytes
> (the boot log reports both).
> 
> On a GL-SFT1200 (128 MB) booted to an idle initramfs, 62 s after boot:
> 
>                                        MemFree   Slab   kmalloc-128 objs
>   this series (MACH_SIFLOWER_MIPS)     107444    4832   1497
>   MIPS_GENERIC_KERNEL                  106442    5252   5538
>   MIPS_GENERIC_KERNEL, DMA_MINALIGN 32 107660    4732   1497
> 
> (kB, means of two boots.) So the whole difference, about 1 MB, comes
> from the 128-byte kmalloc alignment; the larger L1_CACHE_SHIFT costs
> nothing measurable. If the generic kernel sized its kmalloc alignment
> from the probed cache lines at run time, as arm64 does, this board could
> use MIPS_GENERIC_KERNEL, and I can send that change in place of a
> platform of its own if you prefer.
> 
> The SoC's clock controller has a driver of its own, sent to the clk
> tree [2]. Its drivers depend on MACH_SIFLOWER_MIPS, so the clk series
> carries patch 1 of this series as its own patch 1, unchanged, and
> whichever of the MIPS and clk trees takes it first can put it on an
> immutable branch for the other. Thomas, would you ack it there, or
> take it and provide the branch?
> 
> Until that driver is merged, the dtsi describes the clock rates the
> bootloader programs with fixed clocks; a later patch replaces them. The
> pin controller, GPIO, USB PHY, DWC2 and GMAC drivers go to their own
> trees.
> 
> Patch 2 adds a MAINTAINERS entry for the SoC. Its "N: sf19a2890" also
> matches the SoC's drivers in other trees, which add entries of their
> own.
> 
> Tested on a GL-SFT1200, booted from U-Boot over TFTP: the initramfs
> shell on ttyAMA0; four CPUs, with CPUs 1-3 taken offline and back
> online; the GIC timer within 0.06 s of a reference clock over 298 s; and
> the UART divisors U-Boot programs (IBRD 0x43, FBRD 0x34), which confirm
> the 125 MHz UART clock in the device tree.
> 
> [1] https://lore.kernel.org/r/20250120015254.124447-1-gch981213@gmail.com
> [2] https://lore.kernel.org/r/20261125-sf19a2890-sysm-v6-0-181875c10682@telaak.dev
> 
> ---
> Changes in v3:
> - Split Chuanhong's patch: MACH_SIFLOWER_MIPS first, as the clk series
>   carries it, and the kmalloc.h override in patch 3 (Brian, on the clk
>   series).
> - Lengthen the MACH_SIFLOWER_MIPS help.
> - Put the platform patch first and the bindings and MAINTAINERS entry
>   second; the kmalloc.h patch adds its F: line.
> - Collect Conor's Acked-by on the bindings.
> - Link to v2: https://patch.msgid.link/20261111-sf19a2890-mips-v2-0-36730fa4f5a6@telaak.dev
> 
> Changes in v2:
> - Write my note on Chuanhong's patch as a list.
> - Drop drivers/gpio/gpio-siflower.c from the MAINTAINERS entry; the GPIO
>   series now adds an entry of its own (Conor).
> - Use the current SPDX identifiers in the new files.
> - Order the dtsi's nodes and properties as dt-check-style --mode=strict
>   expects, with a blank line before status.
> - Link to v1: https://patch.msgid.link/20261104-sf19a2890-mips-v1-0-eae80820af68@telaak.dev
> 
> ---
> Chuanhong Guo (2):
>       MIPS: Add support for Siflower MIPS SoCs
>       MIPS: siflower: Override the kmalloc alignment
> 
> Joseph Telaak (3):
>       dt-bindings: mips: Add Siflower SF19A2890 based boards
>       MIPS: dts: Add Siflower SF19A2890 and GL.iNet GL-SFT1200
>       MIPS: configs: Add sf19a2890_defconfig
> 
>  .../devicetree/bindings/mips/siflower.yaml         | 26 ++++++
>  MAINTAINERS                                        | 10 +++
>  arch/mips/Kconfig                                  | 33 ++++++++
>  arch/mips/boot/dts/Makefile                        |  1 +
>  arch/mips/boot/dts/siflower/Makefile               |  2 +
>  .../dts/siflower/sf19a2890-glinet-gl-sft1200.dts   | 27 ++++++
>  arch/mips/boot/dts/siflower/sf19a2890.dtsi         | 97 ++++++++++++++++++++++
>  arch/mips/configs/sf19a2890_defconfig              | 15 ++++
>  arch/mips/generic/Platform                         |  1 +
>  arch/mips/include/asm/mach-siflower/kmalloc.h      |  9 ++
>  10 files changed, 221 insertions(+)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261102-sf19a2890-mips-ab72d99af797

series applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
