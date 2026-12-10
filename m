Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904265;
	b=2zOA/5Qc37qYpPqEhp7pOcdKZpRJj73j79lnRmjAjmvRyTOwO4MKX72slRsIMA5driR5
	 ckgSgANqgm+sw3lVLhT/ygadRW31ATKcFy5EHm1Sm16vHBSUpNOerJbxW/Q1AT80eyiUW
	 7pNbd0iY35Yq6rM8OIEeZClagRphYR890j2z2YoZdwDA/3spGhOk/nYgJmU0OD0nML62C
	 55ZA6kEbb0sJq4QNg0pYwG0NBXoC2h+hHy7NwSGlO9SJZAuhhxEvAFmoPF9C6WSgDUZz/
	 hOE4fBOZGDHFOxxbsJk1y+waWCpgc6pwDJEDi1N8W4yZihw+SYlrn77Xt5+TKhP0qmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DnmUS62Io37ZJ7MvEPU9U5zkyAiKxQ+GMqBhsTgHBVk=;
	b=3G1pq1DG4bA101lUb8997VBLMBGBpyfSOoSiibcgnuTzd9IbDA8U0GlzA8iA0x/nlVb5
	 QYoE6nL9E+Ny+pWC1k5sGwTPRixgE03bWxPtL0JERuZtL1G99a6JiCBJi306rPRkbNDaE
	 NobIvS+u74QpFQ7qnul+nbmdibv0ry2fvDgio2qem4d+Sv7iuFd/Ea0dyQePrrYAy9FVq
	 obYPiIK5l+gp4W98Mp2sPXpLPJHtPjfit5DLy4dimhOxnchowF7kXsevemywTcPDcj+Hf
	 GWgXzmiOONhm/Z0emIjR8xYS7Q/66TJ9Rd5dz1tQbJ+rdmMKxK5ZSxNOaIZMgIZCXzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Olemmiz8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44286606A31A;
	Thu, 10 Dec 2026 12:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Olemmiz8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6E61F00A04;
	Thu, 10 Dec 2026 12:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904264;
	bh=DnmUS62Io37ZJ7MvEPU9U5zkyAiKxQ+GMqBhsTgHBVk=;
	h=From:To:Cc:Subject:Date;
	b=Olemmiz8w6uSYoPic/8ubx44IPkbQB4pbwUg3fjMEZ6PGCtRc+OtKz3rdoMXNwEWj
	 8DGiRD5jcrGJkFjltTmWKPe3qLM17qNVNooNfrDg8ajAyxTuVvWUa7C9bzlLQVM5RZ
	 7Nj9urs4cOKA32zDj3NhzdE7/NdiNsfEVOo5XhXow5NZUMFGrJW+ILpqZGcXxp9rRu
	 N+K20QfLhpmkBfiNOEEKdV/F0VzfgvTff2FmbzrxApFCUvvoUCDlq5KHJZzNw36qDf
	 a6sBIyal+4u/JrjDsB+KGHWQZXXdBNx/42n1wJP77ltaz/0ElIISUSPoKRlh6YwkxW
	 /XpabcKZbl6Iw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	Abhishek Sahu <absahu@codeaurora.org>,
	Andy Gross <agross@codeaurora.org>,
	Archit Taneja <architt@codeaurora.org>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	Bastian Hecht <hechtb@googlemail.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Brian Norris <computersforpeace@gmail.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-mtd@lists.infradead.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Richard Weinberger <richard@nod.at>,
	Stephen Boyd <sboyd@codeaurora.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Vipin Kumar <vipin.kumar@st.com>
Subject: [PATCH v2 00/10] mtd: nand: Fix Critical and High issues reported by Sashiko
Date: Thu, 10 Dec 2026 12:03:24 +0000
Message-ID: <20261210120417.2190495-1-lee@kernel.org>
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

This series addresses ten Critical and High severity reports across the
MTD raw NAND and QPIC drivers, rebased onto mtd/nand/next.  The fixes
cover Ingenic BCH register offset and ECC error-correction bounds,
Qualcomm NAND raw codeword length, bad-block error propagation, and BAM
DMA descriptor lifecycle, Renesas SH FLCTL DMA completion and unmap
handling, FSMC dead DMA removal, and Nuvoton MA35 controller subpage
buffer sizing.

v1 => v2:
 - Collect Reviewed-by tags from Paul Cercueil on the JZ4725B patches
 - Clarify the 9-bit Reed-Solomon symbol vs byte-offset bounds in
   jz_nand_correct_data()
 - Terminate and synchronise BAM DMA channels on submission error in
   qcom_submit_descs() and update the commit message for nand/next
 - Replace the FSMC DMA fix with dead-DMA removal as suggested by
   Miquel Raynal (dropping the Stable tag)
 - Rework the Nuvoton MA35 fix to grow the shared controller buffer via
   devm_krealloc() under nand->controller.lock as suggested by Miquel
   Raynal
 - Rebase onto mtd/nand/next

Cc: Abhishek Sahu <absahu@codeaurora.org>
Cc: Andy Gross <agross@codeaurora.org>
Cc: Archit Taneja <architt@codeaurora.org>
Cc: Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: Bastian Hecht <hechtb@googlemail.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>
Cc: Brian Norris <computersforpeace@gmail.com>
Cc: Gabor Juhos <j4g8y7@gmail.com>
Cc: Guennadi Liakhovetski <g.liakhovetski@gmx.de>
Cc: Harvey Hunt <harveyhuntnexus@gmail.com>
Cc: Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-mips@vger.kernel.org
Cc: linux-mtd@lists.infradead.org
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Md Sadre Alam <quic_mdalam@quicinc.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Richard Weinberger <richard@nod.at>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Stephen Boyd <sboyd@codeaurora.org>
Cc: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>
Cc: Vipin Kumar <vipin.kumar@st.com>

Lee Jones (10):
  mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in
    jz4725b_correct()
  mtd: rawnand: ingenic: Return corrected bitflip count in
    jz4725b_correct()
  mtd: rawnand: ingenic: Bound byte offset in jz_nand_correct_data()
  mtd: rawnand: qcom: Pass raw_cw to nandc_set_read_loc() on raw reads
  mtd: rawnand: qcom: Propagate read errors in qcom_nandc_block_bad()
  mtd: nand: qpic_common: Clear and validate last_cmd_desc before
    submission
  mtd: rawnand: sh_flctl: Reinitialise dma_complete before DMA
    submission
  mtd: rawnand: sh_flctl: Fix DMA unmap on mapping and prep errors
  mtd: rawnand: fsmc: Remove unreachable DMA support
  mtd: rawnand: nuvoton: Grow controller subpage buffer for larger chips

 drivers/mtd/nand/qpic_common.c                |  19 +-
 drivers/mtd/nand/raw/fsmc_nand.c              | 181 +-----------------
 drivers/mtd/nand/raw/ingenic/jz4725b_bch.c    |   4 +-
 drivers/mtd/nand/raw/ingenic/jz4740_ecc.c     |  15 +-
 .../nand/raw/nuvoton-ma35d1-nand-controller.c |  17 +-
 drivers/mtd/nand/raw/qcom_nandc.c             |  19 +-
 drivers/mtd/nand/raw/sh_flctl.c               |  17 +-
 7 files changed, 67 insertions(+), 205 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

