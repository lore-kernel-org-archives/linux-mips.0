Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057887;
	b=y48wt7XePOSatQm2wa7MTJ4NWhb/fHspgh5+r23CHhAyEIEO8HtxQuIx/7ugaa5IuEPl
	 GhoKO3Y4frpeAEcNJBS+P7GcpJywxF/mM7JutupLjjUYIAfy0/EW/z/AqJRZG7Y+R+jEx
	 sllURfje4MddCiRVEjtHMWqnE4pY2/S+ae6lbtAq3dk6BhGGlB/EjrF/KC/GmLXp330eP
	 6QADwh2kU4lApUJfK5Z2EU4z6c++XtRecfsZkgaD7+Kuk1ebK2yTOZNi/meyhCBfPJ0+u
	 OY3LOgMvPWu42tLp6cEOlaMk8ADuoCRNh7FepSUPTo7G35XS16UMx14OEg3/LVs/8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057887;
	h=DMARC-Filter:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kqH27k2Arv0EjTXIycM/1NIuPjXFEJgdyGYVFx9B5qM=;
	b=1vDJAgsdxAfher+rkpYBkLvr0YhPDnQcHAX58a4fWrAiSamjK8rmxGbKa/CBp9kDi80Q
	 yaBXNgnfBA/UGxRcwy+DxoVVVJO8EhEh27u3AY6jvhL3Yb/9cAjiz/zUE5IhGh/PDoRQt
	 jRsty/7gbW1LS4auXptn1gCzrzds75tZtBcgx4LFmhu2McLAblJim+QQKQPpSFpvf+5ID
	 tKYkYBb29JqXahMRPN9OkYmBZFtTWD6yrt1AZIHkwXByOwm3k+D0st62zC5acku6FmCsO
	 U58w4DxTs5zotgURpt9kUHstBrFIdg970xCTZZYSr9DExTlRESl7hmoI7Td6HpYtNvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B319606A31C;
	Mon, 30 Nov 2026 16:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B319606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Message-ID: <fc1b6b1e7e5426c4f648661cf4630d71a83b6e57.camel@crapouillou.net>
Subject: Re: [PATCH v3 5/8] MIPS: Ingenic: Update Ingenic XBurst
 implementation IDs
From: Paul Cercueil <paul@crapouillou.net>
To: "H. Nikolaus Schaller" <hns@goldelico.com>, Thomas Bogendoerfer	
 <tsbogend@alpha.franken.de>, Paul Burton <paulburton@kernel.org>, 
 =?UTF-8?Q?=E5=91=A8=E7=90=B0=E6=9D=B0=2C?= Pengpeng Hou	
 <pengpeng@iscas.ac.cn>, Takashi Iwai <tiwai@suse.de>, Janusz Krzysztofik	
 <jmkrzyszt@gmail.com>, David Heidelberg <david@ixit.cz>, Paul Boddie	
 <paul@boddie.org.uk>, "Maciej W . Rozycki" <macro@orcam.me.uk>, Jiaxun Yang
	 <jiaxun.yang@flygoat.com>, Danilo Krummrich <dakr@kernel.org>, Vinod Koul	
 <vkoul@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	letux-kernel@openphoenux.org
Date: Mon, 30 Nov 2026 17:58:00 +0100
In-Reply-To: <24806b4b177c3e8a7b6cdc1368ab110a6dda897d.1795886445.git.hns@goldelico.com>
References: <cover.1795886445.git.hns@goldelico.com>
	 <24806b4b177c3e8a7b6cdc1368ab110a6dda897d.1795886445.git.hns@goldelico.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Nevermind my answer on [4/8], I found the "Update Ingenic XBurst implementa=
tion
IDs" patch :)

