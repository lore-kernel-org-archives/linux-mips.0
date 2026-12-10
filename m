Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898566;
	b=BP9YoW4Y9zqYp4NcPPzBFxwBBJseuIPM0BaWZaBBhGlUuHkhl0pvCpQMntK0sVKVzNMg
	 4VwAZNb1jws/POBK4RviwJDhZV0An/iuTWTuaPYBbSfZWCtS4BA4LJp32bFTsHLNaibtK
	 jliIUGtUewKltP7ezSUou/4RkiRYfx+cRFbUnc+7SChn9Ir1k7fkB+RZAswdAHJ2loHtV
	 8rwh6oQjHU3Nfq6XwusFQiC6zTB/gCNKry4+D+cwIIhS51kYxYckJYTVDJga8Hgyf17qD
	 z9i6ga/tXfKHOeTA1u1ApggX4cK0PBn9W/w9KMVJx0+yivHZAOGQ2rxccoiVy7UdX9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898566;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=PzTrbpzCetAHbYJ2LNH6Y3bhHNOUY0tA9ar25V9D4EA=;
	b=L6oMFwAyBrnwQPf61jEBnflM+XfQPW6s+jvgE3F1FdpB9wuXIvWhNWxYIxg0NilwLpT5
	 oqGM5383Ni0bwftdsokAbC+aLryZEFe1g6bBP5SXSbGb628CtXsMkjADoe/lZXgVCmb8i
	 jRfvFWHNh8X9UppLeAUgxaCZJBFREsIwPSC9mUXW3SoI3pqWLHqlq9dXtBoiB1BWjmf5g
	 AsdKYpyAF/LgfhCsk1ZYXxR4sJQNnX1TmSo4C3TIyKN2BpkohAvkJPEMkTyzLhoRYlpWn
	 UyUan7lAAuXLU0pckEHStQptCqpaR4yOq4mzhOYcLGlkSfS2NwK1kT26JbmztTzmu8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=B2mkHWW8;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=+vmdgdFz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47118606A323;
	Thu, 10 Dec 2026 10:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47118606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=B2mkHWW8;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=+vmdgdFz
