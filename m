Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796540785;
	b=D/I60Cuo7gEoq6Gi2uGw6z6E0CPLnpo2ciiBmj6P4anHs30+bmh/P4qPJOZcoc0Pr7/9
	 Dy5XQEQ7/5USsaoJeKbZVV8VsqzPRfeVNdf1hcM8UopgWHcjqpE0Iq21i3HN2iou2AR57
	 eSUmx1nuFkXgvyIwWDaXPGhnp6+cKFhPChkdloy8U8SkziZI6Iooi5221QJ8CV4f6Nz9q
	 j9sP8ye9X8F/51sMBSK8aqGx9Yr+eMWktDQgLZnVd/wqk9Hq1+pwv2L+UdXOAiH17wGZ4
	 djq4aN+lB+QEzWezhd2H6UsuJgRgB+itvszYjM1JEfSTvo6rAmQcBLYSBFIPWLZDwiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540785;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=HzppWyy2JA+1ChMiFTFNfHEhZSffpxAhR8c4Lp/k/4Q=;
	b=Ycp0UFbrLEJViFAnQ2JAq6f/nKQ9Fzd1SVVeX6ZiV/WAuxSUcILJix0+xathrsas+sWD
	 P5/fRlpjusGPwcwdAzFaD2007drbX0v9RF8exvhZdZWlZnf5Cpl4Flp+OPL+bYN6k0vPg
	 arTPGg5Cthn4Y1w14jdc8E8641ErfVweV5CyRKqVit5rMN5RzX/f5iRickMljPuBPklKU
	 r4iQUqMCTuyf7pBY9msBeUXsMunjYkGd1+EdUr61fmAVOLu+rzH7PIeZZET4N/cxnX/CB
	 u3x8YOuJExTUqroa84QIl/6aEaPBXgnOtaCu+FPXHDZRf7oXNeyZ82mhTSr6GDdugFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RZ2D2QJH;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=7JRs2Izr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E9A606A31F;
	Sun,  6 Dec 2026 07:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=RZ2D2QJH;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=7JRs2Izr
ARC-Seal: i=1; a=rsa-sha256; t=1796540760; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=KYGwF6nXbgkjWARRFtq5rembKXotg1AGD2mZWpL5d/fHZaZAFZy/GTR6TJrdUymu3S
    TyBKjehixRKDs+SjkC5M87JNLGffPTxqcHtYEdLI7twsJaF/vV2nnjFUFFE2pvkTuv/v
    EV3XNr+koP3/6VDJdZbxFGAJK3JKyOeTCNtix6bIYw1uOach2duy4ZuoHGKzctzAD0Uu
    A67mbWq8Yo7Rl5IUTHocTVgvhl24Z77Ew9F5VHbW+zSS4y9GFCZC+ZYE4LIw2nRGPa5u
    QruoDdKMSsU8E6eRBy26gjIWgGNE3PnElpBn2QHhNyA879BKw3IiZTQkKA972NCRmVAG
    QiQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796540760;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=HzppWyy2JA+1ChMiFTFNfHEhZSffpxAhR8c4Lp/k/4Q=;
    b=C6Xrkp96cBAAT1U7MlO00n+KswtTFJMKmdStc5Ro8xyuaItVd0ao9fPaAZmyjh0il5
    WZIbRIApYmDEnjgh7YM/u5rSQVRECLquRpyq4DMrEbr9+RUh6r53fLl2C6kBblFCqLzN
    09qAAzVTYMqEOF/Y3p0fTQsWmHu0adBKY1CkjooClxoZk1WuFqhXqIbVmBPMgJjG5FMP
    oDS1wz5ERiFZZSNZLKKp0s5LlFSws3zxm5i6vpzZSJkeThk1fvzuZ/ZqayZnCacrBslj
    eOSbcp5ss7jyxGrbuRKk+37hbeU1cMvkPM1DrzWg0ESZqZXJiTLFnPnx/KI9ZvKCNhZc
    SwBA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796540760;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=HzppWyy2JA+1ChMiFTFNfHEhZSffpxAhR8c4Lp/k/4Q=;
    b=RZ2D2QJHnqbAsrCz2tM7jm0rNR08ZGyIale6V1vlVh8CuWGTWjDjp6T5iI6xXTsY+/
    0FO67Q28r3xSnAgxOCqwClyr9oMQdQBTtciLy9pRMJqJPYkaWVUrV605/YwD9feO295C
    uSg8DvYf9PnsMXPW9csL1vOkFXgmS8KrfC4b8uozTDTmy2KNWtFMvz0fQL0Fr0VMGOal
    d/RiWibYU1DPWdgr/lOv/NBN+hqnwhrmdqjmehcK2XbgP9tE8zAvjREvfXuca8IIXi7V
    ag7npbXDKZdtQe/dptQm1s1vfmarESJ7LmrDovRZTtzTkk3/lq1+9DxvcB0MDhssx58s
    mPrQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796540759;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=HzppWyy2JA+1ChMiFTFNfHEhZSffpxAhR8c4Lp/k/4Q=;
    b=7JRs2IzrJJTvqNbOIpDyboYLJIwH5wh7vgBkl0h4XX9ZILeV+ic2wSWKMox8UULDoR
    oZXQ3kc8pL+VezO3RmBQ==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrS2JoMmsiNASEHg902U7CwF9u7ujScEnOV2g=="
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B675wss8
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Sun, 6 Dec 2026 08:05:58 +0100 (CET)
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
Subject: Re: [PATCH v3 8/8] MIPS: Ingenic: Expand Kconfig by MACH_JZ4730
From: "H. Nikolaus Schaller" <hns@goldelico.com>
In-Reply-To: <axPcHvvn17dTTW0t@alpha.franken.de>
Date: Sun, 6 Dec 2026 08:05:27 +0100
Cc: Hunter Laux <hunterlaux@gmail.com>,
 Paul Cercueil <paul@crapouillou.net>,
 Paul Burton <paulburton@kernel.org>,
 Pengpeng Hou <pengpeng@iscas.ac.cn>,
 Takashi Iwai <tiwai@suse.de>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>,
 David Heidelberg <david@ixit.cz>,
 Paul Boddie <paul@boddie.org.uk>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Vinod Koul <vkoul@kernel.org>,
 linux-mips@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 letux-kernel@openphoenux.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <4D81BABF-A4F7-43E9-8E04-24582943907F@goldelico.com>
