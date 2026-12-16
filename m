Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448209;
	b=RB/LXrVLrPCG7VXRpYewebxoj8xW/JkFMN6uB0dkSTlLobvRDolMuSsupY+acHUj6fS/
	 KLN6ZgyKxCiJvWUkLYIbCtggNHMhVPFPjHC29O1PaKJaaLrBiikI3UMAFfO1YXO4yuAdx
	 0PsDSkHT15b5GEiCUpXfDNrmkAhB8uK1VxYHz0HqVk6Ynf+cCl1ZPrePb9/Mkm4PR4vBY
	 e4btbF0rw0SSG76xkw08sDfZ5Ykey+Guy/QMndC284lI4rHFD+nHpeywaOy8788rauahL
	 JXl7yirar5N7hcxJjc26IiCQciMvhPOHQXGSzCKrnMMt8bvMC0ZF77Sk4n5jvZtP05A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WKEgM3w5bvc031/6Sn0n/F9tbByOCc4oHq2+S3EPrag=;
	b=AbkWlejb7yNiuoJtKBqE6fsjvq8XFwFOF1pVaN0NLb62M+Ho6Kogo0m2Pin+HL7meC8O
	 u+N82kjlo+Ql5yNGCjCrIPrI/u269XxTKTZ2dPShK2HJWVPa53w8xMYJG83VrzBQU+r4M
	 /RSX2G9OA0EuD1EL/jQwHkFWgB8VqgB0uM4Cx3hGur8vMKiqvzm7Ez+xKTofTEW7JPU4/
	 +kRbEaeo4NQ5MNim3haNVxWF1i+J/aEYh1F2PMggjGZm9zuYRwJzAEdzclu2nLeUu93hp
	 D4linzDYuDxfsWuOsb9x7VbokKD1vkDJwdQgLIQKbMx3LA07c5ZIH7ETkqNiNnH2ALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQ7MmPP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B707F606A31D;
	Wed, 16 Dec 2026 19:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQ7MmPP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D2B01F01562;
	Wed, 16 Dec 2026 19:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448209;
	bh=WKEgM3w5bvc031/6Sn0n/F9tbByOCc4oHq2+S3EPrag=;
	h=From:To:Cc:Subject:Date;
	b=SQ7MmPP2uM7dTNVhxcCP62yasjxIc/769bzK+wDyi4Tqqg176msh3R8bJ1EL4325+
	 JcWIO1nKVzHAF3ZGycTAROdlYCRw2lahEKZ4rK7UUMJX4KvwMSWtNUzIEet72jX8ek
	 kXZz2VNacl4voDBiCK38TTSu5qBNPhXJnqzJPkQyQRdRqrhHnOeo0TPH4jhhRbFPUg
	 gecksvh7VcTZHH28E1Tau43J0eeETL96WUIRrbYwx6GQutqoogLY1kHI8QGQ/drYJz
	 NVICvh1kPtNfKIxqR2aUzP3UJkrjgmb3w+4lH0BAES/HXPatFN/+8fSxlLOdkVg1zY
	 dVvdu271oNuew==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Akinobu Mita <akinobu.mita@gmail.com>,
	Alex Smith <alex@alex-smith.me.uk>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Colin Ian King <colin.i.king@gmail.com>,
	dmaengine@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Gary R Hook <gary.hook@amd.com>,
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
Subject: [PATCH v4 0/8] dmaengine: Fix locking, lifetime, init ordering, and underflow bugs
Date: Wed, 16 Dec 2026 19:09:03 +0000
Message-ID: <20261216191002.2963792-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

This v4 series addresses eight Critical and High severity reports across
dmaengine drivers, rebased onto linux-next.  The bestcomm bcom_eng
publication patch (v3 patch 6) has been dropped per Vinod Koul (bcom_eng
is a pre-existing global singleton baked into the legacy cross-subsystem
MPC52xx BestComm API), and Fixes/Stable tags have been dropped from the
remaining bestcomm SRAM patch per Vinod Koul.

