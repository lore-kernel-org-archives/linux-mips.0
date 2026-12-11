Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987958;
	b=e27jrProd87tW0V9CmnukI8ooiqw2GrRGdVvvPZMb7rUTWNIZyKXjpDGbiFFXzCPWbn/
	 FkV3yU6T5zSQ7EuPBI+lJllMI4eTu1E+ZXWrAUq5agE38ng7fJI1uf9INIFOHqijqsGGJ
	 6tmR5V0yZoiIt0mxBQCLO1GNNvHasNwym2BMQmLbstYT6U/l8bom8pEtplKGK6aRzaPh4
	 yMRCsIV0RES+7xOLGI2BSLblnpu/cyxcwpEHfMUJ7k9skhTuKd078OPUWSm4nbuF+3ESz
	 YUuTSdyYd+VlSg3TciP28EHcvxlu2BNN294wyEW5Pytgu7gLuJ5vD0I6hGJwi9+5m1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987958;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=68FuBteQ4lQVuFGNGkZjbaU5wzE6zd7wBOGhSgbHU9w=;
	b=VNsXgIx8gYB5NFj5e4mp+5RoTKAjvq0cSR/1skNZZE/ED9cBW9Luc5Tagb0JMmhOKbgs
	 w+zmvPmXsk4egp+Ta9ADNM3WmNUavtlWyGLdIZC+f8c2caDjEYc2qILlf7RSk2B+1XUzT
	 eBYlF3W2SXTS0etDDXfMm6KqpmCxm+FMzFox521JuzAQ5pdGcrfQxCHNdqI/uED2OLW/K
	 it76awF1jVG9a6yvKhu7vfmVYsPPt1+cwBs5lQ7nVO7nVrgWxYvlM9kKdRHJxsrnFZ9a6
	 wXqXVKZPWO9qwJjJtA3S2owTteq5rPas52jhzE2hq7b+IdqDfbMBe1Sj53X61oVW4bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC2C606A69F;
	Fri, 11 Dec 2026 11:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC2C606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id D6EB2100454; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 21AC1C07CF; Fri, 11 Dec 2026 11:46:47 +0100 (CET)
Date: Fri, 11 Dec 2026 11:46:47 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Paul Cercueil <paul@crapouillou.net>,
	Paul Burton <paulburton@kernel.org>,
	=?utf-8?B?5ZGo55Cw5p2wLA==?= Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	David Heidelberg <david@ixit.cz>, Paul Boddie <paul@boddie.org.uk>,
	" Maciej W . Rozycki " <macro@orcam.me.uk>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Danilo Krummrich <dakr@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	letux-kernel@openphoenux.org
Subject: Re: [PATCH v3 0/8] MIPS: Ingenic: Add XBurst / XBurst II
 infrastructure and improve overall Ingenic SoC support
Message-ID: <axvUl8mtnPGQoc4n@alpha.franken.de>
References: <cover.1795886445.git.hns@goldelico.com>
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
In-Reply-To: <cover.1795886445.git.hns@goldelico.com>

