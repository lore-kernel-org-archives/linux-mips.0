Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802687;
	b=ezo2NCKkv5gGWU1NIqEHOgXqQCjoUrmHxL2euUOLh0Rnl61nnVecZEgfqgW/yEJc3inx
	 hvcE+zPU0THYauFDMypRG1FsZky3s/TFXZm6a2D3VRAYxK8YJzfO1zWSht6otrDt7UycS
	 KM3t4+PPodX1yyHXZJD1aTsmAPDzDi4iiUvOYqLYwHuW802i7o2kOMzlG9/Ssax1j8k8C
	 9xUzIV1s/6IZoGXxOYIpQGBgPkX5PNABcxfacykKgeUymUBwuBBtQCNtwQ06I2nOfkjgU
	 oZy/aCKp64u0us8UNoqOk33mDRmYHv/iTppH5iqP7+dqoECxcwYOfImmQiEHFL/RdQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802687;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=/UQ83bZgOfgqoTiSoUGrHdF/apzE3RpXfUZP4gX9BCw=;
	b=E3wYrbgvq6vTv5GO78/8jou4wg1827zw1gq0cxEh+lX+nqXw2pu+LNpRLDuMonm5F5Ic
	 s9wm8aFgBchhLck/YHWkM5bpVfIv55GJW1VVll/GmmxjOIeqGZQUg8TeNZwybyKtzIsQn
	 cffMQdZoWKm934jtZd28rzjmCWTTI8FA9wNFggN2SmfUEeLnIa8Kmfj9YGnxqtW07vsMM
	 a+7jlXwcyYA6iF8PYWSkpRchFTEcMYRyE5tfb+AQw7A9RYEAGP3q2D4OLDysbtfAAwsQ2
	 +1+IC03kBwcAkXy4Ls2aJPfFE6foQzDPDKjMD31oLWbUgHPSx+W/wAdiYYSd52bB1Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss29lDws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23A0606A31A
	for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 21:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss29lDws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4798C1F000DB;
	Sun, 20 Dec 2026 21:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797802686;
	bh=/UQ83bZgOfgqoTiSoUGrHdF/apzE3RpXfUZP4gX9BCw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Ss29lDwsIsRhDxqRas12MpOa588NdcsBjkxSUKtTLqE6F9GvQwaOTJYYzKvYvU6GJ
	 4S+ityPkfWfx/bp56uA1kNqFR05MbDqx51XVVN7iK0AVsAp1NZ9smM16tRJO0dTpqS
	 JRpa+M8sA83a/5zY/iEJOW/jfJHouR+hTE3T1tYKZ+qHeE0yy5rEMfII69FU9wKRGS
	 w22asN7edFizniQHTLdRu25TS6T9JTeagOSxhwMaToc4UGe9jbqL04NXvRrGESXYEs
	 SdIq0IgUH6SxsrFDLNNOvdSImAP1gz4ibPwbHoiS56srtx9/+s9L4t7jUFOwQ+FBjU
	 WPV5rG1CqA1MA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 6B55C198003A;
	Sun, 20 Dec 2026 16:38:04 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Sun, 20 Dec 2026 16:38:04 -0500
X-ME-Sender: <xms:uUooa0207jN7OJQg6FjELOVI3TqBApprO4KP0qza-IFzYcRpR-Px8Q>
    <xme:uUooa57GKmsyd0lPtY10xFBqmKadw78cn_cpRN542ocFpuJc4cWDiiPiPOyO1ExPu
    -Q5NBgGefVg-6A8hTQruhpRF56ItmHndslPnPFimz2zJxYDAroAryc>
X-ME-Proxy-Cause: dmFkZTFXh79XpEBnbDxqmxpUyuL8btda1Phx9yM2AjI//h78qu8GyktNyzntZB8MqWbDI9
    C9eKlwWjx9Jpgi/NdzhYM446FMh+hShIQP0Dq9recLynIq7UdpDPVZZZDNW8t/ShdAOfz6
    otFREtKC7p2Qg7pLto825MGNPALTPy/ArPYYDXcKFG+QMXqIbZIS7WYZPSrZMJlezkseRf
    ksyEEcS2TnupPTHXccFOOOPByp4+0P+wuSmRc+lQIeAU7YSMrTEKbO+/ZoGmsTeGedVwbM
    00M5i5WyQaagDcfIbuyoe4H9fKBDYG/9qO/xAdkUKFrhkIRd8yNVWzxGpZxVVcJBWOpuGC
    ByMtzu8jvO+AaQv+Dgqp5498EtyIwdxvQA5qc7GVUfVcsFXqywbly/M20IvfG8AvQ20iWt
    3AyibnozBApfQIeNZVSZHD1eOnKByR4FoHfnoyPOgH4GbBq7L4XyjHR0EobHR6YGQZC9uY
    LVuKitQ7MAYoL8xq95ramhsSLGxvBZTwARxhlbRMyLqusCJbGigfGq0fVG0SzNGLyeNQ8X
    UltlkvUQ8Hrp7qwzAemriBLIp4egdsAwjpjZqTZbLXdHABDVQAzTh7JqgyQxF9aew7uQSi
    v3hbfCtX5MQhlKMzCacq5ov9vWVKXRsG79RWXaZeSQ57vizJ+ioGQ/1QuiyA
X-ME-Proxy: <xmx:vEooa70aWJCgeiGsxgDMKfAClzIKbH1nAjY382qZGp51MsD2xqY4dw>
    <xmx:vEooa2oXkaFyUJNZLePUplwjIUjsdnuN1Ad8p0GtfApb54EVbzLRbQ>
    <xmx:vEooawVtLhu_DmtZO4rm4lTPZoYXZRnI5YoKPfL1wei3zWPaIzaFpA>
    <xmx:vEooa3rqx08k0zuJAknsUOAyRYZfb0g1JJSFNPV6Txrcbnn5y_6JZQ>
    <xmx:vEooa_BJXuWCIMe_8NXMi9cLWLRXTMMzDnMdQsBIfbWptJXVVfUFj3_p>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id D50902F8005A; Sun, 20 Dec 2026 16:38:01 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A3ULhegf_uu7
Date: Sun, 20 Dec 2026 22:37:00 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>, linux-mips@vger.kernel.org
Message-Id: <809093a3-318a-481a-aa2e-ba81c0405d9a@app.fastmail.com>
In-Reply-To: <20261220080203.6892aec0@kernel.org>
References: <20261218180147.6721-1-kaloz@kernel.org>
 <20261220080203.6892aec0@kernel.org>
Subject: Re: [PATCH net-next v4 00/14] net: sgi: ioc3-eth: error reset, locking and DMA
 fixes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Jakub,

On Sun, Dec 20, 2026, at 17:02, Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 19:01:33 +0100 Imre Kaloz wrote:
>> When the reset in the error interrupt fails to allocate RX buffers, the
>> handler goes on to process TX completions on the emptied ring (1), the
>> old RX buffers are freed again at close (2), and the queue keeps
>> feeding the dead TX ring (9).
>
> Looks like there's a conversation going on and I need to wrap up our PR
> Please resend after the merge window.

Will do, and thank you for applying the two IP35 changes.

I know the old drivers cost review time out of proportion to their
users. The next version takes Andrew's suggestion and moves ioc3-eth
to phylink and NAPI, which replaces most of the code the review tools
kept finding old issues in, so only six fixes remain in front of the
conversion. I hope that makes it a lighter read.


Thanks,
Imre
