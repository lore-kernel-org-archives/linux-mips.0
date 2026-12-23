Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033319;
	b=rBkjCFnA43NfSVg0eCYZovqAKSwJDpvfB2w8scChi4bATkrHLO6QRkVAMdBYXp5fDxfB
	 6Fh898sJhwmxJImf6tj56xPUdPw3nDdmqEKKFRfvE1T3PtkMSmmu3mfJ3ssmWfRXl7SzF
	 0/dmi01xbuBl0UzTMKG+nUoLcgtj9Sh8ELYJYjafSvczZNIZ0E/n/2ua+n+SECZxZCdAx
	 S7m9EESqothNBsUpwY083/X4efUnDbXVUnFck2UD3mNaJIga8fYBrWgRTwyrkpbcJt0We
	 ljsx3Lsc9+n3a2NoQHdIfQ4gWpuRYX3R2rLzxM1YkoesFJEGUhZovfknOGAM8+gWr3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nePZ15tYhl3z5FdyRyoJVZJAoNNgCNDe1MGnV/Pz6b4=;
	b=bSf01jSDxtGkWa7lA48fh/uH+craKO6eYVbmQIsmilmUDQntyF7/ri3XSiu/gZHveoGe
	 aV1Dd5tcl2ELuXwbqtlMml3GMNWmlov5EG23jqpWKkhHZt2FKvIiHdMDfjXwsodMxA9aG
	 h8czpvBfhkP/wNEFaXgQMJqhGVeLg70bZz7h/l0PaK7+aiHIuHmCKe1kaW065hhKixEQk
	 plfv0yDr5Z/QV+aUzTGB7gs6He3gUbFnQlGbU+u5rgY1HW4mYCHSdHolxWu2rVW1k7I2L
	 fJEAQwZfbSTMbqidRfmm7lnxjTnge3ehHNsfJucjxBSyoCGTxIyKRMaX05LawhFwMmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajzAoKij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB76606A31A;
	Wed, 23 Dec 2026 13:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajzAoKij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04251F000D9;
	Wed, 23 Dec 2026 13:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033319;
	bh=nePZ15tYhl3z5FdyRyoJVZJAoNNgCNDe1MGnV/Pz6b4=;
	h=From:To:Cc:Subject:Date;
	b=ajzAoKij9S+UG/c/GgrcgUU2f9+WEe6gijmaANcHnshmeMApT97rOxWr+d307jCFO
	 xHLHHQjV8fRRljgbu3h9GSClHAlZ/UP7kOS8giabSee80CR/A9T5/EJKDK0Dh7OppC
	 lUiNiMTuALkyGVowHWSkCpVbk8AgQWk8ZyNnBX3O5/BttyKkl+oUgFeCkUAjq08j6B
	 BUKd8GqmctxjfKM51IZjgc4MOTDZg5v6QDtxTny2WLR4T6ZPCMZZY+CugK03A0Fs2Z
	 3E+k7K9dXloLWznPQN1LZx7Ybqp55LFaYcrbmSVNDqpaSP437bj7SNGjcQc5UPqsH/
	 MDG2IbFYwA9Hw==
From: Imre Kaloz <kaloz@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-staging@lists.linux.dev
Cc: linux-mips@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: [PATCH 0/2] staging: octeon: use the port device-tree nodes
Date: Wed, 23 Dec 2026 14:41:53 +0100
Message-ID: <20261223134155.26752-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

Two changes to cvm_oct_probe() for boards that describe their
Ethernet ports in the device tree.

Patch 1 skips a port whose node is disabled. The Netgear WNDAP330
(CN3010) wires one of the two GMII ports the interface helper
reports.

Patch 2 sets the port node on the net_device. On the Netgear FVS336G
(CN3005) a BCM5398 switch sits behind port 0, and DSA finds the
switch's conduit by that node; without it the switch probe is deferred
indefinitely. The board DTS goes to the MIPS tree and the BCM5398
changes to b53 go to net-next.

Both patches were tested on those boards.


Imre Kaloz (2):
  staging: octeon: skip ports disabled in the device tree
  staging: octeon: set the port device-tree node on the net_device

 drivers/staging/octeon/ethernet.c | 9 +++++++++
 1 file changed, 9 insertions(+)


base-commit: 75ac49dbd67ae4054bc6e9ec7174b1fa9f0372b2
-- 
2.47.3

