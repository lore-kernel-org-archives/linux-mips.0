Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581676;
	b=CyQhcRe8RFZDKTfOsgdsa0hqchpihzflUGI/8G7x6JgbWAVBhburm0EE9s+7iYouQbA6
	 /dfHBl76P0JkItgUFr5d8PqYiYVbiknESGBF0h+hHEgZ7fS5eN76d3mrKtgbVh5eEIUod
	 ndE9wVJZjBjiWKUlB63uwqJRgUOzgmKDLuMLjbZLHNz9BKd/3sQqHu042jgmn1B9Br9Y6
	 ugsrBYXchETD/rda24/KbCyGqpDi3MDSaZPCPjEd1/6ay9NSBdeLuNmdYm/gbKbhMGRo2
	 z0QDAI0cW/KzxT5ZnxukhntuUtPenGUzHIuFF+rKM/IhPa0cWsrvsagOI4N6JQ0JjSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581676;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=zv2Nlfepk0PUjA9DRvI+0tHAWNh0Y/iaxgo/qNo07ZQ=;
	b=weirJvaXn9UQ24QsRwxGVZhzKemeoyWwgg6MkGcOteAOttjWhAkbawgKeUCmViSrvUsf
	 vm+2XzJ9eRtuNiTv1BLwHu8d6WfXRQvhQd6xInpHMblYe9sdfWci88e84/1xwJL1tOzwc
	 /fugUWyVVqzKCyTbPO72twlEiFWhP1MxWOQxeFPOTjWi/zDefKk1R9VbpOnCBDM2Q5F8h
	 BkUOXEo94K46EknzgS4SZH90l+ktYPQDJqMDKgdvFGoqDF0futX/JurZMsVx81VU7q3Ks
	 b//siVc7FVJwqWXvGIkXTMt3f/FCP+FZRCH7y5WeSgYFSvgmbAbPQEQu23j7mwpKBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPX3OVN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BD4606A32D
	for <linux-mips@vger.kernel.org>; Fri, 18 Dec 2026 08:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPX3OVN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35B2F1F000DA;
	Fri, 18 Dec 2026 08:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581675;
	bh=zv2Nlfepk0PUjA9DRvI+0tHAWNh0Y/iaxgo/qNo07ZQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=kPX3OVN2ZQNSvvv4TjvalDuzTa3Q2kgqCKzRAoF1MNnff5vyDIgrwTG4g+nqXK+hd
	 2cr05cx7lK18n0d7zQRGAbYHfsipqF+GxSCj/5eIcVjr+vRIJMvE51kRlcJLIeRiBl
	 DUufsZ1v0s5mDC9mCndfoegjfQ/1ae/Q9T0fLq3pTtHEdEQEHBkzQILYM6jqDcRwm9
	 qejSMJh18Lm9FuGYHSF1Xhp/PyN91cYm19I40l7LR06YDVtyJp/poFPx9U5DkPzmo3
	 cbyfyWhC9Y42vBuIyhJMhrHRI/+LmrC+HrcU9vXe5Vd0PLBT+ZKM19yFD8vGZlQ42Q
	 I66c7xEi6kRfQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 6DB4C198003A;
	Fri, 18 Dec 2026 03:14:33 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Fri, 18 Dec 2026 03:14:33 -0500
X-ME-Sender: <xms:Z-skayXMB9R4tgzb1PxbuVS4nX41VFAF3CKr-SCJw-L3tIW4tqB3cA>
    <xme:Z-ska5b9ZWyuSfYcIubYYHmmNyu7Ia7BDrRxWXIbLgEikqdZwFb-tdjwq8vq7LGav
    nvB5JY1RSYUUDqcBy5InjhX6ZEXxnzhfk2HMvrDuM4zBc3CSfa6NaHE>
