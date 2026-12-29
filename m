Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798539588;
	b=REeq3qSMtvu3xcyQz1d5vke35UpFnyCIt+FmEzJRdLu8z4FQSH6PSMSLiwbXRvmmBX5a
	 76XrMOPN9EJOA6V8o7X+7keElJctBY2km5qrat6wfkrxBUEAaPrEe56xlnXatpGCkpPay
	 l8mzS3tRs2rPoTG4J7g3hPLlFiDzib2Rzh+MwILB+oBNL9hvhQlfGzh4GmGtnV7SDF3m1
	 wVgPLnuB0YZlXdZU2FQwwAth/Supjy7BA3rz/7Khusjj6kDAQ9sArHFqb4wot6Yc8HpF8
	 C/vveqf5dmlqY8m/NqT7VxVZ+TzcAaH5nEer7l7gYmlfTJ4x8LZNPSks+j88/4ENnPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539588;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=yzzMYNT2hqtjrpbZaJtb4Bedi8KwfRI4Bt84WmHg3zA=;
	b=2XjZvf3MQCHvDVb62NMSziYQVp0VntbiQgD+bfY8tX625Bf7vGJZ4KKnHrq3d9Lj7+3M
	 pC3cxt2j5z+//n37/gKs6dnB5uNdKQF96k6XG34gCorbcVJPksfEJk6aJyEDJc6vAjA9l
	 xScI8EEuTS0lpO2zFacYFJvXTRRu/JY+Vp39kzRMsKFd3Cfiyzz1XYJnusq+YzoknNsIC
	 rvd5IcqqI8hkU8/XpVUQ6DMGSi+PvEQtT6As1socrd6R09qLWLhbiR+XEDZb7nmQkLekO
	 FIZkhc3R1MKyOLzbJWnW547/3aR/SRHO07jYnpmiNGbOljDzefxec/M9xn9+sIBQrQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=SbFO8KAf;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=y7dTHLT7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.54
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8AE606A31F;
	Tue, 29 Dec 2026 10:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=SbFO8KAf;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=y7dTHLT7
ARC-Seal: i=1; a=rsa-sha256; t=1798539558; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Ukp5VZ11uoQh6PoEGpTnLB9l5TJ6k9LfXkKYhk42qKoQZeyPfPgo8fDc0e3diL9hJn
    OfEB7CQ9uIGo30rMwXD7ROEdrqhnBp33Dkh1D5hQNJwrHHz7qrD1vabetxN0bW+vOIbu
    wPx8o5lfRWX+6+1aohYMoA89q+SIA5TGUYtBykU9QXJtXytdYWuIkISoX3Oyzv7DKeJC
    UBcR1rutuJqMNpi8fs6oPG8c5M/+inpaoqqUy9AElDIhhjwxarW38yV9SFq/y/XnzCaA
    G3cluJXwueIVso6X18Y1pjWjOATNwljIGkGQsYkkKE4NYqnOtZLJThIzuGfjlviNd4x6
    8OiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798539558;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=yzzMYNT2hqtjrpbZaJtb4Bedi8KwfRI4Bt84WmHg3zA=;
    b=QK09M7AFK2L0AfzHgyYCglYiIa0SHJbKbkgEc81ar2gDUnWOGJiAzYpBycQOA25qCf
    oYT6gQrMcclX5FhwZ2RYO5DhzXbaQfhXGARtSTPbC3OSVtPgDmM/w7XbJJBTaVoZhW2x
    1r2e6qNunhFVrrNMF68prhXz+f0Vwfr0uukV0BrSaYi3kwIG87QqWNOOukpSGNeOeAoR
    tUEDdNE8KHGNOJ4gil6pCytSln+Qm3WZni1jV735wOmqWSEqgfQGsYVZoLiMqkGs9Gda
    xZ/WKEXhqV4IuqJULBsB2F/hyWGv6jkETaN2G4HdT/LUs5CETbFUHj+cnxFKVoBue9hJ
    Fykg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798539558;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=yzzMYNT2hqtjrpbZaJtb4Bedi8KwfRI4Bt84WmHg3zA=;
    b=SbFO8KAfyh8qB0urNhWJYslpoDJwPw/WcWDFrgBMQ0nlro1epAabriYnvLR0ujwmyr
    bvqF040RNp6iFSGj+Em+etyxWM9UMNXPAzeGzoF++nRWIqA2LJ89CnwbnuyyJswskCka
    NVNO3RZfwfETpepXm3CHNq26QdOtlOuYdC72eEcsMUOMGDZ3WMH5dj7J0lF/AKJeB674
    /viFbwAsSp+0rOs6qvkVpBLUHYZYHa8AQvHX8LQQMEzF+nRTiClSqw4iJgeL2xBwbcLV
    mEzGPvyPr0h1k0MUr5GtDJHHWG/Dhe+3ec0oOt8JX1zB6ZCBVQXj4iHeNZPPCy21dtPX
    M0wA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798539558;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=yzzMYNT2hqtjrpbZaJtb4Bedi8KwfRI4Bt84WmHg3zA=;
    b=y7dTHLT7ocX0viCFKUkuyi+CPB4aTsggVIG2Xuxg3I3jk1BGZaGXC5+30/2ziwmkqt
    vxFcc1s1geQ3VlpRMYCQ==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQjJoIz8iNe8CKH4TnbbHXqbn6HKUkBilNjYdb"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BTAJILLv
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Tue, 29 Dec 2026 11:19:18 +0100 (CET)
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
Subject: Re: [Letux-kernel] [PATCH 1/2] dt-bindings: clock: fix indentation of
 constants for ingenic, jz4780-cgu
