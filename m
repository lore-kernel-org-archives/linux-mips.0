Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859566;
	b=QfFvGeml1/nMrFvxJSWCwkQ+F7nFE0Rst1pJlZo3CN0zDqWMVEHVO88kCUHr9xZJHBgx
	 eqKHoYASBIOY92NOOWPf4XyJQkR0NeLLta8Il/tkQUWs3e1eNaMBVxmyP2JLRKMqXcyKw
	 4K3OPwBceATaLTYXYckBDI7YAfU3jAh71MsGCKGhOzNiD03iC4HT3qKS+QQviDx7gI2PQ
	 1ejUd2/B55ocjGckYUfQhJa1YuXozA0oxiiEZVMG7M5Nzjn3Mxk2y2QgUpLNVwBTMPDgT
	 Vbag6mhtNTV2u672nW2XVs5/aa0ERvx6vCnOrC2hoiSoACTxpA9eNi6tIXOa8eeddbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859566;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=hDbQ5cMJmdUiYYlFH/U/ALjRTkt5hAb2GQSHXykxlEI=;
	b=iyRGVk5OxFh7PmiTuUA4k3U+YInbRKn3D7sCHE8W9JG8kRlfnA3Ltc1RDgSUNxjGT+6Y
	 QjQICebGP+LKqZpO1klRWed99PulRvPifeS/Uuk1zJ69N8JLGw+bOPRfMY/apdQVNvljL
	 N837sac2UjJsgvhV4dsyws40c8vN3YObqWnpl9JQGCj7wAnuWeqbSLdgDzUQFStRXNMDJ
	 DGTjIXerHvuoZWGJM/m2QcFViUx448CygsUUtl64tGZa8BQdD9cDDIcRvbvY3DZHBg2Jw
	 fAiLOJhyfUfWmaIP3Agzu/thV3UszhYYczMEHozKG1CA9efpZn2A5fJ0M//jxtve0BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VuN1W6tT;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=KKQsWwQW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.164
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFCE606A31A;
	Mon, 21 Dec 2026 13:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VuN1W6tT;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=KKQsWwQW
ARC-Seal: i=1; a=rsa-sha256; t=1797859555; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=DiUoGwkeGP+VCuzxgZDGceaYZT3mMu4GJVCTW2x5vNjpIGUKWEl4Ap461LWkkWlxa9
    8+KSgcP/GcaLf+Zs/DwUUJCQQ1qH0XwchPZWi9xcKTYFfEVwNE3ZoySBMrMU7tEYJieh
    rfHbD4wNfA3gnfr0O7YTNGYk2fb7ZqAzNmtXo6yOOb1mHdCtH6G2b1dHJ7FSt4nhvWo8
    IwocIuYBHNdXydMO5H46za7TFcN2dMacJU4/OVdRqBtgJxKE/hoS9BBMIclykAUVoYpc
    5GoJSkACRUQOSvty3C/RdPXVKaTVGebnxe04sx0L3C324i/u4W0eJUrSHF9IDeo1bQ4G
    o4SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797859555;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=hDbQ5cMJmdUiYYlFH/U/ALjRTkt5hAb2GQSHXykxlEI=;
    b=ll8DPEmubxn1s2A/tnwCWgOv916RNojo004m3QuqxltBhyR7Fkef2yRfhjGhdi2B44
    580ZoKUCiMsnc28wCAv6AKuSL8Opodjx8Zb8ZcSw/Gkj9hRt+SD+UM90Ypq/ujOatCgB
    Yb6HdKhfhZOlx57tApLBmqNsld+l2L6f3SQ+9O4RcwyeMf9Hq4/NEZnJ42QZn7gvC5Px
    LGKOuulQmCjekYBEMALm9laqnnMC4Bv7bkf1uEpaZpxvaVgbhgBQdovJT3o/9JNl6PLp
    rWuf16Zgxtzq6Tu4kS6cKsAw5xL0mum/RYsByL9E6I5iFwdv8umHcpvFhyrbvDk76vYL
    Lq0Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797859555;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=hDbQ5cMJmdUiYYlFH/U/ALjRTkt5hAb2GQSHXykxlEI=;
    b=VuN1W6tT6IX9reNpn8fMRIFw2wq9E6s8R7heCNlYhhfTMWFurlh3MySW+ynxGWV5vU
    zpN31VMCJ2UvGrNEcx4bS/239KmPCnEKTpoUbeKvF6o4n8C+wkL7Mxmzxka+cWdq64HF
    dpqCysU5A6Z3m0+UKrM4Co9Shgr9AMvCJT/VFzvQ8rcJ01w+ot7zgJ+hgzlCnsh6eLCf
    e1D/yNmvO7S/f9IsjTF4rdKlsEAIXLkHw2QdfTJeg3JqRjAeuyOPND0S5VbfZD89I6I6
    pGkRV/oON+BSdCazHIzGF/1d4GJ3v9suNe+lSq3TV/FWF4e+3Zt32J9DMAN5u8zAn4+e
    aEvA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797859555;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=hDbQ5cMJmdUiYYlFH/U/ALjRTkt5hAb2GQSHXykxlEI=;
    b=KKQsWwQWdj/tHpOy2VK7KeSyhJor9SZWLaS4jtVGEMBMdRAtmD9NvOlnnZW7IU7WFO
    U4raa53TfjLmOOMIflCw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrTj5pen8iNcNCmFbQ7ELB9IC4S1Z7m/oWrdM/A"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BLDPtxCr
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Mon, 21 Dec 2026 14:25:55 +0100 (CET)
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
In-Reply-To: <792D1FE7-8527-4AA1-8FFA-79BD07B3DF70@goldelico.com>
Date: Mon, 21 Dec 2026 14:25:24 +0100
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
Message-Id: <537FD691-8304-4C6F-9F24-6DCA3D83A8C8@goldelico.com>
References: <cover.1796745379.git.hns@goldelico.com>
 <1a80f89b9697cf188bde2909312d45c372ab0bc3.1796745379.git.hns@goldelico.com>
 <20261221-simple-teal-capybara-4aa084@quoll>
 <C06A4434-BCD7-49AF-BA0D-FAC564EF704F@goldelico.com>
 <721de0b2-6498-4af4-9018-cc341fdf28d6@kernel.org>
 <792D1FE7-8527-4AA1-8FFA-79BD07B3DF70@goldelico.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: Apple Mail (2.3826.700.81.1.11)

