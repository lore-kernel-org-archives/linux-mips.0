Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782408;
	b=FIsfX432H9RnzniiACoV4uQXSJDGx3krqAve1dFgfXZc53+jvC3dHJCr20vKr6sxrwWY
	 iCw9/iu9vzg2fbxDHaR+zZ5yivy9+NRNhUybq5tdC0nWECPJTZty/4CcNmlg7p3WXxtq+
	 jf/uKkqoYuNAjRBPgU2PW5hJKkMjw1ZAjzfPsJajwRC+0SMwF3Ju56Z8ipk8KeN3PEwDF
	 xBBScuCT6LiWTKJuT/isp5Fh92AxUva9F7aD5qNI07Xhh+Dr+zpM+H/G2NN1psJJLYQCZ
	 PNNNxAwwm32d+Xjkt15x5azFfnR66Y9ZzxaMtWpKctIeK86aK16u4Br7b7CcgpScRhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yJFp14WJABn5Wqju1utEXYZd/NzVxWnugANrWnB0nRI=;
	b=pCVCg2/ymEbHRS9RPcQMZS4rlKgxQu0th2pQTgDFg5ZmhxJ2myv42/3BNEd0HJo5bYv/
	 Y9BSdJ39p7RlthHz9GCsNANeAW4LJwUwKxXwPthD+sOZ60igcg3cMQ9JECO5gWof13+Cf
	 QBvX78zO8SyGNUm5NG2iTqIFkW1LaEEdm4d3crXpi4LVG/oooe35FMHgQTWuyV2JZNyPv
	 ayezT/9VOCVKDRjeVEd4Kqdp7V6a8khlWDHeYZxUxVWPbRTUJKjO9yiOAS8LKHmLFx3G0
	 laRLjXW3g6mcBOP/7Zpu4cFKuGQSpfGPrBUTeJNgeX/t8CeaSeRRFmZUrEegPECDiIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uhu0iCyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC71606A325;
	Sun, 20 Dec 2026 16:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uhu0iCyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02DF51F000DA;
	Sun, 20 Dec 2026 16:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782408;
	bh=yJFp14WJABn5Wqju1utEXYZd/NzVxWnugANrWnB0nRI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Uhu0iCyTlDkJVIkunzeEYB8rShWV4rCxpEP9GyMwT7KDddkX90w8vAUvnN95bVLrZ
	 zg15UEnjyVvTgeri3ptL+i9rkYE97JbWC4eh+lnVxhbrXHuzz11m2KPb21xvUWYK7n
	 KGw+CNJvLsUzzoffe+/XJA7gw9xsGBKrlReigYt77Ebs/DzmXTR8lPJMLpZn6/tHss
	 kWGqF7FiZymVmxX9+1c4PtzGwh1tARjjJR8k5krd8xY13NYKasVIHoozXQZoQsAhpF
	 XFIEeqXqMwUQ375LFEQ9A/Q1cQWNPM4KHHJFdMwfoFgYeJ4Lw2oigYbpCdJX6DzRTQ
	 ZXLUiM1xma80g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C4E3AA9433;
	Sun, 20 Dec 2026 16:00:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v3 RESEND 0/2] net: sgi: ioc3-eth: two changes
 for
 the IOC3 on SGI IP35 machines
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179778240650.2840643.1205277185641840105.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 16:00:06 +0000
References: <20261218081059.25332-1-kaloz@kernel.org>
In-Reply-To: <20261218081059.25332-1-kaloz@kernel.org>
To: Imre Kaloz <kaloz@kernel.org>
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-mips@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 09:10:57 +0100 you wrote:
> These two changes prepare ioc3-eth for the IOC3 of the SGI Fuel,
> which sits behind an XBridge and has no MAC PROM. They were part of
> the IP35 support series, which hands the IOC3 window addresses; its
> next version attaches the MAC property. Neither side has a build
> dependency on the other.
> 
> v2 was tested on an SGI Fuel with the IP35 support, where the address
> comes only from the property, so the new order in patch 2 is not
> exercised there.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,RESEND,1/2] net: sgi: ioc3-eth: apply the DMA attributes only to 64-bit addresses
    https://git.kernel.org/netdev/net-next/c/258b1d9a6436
  - [net-next,v3,RESEND,2/2] net: sgi: ioc3-eth: take the MAC address from a device property
    https://git.kernel.org/netdev/net-next/c/1d56832757ae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


