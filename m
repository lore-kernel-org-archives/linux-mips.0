Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617858;
	b=plh1WQGD9dG4uepuU5H4BfBTYPcdCq6Dpms9MOw/5VInLSkEikskbOiJNDrJHVOQa4zR
	 2tvLmVYE81ZkV9F54jsHTkYMvRXdO75P8J5NHediwi0AGvT6V2lGye2RchLf3A0wKfLdT
	 RiZIFJR2M08VSAgZ1lMeSJHupEcIuAMKF+pOQEvSJ5hTvGwgOnsWcDeRh/bk30QO+Mnpv
	 VNS0MmS9gP0KzLWAkcV1BiC1Wr0c8T+/ylnr2ihyG868f8qWGAyJv2ULlb8tvAq6qFEBL
	 1A3K10XgOEsKjq4kuATJrt+OGgvjYxDcAQ/raRrdTqjH8Dzaq4qpH8e6uVow2tiXQeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617858;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vjUOxjOU+ghPNd19BnGKhGB88VvRggN0SwQHW+h6l9c=;
	b=hf6TGBb49Bbb+deVzzt7eG9lK7s5u4/j9M9P7uHkERTIQvOPz9wjR1WSL09sxd7pAfN0
	 UvQWL8kHvhWzgBaA/7eboU+HlR0/rY6zsqrheEx3gUPWbNBHvJSRnigeZRKK3hPgm218u
	 ulRY+lM1unrQOGelkHmhtvWzfnqomqDr3j8Tr11fkLu00h6qd4mKz7Ya6jz+DHW8W7/DO
	 Zyg3TQ4UBV1KhV1+tg0Wku6T3449a4YiGM45u/6kzSmE9bHB9Q2EEUidCKKXzZc6VXKcg
	 1Clgmm3CI6zsPKwk4EWLv+HrAHU3BAaT/I6+42x4YMy/qRjt8k/8HWzuaqqzzEBV9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btBqjBMO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DEE606A32D;
	Fri, 18 Dec 2026 18:17:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btBqjBMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE23A1F000DB;
	Fri, 18 Dec 2026 18:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617858;
	bh=vjUOxjOU+ghPNd19BnGKhGB88VvRggN0SwQHW+h6l9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=btBqjBMOjjF5ZhGVw7Uz64e+YHM+ZkcAQ7/ueaOLHrZq7Lz+XjiNhTR7LZREO2Vci
	 X14ipavNSxVaCmPpRLlrMROX/udUIrm2wohjd3WQX0z808h5+eY8NhyOqAePywF2yA
	 27XG3bRE0nm+oRyjQPX7xgWbqJiKuGeW1/1uB2nA4o7DxKOkRCku+1MduUpyTQluRT
	 D8hQkNxk29mjLIef55/gQxYK+I1nWtT5PmBpJ0SPWWMEX2ZAaai75+sTz/D8AAuXX2
	 NSQMUWitry0Twi30qDWerUCagzs8CxBnP58q8PV7NkSwOLUSKk9kgcxHQka6NeHNQ5
	 35idtEOXE9uDA==
From: Imre Kaloz <kaloz@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH net-next v3 03/13] net: sgi: ioc3-eth: request the IRQ in open, not probe
Date: Fri, 18 Dec 2026 19:17:19 +0100
Message-ID: <20261218181726.27496-3-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179690360367.3148.3372702977250068681@kernel.org>
References: <20261207115005.32526-4-kaloz@kernel.org> <179690360367.3148.3372702977250068681@kernel.org>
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

> With this ordering, can the IOC3 still raise interrupts after its
> handler has been removed?

Yes, on a shared line. Fixed in v4: ioc3_close() now calls ioc3_stop()
before free_irq(). To keep the DEBUG_SHIRQ call in free_irq() and a late
real call from restarting the chip, ioc3_error() returns right after
ioc3_stop() when the interface is no longer running, and ioc3_close()
frees the rings once the IRQ is gone. Tested on an SGI Fuel with
DEBUG_SHIRQ and SLUB_DEBUG_ON: link down/up and driver unbind/rebind.


Thanks,
Imre