Le samedi 28 novembre 2026 =C3=A0 18:20 +0100, H. Nikolaus Schaller a =C3=
=A9crit=C2=A0:
> Add PRID implementation constants for Ingenic XBurst and XBurst II
> processors and handle the corresponding implementation IDs in
> cpu_probe_ingenic().
>=20
> The PRID table is updated based on Programming Manuals and hardware tests=
:
> - jz4780: 0x3ee1024f (confirmed on CI20 board)
> - x1000:=C2=A0 0x2ed1024f (unconfirmed)
> - x1600:=C2=A0 0x00d00000 (confirmed on LX16 board)
> - X1830:=C2=A0 0x00d00100 (unconfirmed)
> - X2000:=C2=A0 0x00132000 (read out from LX20 board)
> - X2600:=C2=A0 0x001320xx (confirmed 0x00132000 on LX26 board)
>=20
> Additionally, clean up extra spaces in the comments for
> PRID_IMP_XBURST_REV2 and PRID_IMP_XBURST2.
>=20
> Distinguish XBurst1 implementations with different SIMD ISA revisions
> and identify XBurst II processors using PRID_IMP_XBURST2.
> The XBurst II classification follows the Ingenic vendor kernel.
> Set CPU_XBURST2 for XBurst II instead of the generic CPU_XBURST.
>=20
> Preserve the existing idle, non-coherent DMA and TLB handling when
> changing the CPU type of XBurst II from CPU_XBURST to CPU_XBURST2.
> The secondary cache geometry workarounds in sc-mips.c remain restricted
> to CPU_XBURST as they only apply to specific XBurst I SoCs.
>=20
> Use _CACHE_UNCACHED_ACCELERATED for the newly recognized XBurst1
> implementation. Leave the writecombine handling of existing PRID
> cases unchanged; the alternative X1600 cache attribute remains an
> open question.
>=20
> Public references:
> - Ingenic Community, public SoC datasheets and programming manuals:
> =C2=A0 https://github.com/Ingenic-community/datasheets/tree/main/X
> =C2=A0 Includes the X1600 programming manual (X1600_PM_20220117.pdf)
> =C2=A0 and documentation for other X-series SoCs, including X1000,
> =C2=A0 X1830 and X2000.
> - Ingenic, XBurst1 CPU Core Programming Manual:
> =C2=A0 https://cdn.hackaday.io/files/1855627939084608/XBurst1_Core_PM.pdf
> =C2=A0 Documents the XBurst1 core architecture and CP0 configuration.
> - Ingenic, XBurst Instruction Set Architecture Programming Manual:
> =C2=A0 https://www.setphaserstostun.org/ci20/X1000_M200_XBurst_ISA_MXU_PM=
.pdf
> =C2=A0 Documents the original XBurst SIMD instruction set.
> - Ingenic, XBurst2 CPU Core Programming Manual:
> =C2=A0 https://www.manualslib.com/manual/2646351/Ingenic-Xburst-2-Cpu-Cor=
e.html
> =C2=A0 Documents the XBurst2 core architecture.
> - Ingenic, MIPS-LINUX toolchain R6.0.0 release notes:
> =C2=A0 https://www.ingenic.com.cn/news-detail/nid-343.html
> =C2=A0 Distinguishes MSA, MXA and MXU/MXU2 support in the toolchain.
> - Ingenic, MIPS-LINUX toolchain R6.2.1 release notes:
> =C2=A0 https://www.ingenic.com.cn/news-detail/nid-348.html
> =C2=A0 Documents MXU3 support and identifies X2000 as an MSA target.
>=20
> The public references document the available CPU, SoC and ISA
> information. The PRID implementation handling follows the Ingenic
> vendor kernel.
>=20
> AI assistance: ChatGPT was used to help review the PRID definitions,
> compare the Ingenic vendor implementation with the upstream code,
> and draft the commit message with public references. The code changes,
> hardware observations, and final patch were reviewed by the authors.
>=20
> Co-developed-by: Paul Boddie <paul@boddie.org.uk>
> Signed-off-by: Paul Boddie <paul@boddie.org.uk>
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>

Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Cheers,
-Paul

> ---
>=20
> Notes:
> =C2=A0=C2=A0=C2=A0 Changes in v3:
> =C2=A0=C2=A0=C2=A0 - Assign CPU_XBURST2 to the existing XBurst II CPU pro=
be case.
> =C2=A0=C2=A0=C2=A0 - Hardware readings of Config1.C2 on JZ4780, X1600, X2=
000 and X2600
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 all returned zero. Without reliable docume=
ntation connecting this bit
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 to MXU variants, no new MXU capability ass=
umptions are introduced.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 Changes in v2:
> =C2=A0=C2=A0=C2=A0 - removed the PRID_IMP_XBURST2_R2 definition and hints=
 for an x2100 as
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 there is no public reference
> =C2=A0=C2=A0=C2=A0 - merged into single commit changing the PRID definiti=
ons and code
> =C2=A0=C2=A0=C2=A0 - reviewed details and rewrote commit message
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 Open Issue:
> =C2=A0=C2=A0=C2=A0 Olivier Louvignes <olivier@mgcrea.io> pointed out that=
 he has
