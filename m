Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997592;
	b=sSi/uKdLPR5+orUAszyx94kyPOe7AzZm6qMcT1lBe9ltkLX32wj779ilIHtWyoSG9pwg
	 U1vgsl9GlzjMB9zhSrPp1wh6B3Zw3xENdHrm7IC4Bmsvhmn+oZFSCOpiANZROhA68HnPV
	 XDg9l2Z+w24Eo9lZiX7k631D9ryfgKVTApOGDLAO0RWds3HEul+IIj1OV6jaMWBQOSQeX
	 5L+8HM1s4UxbiDqPLiBpRxTE94+yzO71JYiRJzls8NG7qv9k4L6oRdRNlS4CcXrLJYqc2
	 0YYRi7pMXI0gUedtqJc3eWpmoZyPkK+3GOyosmBCeef04YwNpEIqP1aO1m/43CzJcHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997592;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=9dZlTD3Z6+5qNII/iXpAY5g502RBqPoorsgbxK1nq5g=;
	b=2IRX7Z3l3GwkWeJt7H4xGbyX8khBconT8fqVK3HiXTQno8gufe3nJRbkWrwDZ9wull7D
	 mwLFf3aDB1gNPNmALT9OMVLc+SQkqsDfyEuBFdVdme1w47gzFsVVrXliZSlkl9mRBt6Vk
	 Nx2n7SUjj1GuoFAWtgvXkejac0dJJrRK0i8wVQGHEfmkbCbDaexYMp9jTeADAVRjlNrCa
	 PE3o0/czIXSXFL6PjbtZdvE1no8RXmosHRSaN2AdTD3OmsIq4fOqHkOVDdhWgvQxk1HRF
	 WWJfhjkbzHagp1BPlIj/0vQSec7uaq6s9vr06Kvu7DsVnttQPpZD8x04iBtLDXCx4mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="ejAOEW+/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8622606A327;
	Fri, 11 Dec 2026 13:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8622606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ejAOEW+/
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D9233202B03;
	Fri, 11 Dec 2026 14:59:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997588;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9dZlTD3Z6+5qNII/iXpAY5g502RBqPoorsgbxK1nq5g=;
	b=ejAOEW+/whBFTMwzTHgQox6IHWARPzcK7xel+FpBl1eyF1IODbUlAe8m7s0tDd9wifuLei
	Oprn2qyQXrdf9VWsIFzx2d3d4yUekrhuS7HzkvyrsZJu3viZo5S1aQeAHCjTxj/DJdlZ4s
	XfLb4WWyB5Tgyb7i0MTWYjygBXL8V+jSb42TR7JwBGdFuZqN0xc7mofZDqiMbQWrRKiKNm
	q4c3NJRDa8tWRv9WY8zi+fj0H83IXsZkt9zFgrF/ZAO4heykgVa0eXcv8QVpZ3uqz2MR/W
	dT5AHOra32R/KewZJgQEMErPl7FJniMQlarz1Nf55Y/G513VG1pmjTfDmGgI6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997588;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9dZlTD3Z6+5qNII/iXpAY5g502RBqPoorsgbxK1nq5g=;
	b=EJRiiH7byw9NiGnVFzvwU5YZdhxfokMFTXFAw1/0M1EqrB6BN67qq9S7pH4l7Fv68JcZgF
	kAPuYC/q0+df5SEZuD+ezi3d985/WYC1tdaziw9SFVd6Wgrc4HmY1sUpUTGBa8WZnnfvxv
	ABVBzcqTcevCK2VuCY7Y9DS1vUNli9Dyz8OYIqJKGosxdzcnjQ7rrszuFZVadSzyDElncl
	U6lvR0cUftj8rtUQJzRRcEBONyDXhCYg3jPiMD6Sywh3xbb4h8CDsWFPb00WBvLborodcH
	Fa48oUUsanCAqqamPyCBehEnp5C3t6jd0ETqSB0YYa5kFxovphH/eONjX+yELg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997588; a=rsa-sha256;
	cv=none;
	b=VJEwq/Eh7ZykcSvqNFnimcsVJQzUd+Jh5TAzwufYAbx4sVirQC9Z6gQz/2Om3Op8bs1PkM
	X1I3lmIARE2SZhaHhO3O2xOSbVImLW9mRFkB+JpxeI8suKwhZBlX1KHIyvAZoxpaFiwW34
	UOD1+nyYw2V59ovJfkSgGJ40fLgoktBf6zVWenF1toD4xwW5vjraIlRHH0dznAvclDL8G4
	rHqY+vDbsBGXJujOGELpAUnkzf4l8j5ozHvTyaZNwIxiSPQepETBfZpHE6yBIPacvHyHIa
	oZ5JQ9RAbMLqdJ1T1CNZBXcBLghOJaoGAdHCX3E5bnVDXdMIGbwI35E4KbSWIA==