Hi Krzysztof,

> Am 21.12.2026 um 12:04 schrieb H. Nikolaus Schaller =
<hns@goldelico.com>:
>=20
>=20
>=20
>> Am 21.12.2026 um 11:38 schrieb Krzysztof Kozlowski <krzk@kernel.org>:
>>=20
>> On 21/12/2026 11:35, H. Nikolaus Schaller wrote:
>>> Hi Krzysztof,
>>>=20
>>>> Am 21.12.2026 um 11:29 schrieb Krzysztof Kozlowski =
<krzk@kernel.org>:
>>>>=20
>>>> On Tue, Dec 08, 2026 at 04:56:18PM +0100, H. Nikolaus Schaller =
wrote:
>>>>> No functional change.
>>>>=20
>>>> But what did you do here? Commit msg says "fix" but what did you =
fix?
>>>=20
>>> ... indentation of constants for ingenic,jz4780-cgu
>>>=20
>>> as written in subject?
>>>=20
>>> Or is there a better word for fixing layout or alignment?
>>=20
>> What did you fix in that indentation, I am asking.
>=20
> Well,
>=20
> =
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/dt-bindings/clock=
/ingenic,jz4780-cgu.h
>=20
> and this is the same as I see in my local text editor and therefore I =
submitted this patch.
>=20
> But here it looks ok:
>=20
> =
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/in=
clude/dt-bindings/clock/ingenic,jz4780-cgu.h?h=3Dv7.4-rc4
>=20
> Strange. What is correct and why? scratch("head");
>=20
> So there seems to be a different view on the same file...

I've checked the actual Git blob using 8-character tab stops, as =
specified by the Linux kernel coding style:

git cat-file -p 85cf8eb5081b7 | expand -t 8 | awk '/^#define =
JZ4780_CLK_/ { printf "%2d %s\n", match($0, /[0-9]+$/), $0 }'

This shows that the values of LCD0PIXCLK, LCD1PIXCLK and EXCLK_DIV512 =
start at column 33, whereas all other clock IDs start at column 41.

The patch adds the missing tabs so that all 75 clock IDs are =
consistently aligned at column 41.

So the misalignment is indeed present in the original source, =
independently of how the web frontends or text editors render it,
and should be fixed.

Best regards,
Nikolaus

