Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.119.170.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897451;
	b=hzLyjKsF32RWQo79aZafOeBJ0JyP2JGyLSu61qu0WhZEkitXD6dPTBHXySTE4GNLfEw+
	 ktPxNQubbPes9zuoLzN5g2BWbeGUV6+jBS9jEsE4RJJlO4lZpgBIoXEQ3VbxNR/wayv+b
	 3p+bEmTwkNSGBeBvRaa73BmbNilSfdEMp90906vprgXzYv6EUL5VHdvvPyCi2XePd4NOz
	 qqyMmYT9qbjOtFqqyNxCgRAxgxwEh5gFhHIxd2ayMg/HL2IlOAjCTRVV2bpbEuiTmWB2C
	 K35rWz462pzKpaQ6KMMJL8Tr6UntI5zE17v4ReSYB3E6iBzDnXiDeDEMyocacoDS9xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897451;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=XO73eJ9i/+6GHKydP6phm/krAR4cSSibyx2PN8bSucQ=;
	b=2BuQtALP8ozHjOZkdAmZiSJ1DibrQoig7svpf5YzC/4IL9WcfhZSwuzBrWfIFkaEKNbx
	 YgMWIqAAgT4qKkIcqO6Msdy6SD9ElHSj0AF0QaC8ox15pOTnxyWLk2S4MBm1Br85kuzyg
	 ybnttRngFkmtJb3pjrouR8vDesl+JLd+g46GNB1sOjeprZ6rkIiCzqLrpEkbN995dQ6jk
	 a3PcisZ9dxw5xFzhZL2X2x9GdWzXja04nebgvIeOZguMnPtdBsj9rd9lD7hPsevJm0sHB
	 WQm9SrdNo+RIl/KfLMHx8Jttc9vy9zuofwNuh/y5w/iW+lyYt5W351RN5O8DZ7rzDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crapouillou.net;
	spf=pass smtp.mailfrom=crapouillou.net;
	dkim=pass header.d=crapouillou.net header.i=@crapouillou.net header.a=rsa-sha256 header.s=mail header.b=qBh2zTLh;
	arc=none smtp.remote-ip=185.119.170.32
Received: from aposti.net (aposti.net [185.119.170.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BF5606A685;
	Thu, 10 Dec 2026 10:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BF5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crapouillou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=crapouillou.net header.i=@crapouillou.net header.a=rsa-sha256 header.s=mail header.b=qBh2zTLh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crapouillou.net;
	s=mail; t=1796897445;
	bh=XO73eJ9i/+6GHKydP6phm/krAR4cSSibyx2PN8bSucQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=qBh2zTLh3yY5vpo3SOlbz1HYY+jkqcIS0mQ3s9vROfB4RU6TGwMU/bgUIztlAkwNe
	 0tzqLkNqVK9NR3TNziAFztpErXoZpymfxgXXVsNbDOgKWl5BgeVCTS55OaOJUj9BuX
	 SnO3sc9cv9oxApH2Vn7wyrGmIXNSXm94txOiGeVc=
Message-ID: <e423822584057536d515b8073b0256a812c977d0.camel@crapouillou.net>
Subject: Re: [PATCH] pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group
From: Paul Cercueil <paul@crapouillou.net>
To: "H. Nikolaus Schaller" <hns@goldelico.com>, Linus Walleij
	 <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-gpio@vger.kernel.org, 
	letux-kernel@openphoenux.org
Date: Thu, 10 Dec 2026 11:10:42 +0100
In-Reply-To: <13f36888f308127fdfb0ab44d568bc484369a4ba.1796897263.git.hns@goldelico.com>
References: 
	<13f36888f308127fdfb0ab44d568bc484369a4ba.1796897263.git.hns@goldelico.com>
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

Le jeudi 10 d=C3=A9cembre 2026 =C3=A0 11:07 +0100, H. Nikolaus Schaller a =
=C3=A9crit=C2=A0:
> PD21 is listed twice, leaving PD22 (MSC0 DAT3) unconfigured.
> Correct the pin assignment according to the X2000 programming manual.
>=20
> Fixes: 943e0da153703 ("pinctrl: Ingenic: Add pinctrl driver for X2000.")
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>

Reviewed-by: Paul Cercueil <paul@crapouillou.net>

Cheers,
-Paul

> ---
> =C2=A0drivers/pinctrl/pinctrl-ingenic.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-
> ingenic.c
> index f4ad9bda92f2d..37d2443f5625f 100644
> --- a/drivers/pinctrl/pinctrl-ingenic.c
> +++ b/drivers/pinctrl/pinctrl-ingenic.c
> @@ -2886,7 +2886,7 @@ static int x2000_ssi1_ce_c_pins[] =3D { 0x49, };
> =C2=A0static int x2000_ssi1_ce_d_pins[] =3D { 0x76, };
> =C2=A0static int x2000_ssi1_ce_e_pins[] =3D { 0x95, };
> =C2=A0static int x2000_mmc0_1bit_pins[] =3D { 0x71, 0x72, 0x73, };
> -static int x2000_mmc0_4bit_pins[] =3D { 0x74, 0x75, 0x75, };
> +static int x2000_mmc0_4bit_pins[] =3D { 0x74, 0x75, 0x76, };
> =C2=A0static int x2000_mmc0_8bit_pins[] =3D { 0x77, 0x78, 0x79, 0x7a, };
> =C2=A0static int x2000_mmc1_1bit_pins[] =3D { 0x68, 0x69, 0x6a, };
> =C2=A0static int x2000_mmc1_4bit_pins[] =3D { 0x6b, 0x6c, 0x6d, };