> =C2=A0=C2=A0=C2=A0 simply reused the definition of the X1830 for the X160=
0. This
> =C2=A0=C2=A0=C2=A0 sets c->writecombine differently (_CACHE_CACHABLE_WA) =
from
> =C2=A0=C2=A0=C2=A0 _CACHE_UNCACHED_ACCELERATED as we do here.
> =C2=A0=C2=A0=C2=A0 Both settings appear to work but it needs expert comme=
nt which
> =C2=A0=C2=A0=C2=A0 is the right/better one.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 Review: Olivier Louvignes discussed the PRID microarch=
itecture
> =C2=A0=C2=A0=C2=A0 interpretation and the alternative X1600 writecombine =
setting.
> =C2=A0=C2=A0=C2=A0 Paul Cercueil requested checking the X1600 MXU capabil=
ities and
> =C2=A0=C2=A0=C2=A0 noted the missing CPU DT binding. Hunter Laux suggeste=
d reading
> =C2=A0=C2=A0=C2=A0 CP0 Config1.C2; the hardware measurements and their li=
mitations
> =C2=A0=C2=A0=C2=A0 are documented above.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 Additional v3 review against v7.4-rc4:
> =C2=A0=C2=A0=C2=A0 - Preserve idle, non-coherent DMA and TLB handling for=
 CPU_XBURST2.
> =C2=A0=C2=A0=C2=A0 - Keep the XBurst I secondary cache geometry workaroun=
ds unchanged.
>=20
> =C2=A0arch/mips/include/asm/cpu.h=C2=A0=C2=A0=C2=A0 | 9 +++++----
> =C2=A0arch/mips/kernel/cpu-probe.c=C2=A0=C2=A0 | 9 ++++++++-
> =C2=A0arch/mips/kernel/idle.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
 1 +
