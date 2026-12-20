Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781515;
	b=byr8sB0xg/ZSr3LCNS/KL83i6Vy+CE4sDfLX9dB27r0D4xU0xLVS2Gs3kUi/z99/ytUg
	 7d/oED3sBMRx0jBGebtq5o6bFUE3yjHL3omh51s6cu/eSuM9i9qf38epqdpZjWplvkX+/
	 WbR1CsJbDuyCHOzIPZNWoB7+QD/5LnpUoYPqJzDpFFgg2MR6iGkRzalnO4F+wu/kj8iD/
	 YchG7BbW5vx/bfrUo0FEcp9PjpKT9uuo8/0V6RdnycEX3hruNDNpzf3eVTrIIWjhXl0cI
	 xnWbiewhfD/i5D5+qhIIGd9keobA80w4COaOsfTAZvbj+7J+t0Qt8++bxj96NmKvNaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781515;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=bFaoLbEdhFT03g+cp76DW/+s1EYIQqZZ87XKlh+DSvI=;
	b=dELyeCr0iOjoXYGuLoN15OF9isXgTlBt8wacMzNmwUM2p0X5AX7/YANf0hAMEs3DuzK5
	 wxx+vADsxsvCO0efDfCFnONmf0jVH8NWmasPP3hDa95h59aHq7fqCjCbXZ/GwFbcJ7aha
	 bB/NRJGZKp312wosvm+Ej4X0t0G6KEXUzBQ4exRNApRuMWXxKguLMfcWGezF8CYL8W04H
	 bT9Ggi3lcEZpRUn+yTRUtXZA4GkdOcY3nIcHTLH33vFL6cZ6pf6octxj/a+H8Enh0KO+J
	 yKPVGP/dMZO+c1Pdmvtm3yqyaRoNQYR3/U8bVmW++RPRoCw4YbcvG0X7xkbGUnVzJSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhJtUFwa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5E9606A332;
	Sun, 20 Dec 2026 15:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhJtUFwa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CE491F000DA;
	Sun, 20 Dec 2026 15:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781515;
	bh=bFaoLbEdhFT03g+cp76DW/+s1EYIQqZZ87XKlh+DSvI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=HhJtUFwa3IZLhHGe2uWH4fTHhGd69ry1ogWQT+DmpHDLrHc34YeHt105/eQet/6D0
	 Ec58a8OaSom+TYrEcOFvpHWwjz/l0sn+2JbG5kNGi6/NXVzYYsfOHdbxol4LDM1Dtu
	 qZSa+psBYE8InUDxW2Am7akSaAdBQ/bNuGVw+d+smqZPae3IJlG1D2Ln7tyEk2iKfr
	 4MtJwTLC2C7GHrtAnQc1iAdhBCYVuuCEcogXaUA7PWQ9oV2dushFZsNKA4sQ6cJhMw
	 rELspMu+0rXtKp/RIs39ovul6sAujtDkLGUdmpbI32xtTFXR+vpnj/IAbRNSyTDN9x
	 IDH+lBno+H5qA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 2F853198003A;
	Sun, 20 Dec 2026 10:45:12 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Sun, 20 Dec 2026 10:45:12 -0500
X-ME-Sender: <xms:Bfgna9I63tZVPM9E9g7GEwBJ_cgGDRFz2LEiG3mRQUWe1GZ9wx3ftA>
    <xme:Bfgnaz-LnlYm8DvbQOM8XVEXT-1PyRZ1AAa6muXu5QHKSvjbr3H6FQg2Hhby7DtPo
    J-xALxjxhPqzI34Lny2BN25-dlGjVowgkTh9Dw7rTGQrlmbjP1kgmjO>
