Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180953;
	b=YIW2kLvxhTGJHQfkQxSd8391/8juT3k3Tp9/S3fuqgs8v3C13ZtZQNydvxCjiVbnmC29
	 ixQeu9Sc6JsFEdBDEuQoz3QwQBYXWahmvTTk5UHrc2LqnpynhBfPt4z3XqOwTFzE9wf8o
	 hL4LeXM/ZnA/OXq5gGhrY8xzyasw2sAwaV3hD+zNt57krrxJQs9IY5rIkXmW8whYcLDXO
	 d7pdCUBcdKJNphycrPFT5tSBQA3Nd5pWKdScrz6G4k74V7EsJqt8Uq2eupGsSmS+moxK6
	 RZevL0X78srQud/Mxo5cponhlScXwkfIjdfNr3633zS+wxWoP78rVbWnXI1nYHa1YDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sFQE111k+hcPnBlhfyzlmLtyDZ77KJ1Cab2XcT39Wg0=;
	b=w6X/5z1PszsBrFpp2TP3oEJLxc2Hlm7j9/7xR2ZCrnyKU7GDdVKZWR6ZvxtyWI2RtKtE
	 P8dwoB9ahK9qOwIfruCo7+QaIYFLXTEQpi03WYtUJPlnaZSKTEAj6q7ezd3P22EphJuOe
	 nbgTlycnNQpGDVybDYarlH5PPLfvpHp5fCO8wyWVoMAGHuu5CZdyuXjSyumUP685CxDFH
	 tVwztcLmp8ITIYDJrx+D8Sbfx8fWltlafsg3xVVefuDm3kZyt8ycvg8aPDowAnkBfeZIP
	 +5CZlNckLIx0UmLd4cjHf8WhIPbevZTYiabDwb09c9sH4LZMHw+p5TeWhy3/XzjRd8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QO+xMr5H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F236606A31D;
	Sun, 13 Dec 2026 16:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QO+xMr5H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47F8B1F01562;
	Sun, 13 Dec 2026 16:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180952;
	bh=sFQE111k+hcPnBlhfyzlmLtyDZ77KJ1Cab2XcT39Wg0=;
	h=From:To:Cc:Subject:Date;
	b=QO+xMr5HiCnaveH6dI5bg3vNF00W0EbsoRikzTe0mY9UPvDD2RU74yyLpzmQoe52y
	 LM6XD//qoRS84b8Cf6QFjgt+4Uv1DYMPpjD2Zn9n6O3WE4k5xSRKGpJbHKDeC0Mnw6
	 +48fjtH4OgqF30jCBxZ5+Tv66yQ6GbkZHx/TKXYjzAsXtfj+1IkzNGXeP5N2hxfW6J
	 xM17ug7/GTvuDYyLsYM3pTTcK7FwEKFihuccEtEi8vmQpzgj8eqAo3x99nHyjy2Bjl
	 QADYyN2oXsA8tRx7adVE68AuHUVdUHmup/JoRFa8vpcfDOJtW+Lvm7QRms0xyCx6gA
	 Jv2fJfLdvB8kA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Akinobu Mita <akinobu.mita@gmail.com>,
	Alex Smith <alex@alex-smith.me.uk>,
	Andrey Volkov <avolkov@varma-el.com>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Colin Ian King <colin.i.king@gmail.com>,
	Dale Farnsworth <dfarnsworth@mvista.com>,
	dmaengine@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Gary R Hook <gary.hook@amd.com>,
	Grant Likely <grant.likely@secretlab.ca>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Joachim Eastwood <manabian@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mips@vger.kernel.org,
	Paul Cercueil <paul@crapouillou.net>,
	Peter Pearse <peter.pearse@arm.com>,
	Philipp Stanner <pstanner@redhat.com>,
	Raju Rangoju <Raju.Rangoju@amd.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Sanjay R Mehta <sanju.mehta@amd.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Sylvain Munaut <tnt@246tNt.com>,
	Vinod Koul <vkoul@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>
