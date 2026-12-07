Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650795;
	b=KQSWKkwYTf2lkFD3m3ljXOauJdE2xq+3EIVlELcwY8mNA/76lxY7foFUe/aq2ftWGWNK
	 VRLSADZHtXcPg+EV1vQRUIZfXfMlalbly8A24gFp95jso5L0TmbDZq70Z4nl3MvMCV/+W
	 9lJpdb+TP7Eoy20JtTqDeaYcVAjRKA/b70wGV1ClGzs6fCEQfR9joHHcl3+05NprZQ0j9
	 gmV2cqjavWvPcChIVHAILnK1/6FZflacXIr/H2nOhbG54T29OcVrYC+X2f073M3PrpQzt
	 H4Ki5VmUL2luHeBf12z8JAC0iT+azfQzbBEV4AUCx8eoCQpdL9flqvj9wEDtuIzi3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=evGSDGi9ZiEMBJrrdusQqFFLnszxt8e89HotL/cJB60=;
	b=V+0UftrDva4UOHGYM9snw/fmkICknJ2qxxpFdKM0oHpRTFRTU954f4v1wkMbpxgX9op2
	 E3UHynBViAfSoF9S9JW30UXt5ATmGrgQ+Oq1s97BXBX+PAi32ve8QEcuedUqDN/I3Va+M
	 GxYmDOqzdFBmALh8W4hBlcYlWPsoodbTJEdxVLIrwqNei03DLgkj/7fPRhHAa5s8bYlGl
	 bT1FAWuH+w2jPzDTYIpluw5wzGdckGESlC0XIx3vLEFAejxFjeS99e60sk0mfzTwNKRhR
	 95OVdoq+LcrQ+yLz6EJ6fr+ByEmkyaOtNL3dLj4h6Vnx9cxq9yARA+Lc1pf0pi1MkyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn0vME5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF9B606A68D;
	Mon,  7 Dec 2026 13:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vn0vME5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0AA1F00A13;
	Mon,  7 Dec 2026 13:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650795;
	bh=evGSDGi9ZiEMBJrrdusQqFFLnszxt8e89HotL/cJB60=;
	h=From:To:Cc:Subject:Date;
	b=Vn0vME5cRXK+JsuBc0u5xYTxPqEgzxPtqp7KwXUfsvnlBZX8T2q+MgQfYzFSfS0B/
	 FP93YtTMTpK5RwvMKuKkjPFwi7IlS7GH2a8J6fDfJ1grTPWvxlIdQXK9gn2UxuFCS8
	 /s3D8xK6iAdZBMKd2DK0roV6vH7tZiKhRbTLY+HeK+0mEfk2QmOELZaUJqUjheR7vU
	 sKpaeb1iWtEaHh7GLo3rNhUtW+i0y5nNJtbS/V09wrTin6THXguHW1z5ieSufdUStD
	 U8vem1ku3LzYW9crUziTHdIZhy9TwyKZhk99q7/w2eLBYUg6DlECxzpzrao+8Kn/qV
	 /Y4uTEeJ8YvZg==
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
	David Woodhouse <David.Woodhouse@intel.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-mtd@lists.infradead.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Richard Weinberger <richard@nod.at>,
	Stephen Boyd <sboyd@codeaurora.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Vipin Kumar <vipin.kumar@st.com>,
	Viresh Kumar <vireshk@kernel.org>
Subject: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across NAND drivers
Date: Mon,  7 Dec 2026 13:38:53 +0000
Message-ID: <20261207133948.3527519-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

This series addresses ten critical and high issues across Ingenic,
Qualcomm, QPIC, Renesas FLCTL, FSMC, and Nuvoton MA35D1 NAND drivers,
grouped by driver.  The fixes cover ECC register offsets, return codes,
and buffer bounds, raw read and bad-block error handling, command
descriptor validation, DMA completion and unmap paths, and per-chip
subpage buffer allocation.

Cc: Abhishek Sahu <absahu@codeaurora.org>
Cc: Andy Gross <agross@codeaurora.org>
Cc: Archit Taneja <architt@codeaurora.org>
Cc: Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: Bastian Hecht <hechtb@googlemail.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>
Cc: Brian Norris <computersforpeace@gmail.com>
Cc: David Woodhouse <David.Woodhouse@intel.com>
Cc: Gabor Juhos <j4g8y7@gmail.com>
Cc: Guennadi Liakhovetski <g.liakhovetski@gmx.de>
Cc: Harvey Hunt <harveyhuntnexus@gmail.com>
Cc: Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Kees Cook <kees+treewide@kernel.org>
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
Cc: Vignesh Raghavendra <vigneshr@ti.com>
Cc: Vipin Kumar <vipin.kumar@st.com>
Cc: Viresh Kumar <vireshk@kernel.org>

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
  mtd: rawnand: fsmc: Reinitialise completion and sync DMA on timeout
  mtd: rawnand: nuvoton: Store subpage buffer per NAND chip

 drivers/mtd/nand/qpic_common.c                |  6 ++++++
 drivers/mtd/nand/raw/fsmc_nand.c              |  4 +++-
 drivers/mtd/nand/raw/ingenic/jz4725b_bch.c    |  4 +++-
 drivers/mtd/nand/raw/ingenic/jz4740_ecc.c     | 15 ++++++++++-----
 .../nand/raw/nuvoton-ma35d1-nand-controller.c | 14 ++++++++------
 drivers/mtd/nand/raw/qcom_nandc.c             | 19 ++++++++++---------
 drivers/mtd/nand/raw/sh_flctl.c               | 17 ++++++++++++-----
 7 files changed, 52 insertions(+), 27 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

