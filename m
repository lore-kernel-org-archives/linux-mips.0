Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738788;
	b=03jTVTgsHrMCMq76uQtCm/LupyS+FxmAZ5UKIfxmNtsbunVUwtW/frwplI29Hlw/5BRG
	 8zFe2ugUjPttWr6qZixXxO8uNJGsUs0p+MDmozgWxMNp3FthnHKAdU5BNk0gYHYMIoae1
	 iOS9NVCcZViWSjCMPsUSSA4rGhxM5Na4KYdoGOwH+JhZ5vs7X+JO6LRRinccYsn5G9PfK
	 aXBFfmMzcxPH7M54SgcP/HJkIJjc3d+vAvitq7y3PKttop5ERxvAtxoNdGp3pIuzygIHE
	 BMiZq+XWRiqEr2LIqKnGGsW7gwCO/yr+SCrFv/NBdKPzaFvsJl/GIjQrN1cMr3zdIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738788;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y2yJ9Mh6uVHjt1GlvzzVI+TCt01vNHJNw3QpV8R5+NQ=;
	b=bbABRuQOXI7TOHSPjRVYV326M1qZvIeNwry80xNPL1rDIWjlYkVnZtKMcq/Z0NybZfyH
	 DxT7V+vIb/5HATcLSF/WdDD6TZTQq5HZCB3M/0bXUy4wV1Kur13fp+bnUW/ukrfs39ue6
	 9UgFVsF+cc7zaw9vIGTSUjBPv5oy2FPARBTGIHyzRacsC9GmLrOhE7/E78iMLOgIc27Bv
	 738dWB67irXUiWVzkxbjSRaKYyld1NpR0IYE6wJt4utcuKgzzQevuy5RpOOqQ+7Mu7nAg
	 fAPnCO5qzqSKRk3KxHD/AgMzKjBtfQoaD6whwLqF2L35L7WSu9Vkr8CvdzMEB/gW1/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clNKgZJi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB01606A68D;
	Tue,  8 Dec 2026 14:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clNKgZJi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A711F0092B;
	Tue,  8 Dec 2026 14:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738788;
	bh=y2yJ9Mh6uVHjt1GlvzzVI+TCt01vNHJNw3QpV8R5+NQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=clNKgZJiL9Jb2uZpYcFaJjNPyehmh9qGNncD4IxUyiOom6e+dEwY9iHV2EDIafXux
	 WhZk+L0Lw0AJuaorQFqVjfLBRrjCyH+ZvbtuXzcXFAH/oLOLdfizFBK3OfQb3b+UQa
	 C5mA6mRod1dRYZNLH299fAN9RfhDSFEeRP72lmUP8vEAycrKmLn9f97eXfHnPYOj0q
	 er8zGFlvLoXXV+5dMor4EUkV+ipE1Bkb6oi7gqJm7TvcgYyLasEPeP85vAOWggQnvk
	 71Eraq3YcVc5lle84RNVAJprN/gReHqkwMOQFLKLR2Nw0QTP4G1HLOs2wktkZ/uMWQ
	 QSXMmYW3fRUMw==
Date: Tue, 8 Dec 2026 14:06:20 +0000
From: Lee Jones <lee@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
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
	Kees Cook <kees+treewide@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-mtd@lists.infradead.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Richard Weinberger <richard@nod.at>,
	Stephen Boyd <sboyd@codeaurora.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Vipin Kumar <vipin.kumar@st.com>, Viresh Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across
 NAND drivers
Message-ID: <20261208140620.GW12361@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
 <87se086p5y.fsf@bootlin.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87se086p5y.fsf@bootlin.com>

On Tue, 08 Dec 2026, Miquel Raynal wrote:

> Hi Lee,
> 
> On 07/12/2026 at 13:38:53 GMT, Lee Jones <lee@kernel.org> wrote:
> 
> > These issues were reported by Sashiko.
> >
> > This series addresses ten critical and high issues across Ingenic,
> > Qualcomm, QPIC, Renesas FLCTL, FSMC, and Nuvoton MA35D1 NAND drivers,
> > grouped by driver.  The fixes cover ECC register offsets, return codes,
> > and buffer bounds, raw read and bad-block error handling, command
> > descriptor validation, DMA completion and unmap paths, and per-chip
> > subpage buffer allocation.
> 
> Thanks for addressing those. I believe patches 2, 4, 5, 7, 8 are fine
> (at least), there is a bit of rework required on the others so I'll let
> you set up a v2 for that.

Would you like me to submit the whole set again, or just the reworked ones?

-- 
Lee Jones
