Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071167;
	b=3BqSxuzfqoWOTWXSaVgoqKDsfTv9004WFogApNy/JNY+6x4Lj/IC0P8v3wiX4qyED1FB
	 nvKoJ9pwTWu4yQQagr+HdnSZr3aGq0HBMUFzff9wvaz8+QxXKyGEQl++T6PHC178Tt549
	 U29qqqKsKnweQiFjWftYVzpa+HhG2JzSJZkMhf7Jkmy8fcY+PLMdgzug2zTg1/RuEzMy1
	 eMS+8yEIUniyI+s2kC+weQrnghWyDTzUnw5X7VF0O+tmWNso05oi5J/wG81sVCzucuQTn
	 mF/tXKXrBubVKNmX4XkuyN59nJ3aEcrfiPAX0cs36XsXTVcG/RliwsKFHiT+JuRqH8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071167;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=MsPa5vd49Xb0dC91xAYP/e2zmSHo9+0N4yfWGCfi404=;
	b=vc1KtE3xFBwoCP9Luq8Kg33CWhu8vNC41YrUZeaA/hgDR46Dr0efR0ZIyz8a03mfNJN/
	 DFAhwrvuBC+gyzskSbJf22gAfEQ+9EG+2KmIcaYh1Uw7OExsCDzBD+BRkL0pjasK39tok
	 XFaOeGj09FwDJgp41YsW28C9G1qvWyVZGIWXVQseCLmgwIceaCRREEd1GfpoKGXnsNwN6
	 Cp3fSiCwD9YyyGGURD8cHP9wUpz1HWG4fRwT2/2MiBHtDct0AKLFkhOCRizEYPMgKNUpB
	 jn6AoCfWGsTMjwbs21+Z5aLX1yAN8FCjIpUNGlAglkG1HpNluD66dG15H3dFaJmmABQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=F0OdUhUz;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=nmW0hOgm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1026606A31A;
	Mon, 30 Nov 2026 20:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1026606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=F0OdUhUz;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=nmW0hOgm
ARC-Seal: i=1; a=rsa-sha256; t=1796071155; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=dtMnqqa/tEax15wyTNqVltJhCXJ/0KOWjDa+HUKToZ4Y1qRedBR0DrXmZpck1MXc/P
    5oSA8ntw0E7NTxtfU+RyRzWeRmWqkQXZsicB+7XCEERl3gcEhMusqNueMV6PRaJsSgRe
    hU70DGRS+y4UxT5bpxFZkXJmojYcnAzYLYg9bjX8aA5RvrtN8D62glXSU0MXrw5KQbph
    rjzlS4A4mqHIqYd547lN/N6dgTrJ+CI21xvG71y1XQByLpB3TYPSKtNGE7lxIZ8U7JWp
    msB6gohnK+gNXKgtzn74P7IKENo0VF2WxPd5qTs6oan60XWnUYa9AD0e2vWroXT/GfeL
    SeEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796071155;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=MsPa5vd49Xb0dC91xAYP/e2zmSHo9+0N4yfWGCfi404=;
    b=k9qz8sM0EZCRTFoD6tDgwUcC0KIkTV4KEuA9IobMF2+0Noi5bBmED83szztbAU9Hdt
    k4mLm8qH9GO9G9vhebkIgeQWfH38ABspi2YCB99FbRgOgB8Vxl59wLui0UInSRyugGU4
    cd4Gx2KTjnkwAVDJyj4mthlo6dsYhCqVriFAfR57TFxcRMx5f5cYE9yWx9gNnpYgdgLS
    2fJBgwgEO7/zkA9m3k49AD+VWA7JnQl3JRs8kew9bBobEG6/Uq+dDjuvZQB4XUlDM1tC
    rbGaHvnRQ0QIpNXOcaQcVGbc9AKaz+DTP1ZaSH0/0TpoQwnVlInDFw6vk0Z/iNWeMt/3
    5vLA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796071155;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=MsPa5vd49Xb0dC91xAYP/e2zmSHo9+0N4yfWGCfi404=;
    b=F0OdUhUzQFq3ODG3Fq/4WYPC3Fpj7qP5PT64+G4COhrBN4GSe57uFjJQZXYFCstsiL
    nKu6o32xrrb3xyM2Yb1Oomcg+pcDLpCwYBd9fk3WfdFvDxKTTwnHDvp+b4jN43BhHkWE
    y62fguk5I09AHgwVvIiF487ZNoffOpARlBHR5JzEZTn4E0Q/bsaD0n5jQq4dhdXCkr9m
    UUGjbJXsc2i2nPtAcnezksrTcziwWZYsSbojI398/4IK4UT777ZIy16TEtu8FhvY40Lt
    su1Z81M/63IhWsV5mIbFR+A7MeGi+DLJi8IXovLL49WBt1O9DMzeF7NpWVwtdSqE0D2J
    GMPw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796071155;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=MsPa5vd49Xb0dC91xAYP/e2zmSHo9+0N4yfWGCfi404=;
    b=nmW0hOgms3vS31SxjZrnt1PdmS5+TACLEDoazz5y32Ly9DZ6ocwho7/mcZDdYLQE7y
    GbHfrIu7qQayR0zsTNBQ==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrVjZoNm8iNRtpe1Qrz4uQqbPxJS0lct1Z7VOAh"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22AUKdCUh9
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 21:39:12 +0100 (CET)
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
In-Reply-To: <179606858453.2075982.13438930379264622106@gmail.com>
Date: Mon, 30 Nov 2026 21:38:41 +0100
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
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
Message-Id: <034CDC5A-2A58-494B-B2E2-568FECD96711@goldelico.com>
References: <cover.1795886445.git.hns@goldelico.com>
 <fb77b09fe64aab86a81aa139e3dfe30d955cc07f.1795886445.git.hns@goldelico.com>
 <a8706b933ed64eee14bcceaccda292a7e2ddf0a2.camel@crapouillou.net>
 <179606858453.2075982.13438930379264622106@gmail.com>
To: Hunter Laux <hunterlaux@gmail.com>,
 Paul Cercueil <paul@crapouillou.net>
X-Mailer: Apple Mail (2.3826.700.81.1.11)

Oh great!

It is just a little misplaced in this patch (jz4730 kconfig, and my =
fault to add it to the notes here during editing).

Will check and we can write an update patch (or the whole series??).

BR,
Nikolaus

> Am 30.11.2026 um 20:56 schrieb Hunter Laux <hunterlaux@gmail.com>:
>=20
> Hi Paul, Nikolaus,
>=20
>> I guess you'll have to do benchmarks. I think _CACHE_CACHABLE_WA
>> should always be better.
>=20
> Store throughput to a 64 KiB vmap, MB/s:
>=20
>                                   X1600   X2600
>  CCA 1 _CACHE_CACHABLE_WA          1245    1598
>  CCA 7 _CACHE_UNCACHED_ACCELERATED 1245     102
>  CCA 2 _CACHE_UNCACHED               93     102
>=20
> Of these, _CACHE_CACHABLE_WA provides the best performance for both
> cores.
>=20
> BR,
> Hunter
>=20