> =C2=A0arch/mips/mm/dma-noncoherent.c | 1 +
> =C2=A0arch/mips/mm/tlbex.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 | 1 +
> =C2=A05 files changed, 16 insertions(+), 5 deletions(-)
>=20
> diff --git a/arch/mips/include/asm/cpu.h b/arch/mips/include/asm/cpu.h
> index add26f08e8029..79fd9a0747cf2 100644
> --- a/arch/mips/include/asm/cpu.h
> +++ b/arch/mips/include/asm/cpu.h
> @@ -47,7 +47,7 @@
> =C2=A0#define PRID_COMP_CAVIUM	0x0d0000
> =C2=A0#define PRID_COMP_LOONGSON	0x140000
> =C2=A0#define PRID_COMP_INGENIC_13	0x130000	/* X2000, X2100 */
> -#define PRID_COMP_INGENIC_D0	0xd00000	/* JZ4730, JZ4740, JZ4750,
> JZ4755, JZ4760, X1830 */
> +#define PRID_COMP_INGENIC_D0	0xd00000	/* JZ4730, JZ4740, JZ4750,
> JZ4755, JZ4760, X1830, X1600 */
> =C2=A0#define PRID_COMP_INGENIC_D1	0xd10000	/* JZ4770, JZ4775, X1000 */
> =C2=A0#define PRID_COMP_INGENIC_E1	0xe10000	/* JZ4780 */
> =C2=A0
> @@ -186,9 +186,10 @@
> =C2=A0 * These are the PRID's for when 23:16 =3D=3D PRID_COMP_INGENIC_*
> =C2=A0 */
> =C2=A0
> -#define PRID_IMP_XBURST_REV1	0x0200	/* XBurst=C2=AE1 with MXU1.0/MXU1.1 =
SIMD
> ISA	*/
> -#define PRID_IMP_XBURST_REV2	0x0100	/* XBurst=C2=AE1 with MXU2.0 SIMD
> ISA		*/
> -#define PRID_IMP_XBURST2		0x2000	/* XBurst=C2=AE2 with MXU2.1 SIMD
> ISA		*/
> +#define PRID_IMP_XBURST		0x0000	/* XBurst1 */
> +#define PRID_IMP_XBURST_REV1	0x0200	/* XBurst1 with MXU1.0/MXU1.1 SIMD
> ISA */
> +#define PRID_IMP_XBURST_REV2	0x0100	/* XBurst1 with MXU2.0 SIMD ISA */
> +#define PRID_IMP_XBURST2	0x2000	/* XBurst2 with MXU2.1 SIMD ISA */
> =C2=A0
> =C2=A0/*
> =C2=A0 * These are the PRID's for when 23:16 =3D=3D PRID_COMP_NETLOGIC
> diff --git a/arch/mips/kernel/cpu-probe.c b/arch/mips/kernel/cpu-probe.c
> index 489612ed9d498..e84025d4c1a6a 100644
> --- a/arch/mips/kernel/cpu-probe.c
> +++ b/arch/mips/kernel/cpu-probe.c
> @@ -1768,6 +1768,13 @@ static inline void cpu_probe_ingenic(struct
> cpuinfo_mips *c, unsigned int cpu)
> =C2=A0
> =C2=A0	switch (c->processor_id & PRID_IMP_MASK) {
> =C2=A0
> +	/* XBurst=C2=AE1 */
> +	case PRID_IMP_XBURST:
> +		c->cputype =3D CPU_XBURST;
> +		c->writecombine =3D _CACHE_UNCACHED_ACCELERATED;
> +		__cpu_name[cpu] =3D "Ingenic XBurst";
> +		break;
> +
> =C2=A0	/* XBurst=C2=AE1 with MXU1.0/MXU1.1 SIMD ISA */
> =C2=A0	case PRID_IMP_XBURST_REV1:
> =C2=A0
> @@ -1824,7 +1831,7 @@ static inline void cpu_probe_ingenic(struct cpuinfo=
_mips
> *c, unsigned int cpu)
> =C2=A0
> =C2=A0	/* XBurst=C2=AE2 with MXU2.1 SIMD ISA */
> =C2=A0	case PRID_IMP_XBURST2:
> -		c->cputype =3D CPU_XBURST;
> +		c->cputype =3D CPU_XBURST2;
> =C2=A0		__cpu_name[cpu] =3D "Ingenic XBurst II";
> =C2=A0		break;
> =C2=A0
> diff --git a/arch/mips/kernel/idle.c b/arch/mips/kernel/idle.c
> index 80e8a04a642e0..2c3683c3763cd 100644
> --- a/arch/mips/kernel/idle.c
> +++ b/arch/mips/kernel/idle.c
> @@ -157,6 +157,7 @@ void __init check_wait(void)
> =C2=A0	case CPU_CAVIUM_OCTEON2:
> =C2=A0	case CPU_CAVIUM_OCTEON3:
> =C2=A0	case CPU_XBURST:
> +	case CPU_XBURST2:
> =C2=A0	case CPU_LOONGSON32:
> =C2=A0		cpu_wait =3D r4k_wait;
> =C2=A0		break;
> diff --git a/arch/mips/mm/dma-noncoherent.c b/arch/mips/mm/dma-noncoheren=
t.c
> index 30ef3e247eb7a..0f9aa7aee9977 100644
> --- a/arch/mips/mm/dma-noncoherent.c
> +++ b/arch/mips/mm/dma-noncoherent.c
> @@ -33,6 +33,7 @@ static inline bool cpu_needs_post_dma_flush(void)
> =C2=A0	case CPU_BMIPS5000:
> =C2=A0	case CPU_LOONGSON2EF:
> =C2=A0	case CPU_XBURST:
> +	case CPU_XBURST2:
> =C2=A0		return true;
> =C2=A0	default:
> =C2=A0		/*
> diff --git a/arch/mips/mm/tlbex.c b/arch/mips/mm/tlbex.c
> index 69ea54bdc0c36..d9b90fc6186da 100644
> --- a/arch/mips/mm/tlbex.c
> +++ b/arch/mips/mm/tlbex.c
> @@ -568,6 +568,7 @@ void build_tlb_write_entry(u32 **p, struct uasm_label=
 **l,
> =C2=A0		break;
> =C2=A0
> =C2=A0	case CPU_XBURST:
> +	case CPU_XBURST2:
> =C2=A0		tlbw(p);
> =C2=A0		uasm_i_nop(p);
> =C2=A0		break;
