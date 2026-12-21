Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797851105;
	b=W4gWcS7aTMgG+NFlwJQDP/B2JH7FOtayawWwf5BAvZqC2egN9L6jeqChTURwdUMhveTr
	 hCCCnkhbIhzUkRX+dwDasp4fYiEtPhRYGx0NRGGQvU+opzRaSX9KI9AAvjo9Hjm+6wGk8
	 UioHBLevb7ibFaXp1n9eTz2/hnIJbeAkQhAVgkr/stT6SmaRp4oWKwgqf3Ma70/lMMIlv
	 lBOnpNAX8uFeaP0xMCtEnDAy4uYAmIp10kAbUZAzoDq/Gfy0IgSforvbwnH9aZqdGds1T
	 v9dJrDgCYnk7EP26mgbI3kOCYGFkNJIDC270CnPqG+i8X052m9q0tba9Lxdt+z+zxpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851105;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=R19HxQLDV980dDuiTR0p8XlmsB0D+OmVLsy2qIhXcjU=;
	b=XM3X4e+PcbOqMbckxerBa9lDKbXLXOkPxjpf0JKEdwonZIxXHoSUQQI7hhc1DVxOrHe5
	 QOHdJP/TSaQN1mvbpCAKixArb4inJzKOZtFj2TelVN3XmBN291HESCABg27WW/hOYgFPg
	 byrzeKNVndAXNYQBy6AwbFCSolHk5rC+cywUM4NJPQBBvkcSgYELiPDdn8N9RtEoHAd6F
	 IQvZveNuXZiP63sTxvS4wvV2ZseJS/Xv2+6GRu5tKwrorhc2m5jsH06fLjltUdz2zlW+l
	 vAgzlrhikq/oWn3Xw56y5Cy7gd8R348451VNkXxAE3hDgNpvLEkhgmiRIY+hxiz4EwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Drf42NWF;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=dKX6AM7Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90039606A31A;
	Mon, 21 Dec 2026 11:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90039606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Drf42NWF;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=dKX6AM7Q
ARC-Seal: i=1; a=rsa-sha256; t=1797851082; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=IOZHQpjGmSUHK3l3PRG16nDNUvOqOuMaKYcucdRHQW1gttYpf73x9lQy0xAicEpKW7
    P7c3gi9taZ9+h33mI3QsV2MNLG5GHy01LbPLNFUN1tEGEFBAkY3Qq33vcUc5m5YHSyxA
    SFcfV0b4CpO9cKrjY/yFAsPufNIzQ5XfclP3UzZ5AgM9uorbDp5+cl1iY61CV3+xGIgF
    Hc7XszrkyuMVZxBLMsxcV5CCYJsGYaZX+Gri5ZhuH/sgv9gDvUX418CAhtaejgb2R69Y
    Iw+dhR4uEuznTEoO4xYMteOCyVKLmTHZxN/dMxPj+uyM/mFC17Nfhai2wW9uRlz/1lz5
    Gj6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797851082;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=R19HxQLDV980dDuiTR0p8XlmsB0D+OmVLsy2qIhXcjU=;
    b=f/q8zarvOaO2wCZQ+8hvbEBsnISEBkCwR2xPfQK90kWRmWscZBZAPmuawa+2a5I2uO
    x25WrhIjUyTFVITI0uHgVuC5xkcqkSOhF+6/dlE+84JJZw51nHIN/VsGr8Fdu8c3mJJo
    d8MIF7n2zRxrg8QjrtWS28N43WDHwUcGc+RS8rgWfoOqnzWuVy1t905AX6ifzQ5Oj/pD
    eaVb+LKuYyKi/Fn0KaP514AoWOSZCATljK51tFrKWZGLDVNnv90SPlLB77x6iQqp2joU
    ++FDv51DFTmSyg7P7R3oZMUeRxnaFMa0t+lGnDBLgl7gmZD+Vzd1UYEIkLEVQmNbGiPW
    wYJw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797851082;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=R19HxQLDV980dDuiTR0p8XlmsB0D+OmVLsy2qIhXcjU=;
    b=Drf42NWFogUSQVLRBX02zih9xAlRfvlA4rB2XD7ybI/kHDgcHfo0/w2viJN29lZgDM
    P5GNHDJ7N5VQN099rh6MzttoZtXulx8Fo7sLs3Tco/fZbnCsPlHrnrcqVhQel1MU+gGl
    /IsN+o1b5QrpO87cUDtl7oyhKIkChfsFltEGokMbjpuIjVweVjsf/jB9AkIX9+DcHbk+
    QxsgPnhY4XgIBO6FiMbHKiCtcUbS+h73I7xg0bP7thCG9TPuVZvZ/JO0UbAwvXNrfkZv
    Tr1gqVlCrZRBrV+fY1Kz9/qtPVeybwZf7kS2zmj2QK1Qph9wZ2nd16ba+9EproRFf3Um
    NX7w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797851082;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=R19HxQLDV980dDuiTR0p8XlmsB0D+OmVLsy2qIhXcjU=;
    b=dKX6AM7QnznG1SdqF/0ewxLsZlItd7lhneyYRpv+a85D2WV9IRQGnhnIXwB0xohBdo
    erTNKQyIk85ea0MF8AAA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrTj5pen8iNcNCmFbQ7ELB9IC4S1Z7m/oWrdM/A"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BLB4fwUw
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Mon, 21 Dec 2026 12:04:41 +0100 (CET)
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
Subject: Re: [PATCH 1/2] dt-bindings: clock: fix indentation of constants for
 ingenic,jz4780-cgu
