Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797062301;
	b=0R1hBSaDl747CmOGs8S8lFhctfv3wLqSSzcfxmmHFLib9JAwiwPZ2jiBXP9J0E/VahGg
	 X30FVo+qui2HskDS9EWfzHhbRco9apWe1A7yqFiOVgTDI9Qa4/99PeUaCmXVhPMCjJYcP
	 7ynnIiHYSlZpgLInSR/Wcz++507BsdNvwrhNhpg0wRyjMuemJ9gspN6IqRX626vxL4AE7
	 OYtwHvglHOsU3xGD6QCjSepWU9spYIwU2jaj04r3tE2meLK0+4b/1kl2ykQXTuuGqFTG7
	 dQ8P/dYHszVrjpa2ZJHqJTxe4kIIG0KWz3LQXS8UzfGsg/fxUAFcmd/cGui2kCbtmFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062301;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=p5FjLjXEJUepQXCMjQje+D4LYTtQmzYWxr0en7g/wYQ=;
	b=sxfP4r/eRurM0Gf8dbqEsXS4XcS0qTFWeP2Tq+JFCtKQ+uD8MBzeNkvRRej7o9QihQ48
	 QfF4vSp4Rb7Gmho7b5HpOZfdB+jYLEjIQ47WD3FWlBANjkmhDXsGOmwsdFXQ1loHGSCnD
	 XDzXQd0qe61OvAtEvXc4IJMvzeB9Vb3SjMReHsINks8IrIv1QCTCf/4mLZComyroTfIla
	 Dh6a9VAUtozt6mKrPITpy9W3d1pV1gOLrSuD8ALsm/Q5e0vEcwJTvA6wJz+5lxN6fviMT
	 T5RyXtmtwnVMY1vShqe8oODrOdtq7E87uq+RoJ76ei8ctCVj6PdbRJPjiCWHoohB9rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TAQDaGGl;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=P4HlYXUw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB1F606A31A;
	Sat, 12 Dec 2026 07:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TAQDaGGl;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=P4HlYXUw
ARC-Seal: i=1; a=rsa-sha256; t=1797062294; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=fu85M1UWTBuxZ9quxncdfHMwmyy37OF1gY2sM+xs51lQf8pLu+r79gQ9j23/0ggctj
    B69tKJFrgYwD/LJyrCYXEMHmuxSRWzo7n68Owh1K326v7MYWret4fr2qf6SZszlXi1bG
    mCnwDmMhW0kny5yfwvAH+At7YqRihAyUDREKhc2EsG/bkOIOHW228W8s3jySzS9XA5Mz
    ZQHqdgoaRp2akVfSAr0zStfs6gzkbkieKSBiS+9ARlI/P+SFWLewuw6K1LzlScdfT1I/
    zG0Wg0OWE9VoqsW1ZVfEjluMvdiDKAYLZAWiKn5Lj314tuIsN5TMkWPamJDPNIsMtnWG
    aJsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797062294;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=p5FjLjXEJUepQXCMjQje+D4LYTtQmzYWxr0en7g/wYQ=;
    b=Ouf+5c607nvfPobk2RFYr0ekoDhHdmSfYvTCVMUhox0IhT1FI5iMZQlXkudKs29Yln
    uoh69dqCc+hmn3Np4gItfK67fraVabZbEsfiQzx8L1LJoCTxPSN0zyM4KsABleau5lip
    reOrnOZo3UEY+oRyPIXCUEGPCcCUPE2lDhDV/L007ijrqsioGdncqmIsrU3FRAEsi9iS
    NsD4pWkE8UHuqEZ3AV7RSXs9JP+/Ih4BI2Hn5npP3UzW7Wi2azTwsh6339vWJH3iiOZ0
    gs2USyNCzmrdmXPxD5+uYHIledJaLzH3O21itvzosH5EqyaQRgtQo55EdtVXa/xZzlz3
    MF7g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797062294;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=p5FjLjXEJUepQXCMjQje+D4LYTtQmzYWxr0en7g/wYQ=;
    b=TAQDaGGlk/aAbnjS5Xej1NEIqXdsM7ocicAD4bHBjRkAXm8IfyLip62POBAlFRNiE8
    SIcvabmfhUE3ue3Ia9OSOvSDb68B5opM8twn1k0vLiXdozMsv4cwi27fcME2ldFh4xK6
    LmO+XHOqyvmebdz+YR1LWA8EKgco1+DApm1/y+WU0xycBIgxFJJnvElL1I1+gyAwEjFm
    GbtacZVo8olWsJNwWPSbdQetQDtJcFPu0OIfxZdq7K//puDeAobpClN1NIbB4gZd5Yt2
    zmuQVRy5BdHK+eameWPItaUqCQq1xSFR3G4GAWdxg5BYiuu4/Gvc0G4euXMm84kfl5iT
    1CwA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797062294;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=p5FjLjXEJUepQXCMjQje+D4LYTtQmzYWxr0en7g/wYQ=;
    b=P4HlYXUwvoJDNayr2mSl8ZfhD5Pua8eKFox03yPpzCJoyKPDvVw0ZlkPkFRTJGFTkU
    /r/hkipUQJWNYOB2xtDw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrS3JoOnMiNykOZDeLgQISPUC8P3feKMfo/VX94"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BC7wCKMe
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Sat, 12 Dec 2026 08:58:12 +0100 (CET)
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
Subject: Re: [PATCH v3 0/8] MIPS: Ingenic: Add XBurst / XBurst II
 infrastructure and improve overall Ingenic SoC support
