Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617868;
	b=utlmdPRqhdy7iVl87AoLYLpq7PvPG+rhdWGu9OvaHQzWEL4nR0IlIoiZBJLaVGsE/GXa
	 Blr8HeO3/reP+AmT3tj/ZwRXdHjyP2PMrpyNNUgPGYTE6oF1MRa3mCqPknTxUPrXKWD6Y
	 rqXFaNs9DssWrSQ+ZBfQ6aGaip4ImbIbPiRz8zbfjyPPGjDjN+s5oGrm4sTFKne7X8VMP
	 xGil8Twn1LhOv2NOouRmBpPQhylEwyknJmvRxGiIbD3L+0Kukrc9e3Y0JiFvOJBTZXMn/
	 MOBaofi3FncWi2ouqClUXUlExsmDSpYvGcpCHQ9iIhHgBFmJQuVW6EpDBZrao21AM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617868;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wd+0g5K47ZBR6f66yJrLGJxLhNECeJYV9rH3eX0RE84=;
	b=OCNAoRlLW2ZS0DrVB70y0V6nSZvUn+MVOQeGPHXB2VUae0m5WJCFOhHjrnodFXBGtvy6
	 EtYRxJva8sIhPM9p1yRXNGFmLJBXsRKEZdk9Z0MMhWfGs7SwtZv6ig+/dgOfbczKmxFJD
	 10NryeqtsxMt2Z5CkianV85xtAR2RppgigL3GSwOiT96xy/eWvt8xA5MXcha+ootEKcpi
	 Nokl1lCKuDT5TZ+DeJM8a0rvmqsw3l6ofGNcvBkkHTHUwkZbhg8EfabpCvUddqXTooAl5
	 h+cA/BARYPt45D8IrndmGe11iOohJQezAQ6dLHvkzcbVyYjzo9+XgIBm1Ye9Cc9X0qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwdANcLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618C0606A32D;
	Fri, 18 Dec 2026 18:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwdANcLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771C21F000DB;
	Fri, 18 Dec 2026 18:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617868;
	bh=wd+0g5K47ZBR6f66yJrLGJxLhNECeJYV9rH3eX0RE84=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lwdANcLZyNNm4OJLyk89/y43a015j07nmwx3YKVHVvWBM+UCQOj4dM46i7VeESF+7
	 R1rD11095FwAEIjXIBkpN/Ns5yB0srOZVvpeSrLkRYOmd9/KWqMAP9OawRWrH5J1W2
	 T8fU9+QCwyojIOpoFRveDUFzX3tHCWp00SeIovMuGY2zr4hZlxcRyRlkVCZhIWYZip
	 IZI7jZD7hoP4eC4v83OuWkha5oVa0feQ/EJR9XnbYKWRwoAR8Wq+Esa0GLfMaSxBRc
	 +Lmop33i3pE5Z50C4ttKndkdiynim/tih1sir3u0sOKTxOOH3OAgzjicmv1g8tcjjr
	 qiRNuFxDRImwg==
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
Subject: Re: [PATCH net-next v3 09/13] net: sgi: ioc3-eth: stop the queue when an error reset fails
Date: Fri, 18 Dec 2026 19:17:22 +0100
Message-ID: <20261218181726.27496-6-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179690360930.3148.12004308077698978831@kernel.org>
References: <20261207115005.32526-10-kaloz@kernel.org> <179690360930.3148.12004308077698978831@kernel.org>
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

> Would moving netif_wake_queue() in ioc3_timeout() to before
> spin_unlock_irq() close this race?

Yes. Fixed in v4: ioc3_timeout() wakes the queue under ioc3_lock, as
ioc3_error() does, so an error reset that fails in between cannot be
undone by the wake. The change is in this patch, and the message says
so.


Thanks,
Imre
