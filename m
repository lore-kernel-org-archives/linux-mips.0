Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796026023;
	b=DZ8vOFQX0slQ+J8noZvQ70diUa4Zsgz3nxSONx9YkVoOFG1KT00wcTUBJIb031aGUOdZ
	 IiacJdOAES9M1VinM77Zz2x9zx+GrX3N7oPp9S0QciRFcOksAvrvAX/o1CXh0A2r8KLH8
	 LmB41Ny5HmCyvaVepxRTtpB6ueNjD93wtutXeqz4o4DVRQH8WO8YCRGIPwE03TH6r8C1Q
	 2ccHff8KcK4S83UIinFYqBh/ZSJxQay0S6fHQGxNU7S1KLv4rp/5Bz0WMVUyAQGEOY3WN
	 isiLVHKNXyLHjyhhpjh5cww4ALbry54BeVU9k5B/ciwldba/IeApe2r4bBIw7BZiIXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
	b=rSLF3Hlerw8OvbLwi19NDYFkqzIsYTsP7ZNani6fsc4uJ50lwrXsNmoyO+/bDR68dHyk
	 QndwO9DR/vD2NoTqptlAEsBRQpDwirA0XXuQG30CxWdcaLEVl3awRkW0sw3VNYTd44mmd
	 owZwN5jYFxSxvJVzALzQ8INV/vomKnbjyuf2Jukjay5khsEteu/TEGEcKYoGquYJdBRsc
	 vWVbQ7M32erzIdLuf9UdP24/xkiB3BDr9J9cB1nZBBZJ33vW+n/NTWHLJYKFZRyYuBthf
	 xA7ZYNaUqMIO4hR55eOQWHnnXlcEKO6Icpbg83euCddZw/8u+U1khGb5SaXMh1Abrkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBpBg2bH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB27606A325
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 08:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB27606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBpBg2bH
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c31369ae36so3785111e87.0
        for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 00:07:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796026021; cv=none;
        d=google.com; s=arc-20260327;
        b=eNwY7Ij6wgRPezeMkE4HhYUrF0Wezxyj8B0C+n5KFd7OQ5D5Gjrpq5nvO13rAIIHDS
         /aDzW0+PdmS/URX4NtuRAqsRdT9Hrrq2CupfmqPLUXrngqqruQJDQGOWbU8V8JF1dZUt
         EWeC0b7BcXv/zSvLa6vpQQaNnPDMWxGLaHpKtq9kxpsTZ6D5JPWH7eSS16mSaS7sIB+9
         LMK0yJhodnrpGJPTG75vCYvY5ZTRM8Q6uAgLovi6xWCGuIi/FDhX33qlJ+wQIEcyl10F
         dXubhNxEfMhCQz2AXZfV39I4EStxLEQpxlKwl59Tdu52NOTzPWeYAI3PTVKM3N9TQ2Q5
         Kzrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
        fh=tAq0tU0Nz5cTipjUOXY7qRWcNlRVhqfdO/JdakdfgF0=;
        b=edx6h/altPkar0vHcJifguNU+vRx7JhsInCB7+BCTj7X4z7FDqxn3Ok4khT7NlxGXs
         BqFMQie0+OYLOmWIaeIXMlULJdes6SKAEjJWkp9uLdINTAaaCkiEutMYjL+XXqeBBNHa
         PNrFLv9Sa/sBJ51kjHyPff5gscRG2J3zSXNECCozjAoiWb49Jwl1cHhTPaL+ozmhSfg+
         PPLPK5KKyggWYZq48eOa8d6QO+ekSFl47urSuLFlzCE0Fi5P5mo+t8eiR4SloZm2gw34
         WqlWym3NF7bHvBK8wvfoiQ4Fif2KOzFomKDia0AbK/fE0xkLJQAHJDO7+fgY5KdxR1/0
         DNlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796026021; x=1796630821; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
        b=XBpBg2bHTgI8Vr/T8Pxg7okT/pSg4YV7ferC2kK5JQvdkVyV+S0caUi2PXDcBzA0TN
         MCw29LNo9oh1/j6TvaVku6rccd5GhwTL4+kCiVExL9Q8iLt5O8s4eG0qopuFJik6ChI/
         91x8gUm5hFH0eicAvfiqR+o6vTck77LPugr+sDyRMy71ZM56z9h4ugeOMjooTz1B8TmT
         BHIJwGMwdoUD6RaupEZR5EZM/NVjHpgA1jBYGxZYPDwzsJTtjy0tytgds1ymlY0nJiSm
         Vgjoy3BS0IjOW/TVUx2svq9+f+n1tA8ryNBOmvg/UlehCB3+SWqwoMF0PXXajYCMcU59
         Hgzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026021; x=1796630821;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SdsUsITtlsuL4niRzBXtKtpw2PaEbnL2CgOLDe/EuqA=;
        b=nkA8mbrhDvVCb8gizm+XkiVQWBYw+7GBYaxmpoeZYivf62HcxtgzXtpc6kmnr3ZNzR
         DYmXdrYghFFtB7N3kP94CYHkANajU/CI9XUCTuRCYSFEnSV4TmpvIOwLkEqI9IeWQD7t
         m1wkN+QEhCwIalT13YXyH7Ag7CBgX1bmJVMWWVkZ0JbPsarZ8AEohbHi9FKbu5i6C+Nf
         SGPFEJmeBICHWxYSCIOprPK9/9R663nFLVzTDJ2YHEH0pwfjl6mYAQoDJqHme5zcRnti
         KJY9boA7kpU+hX6SBM9QvCZKrAcPFotozMe66BzQje9WuTVBE2dSe/8lKS6TVz8dsOoL
         G+JQ==