Subject: [PATCH v3 0/9] dmaengine: Fix locking, lifetime, init ordering, and underflow bugs
Date: Sun, 13 Dec 2026 16:54:40 +0000
Message-ID: <20261213165545.3432049-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series addresses nine Critical and High severity reports across
dmaengine drivers, rebased onto linux-next.  The fixes cover OF DMA
controller registration ordering in pl08x, pending work shutdown in
ae4dma, vc.lock protection in ptdma and arm-dma350, workqueue teardown
ordering in amlogic-dma, publication ordering and rh_create() error
checking in bestcomm, descriptor cleanup in jz4780, and unsigned
underflow in dmatest.

v2 => v3:
 - Rebase onto latest linux-next
 - Drop ae4dma unregister and ptdma unmap patches after static-analysis
   review flagged additional ordering issues
 - pl08x (patch 1): guard pl08x_of_register() with
   !dev_get_platdata(&adev->dev) && np to preserve OF_DEV_AUXDATA
   platforms
 - bestcomm (patch 6): disable COMM bus prefetch directly via eng->regs
   before smp_store_release(&bcom_eng, eng) and pair with
   smp_load_acquire(&bcom_eng) in bcom_task_alloc(); drop v2 Reviewed-by
   following the code change

v1 => v2:
 - Rebase onto latest linux-next and fold v1 review tags

Cc: Akinobu Mita <akinobu.mita@gmail.com>
Cc: Alex Smith <alex@alex-smith.me.uk>
Cc: Andrey Volkov <avolkov@varma-el.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: Colin Ian King <colin.i.king@gmail.com>
Cc: Dale Farnsworth <dfarnsworth@mvista.com>
Cc: dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Gary R Hook <gary.hook@amd.com>
Cc: Grant Likely <grant.likely@secretlab.ca>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Joachim Eastwood <manabian@gmail.com>
Cc: Kees Cook <kees+treewide@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-amlogic@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mips@vger.kernel.org
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Peter Pearse <peter.pearse@arm.com>
Cc: Philipp Stanner <pstanner@redhat.com>
Cc: Raju Rangoju <Raju.Rangoju@amd.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Cc: Rosen Penev <rosenp@gmail.com>
Cc: Sanjay R Mehta <sanju.mehta@amd.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Sylvain Munaut <tnt@246tNt.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Xianwei Zhao <xianwei.zhao@amlogic.com>

Lee Jones (9):
  dmaengine: pl08x: Defer OF DMA controller registration until slave
    setup
  dmaengine: ae4dma: Let the pending work exit before cancelling it
  dmaengine: ptdma: Remove completed descriptor under vc.lock in
    pt_cmd_callback_work()
  dmaengine: amlogic: Destroy free_wq after devres DMA device
    unregistration
  dmaengine: arm-dma350: Query dma_cookie_status() under vc.lock in
    d350_tx_status()
  dmaengine: bestcomm: Defer publishing bcom_eng until initialisation
    completes
  dmaengine: bestcomm: Check rh_create() return value in
    bcom_sram_init()
  dmaengine: jz4780: Fix descriptor cleanup on hwdesc setup failure
  dmaengine: dmatest: Avoid unsigned underflow in min_odd()

 drivers/dma/amba-pl08x.c                | 23 +++++++
 drivers/dma/amd/ae4dma/ae4dma-dev.c     |  8 +++
 drivers/dma/amd/ae4dma/ae4dma.h         |  1 +
 drivers/dma/amd/ptdma/ptdma-dmaengine.c |  2 +-
 drivers/dma/amlogic-dma.c               |  3 +-
 drivers/dma/arm-dma350.c                |  3 +-
 drivers/dma/bestcomm/bestcomm.c         | 91 ++++++++++++++-----------
 drivers/dma/bestcomm/sram.c             |  6 ++
 drivers/dma/dma-jz4780.c                |  5 +-
 drivers/dma/dmatest.c                   |  6 ++
 10 files changed, 101 insertions(+), 47 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

