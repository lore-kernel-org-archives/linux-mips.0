Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057544;
	b=W70WJ/tqmyjc2oKzEBLXP6jhJh04CjRykoSYIll1FFeTddqCuG8WoInTkeEfx4IatyW9
	 i58y9yHsc+Y3eqdLoz+MG3ZFG0G1DOTmvSC51jlVtXP7D4vj3IdcGhK/40a1/xhadu/Tu
	 3Ssy6c/gT3Z06adgAxJYQD3740WNS4I7bwiPUYrEOB8w8X0ibCw9r6Ji5DjExdbTokfAn
	 LBl1lcG+Pd4qEHlR7Q5m2odun+k20oT5TWgEhDOalPKv0EMi1h6F8KcRlJ/1P/+qGw65R
	 8hw/DBr3PKvwEfL4qpgJ135nI76y2olbnH81bxWCRkNArM7NqLbRcgPrCuYOMwJn69g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057544;
	h=DMARC-Filter:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=m8X/udayOk+BWRut0/nflSvzL8riuVYEK54mk7Zzrbw=;
	b=xZBFIIbwS7XSE2Eonj5W+btOvhyz9/kRnsQ7Gdhkm92FELaIULlGpP7l0igrD7R1dOJe
	 1Q6IF3+gBvwTbGB2jeufZdJe9E+N6XAXgtLy9Tdh0vBscKIuQNoZ7HZOQ6Xgb2rp7YOol
	 dNrCosVljVrILDRyXYSEFUvl2QRQrbYvng4QsaG+8p2zvu1bSoBucap+uscEMI+FyTQLL
	 klw2lGePEAkS2lSNR8c2J8d9LP5MwfDRDKCJ5PyTtQMBhmnu2jaQpQPyozX+F6FxB1dRR
	 AiLQ0X0lajgo+JyNJXDT6c0ie9KFc/k+slwHDHL7yeupG2I+xI82iOiA51poiDAURrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B17606A332;
	Mon, 30 Nov 2026 16:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B17606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Message-ID: <34cb8e7fe170a823f84a30d476e46f9cc45d7216.camel@crapouillou.net>
Subject: Re: [PATCH v3 4/8] MIPS: Ingenic: Add a new CPU_XBURST2 type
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
	letux-kernel@openphoenux.org, =?UTF-8?Q?=E5=91=A8=E7=90=B0=E6=9D=B0?=
 "(Zhou Yanjie)" <zhouyanjie@wanyeetech.com>
Date: Mon, 30 Nov 2026 17:52:18 +0100
In-Reply-To: <30f3d9cfdc0f9fd3e61e43e0ef6dbed530ee7182.1795886445.git.hns@goldelico.com>
References: <cover.1795886445.git.hns@goldelico.com>
	 <30f3d9cfdc0f9fd3e61e43e0ef6dbed530ee7182.1795886445.git.hns@goldelico.com>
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

Le samedi 28 novembre 2026 =C3=A0 18:20 +0100, H. Nikolaus Schaller a =C3=
=A9crit=C2=A0:
> From: =E5=91=A8=E7=90=B0=E6=9D=B0 (Zhou Yanjie) <zhouyanjie@wanyeetech.co=
m>
>=20
> Add a new CPU_XBURST2 type for the MIPS32r5 compatible XBurst=C2=AE2 CPU.
>=20
> Signed-off-by: =E5=91=A8=E7=90=B0=E6=9D=B0 (Zhou Yanjie) <zhouyanjie@wany=
eetech.com>
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>

Reviewed-by: Paul Cercueil <paul@crapouillou.net>

but,

> ---
>=20
> Notes:
> =C2=A0=C2=A0=C2=A0 This patch solves a build error in
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 "MIPS: Ingenic: Update Ingenic XBurst implementation I=
Ds"
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 reported by kernel test robot.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 Review: The kernel test robot reported the build failu=
re which
> =C2=A0=C2=A0=C2=A0 motivated the separate CPU_XBURST2 type patch.

Where's that commit? I can't find it in mips-next or in 7.4-rc5.

-Paul

>=20
> =C2=A0arch/mips/include/asm/cpu-type.h | 1 +
> =C2=A0arch/mips/include/asm/cpu.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 4 ++--
> =C2=A02 files changed, 3 insertions(+), 2 deletions(-)
>=20
> diff --git a/arch/mips/include/asm/cpu-type.h b/arch/mips/include/asm/cpu=
-
> type.h
> index fd37a44a2f199..25a181fd0eb7a 100644
> --- a/arch/mips/include/asm/cpu-type.h
> +++ b/arch/mips/include/asm/cpu-type.h
> @@ -56,6 +56,7 @@ static inline int __pure __get_cpu_type(const int cpu_t=
ype)
> =C2=A0#ifdef CONFIG_SYS_HAS_CPU_MIPS32_R5
> =C2=A0	case CPU_M5150:
> =C2=A0	case CPU_P5600:
> +	case CPU_XBURST2:
> =C2=A0#endif
> =C2=A0
> =C2=A0#if defined(CONFIG_SYS_HAS_CPU_MIPS32_R2) || \
> diff --git a/arch/mips/include/asm/cpu.h b/arch/mips/include/asm/cpu.h
> index 0fd9f9bbd21f1..add26f08e8029 100644
> --- a/arch/mips/include/asm/cpu.h
> +++ b/arch/mips/include/asm/cpu.h
> @@ -312,8 +312,8 @@ enum cpu_type_enum {
> =C2=A0	 */
> =C2=A0	CPU_4KC, CPU_4KEC, CPU_4KSC, CPU_24K, CPU_34K, CPU_1004K, CPU_74K,
> =C2=A0	CPU_ALCHEMY, CPU_PR4450, CPU_BMIPS32, CPU_BMIPS3300, CPU_BMIPS4350=
,
> -	CPU_BMIPS4380, CPU_BMIPS5000, CPU_XBURST, CPU_LOONGSON32, CPU_M14KC,
> -	CPU_M14KEC, CPU_INTERAPTIV, CPU_P5600, CPU_PROAPTIV, CPU_1074K,
> +	CPU_BMIPS4380, CPU_BMIPS5000, CPU_XBURST, CPU_XBURST2,
> CPU_LOONGSON32,
> +	CPU_M14KC, CPU_M14KEC, CPU_INTERAPTIV, CPU_P5600, CPU_PROAPTIV,
> CPU_1074K,
> =C2=A0	CPU_M5150, CPU_I6400, CPU_P6600, CPU_M6250,
> =C2=A0
> =C2=A0	/*
