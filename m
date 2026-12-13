Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136272;
	b=ay4vn08+m9m1wh8ODCALw2Gw/BQH6hNAhfbbnSCwuEshjVM9bXhqkX2oMxdvaUUlzhLb
	 TNl0E+qmGA1sJBn9AbsLYYWh/p2ErIJ/wiN3d7hhUHVRHsrvYQiWYflCXm3w1Ec1yC0Sl
	 cmkKI6cLhQKT32RiQoqD7oO//MJN5tRfGTGRL3CVBjsfhy7uLyiKwhFzDPNWYVLoW4421
	 7qYNcrz/O6ZbZEVRT21n3PicpAFIYj5HYYJwQT4R1HL8CfnfPXnxO/zhcuRbgDR2h5clG
	 MNtuMo0DruwJD6EAw5OAQTkTbaxDcqTRgwnBOR1vpRmamosyPMgx0EaJFVZ0MJCc0Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Gq1tJ3rwf4iiJKkPRI+Ndb7Kcf/FyCq8P+veXID0YvE=;
	b=zZoRg9nxy97sYe9KSw9v/qIkb9i8wyYQb+EyEVUw/x6E4XkmeStxt03a3IDa1ITtekD9
	 AWDWpzpj/GTGZJ9Hr7uRLOHaXVE4/LWVKcRcaRZqPIQBYAtUuVuS5VeDV5my/b0yRLNTM
	 /no9exOg2j/fgf6H/LCvrJCRdOKm7fOH0CnGMdferBMm0r9dV3INdWozPCVyzwZOG8497
	 Rsu36EialjtzU6m/nORh3S/629+pDUteOVqg2sjU7OPbGVphhmjTUuhri2zTT5S1h5J3O
	 A68VZt6xwD+yE/S6PVKTM68gyGhWTiGtxQBmmhpdR2G2mUP/C5L+ACq0ilj8FuZVVLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V6FGGLnP;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87052606A327
	for <linux-mips@vger.kernel.org>; Sun, 13 Dec 2026 04:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87052606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V6FGGLnP
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e4a71d6cso43398796d6.2
        for <linux-mips@vger.kernel.org>; Sat, 12 Dec 2026 20:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797136270; x=1797741070; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gq1tJ3rwf4iiJKkPRI+Ndb7Kcf/FyCq8P+veXID0YvE=;
        b=V6FGGLnP2k066jhyPg5tnRc82Qb2fmeuIt+RXYWycObfYORNngZ4VMH7AVrx9hph5y
         JdNEaNvPO37hhlhaBMFiyyn7WDtPtawt9vKCbrYDsgwZEDkcAAQ3iN1/GXx6dU+tYcRe
         5ZwnM7JkC/Lh7zmJZ1IKlGcKvFQLYQAAle+iklnjoo5vo2MrRiOSK4xtLJvhLNlRdTUl
         SSyvLL5elnqS1/HXWVykNGWzLBUcYxnFPlRB6qlL+FWYPLKbudGa5dSnAGMCi9SdC6UD
         0+9vAF3oB7eTDCnV5+WCd85xVSbSBcHeaE266T6v+RFUzqUZ1/hV5ZWjVq4138Gu7rBH
         nS8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797136270; x=1797741070;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gq1tJ3rwf4iiJKkPRI+Ndb7Kcf/FyCq8P+veXID0YvE=;
        b=McKD8FVC2DAaw05HpF1mwFBAdl3R7BORmh9q4kcnmgzYZq6KJg6eJrOkHQZQgoe14d
         cgmagbG7lTd6bBf6Gjy9tDvmLEixULtEA6PumJ2Acyk7p1qxIpkUk5oCSv4fYQvGd/j2
         ev/ukc8k/vccF3MhA2G+LW1f3GMTaRQ4FUEBrd9efogqFaZDp3i/SSh4yPbgmMFZaPhc
         k+OgeeBLPeYG9TxuyQdIkAOY/eKvsaaIZ83sVeVs64qZ1P9XtpP+MK4Lu4btczKEV0Y3
         EUq1QxwqQYkwBh9TsME+9BySnRvgEsGs9YtcISFPCfiPT9oiqVU/yEJ5yKOSvqZ3dGj1
         6cmA==
X-Forwarded-Encrypted: i=1; AL+hErF7o1M7J7iwR9BzWHXS+GVKqtoYllhkcJ8ePFpPDwoMqu35feQ5JZJxjPR20RiY7VuAHjsZxKUCxSWY@vger.kernel.org
X-Gm-Message-State: AB4q+uENg1wqFFNmM02a31wRUWak1qsmzVdYCepns+BeTijhdwa4a65F
	aPJlwRGwlb43LR41AUOwDZvwqQlx5eD7kTG/1owEg75A5zlfcaJUx4n7NxS2vxDXUzW9dQPLiKA
	GbRYaIMLEyA==
