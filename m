Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796897824;
	b=NAxB1x7brSlk4Ev8HwzKU5rHiSVWBrNRsAynAfFdNRVaVEdCLORJZ6lRyI2TiOLQfXX0
	 USbBZGKolO6lfPj1EfYfcILIPveV3obMB91RxHoYkWJz8ACmtwXswsaZr7X+maHAu38Vu
	 6TmTgET4Ve3ysDXWsimX/WkKOIAyuzITFw0iX+nZaYaYzzKKiZuiWC7Ia50r9U2cQu9sW
	 qaS0eC+twO2ozRYZE1U9fTPlUJd1TygYSNTshVtAN09xudT51ntZHozAEw3S/Xd7MfYFj
	 mlvt105Qj0YakJZ0arz3urGL5JJW3mzThgGst9H9N+tBoqbJdrZeNNFXo4SuqCjd5gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897824;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=8x/gmmI/DcN+KM5pcDfqH0gtGtGjrQ9Su8QXsPOh31k=;
	b=NXd16KT8JAvpUhMJ1uGvHs/XwH20A3vlf740XXEsYYPCJQgDR7//zKTCa8NC83ulyZbn
	 c1YMIgvk3HS85O5Lsqyxjfjulew70VaTjyfw8uiIHZaDjXj7romsydrDSqybBOG1nbn19
	 j6omwbV8gL2gosUct8nxxAjEy4pwgk8VMXE++E7ziCFYf59Ru4iA1GWpopof3bVYPDD2r
	 P1obr4pwFLpEtCMnBsAfbnExscy5v/YwpYuY5D/OaeyMkzPL+RjRUnWNgsa7kVDv5kQZh
	 bxQnjPj4m0xHF4lmJFugGM8Q9Ib8gGSC3lVSGQdFb/aotZ7r9jBGW8YpUj84HOodGRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=F+XgAFKX;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Gl1gTrtf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6239606A339;
	Thu, 10 Dec 2026 10:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6239606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=F+XgAFKX;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=Gl1gTrtf
ARC-Seal: i=1; a=rsa-sha256; t=1796897806; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=s6wz6MxQGPMXYR5dYS/DZ51tfoMw+Thw+bH+TharURg4Y4gPWbib5OjjG0fTz63YTw
    jrljBEgEOBic0bKDOhn8rdVLnZ4TiD6uU1somvgyLEP27RWIP0d6wSumi78kB86QTsbi
    cnzL4TFWLoRAI5a04SOW6ZK/1FaLvXRNctu99kZg/I3sFEp8HGt4yRUhHARNvQmUGiSA
    N9q3vMpRoH2o3iZAzkZFJh3C5WNON7gWFl8hY8OGPKYIywLMGMKx7FDTwPoly7APUVj3
    d08/TwdZoLv5fJWsBXUw2PQudFQ4sQx11805nGQayyPSTLUHUlOM2W1gYb7PwtoADFBG
    +WUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796897806;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=8x/gmmI/DcN+KM5pcDfqH0gtGtGjrQ9Su8QXsPOh31k=;
    b=XVdDzAdejHlP7rkQp38NkO1gr6Le1TSLLnyKPTnSuiIMci7YgFuDuOFOfIR4bUupQd
    l5Q/eXgK/fBAiOJjE2+WbMW2EVVvSKx1+A9jEzn8AHjkhLpgi4spgjlNxSDETNrtoS1y
    mnJccPLzaU7MN/RXMntGAMKc6NGF9scczSQqWjpJ4YmQgM2oFuH/HOzA4p8VxTjXOfj8
    YpwdZavA6Zy9fRJA71bJQyyhrKBaZm10RVlkD9xOVLYWjolo/tefzOCBmbgt7zDoy7lO
    DcPbrrGFVrt3RmY+EQKjej/827eLfAhj7xF0okfIgROOx0RQK19xMa19iAKouP8R18Se
    eM8Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796897806;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=8x/gmmI/DcN+KM5pcDfqH0gtGtGjrQ9Su8QXsPOh31k=;
    b=F+XgAFKXTnaWssIgUalb5N85VqNnKrecS9W+sUDtKMQcryi3f9R3oEQS4tLxfAfWT0
    MgKhfS6nh6GkRaXJtfcYUiaSVoQN6uYHvHtHF1AK4ItNYiOjBmMNOzJ8YquIcHLyTHil
    6qQjU4ME84mnIF69WkLlo6SQUBLVJzFyi+ozqze1qGz7iJDV0lGai7p4EhcjPlaMtyy5
    u72GJsweuIxZ/KF4c3jAWi2dvH9NkKZqThodviNy43hQjbuDqg+qmrTeSp/hRfvKTzhR
    IpmkJhnJtNvESKvJCRi3ACZx84wLyL+cP21kZ6Ogn5EkjfXDZDZRBQxxfnlsBILSgSlc
    S7kA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796897806;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=8x/gmmI/DcN+KM5pcDfqH0gtGtGjrQ9Su8QXsPOh31k=;
    b=Gl1gTrtfsmqUVTOJ6OuiBsxXVM9AmVz41qMidl4kY3kzUr0MOJ1V0EMVMSsbVNCw9q
    oRHvtDSOPB1Jyvh5MeBg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQj5pZn8iNhl/NHsjO9Re0/20l/7JnG3uOSY9y"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BAAGkBxr
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Thu, 10 Dec 2026 11:16:46 +0100 (CET)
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
In-Reply-To: <e423822584057536d515b8073b0256a812c977d0.camel@crapouillou.net>
Date: Thu, 10 Dec 2026 11:16:15 +0100
Cc: Linus Walleij <linusw@kernel.org>,
 linux-mips@vger.kernel.org,
 linux-gpio@vger.kernel.org,
 letux-kernel@openphoenux.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B617857D-006D-4373-99E3-E98D5B5B0800@goldelico.com>
References: <13f36888f308127fdfb0ab44d568bc484369a4ba.1796897263.git.hns@goldelico.com>
 <e423822584057536d515b8073b0256a812c977d0.camel@crapouillou.net>
To: Paul Cercueil <paul@crapouillou.net>
X-Mailer: Apple Mail (2.3826.700.81.1.11)

Hi Paul,

> Am 10.12.2026 um 11:10 schrieb Paul Cercueil <paul@crapouillou.net>:
>=20
> Hi Nikolaus,
>=20
> Le jeudi 10 d=C3=A9cembre 2026 =C3=A0 11:07 +0100, H. Nikolaus =
Schaller a =C3=A9crit :
>> PD21 is listed twice, leaving PD22 (MSC0 DAT3) unconfigured.
>> Correct the pin assignment according to the X2000 programming manual.
>>=20
>> Fixes: 943e0da153703 ("pinctrl: Ingenic: Add pinctrl driver for =
X2000.")
>> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
>=20
> Reviewed-by: Paul Cercueil <paul@crapouillou.net>
>=20
> Cheers,
> -Paul

Thanks for the quick review!

BR,
Nikolaus=
