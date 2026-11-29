Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795963872;
	b=HNBpklIt/kd8tR5Ic/ghzFMN9GUZOaM+RCsGyfj1xlwgqb55yXXQ52hHL+0bdiLGgujb
	 oJdusC2RcIE15mCi/ESh7Qqp7EDPjnQn08C7p1eWhvzc8mQ+BTABnIFe/Edor/+wGHIl5
	 N4Ae6EqFOBqgantHGlfSdn36vcFFLeDewk2jsquvnezPqroHHy61eNKj9/RxhXPud5wZz
	 7xEPYoGha2D/tAfj0CfmK8XeKYYmniB7KafEQ2I+BQWOKRJLIgRbgVhs+oVsjqOyQcQ/x
	 qehKi2ut+939V8iZjV7N0K9QIcKRzvS1DYjP/pUaLdXa9WrMpvUBeT8t1lsC7uVW/9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963872;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=0xKTF1d4I2wuYKq+7Jak2CJD/M880B/nwD2V+eyrwDQ=;
	b=VE+i9caQNsGThgi4h/IKI/IJRJ7LUxVEiF0LOcrvf0k6rhaisCp+Meoxah2ywFT3FD2r
	 WIBicBx6U1lxs9+AcvspAfitAgEJE7ufVqEluGJZEoecBOR+uywhqf93JUTtgHtlEp1Af
	 7D0unFTBdQVklVXzkBiOXcNEb/tsiZ9d8xWrqhBXK8iZ0iNOB7BrEa1EfUL+0kUxZRX41
	 JvAjOVB901Eg8/L7FQiha0jwe12lC+q3FHHOsdjD/k18uaGFdVuY3X3DDUjp3nzS+qOrS
	 WMx045XzLPhzEn6N7CK1pSUIfCew/gCrK6t7fgAqLlt0/6y1yXfHfmNiH+m3DO7ncYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=D1j7ZYdA;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GKVVJ8AP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E971606A31C;
	Sun, 29 Nov 2026 14:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E971606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=D1j7ZYdA;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GKVVJ8AP
