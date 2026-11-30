Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057278;
	b=ec97vAjL8OQaMZSanOHEJ3k3bVaSt6j+h5nC1Jq1mPetXW2emlHXtWV6BMNKyKtcp9Yy
	 CXp7tZTWKp13Jf3waQTH/kY8EcZrSNWKy6h4G6X8zghCkM0vVGnRJgz5G0KZ6IXOza8pm
	 PrW7UYjpRTJBVCsUpbgTUMVyRWwUIM/GrKEvaZBA33nPwPR47+if3BKntJFG3gImgXKC5
	 /0YgJ2IBWB3x+AhMBCH8acOR8XDG4YTdnK0COCU5ZySw3c02xqdaNMT9OIB06NeGzuKxT
	 2u9LIXYDtlAhPysCg3mhmbQqQMBMxyZ9OwkG4cz0Kd02IizAFIOYH5c10Q93609QQ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057278;
	h=DMARC-Filter:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=btBsFnelwo3dwHGxRWbkQigce6LBrQXMDGBj8psFBoc=;
	b=xbzzhpimcixvA6fYiEuX6z0DE8LRrm21cUOHXBvf3ZEXd63xRTsWFFc9df2BjjFzlRjk
	 SF6EssoJf1oNt7xOAXxSIZUZtxn586a0iMNiJiU0n631PidYhIjpsKZG+sCuITMTf2BDX
	 ry5GFxgKo+b1E9Jtl/Q8cg8ylZzLx3cHJIozaGy+xCnBlI0S0x77YLWly9wu1T6hmZCpr
	 TQYFiWDRW9otVPwzp12gtUTfbA9dYfgryTwYfILhxDxPtNj4X0LfURy/gLMMetqVkflzP
	 XBlTcvDlGAZd0rZBmQL8WSGwLIgwTs1hs8Y+KK2EouGp1BdFelrmA2lQ8K+zL19PPEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540FA606A332;
	Mon, 30 Nov 2026 16:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540FA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Message-ID: <80c1ae5994ab549bcf9561a19843949a728c9155.camel@crapouillou.net>
Subject: Re: [PATCH v3 2/8] MIPS: Ingenic: Configure CONFIG_BUILTIN_DTB=y
 for Ingenic based devices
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
Date: Mon, 30 Nov 2026 17:47:45 +0100
In-Reply-To: <b1fe5ef18320dc9b3c4447a1442eff5c57a51076.1795886445.git.hns@goldelico.com>
References: <cover.1795886445.git.hns@goldelico.com>
	 <b1fe5ef18320dc9b3c4447a1442eff5c57a51076.1795886445.git.hns@goldelico.com>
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

Hi Nikolaus,

Le samedi 28 novembre 2026 =C3=A0 18:20 +0100, H. Nikolaus Schaller a =C3=
=A9crit=C2=A0:
> Explicitly enable BUILTIN_DTB in the existing Ingenic board defconfigs
> to preserve their built-in DTB support when MACH_INGENIC stops
> selecting BUILTIN_DTB implicitly.
>=20
> Leave gcw0_defconfig unchanged because it explicitly selects
> MIPS_RAW_APPENDED_DTB and therefore does not implicitly enable
> BUILTIN_DTB.
>=20
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>

Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Cheers,
-Paul