X-Received: from qvbg6-n1.prod.google.com ([2002:a05:6214:83c6:10b0:921:d66a:57a8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5f12:b0:923:d255:49b8
 with SMTP id 6a1803df08f44-923fbffebd5mr46723216d6.19.1797136270132; Sat, 12
 Dec 2026 20:31:10 -0800 (PST)
Date: Sat, 12 Dec 2026 23:31:09 -0500
In-Reply-To: <20261207115005.32526-1-kaloz@kernel.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207115005.32526-1-kaloz@kernel.org>
Message-ID: <willemb.102cbb1f4bc7c@google.com>
Subject: Re: [PATCH net-next v3 00/13] net: sgi: ioc3-eth: error reset,
 locking and DMA fixes
From: Willem de Bruijn <willemb@google.com>
To: Imre Kaloz <kaloz@kernel.org>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	linux-mips@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Imre Kaloz wrote:
> Thirteen fixes for ioc3-eth.
> 
> When the reset in the error interrupt fails to allocate RX buffers, the
> handler goes on to process TX completions on the emptied ring (1), the
> old RX buffers are freed again at close (2), and the queue keeps
> feeding the dead TX ring (9).
> 
> The shared IRQ is requested in probe before the state its handler uses
> exists and outlives free_netdev() (3). Probe arms the link timer before
> its last PHY reads and sets up the link after register_netdev() (5).
> 
> The link timer reads the PHY without ioc3_lock (4), ioc3_init() waits
> for it in hardirq context and an error reset stops it (6), and only the
> timer writes ETCSR, which EMCR_RST resets (13).
> 
> ioc3_close() stops the chip without the lock that ndo_set_rx_mode
> takes (7), and ioc3_rx() runs unlocked while ioc3_timeout() may free
> its ring (10).
> 
> A failed RX refill recycles an skb with skb->data moved (8), completed
> TX buffers are never unmapped (11), and the reset paths rescan for the
> PHY with unbounded MDIO waits (12).
> 
> Tested on an SGI Fuel.
> 
> ---
> Changes in v3:
> - Patch 6 (v2 patch 2) also clears the RX and TX enables in ip->emcr
>   in ioc3_stop(), so the link timer cannot turn DMA back on after a
>   reset whose RX buffer allocation failed, as reported in the review of
>   v2 patch 2 [1].
> - Patch 4 is new, for the MII race reported in the same review.
> - Patches 1 and 2 are new and fix the same allocation failure path: an
>   oops in ioc3_tx() and a double free at close.
> - Patch 5 is new. Probe finishes the PHY setup before registering the
>   netdev, and the link timer is armed only in ndo_open, its first run
>   setting up the link.
> - Patches 7 to 13 are new, for further bugs found reviewing the
>   driver.
> - Patch 3 is v2 patch 1.
> 
> v2: https://lore.kernel.org/r/20261128154953.2664-1-kaloz@kernel.org
> v1: https://lore.kernel.org/r/20261116101934.25910-1-kaloz@kernel.org
> [1] https://lore.kernel.org/r/willemb.1d854c02a7876@google.com
> 
> Imre Kaloz (13):
>   net: sgi: ioc3-eth: stop handling events after an error reset
>   net: sgi: ioc3-eth: free a partial RX ring when allocation fails
>   net: sgi: ioc3-eth: request the IRQ in open, not probe
>   net: sgi: ioc3-eth: hold ioc3_lock for the link timer's MII reads
>   net: sgi: ioc3-eth: finish PHY setup before registering the netdev
>   net: sgi: ioc3-eth: do not wait for the link timer in ioc3_init
>   net: sgi: ioc3-eth: stop the chip under ioc3_lock in ioc3_close
>   net: sgi: ioc3-eth: allocate the RX refill before consuming the skb
>   net: sgi: ioc3-eth: stop the queue when an error reset fails
>   net: sgi: ioc3-eth: take ioc3_lock in the interrupt handler
>   net: sgi: ioc3-eth: unmap completed TX buffers
>   net: sgi: ioc3-eth: bound MDIO waits, scan for the PHY only in probe
>   net: sgi: ioc3-eth: set ETCSR in ioc3_start
> 
>  drivers/net/ethernet/sgi/ioc3-eth.c | 127 ++++++++++++++++------------
>  1 file changed, 75 insertions(+), 52 deletions(-)
> 
> 
> base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
> -- 
> 2.47.3
> 

Patch 11/13 fails the source_inline check by adding an inline keyword in
a .c file (ioc3_tx_unmap). While respinning v4, please also address or
rebut the seven Medium Sashiko findings across patches 1, 2, 3, 9, 10,
and 12, and drop Cc: stable on patches targeting net-next.

pw-bot: cr
