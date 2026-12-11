Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993090;
	b=4Gzhx7V0yBv2cgb48HUW/7WKpkXW5ZLVqKR1AbRXJwJRqoQ6/4342QCjOY6ikv3nsLFu
	 A+gPT8PtHKjR1DmXfvuKUUHari78IwX5kGUZTDSaaUkkNWlzCuHwoFuObDrvpP86+0dZY
	 6ThIr8P8dNFBlZwPWLDd/WAMxRvY93CNznk8SEmyBQC0klbdNK/6hJaaRoxHAZwtBs6kv
	 lVnr4zsj1GZhIEGStM8Pl9dCsS/yXQCN3kixgL/5ywSCTS+TVaV7sViPAzcmV2cI4PLJB
	 kQRz6LxuP4k2nhBbdPlIBIQfDhUi3pTm8Tr8be2osgPImlQP5v1IM/9eU5dPFUFJYcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993090;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=klO5qjCXjgbcs73pXdqftp/no2IUu1mhG04ePOhy5cM=;
	b=sw3P+0MIk7IgyowjoulIQSaouMhX9LJoHSo1TxvvpoevErgzVQbstKZ22Jsi15yi4T/n
	 0khPF62xuxtEk1sAqe1CUxBrkudpagHpd1PmUT64Rbv9BNXk6gNAIwNAzknMAFWot/wb/
	 7HPLTwTd46qZXyWnigmjMlLtCBZkwcr9sCJFPudcEB2RiCGzGbz+gT8iwPafNWvEh4CoS
	 vprlDArto09XRrJR/EJ/mmsZWhaoVc7FTlkY0ryulvkE2O7ucvtFPXPG0nyQyhEiiYak1
	 F4AIVSNT3jUVm1HErWUOKDTuqhcq6njOMpMVBlugWwHnEzJLR7IKk5F30AwGzvirCoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fzGuGDyo;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=u8bomBZ1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEE5606A325;
	Fri, 11 Dec 2026 12:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BEE5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fzGuGDyo;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=u8bomBZ1
ARC-Seal: i=1; a=rsa-sha256; t=1796993072; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=lfQ44njDI1BvvDMRLW1hsO+TumtvceQU5C2/j0CknuHphdug/1SFye6VMXmXUudFrg
    i+MowqwEsgfVk9sMwBQADyYjWjBUQ28oQB56BbtmaWymmcuY6jXaN2nTO7jPliYsj0P9
    FPGyx31pxGtmx1QasaE0lYsDmUztoWSK1bnD/pNybBG5k0fdirVamTXRu50ME0uqjpdv
    ltUnSLs680UZqAokisfnOCNHLEXi06pvJ3UigQXKE0Npxg1d4UJCfukXTdEPW6t/ZhjT
    JLrBc8NI3MdAs6cH5wivoW3Qjqh0ykC9Eja2HbFjo456QelwM/jKD9ZPZZwEL4pIhV0k
    G2gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796993072;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=klO5qjCXjgbcs73pXdqftp/no2IUu1mhG04ePOhy5cM=;
    b=Waeh8a7k72vWR1fHnudxfZiCw35Nz85f7aJiHwKQvjXifzp6caC3A/7sLQgXoCKn6l
    cIaX2JsfiTuqNpcKqlnpClsFhRCwXRdpzUcGXRZI0Ka1zDc9DzBCoGrLQM8IaaBatetA
    uhIRkDE6xx9gY9PSl8/YW8/GMqv3VEHFm6oeNo+pfXkVWChkfj1peyIsJu5u9KXn+Vr2
    Q5cP78/cD8TzhYDOoKk23cfsiKu+yCGmqCX1M6NbSc7ztHwrHN5TzBEf/cDB5dT4B7tE
    ACvFbsH/a4BuaIPColBQSQN0dc+YqBgDVxLI08r2wOeffLa8w7X+USosiIEhZ9p7m+od
    9QsA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796993072;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=klO5qjCXjgbcs73pXdqftp/no2IUu1mhG04ePOhy5cM=;
    b=fzGuGDyoV8RoDpcpHVY0D5bg8/+WXbh9pXlWv4zjhwrHHXKdKo+4umlJhjRzAJP/oM
    XBQPtoJKWvs+CljEfTzI8ioKxY1ys9CQr2c2Pn4n1vPtBSwZhNVFi/YkMA6Yvl2prAS1
    BcnNAIWH0jyaDpgwe6CC/NMSMLNBz1tiKCH/BDKLXm2zsCozCGjZBc6h61SdsmmVjgoN
    7uo2AeSIZ9utE5GZEYaC7ENFnY2mJzHeln6NYlyDgN7C5AHPHSVHfF5w3CjuaQRcJwzn
    JibPrx0Cd5cnn+aR9eizRJvUtCr108KmpNKYA92PXQVbV6hESoF8M4gXi7aeYi/CqEJJ
    9NDQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796993072;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=klO5qjCXjgbcs73pXdqftp/no2IUu1mhG04ePOhy5cM=;
    b=u8bomBZ1vGhdAOfbidmr2M34zMC9qD8+AGro+ve+HB80aWRnH3CFydRq5nsA+8t/tV
    urVhsT8LjTdbq1SBF1Ag==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrViJoKy8iN5rYnMCCUAK+Wp7VtGhfulp2WrHiB"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BBCiSHhl
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Fri, 11 Dec 2026 13:44:28 +0100 (CET)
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
In-Reply-To: <axvlx0_i8xO7j9MV@alpha.franken.de>
Date: Fri, 11 Dec 2026 13:43:58 +0100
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
Message-Id: <37F076F6-14B9-4E45-A47C-F857125CE80D@goldelico.com>
References: <cover.1795886445.git.hns@goldelico.com>
 <axvUl8mtnPGQoc4n@alpha.franken.de>
 <6FBA3C25-7070-4DE9-A2C2-2C0D035F20F2@goldelico.com>
 <axvlx0_i8xO7j9MV@alpha.franken.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
X-Mailer: Apple Mail (2.3826.700.81.1.11)



> Am 11.12.2026 um 13:00 schrieb Thomas Bogendoerfer =
<tsbogend@alpha.franken.de>:
>=20
> On Fri, Dec 11, 2026 at 12:38:54PM +0100, H. Nikolaus Schaller wrote:
>> [...]=20
>> I have reviewed the conflict resolutions against the submitted v3
>> series, in particular the CI20 defconfig, the XBurst CPU wait
>> handling and the JZ4780 Kconfig changes (we may revisit if we
>> add support and have tested SMP for x2000 and x2600).
>>=20
>> The resolutions look correct to me and preserve both the previously
>> applied SMP support and the intended platform changes.
>=20
> perfect :-)
>=20
>> Thanks for taking care of this.
>=20
> there are still a few ingenic patches pending, can you qualify, which
> are now obsolete and which are still needed ?

Is it possible to get a list what you consider pending on your side?

BR,
Nikolaus

