Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506746;
	b=J6TLMrTpDTjnPD7uDNONoFim0pM0u807d9LUESFgl/cRXVBGkPCpG5lGGSSuBv94lb2C
	 rzFOoWd8zVMzXnbD0mgqFH7FHwOsEcjQkMeeqHS/sX9+hFw9X/Ek1cVcR4qP8VC7pHKTd
	 2chgI9Nj1GMBh3/vFV/0ZixhxulvYut7vhFDj13V3uQeFUBb58tEc7Rr3iEVv5rZSJJft
	 bFcDX43IU/pQFibHrPGvTbdF0YTFJ4Nbc2331CzhBimCVNsVhN3fb6KZRPMdnnuS0m7XJ
	 5CdGJviVJCDjPm31LWgxN52EcRdDpOWi/6IlfKH9+8HAv6I4kB0AswD3cIca60M6o3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506746;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=xWo6JkRR8+ua3dnaTCj/1B+Yy0T5kL0IoXnAGRMDWYE=;
	b=nFR0EfGz2fr8fJi8I96cG7Oz3mWvWIBMK/qPp/mHPg2oujewU+zPyL4pumgobV/WYChn
	 c6Pvv9cUrcHKWizjeEWWKkx8iDzyS/7ZtKvNzDn9M/QQxtTyd3vglHcXrAROlmdQqv7JS
	 dil8Y8Rs+F/POwpC8bTvBgklS+uXhr9X+NR6ieDquFHOP6k1ioHqVCFE33MQCPpwH66tU
	 l6yKSleEz3he3pmP/TUOJ3OZr3x4DPPnGp31hSLLL0nRb9sy71IzgLXrgU7AYjutsg5vF
	 NF5QVts1zzfnri7jyxJ1f0qNTslAIf42KSbuTH8MecFaX7AubyxEcOnRUBCx6dN5Lvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d39+NjLr;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C46606A329;
	Thu, 17 Dec 2026 11:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C46606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d39+NjLr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A5D11C072A0;
	Thu, 17 Dec 2026 11:26:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21EEE604ED;
	Thu, 17 Dec 2026 11:25:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 86EBC103C0B34;
	Thu, 17 Dec 2026 12:25:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506737; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xWo6JkRR8+ua3dnaTCj/1B+Yy0T5kL0IoXnAGRMDWYE=;
	b=d39+NjLr6CSxMjRjVdX2BEQUdXSu91+/7sDH42wvoB8rKYROCF9C4SVK9PJOMG0pFbNEL+
	h5i4eQorE9ujjAdP32YEve+Tz0Z8zmzaB25HdFikheYGnAfakOU588834sAyGUrWtacnDG
	UBRzPJ+NuIo7pMQYWugXvXZpQNXOD4Zrdfjg2AoRCigtTYi2lKyjZMUgVZ5KE0RiDT/p9L
	xEdV36Ess124EKzsSeklbm3G2kxcQCa3rQrE5i/MQ8MGk3TxvOCLRyGifCHdw/deNMVDyS
	ybNj80NXZTPVTBKGWtkXZ3enxYjzwcGH8iv1fL8aC6mcRzqfxOR+EH7GZxC/Dw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 linux-arm-kernel@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abhishek Sahu <absahu@codeaurora.org>, 
 Andy Gross <agross@codeaurora.org>, Archit Taneja <architt@codeaurora.org>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>, 
 Bastian Hecht <hechtb@googlemail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Brian Norris <computersforpeace@gmail.com>, Gabor Juhos <j4g8y7@gmail.com>, 
 Guennadi Liakhovetski <g.liakhovetski@gmx.de>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Hui-Ping Chen <hpchen0nvt@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-mtd@lists.infradead.org, Manivannan Sadhasivam <mani@kernel.org>, 
 Md Sadre Alam <quic_mdalam@quicinc.com>, 
 Paul Cercueil <paul@crapouillou.net>, Richard Weinberger <richard@nod.at>, 
 Stephen Boyd <sboyd@codeaurora.org>, 
 Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Vipin Kumar <vipin.kumar@st.com>
In-Reply-To: <20261210120417.2190495-1-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
Subject: Re: [PATCH v2 00/10] mtd: nand: Fix Critical and High issues
 reported by Sashiko
Message-Id: <179750673033.120437.2727359542153670614.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:30 +0100
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 10 Dec 2026 12:03:24 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses ten Critical and High severity reports across the
> MTD raw NAND and QPIC drivers, rebased onto mtd/nand/next.  The fixes
> cover Ingenic BCH register offset and ECC error-correction bounds,
> Qualcomm NAND raw codeword length, bad-block error propagation, and BAM
> DMA descriptor lifecycle, Renesas SH FLCTL DMA completion and unmap
> handling, FSMC dead DMA removal, and Nuvoton MA35 controller subpage
> buffer sizing.
> 
> [...]

Applied to nand/next, thanks!

[01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in jz4725b_correct()
        commit: 9255803f06a7a3f7d2a7b9f5893f8f7b2728957d
[02/10] mtd: rawnand: ingenic: Return corrected bitflip count in jz4725b_correct()
        commit: 7b1952f2729597268ccdc298d0460156a949887b
[03/10] mtd: rawnand: ingenic: Bound byte offset in jz_nand_correct_data()
        commit: 184cd7ae45c681a3b5038e23b481ae9aeb631a6d
[04/10] mtd: rawnand: qcom: Pass raw_cw to nandc_set_read_loc() on raw reads
        commit: 7b7ca7f8ac3d948f537174f2e0e44a6d9c197a16
[05/10] mtd: rawnand: qcom: Propagate read errors in qcom_nandc_block_bad()
        commit: b153952dff8d5828e27f5037028f16a357f415d1
[06/10] mtd: nand: qpic_common: Clear and validate last_cmd_desc before submission
        commit: 0a34028388d78efb63fbdec19936f1a8dc498d6d
[07/10] mtd: rawnand: sh_flctl: Reinitialise dma_complete before DMA submission
        commit: 92f22a448fd6c9a9ce784f08e4420baaac8428ee
[08/10] mtd: rawnand: sh_flctl: Fix DMA unmap on mapping and prep errors
        commit: 900c4944f5c3cd1a06056718fc0e586562e74b7f
[09/10] mtd: rawnand: fsmc: Remove unreachable DMA support
        commit: 3cbdf687b1f89f68c63685b09af2815e439afe23
[10/10] mtd: rawnand: nuvoton: Grow controller subpage buffer for larger chips
        (no commit info)

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

