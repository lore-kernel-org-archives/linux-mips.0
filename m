Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058071;
	b=hch2Ki+qe0onyYizRr0pVgB9Fd0hRVOSCOeAKC32+DKDxbdQ57lZgosdcE2JaTDe5PnO
	 yIMYamFT/m/5BP7xNV4nKtOfJamPf0urVlA2JsbTaQdeSq8D3Py1EApR0JU3TLjAF6Gkl
	 8MNyFjW2MsQN4OuuTpOpLE5Upm2fBRbC5fM/VEgcITsP4zwHbF0uL+o34S+JmLX5WxyrO
	 CE3nKTGkJWMFghH6NZ2RnrwoEm8MYcgbODqYWIlKzXlzwfMyYEMJs5Y3MZYmDIzCtZynm
	 C62IWsnmTKAyno7OtJB7dFBdo/m9cGSLgXMYhg1uxlL+eoZm2WxtP1tvu91vi60N3Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058071;
	h=DMARC-Filter:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=aENN7QBzBZKHav08KHAIG3hV7+Mde1vjJctDe+1dbGg=;
	b=NJSOJHsuBURQP/5kJSQmOaH1HWvhA4aRbyg1LWKy3uJmYJHxBKPHBfkN1Gv+PqeAgj8T
	 r3OZEsPTRJgZzcu59gurJzWoPfqELSWe74JQ9BmmDy6Lxs5yAwltx5jTC5vjwSt0RPh4R
	 Jz7F6rj8ice6YpzQ6sFkH0pHZ9Wx6D+QCqNm9rpxuAKLmdOJ5/NEmsrwLq5hXCFK6YDyM
	 wcGwWvy2aKlE3o9/yaTFdLFfN2VqeSaP0rAqz3/NZTIW62v9wSS1jIVfu3/Wt3kFpm+1B
	 admZSrqd5LxP2iSPJedCZS4o3YBe4t/2533H4jenUwBHMC3m5k4BGmRki5tGdLqGMxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1FE606A31C;
	Mon, 30 Nov 2026 17:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1FE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Message-ID: <887d9b55de3804fa798781ca03b99402040cf833.camel@crapouillou.net>
Subject: Re: [PATCH v3 7/8] MIPS: Ingenic: Expand Kconfig for X1600, X2000,
 and X2600 SoCs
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
Date: Mon, 30 Nov 2026 18:01:06 +0100
In-Reply-To: <23dd02b96c717f3f3b00f3c2469dcab29bec148a.1795886445.git.hns@goldelico.com>
References: <cover.1795886445.git.hns@goldelico.com>
	 <23dd02b96c717f3f3b00f3c2469dcab29bec148a.1795886445.git.hns@goldelico.com>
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
> Expand MACH_INGENIC_GENERIC to select all existing and newly added
> machine variants (including JZ4750/55/60/75, X1600, X2000,
> and X2600).
>=20
> Introduce individual Kconfig blocks for the following SoCs:
> - MACH_X1600: Selects MIPS32_R2 and HIGHMEM.
> - MACH_X2000 / MACH_X2600: Selects MIPS32_R5, SMP support, broadcast
> =C2=A0 clockevents, O32 FP64 support, and weak ordering optimizations.
>=20
> Also enable SMP support and broadcast clockevents (when SMP is
> enabled) for the existing dual-core JZ4780.
>=20
> Some X2000 Kconfig settings were adapted from definitions in the
> Ingenic-community Linux v6.1.y tree, including changes published by
> Reimu NotMoe. These definitions were reviewed and extended for
> current upstream Ingenic platform support.
>=20
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>

Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Cheers,
-Paul