ARC-Seal: i=1; a=rsa-sha256; t=1796898549; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=l1LvQXVb6U7kCXR1u3ANAADZA0e8exqGMOFFixeh0Fu8if1atbTfDPfDuPZAi5maht
    ExPCyfDYrTcsT6R2IChCm9ZlZtylZeu6pgCCfyYV+ocCNvNiEVI+r+CLNbdM8n2UplH8
    0j1v6XvThpzQWV4F+1spz2Up2+b51NfXVc7KL/WeHJ+Xgc5ZebaY3CIofxOFVtmJlCJt
    T3j3i4irziaMDbioSWalD6apdfpGzdvmVqavh6wt/NHf5oPHXKqLpA1F4OKsHeraNhYY
    JWH2RzV6fqflH6VJzJm4R92ajOgmEE/BjqVs5iT72r/Mcr5vnuzKJYPmddSBYPhuZVyI
    dJVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796898549;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=PzTrbpzCetAHbYJ2LNH6Y3bhHNOUY0tA9ar25V9D4EA=;
    b=D0UdfrqDlpjgiqM5KSAkqKne/E9SQt7f7DKoJBAOhRFt+BQ0m21snUOnWz/ScC2djR
    tmXMv6seD8ENa9TcScXKjsSg8fNcAsi9goEybRkegDAnfVZFcgtgtVQ1OsDOFRJV//j4
    jRO+3s2Vu8Fc4RFtscTDhDq91TcIVLsdRrcVDfaLvGIIz7puP16qy/Lm5oUOLJy0LY4t
    ctms2VDlEn7z58Afq8nfigZ1bg0ziIijNt1CQJ+JFuhjdOKTOlJ6c0acm43fY4LZn+Ea
    pdEoIN3PulaJku+9JeTfkgMyJ4w94Mazbx+nCnHbXmm0XBRYSshOXhDseicHaaEx3bCa
    UXwg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796898549;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=PzTrbpzCetAHbYJ2LNH6Y3bhHNOUY0tA9ar25V9D4EA=;
    b=B2mkHWW8FprzktDdHBOudwXSlRU4fsXhEcI7DXuorRsTvw4YxsNnSCX4tCmY89Cv7s
    Y/de8HmLuulu0Z2xUJ1bdR+l5DEdbJ9aIrfaw6Wcren2pxDNNoI1RA7iut+HTon0ctMJ
    n57auzeWw0IhDC5sc/nPKkoAwU1BPbUPd2jZTWSZKYQ3uaIdVW4TJb+pUMfFFlgnNDgb
    K19rPJU15G01JAS1lItxzlOWF38vHwukK9CONUtR23G44Y1g3AEEkKyDSO4N+gL/czYE
    JHDSV5M/SWdOJe0y1hiFrni/ZlM1w6a1PHzJiZ1OkPug33ufvzGj/Zv1W95P+vDpjAgQ
    wR0w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796898549;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=PzTrbpzCetAHbYJ2LNH6Y3bhHNOUY0tA9ar25V9D4EA=;
    b=+vmdgdFzpyEq/3ndc5lLEdwtZz0OQKEG96roa0hKQyUIwaIMrd4mXdBGHliZNKvpnD
    FxsO0yCgDX1DF0hssIAQ==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQj5pZn8iNhl/NHsjO9Re0/20l/7JnG3uOSY9y"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BAAT9C2Q
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Thu, 10 Dec 2026 11:29:09 +0100 (CET)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.11\))
Subject: Re: [PATCH] pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group
From: "H. Nikolaus Schaller" <hns@goldelico.com>
In-Reply-To: <B617857D-006D-4373-99E3-E98D5B5B0800@goldelico.com>
Date: Thu, 10 Dec 2026 11:28:38 +0100
Cc: Linus Walleij <linusw@kernel.org>,
 linux-mips@vger.kernel.org,
 linux-gpio@vger.kernel.org,
 letux-kernel@openphoenux.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6A0B2143-1F55-46AE-B615-720BD83E9FA8@goldelico.com>
References: <13f36888f308127fdfb0ab44d568bc484369a4ba.1796897263.git.hns@goldelico.com>
 <e423822584057536d515b8073b0256a812c977d0.camel@crapouillou.net>
 <B617857D-006D-4373-99E3-E98D5B5B0800@goldelico.com>
To: Paul Cercueil <paul@crapouillou.net>
X-Mailer: Apple Mail (2.3826.700.81.1.11)



> Am 10.12.2026 um 11:16 schrieb H. Nikolaus Schaller =
<hns@goldelico.com>:
>=20
> Hi Paul,
>=20
>> Am 10.12.2026 um 11:10 schrieb Paul Cercueil <paul@crapouillou.net>:
>>=20
>> Hi Nikolaus,
>>=20
>> Le jeudi 10 d=C3=A9cembre 2026 =C3=A0 11:07 +0100, H. Nikolaus =
Schaller a =C3=A9crit :
>>> PD21 is listed twice, leaving PD22 (MSC0 DAT3) unconfigured.
>>> Correct the pin assignment according to the X2000 programming =
manual.
>>>=20
>>> Fixes: 943e0da153703 ("pinctrl: Ingenic: Add pinctrl driver for =
X2000.")
>>> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
>>=20
>> Reviewed-by: Paul Cercueil <paul@crapouillou.net>
>>=20
>> Cheers,
>> -Paul
>=20
> Thanks for the quick review!
>=20

Well it appears that I made the same omission as ShanShanZhang did for =
another patch:

	That's an old commit, you'll have to Cc: stable@vger.kernel.org.

Should I send a v2?

BR,
Nikolaus

