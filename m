Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933247;
	b=mmKJff76RuirxhKwZsKy1YMfVIa0LEARI5tn46QJrWsdmqKe/nVJmZxKmTcw6bVxqdV1
	 BbBAYBkvVxS73c4oM4tYEQcgQQQR71JEg73wYegDjrNfljAyxwB8XgY3ckPZsC+h1Ema5
	 xnpy/QMFDKGpw+jfrdBBschWG0OnnO9uVrjrFDvI+hWPIeo/r3MtXPHUwaP7JTyBgX1OE
	 3nigziJUUJisIEva+/G1mw9pXBILZwepG8wtg/FinVl0wGOgWXXk7Nz8GITFwMClSZvZJ
	 JHNzvZMz/rifG4a7Sdb+NTCP17H0n3R1XZoVUSEIg6CKf939whgUpV3UWFRleily3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Eo6HTmGcPHhwN/6jMlXEj5nZDY76iwn5bfHEEQbyWao=;
	b=xaR3EKPea2PrH9jEBk7y5SvbKNvQZU79JmtHaBwBf4p4MtCy9Q56RRwOM4cHUKiWCCCf
	 WtzyP8GmV0PQTTAy9IixTZZFBYfc9jxWUlihWiZoALKzDPza4mjjprtfZF+xzVyDdmdKD
	 fXjscUAg9oqCHFYEN7lUddwQvrLED52btMU6BZO6lSvZ7MfjQB+P3YNL21suRVQnXTK0b
	 6foTnUAXAgxmOSIjDcGE6P1+vsVz8arpUIm/rKEnPH5B2/ONOG4YyqNAyevBYWcrqlOOn
	 cnOw+/hHjdLFaCfe5WZkeO1a/JVUsw8vMHqasxnS+LrrLVtjv8qdMRN5UHO598EiBHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QN/Goe2k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED74606A331;
	Thu, 10 Dec 2026 20:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QN/Goe2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF2C1F00A10;
	Thu, 10 Dec 2026 20:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933247;
	bh=Eo6HTmGcPHhwN/6jMlXEj5nZDY76iwn5bfHEEQbyWao=;
	h=From:To:Cc:Subject:Date;
	b=QN/Goe2kF/nlcU+gr4bJDWVNxnP7wRQLd1IB094KoPbit0ypvDFNMD/ytON7k4iM+
	 r5EIaMJJ/f4/6OouL71/JIMDGT2bXt+/NhdXTfrCvzpFyCSz3XSPB+hGCDhYTaQZle
	 ge0Sbqme/ICqwG8KpwghngklPLE4n6LybcHnPKftlFpSMJkixKUNYsI5ODxx+PCUwg
	 Oae17jPULR1PVKu26TtEOWyS5QRGPDFcwTq+KkixTUL4oKilx9Bofv0OoXCtAMC8U0
	 +f/dJHj96TcWqx7uSemNPWY5E72Kg2VZohF3vt++r1AVwgpwL1UCwInkNZu5lZcOG3
	 vJ1fRvWlt/xpQ==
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
	Frank Li <Frank.Li@nxp.com>,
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
	Sanjay R Mehta <sanju.mehta@amd.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Sylvain Munaut <tnt@246tNt.com>,
	Vinod Koul <vkoul@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>
Subject: [RESEND v2 00/11] dmaengine: Fix teardown races, resource leaks, and error handling
Date: Thu, 10 Dec 2026 20:06:02 +0000
Message-ID: <20261210200719.3541000-1-lee@kernel.org>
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

Resending v2 after three weeks on the list, rebased cleanly onto
linux-next (adapting bestcomm.c to the platform_device conversion) and
collecting the Reviewed-by and Acked-by tags received on v2.

RESEND v2 changes:
 - Collect Reviewed-by tags from Frank Li (patches 02, 03, 08, 09, 10)
   and Paul Cercueil (patch 10)
 - Collect Acked-by tags from Basavaraj Natikar (patches 02, 03)
 - Rebase onto linux-next (updating bestcomm.c for eng->pdev)

Cc: Akinobu Mita <akinobu.mita@gmail.com>
Cc: Alex Smith <alex@alex-smith.me.uk>
Cc: Andrey Volkov <avolkov@varma-el.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: Colin Ian King <colin.i.king@gmail.com>
Cc: Dale Farnsworth <dfarnsworth@mvista.com>
Cc: dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>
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
Cc: Sanjay R Mehta <sanju.mehta@amd.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Sylvain Munaut <tnt@246tNt.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Xianwei Zhao <xianwei.zhao@amlogic.com>

Lee Jones (11):
  dmaengine: pl08x: Defer OF DMA controller registration until slave
    setup
  dmaengine: ae4dma: Let the pending work exit before cancelling it
  dmaengine: ae4dma: Unregister DMA engine in ae4_pci_remove()
  dmaengine: ptdma: Unmap descriptor in pt_do_cleanup()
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

 drivers/dma/amba-pl08x.c                | 23 +++++++++
 drivers/dma/amd/ae4dma/ae4dma-dev.c     |  8 +++
 drivers/dma/amd/ae4dma/ae4dma-pci.c     |  6 +++
 drivers/dma/amd/ae4dma/ae4dma.h         |  1 +
 drivers/dma/amd/ptdma/ptdma-dmaengine.c |  3 +-
 drivers/dma/amlogic-dma.c               |  3 +-
 drivers/dma/arm-dma350.c                |  3 +-
 drivers/dma/bestcomm/bestcomm.c         | 69 +++++++++++++------------
 drivers/dma/bestcomm/sram.c             |  6 +++
 drivers/dma/dma-jz4780.c                |  5 +-
 drivers/dma/dmatest.c                   |  6 +++
 11 files changed, 93 insertions(+), 40 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

