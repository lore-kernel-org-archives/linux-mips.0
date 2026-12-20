Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728003;
	b=mqNYMKXfdNuQrDFoifSw5dqcUDbYqd5ROj3KhV7p3/jhGEme1brdNlu3sxf68WYSrk5R
	 7wLYDUYmXSxr/oBCMo5ZSBV3RxYKldz1EiV47Q8KvB4r/YEkEuXG/nNjqkAz7n23tt5G0
	 LRKVRhparPmasYW7qYs7WczktXxXrQbGq+I0h4apRh6Bm1RbmGhn28zThH7ZqyzNJOG1j
	 IEY3bHmkh2PU+9ZWgZghXKuEgmlF3/3I1AIk5G2pdSYybYsvdve5y5ucFjBGVQZYyvM0/
	 72n46aXDcMBmacwwdD7NDgBJE0kjR089y3mRJ5OhAcxI3ruO8ndUrop9kt5pz0nE3yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728003;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=f4ZId+ORdER1yz1HJQMZJMSahcLaCebXs1xTYuWnoBM=;
	b=28dUDZsKLOVmnKaGAHbGUo3e9JGEGLbHckqjpFAEdPQGhp/dHf2GQoMKUJQn0rzQfDuk
	 2kRB5k8lCC75mzcGmpygU0sdo7AKtahEPhgoYXmbggtkdYoZqCw5iSbeZFvIY3eBrbYRG
	 76cRJhh3Pn9ZsfWFGpWF9WJ+z5CDehs4HP4OmHT+/siq/ToqpSl+wTAYQDqcTRbb9rZ6f
	 d5PvEKejmXjP3xiewOe4RznPJV/5qM3O/4rduMYoMBacCKdzerHhQVINZQk+y4LEJOeLx
	 7V3bi0oDr4+z5XR9gJluVi9a2ohGRFT7XeGpIrURVgEC7FGlmNysW9P69ML5+yR4E7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hj3GFbA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A862606A33C;
	Sun, 20 Dec 2026 00:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hj3GFbA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA421F000DA;
	Sun, 20 Dec 2026 00:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728003;
	bh=f4ZId+ORdER1yz1HJQMZJMSahcLaCebXs1xTYuWnoBM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hj3GFbA/V5aHbEjblgd+CyLOR4jf33MV+/viVjpID250gI9/fqML/D4piUtdQF7YN
	 YLfhue6OhnKPwuvmofSOAev5sYN1kXz+Ww4VPwk7K/6K/064QVg2HYgiDBsxakTevA
	 7847kfFj1VkNzECiNjeLkaKujOsKCagjMmII2HTismgvX83V04LVgqkbuXONKyOPZ5
	 q9qYe+6//OJHIZ3dNiGGBftRmFoJHtORTT29YIs+6Ff7dHsdYHuja24MDdf8d8hLi8
	 y5NzddONT/RFucR+PM13bYEtplCbYMET9Hm0btLSkVoQvB0hPwEZTIJTnhONfpQZqa
	 c7ojdNmEpNOTA==
Subject: Re: [PATCH net-next v4 05/14] net: sgi: ioc3-eth: finish PHY setup
 before registering the netdev
From: netdev-bot+sashiko@kernel.org
To: kaloz@kernel.org
Cc: tsbogend@alpha.franken.de, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-mips@vger.kernel.org
Date: Sun, 20 Dec 2026 00:53:22 +0000
Message-ID: <179772800204.3147.15613940211219268721@kernel.org>
In-Reply-To: <20261218180147.6721-6-kaloz@kernel.org>
References: <20261218180147.6721-6-kaloz@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: sgi: ioc3-eth: missing netif_carrier_off() in probe and
  close

--

> diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
> --- a/drivers/net/ethernet/sgi/ioc3-eth.c
> +++ b/drivers/net/ethernet/sgi/ioc3-eth.c
> @@ -815,6 +815,8 @@ static int ioc3_open(struct net_device *dev)
>  		ioc3_free_rx_bufs(ip);
>  		return err;
>  	}
> +	/* Off until the link timer's first run sets up the duplex */
> +	netif_carrier_off(dev);
>  	ioc3_start(ip);
>  	ioc3_mii_start(ip);
>  

[Severity: Medium]
With ioc3_mii_start() and mii_check_media() gone from ioc3eth_probe(),
nothing touches the carrier before register_netdev() any more.
alloc_etherdev() leaves __LINK_STATE_NOCARRIER clear, so a freshly
probed interface is published with netif_carrier_ok() true. IFLA_CARRIER
then reports 1 until the first open, even with no cable plugged in.

ioc3_close() has the same gap. It stops ioc3_timer but leaves the
carrier as the last timer run set it, so a closed interface keeps
reporting carrier up after the link goes away.

The netif_carrier_off() added to ioc3_open() then runs on a
registered device whose carrier is still marked on. On the first
open, and on every reopen after the link was up, it counts a carrier
down transition in carrier_down_count (IFLA_CARRIER_CHANGES) and
fires a linkwatch event, even when no link was ever seen.

Would it work to call netif_carrier_off() before register_netdev() in
ioc3eth_probe()? It is silent there because reg_state is still
NETREG_UNINITIALIZED. It could then be called again in ioc3_close()
once the timer is stopped. The call in ioc3_open() would then always
find the carrier already off and could probably be dropped.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218180147.6721-1-kaloz%40kernel.org