X-ME-Proxy-Cause: dmFkZTGZ6AuVyRa2vDO/ha9qjkmgsq6jz8ckFIS5EYqfjuKsjV3t/U1pQjezpj3EukZ+Ir
    O7Sa7/2tQ8NMwTTemUT2VkagQubhZrmm6ihEgRqfjUmNcaGBwrITGpwSxOthSER+TIaXXX
    2ZJ2USAODuUz+KstYXBmgDFG46w/rq7G8GUsPHhMHhHtq0FTeHEchZsW4km5pmZQSKoTTJ
    rKR1XsJOIacDIR72hka4+4HiU1BqKRzanEDNvAaecB3cjUJHOdyvIosSCO+aOcFP3r1OHW
    e9aMJi5lDvqd1iTEJVV7MDSngneUTaemkFVxglPXmo6Ff4/X62EJs50vl/rc7dod7AbnZB
    /mvNQt2iniq4xhyfgupv7HxbrZ5gqdvMKlrSmLRsSbSpdQjNXFxELi53hCA2Dycbj62tYH
    oOZ7Lt8dmkCzbMBYhJK7iSGAKFn049aUeojVbpyLt0ELILflC/i4EES/eSDf3ZaNFUOeFN
    9Us/avmyA3pas2W/RdfUYHB10LImubk2thWqCrawuyphLrdShLzuVFpSkBLfTdkPFPyWmi
    kvjiFCTswK57pgDxmGaPP8oB1z/sRwwCxnZTSHkim7UUfT2+qjrh1bDBDsh8C1MGl3iSpZ
    UljVg/SbZE69ljj8rHv/COXXHklTxkm6SKvvyUGqKfRnoRm5yvpZr8kD8r+w
X-ME-Proxy: <xmx:aeskazHGwCBUbleTLVZmuuruV6N1B_X18bnpoyW1I_lf4Z0ADd9ueg>
    <xmx:aeskay5JBIoBA4IfvCo310JMaynSDaHY8XZRwOvWvm0SSKOwTHBJzw>
    <xmx:aeska4xRGH-6LpGp4H81hNN0lGbbkWSPEC0KmbE1A8e7ThX6R1cY6w>
    <xmx:aeskaxM2O5lmHsQD-uxsm9-XH2Hl-7Xeeb4DYHKMjZ9UgUuBRzsdZw>
    <xmx:aeska-lHz0X52zZRtXdZmT4OA3MpgtAiOFxWCvh6dPFLdwv4kxS08D5L>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CF3112F8005B; Fri, 18 Dec 2026 03:14:31 -0500 (EST)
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
X-ThreadId: AExYj62Vu537
Date: Fri, 18 Dec 2026 09:14:09 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 linux-mips@vger.kernel.org
Message-Id: <ac7a249c-1f87-4fc0-8c9c-ed8d878511c4@app.fastmail.com>
In-Reply-To: <20261217175600.19db62af@kernel.org>
References: <20261128155146.2836-1-kaloz@kernel.org>
 <20261217175600.19db62af@kernel.org>
Subject: Re: [PATCH net-next v3 0/2] net: sgi: ioc3-eth: two changes for the IOC3 on
 SGI IP35 machines
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Jakub,

On Fri, Dec 18, 2026, at 02:56, Jakub Kicinski wrote:
> On Sat, 28 Nov 2026 16:51:44 +0100 Imre Kaloz wrote:
>> These two changes prepare ioc3-eth for the IOC3 of the SGI Fuel,
>> which sits behind an XBridge and has no MAC PROM. They were part of
>> the IP35 support series, which hands the IOC3 window addresses; its
>> next version attaches the MAC property. Neither side has a build
>> dependency on the other.
>> 
>> v2 was tested on an SGI Fuel with the IP35 support, where the address
>> comes only from the property, so the new order in patch 2 is not
>> exercised there.
>
> Sorry for the silence, various vacations led to overflow of the netdev
> patch review queue. Could you please repost these? Looks like AI
> reviewer was buggy when this was posted and at a glance x86 builds
> don't cover this code so my confidence in applying a 3 week old series
> is too low..

No problem, thanks for getting back to it. Resent unchanged on
current net-next:

https://lore.kernel.org/r/20261218081059.25332-1-kaloz@kernel.org

You are right that x86 never builds this code. The driver depends on
the SGI IOC3 MFD, which is MIPS && 64BIT only, and it includes the
MIPS SN headers, so even COMPILE_TEST would not get it built there.
I built both patches with W=1 for ip27 and ip30 on top of net-next,
and they were tested on an SGI Fuel.


Thanks,
Imre
