Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541551;
	b=X6VQsscIf2q+IcAmO3I4CFi5NwtIrF565Fss730PjuhhIvuZP16qG5OGnc1LvFHE7CCP
	 hg8WGKAZHlmPijDccZIIS2n1aSpIwTm1JugLhlRWLn0fQhPLI/9BxTGnkiLhTjdUKnXHQ
	 1b2435h+33WvPhbl174Om9LpaaqVPE4Nq2AwgMHYP3Qb9X154S9DsIIn26HfTeMOT/czE
	 m9Og4+j0pI3nMB2RRkkL//aLtr2bG7t/9qovnCYDRkzE9TpEPnqtM+fm5mcZ+gXz+HzwB
	 dC9U70v6+x8zKA/FRSwT3vxPQcVI5dxQHbSOstbWfqTfT/VQiRl9Smd/pnC5guJLNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541551;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=2rS2zqTfc/0Zmw6FrGmX6ycB5RA5SPkUYfSd66gTq0M=;
	b=TG3eqLwwktJzolPIEv3gryvX8ZRdebbjJRyi2QQm5UAp/yzhAf4kaqrr3DLrWWBwM8f9
	 ZLhHoLXYX9K0PGR98rsjndFWe/QP/ghgnHSzyLZEAiX1QsjyIAIvBAG48hLEmcA0BROIV
	 i0WMR5L+zpCyhmvSQxqbcKfFtVaXrvIVGwjcjY8aPZRij2uug/GdsZlj9TWbTN4z6IV0f
	 1d6WX8fzDVBhjdXpkChVAZam73E17oeHSlSqxjoh4adnMahrKoAVvztbZ3G3U3t2tMAiC
	 DknYSI73lvMV4wD3yFYi8rbO9ZZJkB5/0rYByeFtfHM2HsIO+dEpllmFJaiP8paVMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVfHT9qi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CAD606A31F;
	Tue, 29 Dec 2026 10:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVfHT9qi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0A2F1F000DA;
	Tue, 29 Dec 2026 10:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798541551;
	bh=2rS2zqTfc/0Zmw6FrGmX6ycB5RA5SPkUYfSd66gTq0M=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=VVfHT9qiJ7rWEYLvaOymf6LejSHvOFib/Ir6hJyCXl/WJjlMcbd2CjP3AXCOP2yXo
	 NhbqQVz3e0XSpAtL84RaAnht9dR+fRDfnMsVAeyj2m9ahdygJJvnkxn7ffnuBLNdgc
	 on+PgeqaT+Tyk6TxMbi+hEfNN05/fDmOdUsXS+nn683FOKVz6krYecrVNxtMfp2UoN
	 AGjI6QZV527J5demKHBbxBTWwd37bjef0T8rDapATKMHoieokiST5dUZaC+LpI//j0
	 +EVH7zhhY1PmA5q+PV9kfibbcCF5yBSK4KtCcgc5wjVemnzdCybkJM5o50QVoa2f1p
	 ZNyvKsDuR+aVQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 37C32198003A;
	Tue, 29 Dec 2026 05:52:29 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Tue, 29 Dec 2026 05:52:29 -0500
X-ME-Sender: <xms:65Aza2Zu9fCZWccaCp1bRbwnkXJa1-5tO8yFiaRDDefG_wE0PlPwDw>
    <xme:65Aza0N5Ri_tQkDsfdKhFk5f6bad_cULBJVclr68Zyu6Dk1v1I9OhAw4JEBqiOEDI
    ubANwB5W10QgC2rfxCj-ek7Y9oef0BaqUaqIkxSJWFzzw8tpRLnSZ_xlg>