Message-ID: <c2f4a364d3ca1b63314b755190057a0ce72fe9b2.camel@pengutronix.de>
Subject: Re: [PATCH v7 6/6] reset: Add Siflower SF19A2890 peripheral reset
 driver
From: Philipp Zabel <p.zabel@pengutronix.de>
To: joseph@telaak.dev, Stephen Boyd <sboyd@kernel.org>, Brian Masney	
 <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Rob
 Herring	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley	 <conor+dt@kernel.org>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Chuanhong Guo
	 <gch981213@gmail.com>, Yao Zi <me@ziyao.cc>, Uwe
 =?ISO-8859-1?Q?Kleine-K=F6nig?=
	 <u.kleine-koenig@baylibre.com>, linux-mips@vger.kernel.org, 
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 14:59:48 +0100
In-Reply-To: <20261210-sf19a2890-sysm-v7-6-5a360dda8091@telaak.dev>
References: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev>
	 <20261210-sf19a2890-sysm-v7-6-5a360dda8091@telaak.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Do, 2026-12-10 at 22:53 -0500, Joseph Telaak via B4 Relay wrote:
> From: Joseph Telaak <joseph@telaak.dev>
>=20
> Add a driver for the resets of the Siflower SF19A2890 peripheral clock
> and reset managers. It binds to the auxiliary device that their clock
> driver creates and uses the registers that driver has mapped. Where an
> IP has a reset line for each of its clock domains, as the PL011 UARTs
> and the PL022 SPI controller do, one reset drives all of them, since
> they have to be asserted together.
>=20
> Based on the reset part of the driver in Chuanhong Guo's SF19A2890
> branch.
>=20
> Link: https://github.com/981213/linux/commit/37c81bebaf54
> Co-developed-by: Chuanhong Guo <gch981213@gmail.com>
> Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
>  MAINTAINERS                               |   1 +
>  drivers/reset/Kconfig                     |  13 ++
>  drivers/reset/Makefile                    |   1 +
>  drivers/reset/reset-sf19a2890-periphcrm.c | 191 ++++++++++++++++++++++++=
++++++
>  4 files changed, 206 insertions(+)
>=20
[...]
> diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
> index 489fafd6bbe3..d4b707505c3d 100644
> --- a/drivers/reset/Makefile
> +++ b/drivers/reset/Makefile
> @@ -39,6 +39,7 @@ obj-$(CONFIG_RESET_RASPBERRYPI) +=3D reset-raspberrypi.=
o
>  obj-$(CONFIG_RESET_RZG2L_USBPHY_CTRL) +=3D reset-rzg2l-usbphy-ctrl.o
>  obj-$(CONFIG_RESET_RZV2H_USB2PHY) +=3D reset-rzv2h-usb2phy.o
>  obj-$(CONFIG_RESET_SCMI) +=3D reset-scmi.o
> +obj-$(CONFIG_RESET_SF19A2890_PERIPHCRM) +=3D reset-sf19a2890-periphcrm.o
>  obj-$(CONFIG_RESET_SIMPLE) +=3D reset-simple.o
>  obj-$(CONFIG_RESET_SKY1) +=3D reset-sky1.o
>  obj-$(CONFIG_RESET_SKY1_AUDSS) +=3D reset-sky1-audss.o
> diff --git a/drivers/reset/reset-sf19a2890-periphcrm.c b/drivers/reset/re=
set-sf19a2890-periphcrm.c
> new file mode 100644
> index 000000000000..db6b5bef30a6
> --- /dev/null
> +++ b/drivers/reset/reset-sf19a2890-periphcrm.c
> @@ -0,0 +1,191 @@
[...]
> +static int sf19a2890_periphrst_update(struct reset_controller_dev *rcdev=
,
> +				      unsigned long id, bool assert)
> +{
> +	struct sf19a2890_periphrst *rst =3D rcdev_to_periphrst(rcdev);
> +	u32 mask =3D rst->masks[id];
> +
> +	return regmap_update_bits(rst->regmap, REG_RESET, mask,
> +				  assert ? mask : 0);

	regmap_assign_bits(rst->regmap, REG_RESET, mask, assert);

[...]

> +static int sf19a2890_periphrst_status(struct reset_controller_dev *rcdev=
,
> +				      unsigned long id)
> +{
> +	struct sf19a2890_periphrst *rst =3D rcdev_to_periphrst(rcdev);
> +	u32 reg;
> +	int ret;
> +
> +	ret =3D regmap_read(rst->regmap, REG_RESET, &reg);
> +	if (ret)
> +		return ret;
> +
> +	return !!(reg & rst->masks[id]);

Would instead checking for (reg & rst->masks[id] =3D=3D rst->masks[id]) be
valid, given that they always have to be set together? If so you could
use regmap_test_bits().

regards
Philipp
