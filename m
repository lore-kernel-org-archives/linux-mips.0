Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001238;
	b=QbtxePKzP1edqObwNs5SUF/zOTOlD65Sb8HnGN4Q3su+2T3Bt63MWiv2ZJppVo9u4LkZ
	 r97zN4D1RB5z1u9FLnm5Jdu1twbLOsY3Rzazd+QWbOP9kx9EhVn1z5ptfeaMSHPAf0WaV
	 pBNPSkhmP/EwlMFhlI/6RWIR3nRa9LUJ9+vJGvOeAIxqo3HT1v4xpXivJpUpIF2z6RCU+
	 6NTqxUa0g7cALRgv3seav5aXscfdM1R2sCfpbXPeC8DJGFMnyLgf9725xao58vHLC4pbf
	 gmErFwYEjdGVHUFbzaXypPKLsgBWKs/TM0ki+zPMuVfJNYLOCOmrzJQQAzkp3OjUKwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001238;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=xqsjv4UBazNGQXa4iihZP6K1LiK4nHi1Rz/IUzerQGU=;
	b=HvhoAZ6rEhO6QPkslpUJo1sjpCSS7PHLZ8gYvAdAPop3Ws3d96WBe5UdB+8511sfGJ4J
	 I3CC09/gFNuo2x/uRBG0bP2C4Xz8mewqw/Mxma6K/O9JbadmkoioU7EuONgbNTyGHh9hj
	 Zt0Cp5cvx6IlCDdr8KaxVI0U5dUxorQoTy8kKzEJ3T1zCP1UiG4Q9cjEr6G+S+xakCyge
	 ftUQtO5gFuowN6s+64Sjl8394n8AWSmUlFg3QRkFw+jn2S/se/emb61a3ZttciYXDZbCa
	 gWKBNk5LvIzT3wQBwWkkaQLBheU4z7pkuJIqvnHI6UhUxFglxQbm4ivYZ4z1g3iFnrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY+WVN70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD3B606A33F
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 15:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY+WVN70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852051F01569
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 15:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001237;
	bh=xqsjv4UBazNGQXa4iihZP6K1LiK4nHi1Rz/IUzerQGU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=MY+WVN70sWfbf6w/Ndn5Kjolv7F16HIc8EzSx5nFKdkr4aO1sauB00jFzhoMOlrFB
	 CbEDLBSSjd2v4eQ84ENeE4g2AT9lV3S6zEQelwcEdr/rfUc5aY+NTyKk0hLJrZ/xqq
	 onp7YnRJt6s2TL+Bo26ZYyS1eq+xi6FKYZS1f4XPjMLIt+YSgjH9DXxdzW9lnH8+9Z
	 NAWrCViJDZzeBCtZizYl93c690wGVKsuamJubD4z62NONx49b2GnEBEKcODEap7vTN
	 u5ZML22PNJ1ofURfuc4s/IbHMiXnbdXCMud9uKIWuQDWXyYdbNyYr/Y6A3QWRQreiw
	 kPoRs+OS3mLYQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id C1AB6198003A;
	Fri, 11 Dec 2026 10:00:35 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Fri, 11 Dec 2026 10:00:35 -0500
X-ME-Sender: <xms:EhAca_j1WJTZeXhcOLitQrTu5ro3t4hx0I0vDmMa5EFjJ8127ZsQLA>
    <xme:EhAca21eDMPIEmFbEPoJtnJOeNRMhJB_D_WeHICxAWuC4Qli3a_s-SZieUYY9tsPQ
    htxFyzxc9kH9Ywl-1d4YVcAscJEslTkIScpNteACyf6vq0vzHSXfWw>