ARC-Seal: i=1; a=rsa-sha256; t=1795963861; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=i1hOd2uD6MC+bwi0J/agsJwOZ+v5uAQBUkpscjdXNDX8M7dn4/H8Nc5wxDdly0CvkI
    JMtjUYT50zWt2LdrJKX4XkYAuRvfehutOsLQ4Rf0yD/rxDLifPqfFu16c76BQmnNcF12
    mK3fsr+uBzz9i/8LDgRjWXva4Z2+lk5mdKBcMRSGq3bXoplLwCE896CIeSA0vX2RWhAX
    izpEGNnvcSXFMMTgaEZ3GbZWuriomB6kZEZqbVE/0RKLydwb5Yicfe9o98OVwSpsHpiM
    wLkpW8IK774O4FMq1vyWjYy6wG468R7V/yqGwhdiYmHHkeD20YryGr5at498tvsM6u9O
    racg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795963861;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=0xKTF1d4I2wuYKq+7Jak2CJD/M880B/nwD2V+eyrwDQ=;
    b=DWcZgqluDvytVV8WHTneUbKI8C7xIrGUOWyUX6NIx7TXC/AjIYWxwL8GMV9+0ON7LH
    Sik4zd0ox8fy/MjfDf0opdyOx+rS/7Wgy3fsFJSE9omxAXXoJx0hNLWk6GY9fS79da9K
    UsUjcp2oI/pKzKvcomQiEThbCyXpaF5i6Kfvgn55eVlWbhYJR7gb74hFFHIumVpBMeMc
    CI1CJtOeAfz5xjix1G2/cVONms+MPUrGdEtz+Szc6D69U3aW6SLFm1xU3aXedKaN8ip7
    EcER1GnpStjKXeoyTqq/+sXohvuxm0Wm+vXr/mhynvidGRl92eGDpugmQC+NhyJRlNUD
    s22A==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795963861;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=0xKTF1d4I2wuYKq+7Jak2CJD/M880B/nwD2V+eyrwDQ=;
    b=D1j7ZYdAQDtIeiqwfsCt39scW8TpZFs2Tn6g3uBkqVb0I/JNJqc9dpVYrlbAGTq/Dw
    tlq0ZaJbhl2sFyqsDLSiKfHkTxNpw+EQ2PRCgXQHtXd4HnRJfqzrC10Z6LlU3n2rRVmw
    JravGBwAteUZeCZ3aJ5T6MhQeknaqdtYUCwwI+M553PTNY4VxPAggwhV+L2i3qc/cSHL
    VBRi2VjkpyL0y59bgsEMuktvzr5x4jqBetrsSh/4UHQoeuFIK8CebLIbOZ5j5M6hi+MZ
    fk4ToHzDncd4jUH1ltnMTmH8JsR2EAn70sjJYc1GAli5gRPsLjNKU5KmcT/gN8ZfMyDY
    QVrw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795963861;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=0xKTF1d4I2wuYKq+7Jak2CJD/M880B/nwD2V+eyrwDQ=;
    b=GKVVJ8APjn6hgPOeM5cAjestnj/5XGPlFhIKd5JMfQq+NPSSyDeDz7KOsnL4KuDVoE
    tYHB5q0VjWVqajODs6Cg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrV2JoLz8iN6vgqZfTPG5usmXr0SXvybw932dqN"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22ATEp0OkC
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Sun, 29 Nov 2026 15:51:00 +0100 (CET)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.11\))
Subject: Re: [PATCH] dmaengine: jz4780: handle clock enable failures
From: "H. Nikolaus Schaller" <hns@goldelico.com>
In-Reply-To: <tencent_FA750B9CEA00B77EDF2A0FEA5F8BBE20B509@qq.com>
Date: Sun, 29 Nov 2026 15:50:30 +0100
Cc: Paul Cercueil <paul@crapouillou.net>,
 Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>,
 linux-mips@vger.kernel.org,
 dmaengine@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <F3AF96DB-1CA8-4998-8308-98F681DA237E@goldelico.com>
References: <tencent_FA750B9CEA00B77EDF2A0FEA5F8BBE20B509@qq.com>
To: Jiawen Liu <1298662399@qq.com>
X-Mailer: Apple Mail (2.3826.700.81.1.11)

Hi,

> Am 29.11.2026 um 13:53 schrieb Jiawen Liu <1298662399@qq.com>:
>=20
> jz4780_dma_probe() ignores the result of clk_prepare_enable() and
> continues to configure controller registers, request resources, and
> register the DMA controller. A parent-clock failure can therefore =
publish
> a controller without a successful clock activation. Later probe =
cleanup
> can also attempt to disable a clock that was never enabled.
>=20
> Propagate the activation error before touching the controller.
>=20
> Fixes: d894fc6046fe ("dmaengine: jz4780: add driver for the Ingenic =
JZ4780 DMA controller")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
> drivers/dma/dma-jz4780.c | 4 +++-
> 1 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/dma/dma-jz4780.c b/drivers/dma/dma-jz4780.c
> index e610aba094188..c1438bf3336b0 100644
> --- a/drivers/dma/dma-jz4780.c
> +++ b/drivers/dma/dma-jz4780.c
> @@ -902,7 +902,9 @@ static int jz4780_dma_probe(struct platform_device =
*pdev)
> return ret;
> }
>=20
> - clk_prepare_enable(jzdma->clk);
> + ret =3D clk_prepare_enable(jzdma->clk);
> + if (ret)
> + return dev_err_probe(dev, ret, "failed to enable clock\n");
>=20
> /* Property is optional, if it doesn't exist the value will remain 0. =
*/
> of_property_read_u32_index(dev->of_node, "ingenic,reserved-channels",
> --=20
> 2.34.1
>=20
>=20

there seems to be a patch for a related problem from 2025:

https://linuxtesting.org/pipermail/lvc-project/2025-January/003978.html

It was acked by Paul but I could not find it upstream.

BR,
Nikolaus=