Regarding the Sashiko notes on v3 patches 1 (amba-pl08x) and 2 (ae4dma):
 - amba-pl08x: the missing device_release callback on public DMA devices
   is pre-existing on out_no_slave_reg for pl08x->memcpy and out of
   scope for this OF registration ordering fix.
 - ae4dma: draining ae4cmd_q->cmd / calling complete_all() safely
   requires coordinated ptdma-dmaengine changes (pt_cmd_callback()
   re-loops after reinit_completion()) and cmd_lock initialisation;
   patch 2 remains focused on fixing the unconditional
   cancel_delayed_work_sync() hang.

v3 => v4:
 - Rebase onto latest linux-next
 - Fold Reviewed-by tags from Frank Li (#1, #3, #4, #5, #6) and
   Acked-by from Basavaraj Natikar (#3)
 - Drop v3 patch 6 (bestcomm bcom_eng publication) per Vinod Koul
 - bestcomm/sram (patch 6): drop Fixes and Stable tags per Vinod Koul
 - amlogic-dma (patch 4): correct commit message to describe probe leak
   and devres IRQ teardown accurately (no code change)
 - dmatest (patch 8): log an error, return -EINVAL instead of stale
   -ENOMEM, and check !src->cnt before allocating pq_coefs; drop Frank
   Li's v3 Reviewed-by following rework

v2 => v3:
 - Rebase onto latest linux-next
 - Drop ae4dma unregister and ptdma unmap patches after static-analysis
   review flagged additional ordering issues
 - pl08x (patch 1): guard pl08x_of_register() with
   !dev_get_platdata(&adev->dev) && np to preserve OF_DEV_AUXDATA
   platforms
 - bestcomm: disable COMM bus prefetch directly via eng->regs before
   smp_store_release(&bcom_eng, eng) and pair with smp_load_acquire()
   in bcom_task_alloc() (subsequently dropped in v4)

v1 => v2:
 - ae4dma (patch 2): new patch making the completion work terminable so
   cancelling it can no longer hang (Basavaraj Natikar)
 - jz4780 (patch 7): correct the Fixes tag to fc878efe84c3

Cc: Akinobu Mita <akinobu.mita@gmail.com>
Cc: Alex Smith <alex@alex-smith.me.uk>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: Colin Ian King <colin.i.king@gmail.com>
Cc: dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Gary R Hook <gary.hook@amd.com>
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

Lee Jones (8):
  dmaengine: pl08x: Defer OF DMA controller registration until slave
    setup
  dmaengine: ae4dma: Let the pending work exit before cancelling it
  dmaengine: ptdma: Remove completed descriptor under vc.lock in
    pt_cmd_callback_work()
  dmaengine: amlogic: Allocate free_wq with devm to fix probe leak and
    remove order
  dmaengine: arm-dma350: Query dma_cookie_status() under vc.lock in
    d350_tx_status()
  dmaengine: bestcomm: Check rh_create() return value in
    bcom_sram_init()
  dmaengine: jz4780: Fix descriptor cleanup on hwdesc setup failure
  dmaengine: dmatest: Avoid unsigned underflow in min_odd()

 drivers/dma/amba-pl08x.c                | 23 +++++++++++++++++++++++
 drivers/dma/amd/ae4dma/ae4dma-dev.c     |  8 ++++++++
 drivers/dma/amd/ae4dma/ae4dma.h         |  1 +
 drivers/dma/amd/ptdma/ptdma-dmaengine.c |  2 +-
 drivers/dma/amlogic-dma.c               |  3 +--
 drivers/dma/arm-dma350.c                |  3 +--
 drivers/dma/bestcomm/sram.c             |  6 ++++++
 drivers/dma/dma-jz4780.c                |  5 +++--
 drivers/dma/dmatest.c                   | 16 ++++++++++++++--
 9 files changed, 58 insertions(+), 9 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