From: "H. Nikolaus Schaller" <hns@goldelico.com>
In-Reply-To: <721de0b2-6498-4af4-9018-cc341fdf28d6@kernel.org>
Date: Mon, 21 Dec 2026 12:04:11 +0100
Cc: Paul Cercueil <paul@crapouillou.net>,
 Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 linux-mips@vger.kernel.org,
 linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org,
 letux-kernel@openphoenux.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <792D1FE7-8527-4AA1-8FFA-79BD07B3DF70@goldelico.com>
References: <cover.1796745379.git.hns@goldelico.com>
 <1a80f89b9697cf188bde2909312d45c372ab0bc3.1796745379.git.hns@goldelico.com>
 <20261221-simple-teal-capybara-4aa084@quoll>
 <C06A4434-BCD7-49AF-BA0D-FAC564EF704F@goldelico.com>
 <721de0b2-6498-4af4-9018-cc341fdf28d6@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: Apple Mail (2.3826.700.81.1.11)



> Am 21.12.2026 um 11:38 schrieb Krzysztof Kozlowski <krzk@kernel.org>:
>=20
> On 21/12/2026 11:35, H. Nikolaus Schaller wrote:
>> Hi Krzysztof,
>>=20
>>> Am 21.12.2026 um 11:29 schrieb Krzysztof Kozlowski =
<krzk@kernel.org>:
>>>=20
>>> On Tue, Dec 08, 2026 at 04:56:18PM +0100, H. Nikolaus Schaller =
wrote:
>>>> No functional change.
>>>=20
>>> But what did you do here? Commit msg says "fix" but what did you =
fix?
>>=20
>> ... indentation of constants for ingenic,jz4780-cgu
>>=20
>> as written in subject?
>>=20
>> Or is there a better word for fixing layout or alignment?
>=20
> What did you fix in that indentation, I am asking.

Well,

=
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/dt-bindings/clock=
/ingenic,jz4780-cgu.h

and this is the same as I see in my local text editor and therefore I =
submitted this patch.

But here it looks ok:

=
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/in=
clude/dt-bindings/clock/ingenic,jz4780-cgu.h?h=3Dv7.4-rc4

Strange. What is correct and why? scratch("head");

So there seems to be a different view on the same file...

>=20
> Best regards,
> Krzysztof
>=20

Best regards,
Nikolaus=