> ---
>=20
> Notes:
> =C2=A0=C2=A0=C2=A0 Changes in v3:
> =C2=A0=C2=A0=C2=A0 - Remove MACH_X1500 and MACH_X2100 selections, which a=
re not defined
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 in this series. Replace the unverified co-=
development attribution
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 with a source-history reference to the Ing=
enic-community tree.
> =C2=A0=C2=A0=C2=A0 - Keep FP64 and eretnc handling outside the scope of t=
his revision.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 (More) support for X2000 and X2600 is in the queue.
> =C2=A0=C2=A0=C2=A0 It is easier to group this here.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 Review: Paul Cercueil identified the undefined MACH_X1=
500 and
> =C2=A0=C2=A0=C2=A0 MACH_X2100 selections, suggested reconsidering
> =C2=A0=C2=A0=C2=A0 MIPS_O32_FP64_SUPPORT placement, and questioned the at=
tribution
> =C2=A0=C2=A0=C2=A0 of the source Kconfig definitions. Hunter Laux reporte=
d a
> =C2=A0=C2=A0=C2=A0 separate X2600 eretnc boot issue; this series does not=
 change
> =C2=A0=C2=A0=C2=A0 the generic MIPS exception-return implementation.
>=20
> =C2=A0arch/mips/ingenic/Kconfig | 36 ++++++++++++++++++++++++++++++++++++
> =C2=A01 file changed, 36 insertions(+)
>=20
> diff --git a/arch/mips/ingenic/Kconfig b/arch/mips/ingenic/Kconfig
> index f595b339a4b84..ca9d40fe874f8 100644
> --- a/arch/mips/ingenic/Kconfig
> +++ b/arch/mips/ingenic/Kconfig
> @@ -5,10 +5,17 @@ config MACH_INGENIC_GENERIC
> =C2=A0	select MACH_INGENIC
> =C2=A0	select MACH_JZ4740
> =C2=A0	select MACH_JZ4725B
> +	select MACH_JZ4750
> +	select MACH_JZ4755
> +	select MACH_JZ4760
> =C2=A0	select MACH_JZ4770
> +	select MACH_JZ4775
> =C2=A0	select MACH_JZ4780
> =C2=A0	select MACH_X1000
> +	select MACH_X1600
> =C2=A0	select MACH_X1830
> +	select MACH_X2000
> +	select MACH_X2600
> =C2=A0
> =C2=A0choice
> =C2=A0	prompt "Machine type"
> @@ -62,8 +69,10 @@ config MACH_JZ4770
> =C2=A0config MACH_JZ4780
> =C2=A0	bool
> =C2=A0	select MIPS_CPU_SCACHE
> +	select GENERIC_CLOCKEVENTS_BROADCAST if SMP
> =C2=A0	select SYS_HAS_CPU_MIPS32_R2
> =C2=A0	select SYS_SUPPORTS_HIGHMEM
> +	select SYS_SUPPORTS_SMP
> =C2=A0
> =C2=A0config MACH_X1000
> =C2=A0	bool
> @@ -71,8 +80,35 @@ config MACH_X1000
> =C2=A0	select SYS_HAS_CPU_MIPS32_R2
> =C2=A0	select SYS_SUPPORTS_HIGHMEM
> =C2=A0
> +config MACH_X1600
> +	bool
> +	select SYS_HAS_CPU_MIPS32_R2
> +	select SYS_SUPPORTS_HIGHMEM
> +
> =C2=A0config MACH_X1830
> =C2=A0	bool
> =C2=A0	select MIPS_CPU_SCACHE
> =C2=A0	select SYS_HAS_CPU_MIPS32_R2
> =C2=A0	select SYS_SUPPORTS_HIGHMEM
> +
> +config MACH_X2000
> +	bool
> +	select MIPS_CPU_SCACHE
> +	select GENERIC_CLOCKEVENTS_BROADCAST if SMP
> +	select SYS_HAS_CPU_MIPS32_R5
> +	select SYS_SUPPORTS_HIGHMEM
> +	select SYS_SUPPORTS_SMP
> +	select MIPS_O32_FP64_SUPPORT
> +	select WEAK_ORDERING
> +	select WEAK_REORDERING_BEYOND_LLSC
> +
> +config MACH_X2600
> +	bool
> +	select MIPS_CPU_SCACHE
> +	select GENERIC_CLOCKEVENTS_BROADCAST if SMP
> +	select SYS_HAS_CPU_MIPS32_R5
> +	select SYS_SUPPORTS_HIGHMEM
> +	select SYS_SUPPORTS_SMP
> +	select MIPS_O32_FP64_SUPPORT
> +	select WEAK_ORDERING
> +	select WEAK_REORDERING_BEYOND_LLSC
