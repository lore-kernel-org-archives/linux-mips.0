Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552846;
	b=QugpA85DYqUVyqry4LNwiGk6rYJcU40SX2ZhzvD7kNA4iufGEoB3pA3TP83EBt18bB5J
	 xxb81utifYRhT+xsqsbhl2TlBDGDTdhyjcCtJaLft4uQHZ5QvtpvmCQ1MTKEcVWrp04kb
	 a7cvUzvDmFt0c1g6xynpoxwJrPVjBT9r9Ra+LeOOcCBGpbxbBLAID8uiAbhCCe5RVix9l
	 y47CrmKgsHcBv9MI1jh+TuMUhJRYdmOFoE+gK1/vE7Tr2DWhKutRmuUsgYkG3Z34Ljbty
	 ohz6F8tOPSv3dadczFlTDPQrPtGz6tpxbmqGxxoT48DevXpQhnNTyf3Pvp6Cqk+eyeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552846;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=Gnf2Mue/UzxFIcR38uZum5EFMemfAbFbGZ5GGmZXXwU=;
	b=3o0bM/wub78nW45S2FewAMXAzKOMMExZsw42r1croKuKRIIwLbYvs7GFJa/DplgKvYCQ
	 Rdy8zGRTUB7vPFsxpx8ifrAbzUIpIqb5AZV0wQVVKZO3pWAAlHrMWA0fIT6f92dX7RQqe
	 RS04RqRKXFlrr89ksVNKLHaXTTHqIRhs2c+ZCmug5KyhBVL1k2qyUJhB3YaIs2LQ/NYo+
	 OjttRJmlqpBOC1hiLhokWTK+LfVbQl80EAPTHyn5Oer/XHRQUoXM8DHAYduaUmot32dkt
	 qj8j4BA3/JXc9jBAd/dsnT0GXrS4Cb5XqpRU4zXmIMAP1YlMhGY9xS4EvAbP1W/6Q5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UjVgqUBA;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=vHpv81yJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8448606A682;
	Tue, 29 Dec 2026 14:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8448606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UjVgqUBA;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=vHpv81yJ