X-ME-Proxy-Cause: dmFkZTGBLXeXbKsEHiNakFBjwUT2gEZMx6cxpXNpJzUDxxk0eMCAvfiIsuKH8D0nlxxPIU
    LquN0gjm0B+VhIN0cJ8/75RC0s5aUmElCheab4tI5vFexS1ZOmepoelM0k6XwnT7mAi851
    S3bGaPrqSnLRkDIL0MEUWeewT8z/q8lcYAMgNFYAcOk97Uws2GYz7niBoh8IvwFax8Gbrv
    NNPCxL8SSRXmKbfztDM8PwvxhqOH639F5L7bCP0s1DOG007WqJSVg/OjhsoXvDK52Cttff
    Q0tyLakxFZc/VzrjqFGnTPhZOCyONYiNyQmQ6Pc7c/cyXXGyMfq8LK8SS5RFecIbLL4NqC
    fBOkrK+LNs6swwbCyXLo/TSUQD5GWCNPEZ3dKPn4HcsHVVQidrdwrYJS7xGWeL+/EcZ7n1
    DGyVfyiinms47XsGkA/3R7wX0kSk+pc4saKGZhgKCkXzQoyUbb6jvjFKM7DJHZ1R4dJ12m
    em9CETNAsS5bw8ty/3RVjaKL0yHHuV4ZjUzylhxAcEcCPEU+5v9675kMy9pxSxWxRgTX1L
    2aVV8sZsSSmR0/asUQ2omfRWI8NjtZ3nr6EgoNsw9ATCKtIlZ4U/DIBkByKow3VJc3IPlr
    IkPnTRNkcwmxJkTSYQOr2piDslBrLrSZZBd0qc2imc/sEPEXiDg3eISjORxA
X-ME-Proxy: <xmx:CPgnayvY7u1Vqru8TOrxPO9WMDt0oVbdIgGcDKoyrVcYYyk9gT5exA>
    <xmx:CPgna_q8_jjOiLXbq7WSZW1jgsVp8rRKZ7xzC6gIAQJ1vd7QPpgNtw>
    <xmx:CPgna5XUMa4Tv7e9u91AE1hPQv0lCqqwcvmkaWKh89Je_uzX14Gkuw>
    <xmx:CPgna33nCYKOKHbpb2V--p9GpdwcYZA7pbRsEdl9UD3w_TReR0bfrA>
    <xmx:CPgna-shvAggoswFEAj2_DLWfsCl7U0EVeqxzwMuiyPAgNb308ixTzVr>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CA3992F8005A; Sun, 20 Dec 2026 10:45:09 -0500 (EST)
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
Date: Sun, 20 Dec 2026 16:44:49 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 linux-mips@vger.kernel.org
Message-Id: <78060a8f-2cda-45ab-a670-43c5f4cfd949@app.fastmail.com>
In-Reply-To: <2fdfc72a-469e-4cfe-8744-a49e6df14389@lunn.ch>
References: <20261218180147.6721-1-kaloz@kernel.org>
 <20261218180147.6721-13-kaloz@kernel.org>
 <d08fad4b-3315-4d8c-b511-09ba52df352d@lunn.ch>
 <11038e80-dd14-4341-ad59-475ede310522@app.fastmail.com>
 <2fdfc72a-469e-4cfe-8744-a49e6df14389@lunn.ch>
Subject: Re: [PATCH net-next v4 12/14] net: sgi: ioc3-eth: bound MDIO waits, scan for
 the PHY only in probe
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, Dec 20, 2026, at 15:56, Andrew Lunn wrote:
> On Sun, Dec 20, 2026 at 02:41:54PM +0100, Imre Kaloz wrote:
>> Hi Andrew,
>> 
>> On Sun, Dec 20, 2026, at 14:05, Andrew Lunn wrote:
>> > On Fri, Dec 18, 2026 at 07:01:45PM +0100, Imre Kaloz wrote:
>> >> ioc3_error() and ioc3_timeout() rescan for the PHY. On an SGI Fuel
>> >> without this change, a reset spun with IRQs off for the 2 s an MII busy
>> >> bit was forced, and with no PHY answering, phy_id -1 reached the link
>> >> timer.
>> >> 
>> >> Keep the probe's PHY and bound the waits.
>> >> 
>> >> Discovered by an AI code review agent. The busy bit and the missing PHY
>> >> were faked by a modified kernel; with this change, the longest MDIO
>> >> spin was under 5 ms and the PHY was kept.
>> >
>> > Since you have the hardware, it might be better to port to
>> > phylink. The very old mii code is deprecated.
>> 
>> Happy to do that, but  first I would like to get this series landed, though.
>> Every round so far has turned up yet another old issue that has been sitting
>> in this driver for many years, and I would rather get through those fixes before
>> replacing the link handling underneath them. Once they have settled, the
>> phylink conversion will follow as its own series.
>
> I can understand that, but are you fixing code you will then throw
> away when converting to phylink?

Some of it, yes. And if the driver gets phylink, it should get NAPI and
an error reset outside the interrupt handler as well, at which point
eight of the fourteen would be thrown away. So I will rework this into
one series: the six fixes for code that stays, then the reset moved to
a work item and the conversion to phylink, NAPI and BQL.


Thanks,
Imre