References: <cover.1795886445.git.hns@goldelico.com>
 <fb77b09fe64aab86a81aa139e3dfe30d955cc07f.1795886445.git.hns@goldelico.com>
 <a8706b933ed64eee14bcceaccda292a7e2ddf0a2.camel@crapouillou.net>
 <179606858453.2075982.13438930379264622106@gmail.com>
 <034CDC5A-2A58-494B-B2E2-568FECD96711@goldelico.com>
 <axPcHvvn17dTTW0t@alpha.franken.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
X-Mailer: Apple Mail (2.3826.700.81.1.11)

Hi Thomas,

> Am 05.12.2026 um 10:40 schrieb Thomas Bogendoerfer =
<tsbogend@alpha.franken.de>:
>=20
> On Mon, Nov 30, 2026 at 09:38:41PM +0100, H. Nikolaus Schaller wrote:
>> Oh great!
>>=20
>> It is just a little misplaced in this patch (jz4730 kconfig, and my =
fault to add it to the notes here during editing).
>>=20
>> Will check and we can write an update patch (or the whole series??).
>=20
> So should I wait for a new series ?
>=20

No, please go ahead with v3 as it in addition solves some concerns =
raised
a while ago by Pengpeng [1, 2] about missing MACH_ definitions for =
pinctrl.

The misplaced notes in patch 8/8 belong to patch 5/8 and do not affect =
the
actual patches.

Hunter's benchmark results are very helpful. In the meantime, our =
ongoing
investigations into XBurst II and X2600 stability have also provided =
some
additional insights into the CCA settings and their hardware-specific =
semantics.

I think it is better to investigate this separately and submit a =
follow-up
patch once we have a sufficiently understood and tested solution, rather
than delay the current series.

Many thanks to Paul for reviewing the patches and to Hunter for the =
additional
measurements!

BR and thanks,
Nikolaus

[1] =
https://lore.kernel.org/all/20260625060959.17290-1-pengpeng@iscas.ac.cn/
[2] =
https://lore.kernel.org/all/20261203040116.70981-1-pengpeng@iscas.ac.cn/=