ARC-Seal: i=1; a=rsa-sha256; t=1798552826; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=jsoHW7qsniYwa9fm60f6+QrMXPlNKb1dlG3KH1f73owfZJ6FPEAB12DLjH5OOaF6we
    ktZu/3hCURlPsraWviBlPafipJFQiMWcbk/EId2OBgDMlc2encmoYar5eYsRSB6JS3nx
    dAK6/qnF9yJkVI7NmqF7FEVRxIOlWxK00QFm6uhqq68ZRT9HywppDSxeqdyKZM+Qti51
    8c/o1gp+YEDJpQW+mJWL0wMgTVL4+HrF+zjJ8o4ggE1ZcdkQYe+vMNhEQa4s153+zogV
    zFuBphXLn/3jKTbKucoMEzc4dwwzBwXP/oaemZulzGjZwZQ02qxX1zZK1EfiHB08iEn9
    75lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798552826;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=Gnf2Mue/UzxFIcR38uZum5EFMemfAbFbGZ5GGmZXXwU=;
    b=m68HRWmwTLAOQMRGetWduZKwmzsBbp0oJtax694EL4VclNmSTym/zXWnQwBKVc9vQ/
    doJRV3XcCVJd6A57jJT1IRG+cqE1tdvhhCyluiD8aqn4q38ffIsQBSXNCEtysUBFWVbg
    L4uhs2mULuuw+b8jZMpXYB8INzFhdsyoesJ805xh2WJxzDwQLiM8qfmr44yIT7Ghdhgg
    Z3eeFIEK6CJSMw7BPHSqmhC8kg3qm4Vyj6QAZ0qAPPLceLnwjeXuLmG8Y+1bjK9K19y0
    Qjpf68XM+FUfWgOCrbJ0P8xoxW37xp29A84QqZ2kOxVszXE1K6mVspnYwgP2vnBzb0YJ
    UVMg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798552825;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=Gnf2Mue/UzxFIcR38uZum5EFMemfAbFbGZ5GGmZXXwU=;
    b=UjVgqUBAzmSuV8K8u2I4COu9IFpgpwdidnsPIAsQvc7ufb9X/AiQRuNGHaJOVc1ntq
    cOhYcDOGXWh2V59B8lZr6s9ez5mIfGlq/7kuCG9EBFPcuMJOnOpzVrnI56dkhow0g2iD
    VfC0/CEDRgWYTeM5mOIEVa41TZgoXkfBWidnCebvaNRettKYZyYmXxvSCNmqAJoQyENy
    b09EnmvyFl5Wd+nXVxZISzpNsW1InsH7CqNhEokSj8wP5YfJtVhaLGx3t5hs7/+cy2/l
    5D8UuOuJUSIAw/lGulI6mVmHzuXSYXbGwzdJ+Ae5PNnwjF1yuUC/7O0LuYQzFC042hs1
    d8hQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798552825;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=Gnf2Mue/UzxFIcR38uZum5EFMemfAbFbGZ5GGmZXXwU=;
    b=vHpv81yJKhzF75e3Idt0C7yr5ztXN4OFN4Sl4SOxUQVME6M8tJPMpoCLtx9QL/w1Ev
    Q1JXnKE6f7iPhc/QM4Aw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQjJoIz8iNe8CKH4TnbbHXqbn6HKUkBilNjYdb"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id Qd712a2BTE0PM1T
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Tue, 29 Dec 2026 15:00:25 +0100 (CET)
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
In-Reply-To: <553dce41-ffd4-440b-a353-8e718e2b59ba@kernel.org>
Date: Tue, 29 Dec 2026 14:59:55 +0100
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
Message-Id: <8D06FF4D-BE76-4D8C-AA29-D174D3B111B6@goldelico.com>
References: <cover.1796745379.git.hns@goldelico.com>
 <1a80f89b9697cf188bde2909312d45c372ab0bc3.1796745379.git.hns@goldelico.com>
 <20261221-simple-teal-capybara-4aa084@quoll>
 <C06A4434-BCD7-49AF-BA0D-FAC564EF704F@goldelico.com>
 <721de0b2-6498-4af4-9018-cc341fdf28d6@kernel.org>
 <792D1FE7-8527-4AA1-8FFA-79BD07B3DF70@goldelico.com>
 <537FD691-8304-4C6F-9F24-6DCA3D83A8C8@goldelico.com>
 <49871786-C57D-4A7C-81CB-0C702F22B720@goldelico.com>
 <553dce41-ffd4-440b-a353-8e718e2b59ba@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: Apple Mail (2.3826.700.81.1.12)

Hi Krzysztof,

> Am 29.12.2026 um 13:59 schrieb Krzysztof Kozlowski <krzk@kernel.org>:
>=20
> On 29/12/2026 11:18, H. Nikolaus Schaller wrote:
>>> This shows that the values of LCD0PIXCLK, LCD1PIXCLK and =
EXCLK_DIV512 start at column 33, whereas all other clock IDs start at =
column 41.
>>>=20
>>> The patch adds the missing tabs so that all 75 clock IDs are =
consistently aligned at column 41.
>>>=20
>>> So the misalignment is indeed present in the original source, =
independently of how the web frontends or text editors render it,
>>> and should be fixed.
>>=20
>> What is the status of this patch? Is the explanation now sufficient =
about what I have fixed in the indentation of constants for ingenic, =
jz4780-cgu?
>>=20
> No, explanation in commit msg is not sufficient. It tells nothing =
about
> what is being fixed.
> I already asked for that...

Yes, you asked for details, but I did not understand that as a request =
to send a v2. Please be a little more explicit in such requests and if =
you reject/drop something.

V2 will come immediately.

BR and thanks,
Nikolaus