> ---
>=20
> Notes:
> =C2=A0=C2=A0=C2=A0 Changes in v3:
> =C2=A0=C2=A0=C2=A0 - Leave GCW0 unchanged to preserve its existing raw ap=
pended DTB
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 configuration.
>=20
> =C2=A0arch/mips/configs/ci20_defconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 | 1 +
> =C2=A0arch/mips/configs/cu1000-neo_defconfig | 1 +
> =C2=A0arch/mips/configs/cu1830-neo_defconfig | 1 +
> =C2=A0arch/mips/configs/qi_lb60_defconfig=C2=A0=C2=A0=C2=A0 | 1 +
> =C2=A0arch/mips/configs/rs90_defconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 | 1 +
> =C2=A05 files changed, 5 insertions(+)
>=20
> diff --git a/arch/mips/configs/ci20_defconfig
> b/arch/mips/configs/ci20_defconfig
> index 90536cab417ee..b45a6c7b54ea8 100644
> --- a/arch/mips/configs/ci20_defconfig
> +++ b/arch/mips/configs/ci20_defconfig
> @@ -23,6 +23,7 @@ CONFIG_MACH_INGENIC_SOC=3Dy
> =C2=A0CONFIG_JZ4780_CI20=3Dy
> =C2=A0CONFIG_HIGHMEM=3Dy
> =C2=A0CONFIG_HZ_100=3Dy
> +CONFIG_BUILTIN_DTB=3Dy
> =C2=A0# CONFIG_SUSPEND is not set
> =C2=A0# CONFIG_SECCOMP is not set
> =C2=A0CONFIG_MODULES=3Dy
> diff --git a/arch/mips/configs/cu1000-neo_defconfig
> b/arch/mips/configs/cu1000-neo_defconfig
> index ed2a620e4f86a..a505de6e9e367 100644
> --- a/arch/mips/configs/cu1000-neo_defconfig
> +++ b/arch/mips/configs/cu1000-neo_defconfig
> @@ -22,6 +22,7 @@ CONFIG_MACH_INGENIC_SOC=3Dy
> =C2=A0CONFIG_X1000_CU1000_NEO=3Dy
> =C2=A0CONFIG_HIGHMEM=3Dy
> =C2=A0CONFIG_HZ_100=3Dy
> +CONFIG_BUILTIN_DTB=3Dy
> =C2=A0# CONFIG_SECCOMP is not set
> =C2=A0# CONFIG_SUSPEND is not set
> =C2=A0CONFIG_MODULES=3Dy
> diff --git a/arch/mips/configs/cu1830-neo_defconfig
> b/arch/mips/configs/cu1830-neo_defconfig
> index 9b4aeeef58ceb..1fa7a49543063 100644
> --- a/arch/mips/configs/cu1830-neo_defconfig
> +++ b/arch/mips/configs/cu1830-neo_defconfig
> @@ -22,6 +22,7 @@ CONFIG_MACH_INGENIC_SOC=3Dy
> =C2=A0CONFIG_X1830_CU1830_NEO=3Dy
> =C2=A0CONFIG_HIGHMEM=3Dy
> =C2=A0CONFIG_HZ_100=3Dy
> +CONFIG_BUILTIN_DTB=3Dy
> =C2=A0# CONFIG_SECCOMP is not set
> =C2=A0# CONFIG_SUSPEND is not set
> =C2=A0CONFIG_MODULES=3Dy
> diff --git a/arch/mips/configs/qi_lb60_defconfig
> b/arch/mips/configs/qi_lb60_defconfig
> index a1bb0792f6eb1..18fe70487817c 100644
> --- a/arch/mips/configs/qi_lb60_defconfig
> +++ b/arch/mips/configs/qi_lb60_defconfig
> @@ -9,6 +9,7 @@ CONFIG_EXPERT=3Dy
> =C2=A0CONFIG_MACH_INGENIC_SOC=3Dy
> =C2=A0CONFIG_JZ4740_QI_LB60=3Dy
> =C2=A0CONFIG_HZ_100=3Dy
> +CONFIG_BUILTIN_DTB=3Dy
> =C2=A0# CONFIG_SECCOMP is not set
> =C2=A0CONFIG_MODULES=3Dy
> =C2=A0CONFIG_MODULE_UNLOAD=3Dy
> diff --git a/arch/mips/configs/rs90_defconfig
> b/arch/mips/configs/rs90_defconfig
> index 8382d535e6dc1..0c57d829d1720 100644
> --- a/arch/mips/configs/rs90_defconfig
> +++ b/arch/mips/configs/rs90_defconfig
> @@ -22,6 +22,7 @@ CONFIG_MACH_INGENIC_SOC=3Dy
> =C2=A0CONFIG_JZ4740_RS90=3Dy
> =C2=A0CONFIG_PAGE_SIZE_16KB=3Dy
> =C2=A0CONFIG_HZ_100=3Dy
> +CONFIG_BUILTIN_DTB=3Dy
> =C2=A0# CONFIG_SECCOMP is not set
> =C2=A0CONFIG_MIPS_CMDLINE_DTB_EXTEND=3Dy
> =C2=A0# CONFIG_SUSPEND is not set