X-ME-Proxy-Cause: dmFkZTF0k9jKou+ibfcqMTujednCy3FkBoNDNNb6VPEAFOZWZr3Mobq0mdGT06obnkIEVz
    dd2MxvN10FBu6D1CdW8qm9lm7NRKZ7/uiWOy+JtV8n773FxeEti5FljH3+Ak56BlfppJ62
    FyhevTYGc3tFHk4K5DCwUMT5Cv3pd6ThbRu4Glhkcv5eOUw2A0dj3RidVwk4YE8xwQ6hVr
    brsMKxKttjqDVYcfKi1PdioUf/q0STIsHSPr6094/S/yX/qiLzEfXnfB3JGo5svflq1RDX
    vm0PcpRl7RKWaIWF2695WkMxi+9JfrymfCEjMePv8dr+O1VUliBA1X4nPCpCLaWxI0Q0dT
    aLt8P9s7c1jAYc2Ska6SyZ/5MIVJ61cStufBenDtU+qYn6243n1/+dPfSGVqiTkEXFeDks
    LuhQa4yds8eMX4yxaLxjf3haRj0yqhaSlKyn6r113cj2CuDC7y+9yHhV74Aa06qfc7p2iM
    oejR9Ya5HwABvJNKeituu8xuvGPubSyGvF8KKp9pY8mH8YMl5vOEz29UktmaPpakfq+Dn1
    zcNR72u6q//2G68Doxba/YrsVrhAqIq1EH0Le0owXLWVzOuVL6hZ9IBisxBx3zqCHl0LFA
    r8YAVVRLGZRlO3LjgQvHV14C96zBj+IbBmjtjAPXCXSKOdsBEFvdSupopk4g
X-ME-Proxy: <xmx:7ZAzawG0AkhjYStbTxBV4nDCmGBMML63jODC89tMkNAqa7VhqGgFeQ>
    <xmx:7ZAzawNx-AD96za5m31NvwH6csUZrs-PRcYeF0i-PErWdR0nDe725A>
    <xmx:7ZAzaydjJwtQ26j6RIEA9fKmRE-r20aya6796E-sJE_mz9j6lsO5ZA>
    <xmx:7ZAza9trb-L8jj0Mkhmf3t1Ln_Ar6DTXidUVuAU85GM2dM2BE6yAkA>
    <xmx:7ZAzazlrURHq65K8euuzmvFBGDXsHCoq9ysVOHVrLT263jQXb17Kc5w3>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 633A82F8005D; Tue, 29 Dec 2026 05:52:27 -0500 (EST)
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
X-ThreadId: A946o44-Eqp3
Date: Tue, 29 Dec 2026 15:52:07 +0500
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev, linux-mips@vger.kernel.org,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Message-Id: <73060682-dca3-4ee7-951b-22cdf35a8a5d@app.fastmail.com>
In-Reply-To: <2026122345-bodacious-froth-5e36@gregkh>
References: <20261223134936.8473-1-kaloz@kernel.org>
 <2026122345-bodacious-froth-5e36@gregkh>
Subject: Re: [PATCH] staging: octeon: Support in-band status on SGMII ports
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 23, 2026, at 18:57, Greg Kroah-Hartman wrote:
> On Wed, Dec 23, 2026 at 02:49:36PM +0100, Imre Kaloz wrote:
>> An SGMII port with no PHY in the device tree, such as an SFP cage
>> holding a copper module, can only learn its link from the SGMII
>> autonegotiation in the PCS. With managed = "in-band-status" such a
>> port got a fixed PHY that never reports link.
>> 
>> Power the PCS up at open and take link, speed and duplex from the
>> link partner's SGMII word in the periodic link poll instead.
>
> Please don't add new feature support for this when it's in staging.
> Work to get it out of staging instead.

Fair enough, please drop this one.

> What is left to do?  Does it work properly for you?  if so, want to move
> it and take ownership of it?

It works fine on the boards I have here, from CN3005 to CN6880. And yes,
I'll take ownership. I've asked Thomas (Cc'd), and he's fine with it.

The TODO still lists a general cleanup and untangling it from the code
in arch/mips/cavium-octeon, and that's most of the work. Thomas has a
branch that removes a good part of the unused code already, so I'll
start with that and send it together with a MAINTAINERS entry. How it
leaves staging in the end, by moving it or by a new driver that replaces
it, I'd like to settle with the netdev people once that's done.

Until then, would you still take the two small patches I sent the same
day? They aren't new features. One skips ports that are disabled in the
device tree, the other sets the port's node on the net_device, without
which a DSA switch behind the port never probes:

https://lore.kernel.org/r/20261223134155.26752-1-kaloz@kernel.org


Thanks,
Imre