X-Forwarded-Encrypted: i=1; AL+hErEESlWzjt1fHTruOTV9/bxwQH6tXEtvyYUxM2qnlZClBhRraQOJTdA3BfgP/snBiLebS/nnj4VfJJcT@vger.kernel.org
X-Gm-Message-State: APuU4Z8V/XwYqRjeK2zhUGJS5E68hpioNxeAwq1i7eGWto5Plimukbmd
	JkcXNHj/Tp5U7q4Rpvd/NewTYMpmtOj6bpMbY2t7rrHxwYAxZAB8eGmuCYq4HbsqNq/z2cSBtJu
	cj/19j0/MetuuamL3VzyewEkHZ7wWgis=
X-Gm-Gg: AZFdTZeYndMMLTddaeQgaxsYEV1r1008S9T8x3zCvganIP0tBdBIqejALjU/lw6zQdY
	M7tGJPPkOGNPcusOalfkKaXD+oRGT9HPJysT40SJ3K2CzVRUdUSOOUdPHk+d/fDmG8DernUTyV6
	iimbsn4RlSL5U4K7zAKoAk7OrRsjO05J3d8fo9cPnTvrMbWfpypgkd//94FrfU2T3fppj1gjERE
	BYIoYrlhRBvHxn38gi+2Px198xrthtspsFo69zMf6+n7ANrI5tMSayML+yC+vduQTNeSzDvGMAk
	gJTuzQki70V+BXyQdFk6zYsw0TFXs/kc4LleEB0HoXFlWDDDYE4cKX7gcgOu+XIaPOarJxXqII3
	iVc5pb/1TnoQjZ0i9dmhES6wmIAsyFymTf9WNfVZ9fE8OviyLQFTJBN1UMKzH5YgPzD5o2DS9Ei
	ClMz3Vd01rTz6/+Qir4jCzmw==
X-Received: by 2002:a05:6512:1394:b0:5bf:d004:a84d with SMTP id
 2adb3069b0e04-5c1bc6d11ebmr8624987e87.5.1796026021216; Mon, 30 Nov 2026
 00:07:01 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130045157.642174-1-congnt264@gmail.com>
In-Reply-To: <20261130045157.642174-1-congnt264@gmail.com>
From: Keguang Zhang <keguang.zhang@gmail.com>
Date: Mon, 30 Nov 2026 16:06:24 +0800
X-Gm-Features: Aa3M54q6uNsDTMrUGBOr7XQjW1ne1FNaR-9DutDAahW78aNIB1_oYaNK6sIzJa4
Message-ID: <CAJhJPsWBCqi8e_gBrHDGmNN7uusr20z2=C6TGaFPfwDgmq_8XA@mail.gmail.com>
Subject: Re: [PATCH] mtd: rawnand: loongson: unmap the DMA resource on probe
 error and remove
To: Cong Nguyen <congnt264@gmail.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:52=E2=80=AFPM Cong Nguyen <congnt264@gmail.com> =
wrote:
>
> loongson_nand_probe() maps the "nand-dma" resource with
> dma_map_resource(), but nothing ever unmaps it. Both the probe error
> path and loongson_nand_remove() go through
> loongson_nand_controller_cleanup(), which only releases the DMA
> channel.
>
> Keep the mapped size in the host structure and unmap in
> loongson_nand_controller_cleanup().
>
> Fixes: d2d10ede04b1 ("mtd: rawnand: Add Loongson-1 NAND Controller Driver=
")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---
>  drivers/mtd/nand/raw/loongson-nand-controller.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/mtd/nand/raw/loongson-nand-controller.c b/drivers/mt=
d/nand/raw/loongson-nand-controller.c
> index 320d009ebf8c..74a3bd384e2f 100644
> --- a/drivers/mtd/nand/raw/loongson-nand-controller.c
> +++ b/drivers/mtd/nand/raw/loongson-nand-controller.c
> @@ -125,6 +125,7 @@ struct loongson_nand_host {
>         struct regmap *regmap;
>         /* DMA Engine stuff */
>         dma_addr_t dma_base;
> +       size_t dma_size;
>         struct dma_chan *dma_chan;
>         dma_cookie_t dma_cookie;
>         struct completion dma_complete;
> @@ -766,6 +767,9 @@ static void loongson_nand_controller_cleanup(struct l=
oongson_nand_host *host)
>  {
>         if (host->dma_chan)
>                 dma_release_channel(host->dma_chan);
> +
> +       dma_unmap_resource(host->dev, host->dma_base, host->dma_size,
> +                          DMA_BIDIRECTIONAL, 0);
>  }
>
>  static int ls2k1000_nand_apbdma_config(struct device *dev)
> @@ -907,6 +911,7 @@ static int loongson_nand_probe(struct platform_device=
 *pdev)
>         if (dma_mapping_error(dev, host->dma_base))
>                 return -ENXIO;
>
> +       host->dma_size =3D resource_size(res);
>         host->dev =3D dev;
>         host->data =3D data;
>         host->controller.ops =3D &loongson_nand_controller_ops;
> --
> 2.25.1
>

Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com>

--=20
Best regards,

Keguang Zhang