From: "H. Nikolaus Schaller" <hns@goldelico.com>
In-Reply-To: <537FD691-8304-4C6F-9F24-6DCA3D83A8C8@goldelico.com>
Date: Tue, 29 Dec 2026 11:18:47 +0100
Cc: Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 devicetree@vger.kernel.org,
 Stephen Boyd <sboyd@kernel.org>,
 linux-mips@vger.kernel.org,
 Paul Cercueil <paul@crapouillou.net>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 linux-clk@vger.kernel.org,
 Discussions about the Letux Kernel <letux-kernel@openphoenux.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <49871786-C57D-4A7C-81CB-0C702F22B720@goldelico.com>
References: <cover.1796745379.git.hns@goldelico.com>
 <1a80f89b9697cf188bde2909312d45c372ab0bc3.1796745379.git.hns@goldelico.com>
 <20261221-simple-teal-capybara-4aa084@quoll>
 <C06A4434-BCD7-49AF-BA0D-FAC564EF704F@goldelico.com>
 <721de0b2-6498-4af4-9018-cc341fdf28d6@kernel.org>
 <792D1FE7-8527-4AA1-8FFA-79BD07B3DF70@goldelico.com>
 <537FD691-8304-4C6F-9F24-6DCA3D83A8C8@goldelico.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: Apple Mail (2.3826.700.81.1.12)

Hi Krzysztof,

> Am 21.12.2026 um 14:25 schrieb H. Nikolaus Schaller =
<hns@goldelico.com>:
>=20
> Hi Krzysztof,
>=20
>> Am 21.12.2026 um 12:04 schrieb H. Nikolaus Schaller =
<hns@goldelico.com>:
>>=20
>>=20
>>=20
>>> Am 21.12.2026 um 11:38 schrieb Krzysztof Kozlowski =
<krzk@kernel.org>:
>>>=20
>>> On 21/12/2026 11:35, H. Nikolaus Schaller wrote:
>>>> Hi Krzysztof,
>>>>=20
>>>>> Am 21.12.2026 um 11:29 schrieb Krzysztof Kozlowski =
<krzk@kernel.org>:
>>>>>=20
>>>>> On Tue, Dec 08, 2026 at 04:56:18PM +0100, H. Nikolaus Schaller =
wrote:
>>>>>> No functional change.
>>>>>=20
>>>>> But what did you do here? Commit msg says "fix" but what did you =
fix?
>>>>=20
>>>> ... indentation of constants for ingenic,jz4780-cgu
>>>>=20
>>>> as written in subject?
>>>>=20
>>>> Or is there a better word for fixing layout or alignment?
>>>=20
>>> What did you fix in that indentation, I am asking.
>>=20
>> Well,
>>=20
>> =
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/dt-bindings/clock=
/ingenic,jz4780-cgu.h
>>=20
>> and this is the same as I see in my local text editor and therefore I =
submitted this patch.
>>=20
>> But here it looks ok:
>>=20
>> =
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/in=
clude/dt-bindings/clock/ingenic,jz4780-cgu.h?h=3Dv7.4-rc4
>>=20
>> Strange. What is correct and why? scratch("head");
>>=20
>> So there seems to be a different view on the same file...
>=20
> I've checked the actual Git blob using 8-character tab stops, as =
specified by the Linux kernel coding style:
>=20
> git cat-file -p 85cf8eb5081b7 | expand -t 8 | awk '/^#define =
JZ4780_CLK_/ { printf "%2d %s\n", match($0, /[0-9]+$/), $0 }'

alternatively:

git show v7.4:include/dt-bindings/clock/ingenic,jz4780-cgu.h | expand -t =
8 | awk '/^#define JZ4780_CLK_/ { printf "%2d %s\n", match($0, =
/[0-9]+$/), $0 }'

>=20
> This shows that the values of LCD0PIXCLK, LCD1PIXCLK and EXCLK_DIV512 =
start at column 33, whereas all other clock IDs start at column 41.
>=20
> The patch adds the missing tabs so that all 75 clock IDs are =
consistently aligned at column 41.
>=20
> So the misalignment is indeed present in the original source, =
independently of how the web frontends or text editors render it,
> and should be fixed.

What is the status of this patch? Is the explanation now sufficient =
about what I have fixed in the indentation of constants for ingenic, =
jz4780-cgu?

BR and thanks,
Nikolaus


