Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798622723;
	b=wUD1I3+Yoj6qLOB8iQl5bznTHlMGM5VOjde+atdLMXbz0L2ju+34SAj2z4xwNKgXZTlE
	 f/qSsw8YMvW8FhYJp3c25UhqrmMErDbGvmyw1cdhfZCMTGaAKjrgaTzlw2lqMluC+DKxj
	 PqrJdOv3x2l5rzZev6hOtER+61DWn23RyxPzdy5p/AVQU2q2KxlkuAdD3X5LbHNZxjHAR
	 5xx5rOhmKySl7PSoPL0ANwf9BDEcFwnCMmTTlarHqMVZ1zw9M3oRY+Kwwp+LCq3JHmZpe
	 5OpCm+wZa9RgeQgL2McIIMlmlr2XN+rGRLc5Lp/TAU9FBKs1lNviyXuiUTp0HLSYScw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622723;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=zncjc83+NcHN7t7OqCm7HTWmY7zaBMkOyKGL6KLrWmA=;
	b=u7SHpWDkWwkAHdlT9qldJqammOs5QDo9jW5TH684j6NLWOKJR9kNA/3dnznrkdGLVyH/
	 gN0MdO/HJSmhjVInV31TsrTnxrlDsf9rhj2q2AIxFgnXgAx5r5/fu33qwSkGhyDT10jmp
	 1cTEt5jAIOGsnKB7PWo1/kCJOueQwbW6ryrfa+igPKmCAoFSEWat6q2A9mCr63Oft2tjG
	 qTLIZUEJxnnAb/5NqrQ5rFBFErQ4QucMlpfTKJrCZO6fT/XgJ46WIi4f0ufS1Yr9ASPJA
	 faI+I9U6F8621ruuMABgtYyWblgckogh3YA1qyvSaPSZ2so1FLJ35TnV8v6HGFkf77w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=lZB7A5Ns;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GWRiYYAP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.53
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D13606A682;
	Wed, 30 Dec 2026 09:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D13606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=lZB7A5Ns;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GWRiYYAP
ARC-Seal: i=1; a=rsa-sha256; t=1798622710; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=StF7YtTuchnvKD87BrFGGSP6X8HXFpd8SrMreZvf3Y6Kaq54oMcrZ9Q7SRXwKXmD61
    rN1u8S/urgIUlo5XYQJ3pRqulQ4X0A9/oZ4NyWmLKJhm3AkmTRxY9+A4p17GblFwjqql
    LtrifFHvF43W2QZcXt2jkdIDIe8OCylyNAq1XEOBPQBTX5wYz+bGjUWrF56uM/NPaPYw
    bhuL71qEXevhmSyaYBFAFzFJE/vxHeWQIptcNk+IV+1jFyzl5ta97s972wTUzAljxPKi
    KjSByDaQmPdC1MkuUtmi3QR5Z2b2rsZLIseOV/MD5Ls0TnRwMAdCfLVa+EEr7FKiqo8a
    hzmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798622710;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=zncjc83+NcHN7t7OqCm7HTWmY7zaBMkOyKGL6KLrWmA=;
    b=I/O0fzylj0ZbYZbGPx+wz7AwGoLWq46Ke5utm7Abr44bVdQkgXQa8TpJOKQCEsDH4B
    cPzKBemhktRmcDm1GmYRboj9M7/Mvpr2MIE8nN0fKij5n8aEeBKwc9Ll4qwB8XuoN869
    LyTNJDsuU9ep19pHIzQ9sBzdw08nwGNR+Qo67sTqnxkBKCavxOaSjZt33w7hWRAZilrb
    P+1g+wWTW5ydtE8PHBhjrAl3X9soJa5tjfPq4pmkc9bzZ1stLU+rVGrbIq+QWVQx8JAR
    oTvfflQAh286csF0PqaNYP+kn9BzGwcef2bQ1nV2uu7Fm6EIcquH6Hhb4DMvoZzdVljS
    rGiw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798622710;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=zncjc83+NcHN7t7OqCm7HTWmY7zaBMkOyKGL6KLrWmA=;
    b=lZB7A5NsQ/YTufGQtNqRj3w8vFuFtTKnb3sgMbTBD9vreJjulkvWrf4aUXgP2jn7ZA
    eUBORwL+Lgx43dh/syNu6B7XYaOTgY9oIW+Vd+vxdq4mJtzIrtVtvzW9y4h9y9lxmjKr
    0pPYpLr0/+CC9iTDeyZoThFs8E9OK/EC+5ZM4S8Vp22bue1RWb+nqfE6Oq5cOU2u1Ert
    cWDD9KjCu1CyQlj7Dkc1YpFE/1T0Beg/tQvqRhoeAPEj7x59oB/z+giBeIlTk8pCsick
    Ublq6mWgcTv3IXg5XObuT1ZD5DslDddBZ8ABoJcserFiuyawixjGcUEXiSYUYRKs7o5s
    /XXQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798622710;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=zncjc83+NcHN7t7OqCm7HTWmY7zaBMkOyKGL6KLrWmA=;
    b=GWRiYYAPDS5JXQrKOufh+jV2fBa6bpYiQBw0C+V8ubxE6nBOjvLizyqpo14869cwk0
    quwHxlvHZh3tv6uSMEDQ==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrV0ZoGm8iNpOrgVfYkDT5t1lktRZGNHE2BGs94"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BU9PAO98
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Wed, 30 Dec 2026 10:25:10 +0100 (CET)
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.12\))
Subject: Re: [PATCH v3 1/2] dt-bindings: clock: fix indentation of constants
 for ingenic,jz4780-cgu
From: "H. Nikolaus Schaller" <hns@goldelico.com>
In-Reply-To: <20261230-hog-of-imminent-camouflage-1790fa@quoll>
Date: Wed, 30 Dec 2026 10:24:39 +0100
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
Message-Id: <4CC4E26A-CC14-4C90-82E2-23C422DA0CFF@goldelico.com>
References: <cover.1798553152.git.hns@goldelico.com>
 <daa62f1765709db5826339c5a4fc431192235aad.1798553152.git.hns@goldelico.com>
 <20261230-hog-of-imminent-camouflage-1790fa@quoll>
To: Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: Apple Mail (2.3826.700.81.1.12)

Good morning Krzysztof,

> Am 30.12.2026 um 09:42 schrieb Krzysztof Kozlowski <krzk@kernel.org>:
>=20
> On Tue, Dec 29, 2026 at 03:05:52PM +0100, H. Nikolaus Schaller wrote:
>> =
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/dt-bindings/clock=
/ingenic,jz4780-cgu.h
>>=20
>> and
>>=20
>> =
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/in=
clude/dt-bindings/clock/ingenic,jz4780-cgu.h?h=3Dv7.4-rc4
>=20
> Please drop external references. Just explain briefly - one sentence, =
10
> words - what is being fixed here.
> Trivial change like this should not
> have 15 lines of text.

Then, please merge V1.

It just has 1 line of text and not 15. And the subject says everything
about what is fixed:

"[PATCH 1/2] dt-bindings: clock: fix indentation of constants for =
ingenic,jz4780-cgu"

And the body says what is fixed in function:

"No functional change."

11 words in total, completely leaving out the "why" of the V2/V3 which =
needs the citations.

If you have a better proposal in mind, please share.

BR and thanks,
Nikolaus