From: "H. Nikolaus Schaller" <hns@goldelico.com>
In-Reply-To: <axwAcAotHqFFakZF@alpha.franken.de>
Date: Sat, 12 Dec 2026 08:57:41 +0100
Cc: Paul Cercueil <paul@crapouillou.net>,
 Paul Burton <paulburton@kernel.org>,
 =?utf-8?B?IuWRqOeQsOadsCwgUGVuZ3BlbmcgSG91Ig==?= <pengpeng@iscas.ac.cn>,
 Takashi Iwai <tiwai@suse.de>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>,
 David Heidelberg <david@ixit.cz>,
 Paul Boddie <paul@boddie.org.uk>,
 "Maciej W . Rozycki" <macro@orcam.me.uk>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Vinod Koul <vkoul@kernel.org>,
 linux-mips@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 letux-kernel@openphoenux.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <F4EB8EF2-1458-441F-B606-04EA150EF93F@goldelico.com>
References: <cover.1795886445.git.hns@goldelico.com>
 <axvUl8mtnPGQoc4n@alpha.franken.de>
 <6FBA3C25-7070-4DE9-A2C2-2C0D035F20F2@goldelico.com>
 <axvlx0_i8xO7j9MV@alpha.franken.de>
 <37F076F6-14B9-4E45-A47C-F857125CE80D@goldelico.com>
 <axwAcAotHqFFakZF@alpha.franken.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Hunter Laux <hunterlaux@gmail.com>
X-Mailer: Apple Mail (2.3826.700.81.1.11)

Hi Thomas,

> Am 11.12.2026 um 14:53 schrieb Thomas Bogendoerfer =
<tsbogend@alpha.franken.de>:
>=20
> On Fri, Dec 11, 2026 at 01:43:58PM +0100, H. Nikolaus Schaller wrote:
>>=20
>>=20
>>> Am 11.12.2026 um 13:00 schrieb Thomas Bogendoerfer =
<tsbogend@alpha.franken.de>:
>>>=20
>>> On Fri, Dec 11, 2026 at 12:38:54PM +0100, H. Nikolaus Schaller =
wrote:
>>>> [...]=20
>>>> I have reviewed the conflict resolutions against the submitted v3
>>>> series, in particular the CI20 defconfig, the XBurst CPU wait
>>>> handling and the JZ4780 Kconfig changes (we may revisit if we
>>>> add support and have tested SMP for x2000 and x2600).
>>>>=20
>>>> The resolutions look correct to me and preserve both the previously
>>>> applied SMP support and the intended platform changes.
>>>=20
>>> perfect :-)
>>>=20
>>>> Thanks for taking care of this.
>>>=20
>>> there are still a few ingenic patches pending, can you qualify, =
which
>>> are now obsolete and which are still needed ?
>>=20
>> Is it possible to get a list what you consider pending on your side?

Neither patch is made obsolete by the infrastructure series.

> =
https://lore.kernel.org/r/20261110-mips-xburst-icache-vi-v1-1-efba689606dd=
@gmail.com

For the I-cache patch, Hunter announced a v2 taking into account Zhou =
Yanjie's
original 2021 patch and the review comments. I think we should wait for =
that.

> =
https://lore.kernel.org/r/20261111-mips-ingenic-l2-war-v1-1-0d9dec232a7a@g=
mail.com

The L2 cache workaround addresses a separate issue and is still =
relevant. However,
it needs to be adapted to the newly introduced CPU_XBURST2 type, =
otherwise its
runtime CPU check will no longer match.

So I would suggest Hunter for updated versions of both patches.

BR,
Nikolaus