X-ME-Proxy-Cause: dmFkZTEPit/QfpdWjWxcGlrTnnwzljnEVKlRxK16U4jT8KNZs1YMzU8qg/usg8TU4qLuhV
    HgkVVMxALT/N2/l4+qPgpDtbhJ4nECQToxDMrFZxi/D0An6FvyyN08Pz9oVoF6C48AdTBF
    kaAHziSCVtx+8RZzGfajN9oE3siqOSQt72eLd9Yn9f3m1eUDMYCi0FAGcUW4hiX7VK+79Y
    l0rhRdBtJn8eGWnkGB9OReCISI1DeIXDWsozvw03ARur5gxz0mlMfKcSgskWQPYkOGkCEZ
    8iuOMzceJ8Ld96E9XwrkXxf6dnT5R9QALv93hC+j80/P3FIMMQtpTuRKlAOwUgQhMp2DII
    BFrXbGPpLG0fmblneFGSN25q75CRvuc2n7OnHTUYd1JgoBkbn1QIzMvJ50i2+0wBmDZqrN
    qOKX1oBJCaoJRQD0OGbi9bcWdr9gAlGcReLEEB5GBpndj0AzDJsYjLwQ4shr/PW4egjweS
    My/w+4JyHEOEEOAaOMuyiH1Fcq97AyiDmxybp0Oq/7zEtkU7TZQ//aeqHLxLrhlvEWuY+3
    og5njOLjqJjJWGm+1IgXoEBYlPG8nn7RXLsi3XAiyu86ZxfFPnacal+2TCEdJ1eWJpsd9a
    sMzw++kwiYZJbtpUMbz4/0s8L1oqecQG3U/Uju7jrYSab8pOWVddVtvJ6jKQ
X-ME-Proxy: <xmx:ExAca7GPoLz5covfykQvZLSxYt9RlWtRuPtHADxHfKeCslUXLkp68w>
    <xmx:ExAca_X00Okd6qAB0S4QwLhUOU9Q8hZ2F0Wpqp62SbU5eiKkgifUHw>
    <xmx:ExAcayJ40v-R7r3l7LJLEXYr9GdFUig3Qjz-1btjLRHTWoeinvreog>
    <xmx:ExAca3_AAxn-LnGZv0EnMb4pzPsW1JKVlZXkaxdfkYkrT_YxhhxqfQ>
    <xmx:ExAca9JF4EkAW-FybvPWUmgJPwSngCaNnxUhSB2jZlpes2wgZDmaJL9E>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C48192F8005B; Fri, 11 Dec 2026 10:00:34 -0500 (EST)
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
Date: Fri, 11 Dec 2026 15:59:54 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <48e11577-c5df-4b18-a34b-6ce02fb6069d@app.fastmail.com>
In-Reply-To: <axvjCb8zW73qAqNt@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <aa381e5f1cdc0c99d15d59657632dbf40ae14757.1796598827.git.kaloz@kernel.org>
 <axvjCb8zW73qAqNt@alpha.franken.de>
Subject: Re: [PATCH v3 12/30] MIPS: SGI-IP27: xbow_probe(): recognize
 KLTYPE_PBRICK_XBOW
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 12:48, Thomas Bogendoerfer wrote:
> On Mon, Dec 07, 2026 at 12:39:26PM +0100, Imre Kaloz wrote:
>> An IP35-family chassis records its crossbar board as KLTYPE_PBRICK_XBOW
>> rather than the KLTYPE_MIDPLANE8 an Origin 200/2000 midplane carries, so
>> xbow_probe() found no board record and never set up the crossbar. Fall
>> back to the brick type when the midplane lookup misses, and warn when
>> neither matches.
>> 
>> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
>> ---
>>  arch/mips/sgi-ip27/ip27-xtalk.c | 15 +++++++++++++--
>>  1 file changed, 13 insertions(+), 2 deletions(-)
>> 
>> diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
>> index 5519eeb3f339..0d47e361d943 100644
>> --- a/arch/mips/sgi-ip27/ip27-xtalk.c
>> +++ b/arch/mips/sgi-ip27/ip27-xtalk.c
>> @@ -166,8 +166,19 @@ static int xbow_probe(nasid_t nasid)
>>  	 * need to probe xbow
>>  	 */
>>  	brd = find_lboard((lboard_t *)KL_CONFIG_INFO(nasid), KLTYPE_MIDPLANE8);
>> -	if (!brd)
>> -		return -ENODEV;
>
> did you miss to include my suggested change or have you found a corner
> case, where it doesn't work ?

I missed it, sorry. I'll send a v4 of just this patch using your suggestion, and thanks for applying the rest.


Thanks,
Imre