On Sat, Nov 28, 2026 at 06:20:37PM +0100, H. Nikolaus Schaller wrote:
> PATCH V3 2026-11-28 18:20:45:
> The series updates the Ingenic platform support to allow clean transitions
> between bootloader-provided Device Trees and built-in fallbacks. It provides
> the foundational Kconfig, PRID, and CPU-probe blocks required for newer 
> Ingenic/Lumissil hardware generations (X1600, X2000, X2600) and adds JZ4730
> for completeness.
> 
> Changes since V2:
> - Simplify BUILTIN_DTB help text.
> - Keep the verified single Fixes trailer and stable Cc in patch 3.
> - Set CPU_XBURST2 in the XBurst II CPU probe case.
> - Drop the undefined MACH_X1500 and MACH_X2100 selections.
> - Clarify the origin of X2000 Kconfig definitions without attributing
>   unsupported co-development.
> - Drop the platform load-address patch from v2; the addresses are not
>   established as universal for the different bootloader setups.
> 
> Testing of v3:
> The updated series has been successfully merged into the Letux kernel
> based on v7.4-rc4 and compile-tested.
> Runtime testing on JZ4780 (CI20), X1600 (LX16) and X2000 (LX20)
> showed no observed regressions.
> The X2600 (LX26) boots into userspace but still exhibits stability
> issues. These are being investigated separately and are outside the
> intended scope of this series. Regression-free operation on X2600
> has not yet been established.
> Testing focused on a universal Ingenic kernel using a bootloader-provided
> Device Tree, with the following configuration:
> 
>     CONFIG_MIPS_GENERIC=y
>     CONFIG_MACH_GENERIC_CORE=y
>     # CONFIG_MIPS_GENERIC_KERNEL is not set
>     # CONFIG_BMIPS_GENERIC is not set
>     CONFIG_MACH_INGENIC_GENERIC=y
>     CONFIG_INGENIC_GENERIC_BOARD=y
>     # CONFIG_BUILTIN_DTB is not set
>     CONFIG_MIPS_NO_APPENDED_DTB=y
>     # CONFIG_MIPS_ELF_APPENDED_DTB is not set
>     # CONFIG_MIPS_RAW_APPENDED_DTB is not set
>     # CONFIG_MIPS_CMDLINE_FROM_DTB is not set
>     CONFIG_MIPS_CMDLINE_DTB_EXTEND=y
> 
> Not all combinations of built-in DTB, appended DTB and generic kernel
> configuration have been tested.
> 
> Review acknowledgments:
> - Paul Cercueil suggested making BUILTIN_DTB selectable and reviewed
>   the Fixes trailers, DT bindings, Kconfig selections and attribution.
> - Olivier Louvignes contributed more analysis of XBurst PRID values
>   and raised the X1600 writecombine configuration question.
> - Hunter Laux suggested checking Config1.C2 for MXU support and
>   reported a separate X2600 eretnc issue which is not covered here
>   because it is not directly related.
> - The kernel test robot reported the build issue addressed by the
>   CPU_XBURST2 type patch.
> - The series was reviewed for consistency and commit messages/notes
>   improved using ChatGPT.
> 
> PATCH V2 2026-11-12 09:10:31:
> Changes to V1
> - allow user selection of BUILTIN_DTB (suggested by Paul Cercueil <paul@crapouillou.net>)
> - added the CPU_XBURTS2 type here to solve an issue reported by kernel test robot
> - removed PRID_IMP_XBURST2_R2 and merged into single commit
> - reviewed all PRID_IMP with data sheets and programming manuals
> - added full x2600 and jz4730 definition for completeness
> - added platform makefile and load address for X1600, X2000, X2600
> 
> PATCH V1 2026-10-25 20:20:55:
> The series updates the Ingenic platform support to allow clean transitions
> between bootloader-provided Device Trees and built-in fallbacks. It provides
> the foundational Kconfig, PRID, and CPU-probe blocks required for newer 
> Ingenic/Lumissil hardware generations (X1600, X2000, X2600).
> 
> The first patch corrects an inverted Kconfig condition regarding appended 
> and built-in DTBs. This fix is necessary to allow configurations where 
> the kernel relies entirely on a Device Tree provided dynamically by the 
> bootloader instead of forcing a built-in fallback.
> 
> The remaining patches implement CPU-probe initialization, correct PRID 
> mappings (including vendor-kernel values for the Ingenic A1 SoC), 
> platform load addresses, Kconfig updates, and generic board match updates.
> 
> Structure of the series:
> 1. MIPS: Ingenic: Fix inverted MIPS_NO_APPENDED_DTB logic in Kconfig
> 2. MIPS: Ingenic: Add and update PRIDs for XBurst II R0 and R2
> 3. MIPS: Ingenic: Expand Kconfig for X1600, X2000, and X2600 SoCs
> 4. MIPS: Ingenic: Add cpu-probe setup for XBurst and XBurst II R2
> 5. MIPS: generic: Add MACH_INGENIC type and compatible for X1600
> 6. MIPS: Ingenic: Add Platform makefile for X1600 and X2000
> 
> Testing:
> The series has been compile-tested for generic Ingenic targets. PRID 
> values for jz4780, x1600, X2000, X2600 were verified on real hardware 
> (CI20, LX16, LX20 and LX26 boards respectively).
> 
> Please review and consider for inclusion.
> 
> 
> H. Nikolaus Schaller (7):
>   MIPS: Kconfig: Allow user selection of BUILTIN_DTB with description
>   MIPS: Ingenic: Configure CONFIG_BUILTIN_DTB=y for Ingenic based
>     devices
>   MIPS: Ingenic: Do not force BUILTIN_DTB in Kconfig
>   MIPS: Ingenic: Update Ingenic XBurst implementation IDs
>   MIPS: generic: Add MACH_INGENIC type and compatible for X1600 and
>     X2600
>   MIPS: Ingenic: Expand Kconfig for X1600, X2000, and X2600 SoCs
>   MIPS: Ingenic: Expand Kconfig by MACH_JZ4730
> 
> 周琰杰 (Zhou Yanjie) (1):
>   MIPS: Ingenic: Add a new CPU_XBURST2 type
> 
>  arch/mips/Kconfig                      | 16 ++++++++--
>  arch/mips/configs/ci20_defconfig       |  1 +
>  arch/mips/configs/cu1000-neo_defconfig |  1 +
>  arch/mips/configs/cu1830-neo_defconfig |  1 +
>  arch/mips/configs/qi_lb60_defconfig    |  1 +
>  arch/mips/configs/rs90_defconfig       |  1 +
>  arch/mips/generic/board-ingenic.c      |  8 ++++-
>  arch/mips/include/asm/bootinfo.h       |  2 ++
>  arch/mips/include/asm/cpu-type.h       |  1 +
>  arch/mips/include/asm/cpu.h            | 13 ++++----
>  arch/mips/ingenic/Kconfig              | 41 ++++++++++++++++++++++++++
>  arch/mips/kernel/cpu-probe.c           |  9 +++++-
>  arch/mips/kernel/idle.c                |  1 +
>  arch/mips/mm/dma-noncoherent.c         |  1 +
>  arch/mips/mm/tlbex.c                   |  1 +
>  15 files changed, 88 insertions(+), 10 deletions(-)

series applied to mips-next.

There were merge conflicts because of the already applied SMP support.
Please check the result of my merge resolution.

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
