Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725799;
	b=EZPsqZty29/+tsECjI2RoivHQQ/3lzJ84vHOL59MzFyEh5z2CWjBZ63M9zcuCJNbVJqn
	 t4zJ0E0w/990X2M0wwq2l6NjOw7gZZTxzz8pA7EJ+DLhThkuSCPrOoIacMb4F374jaeig
	 fV/XUEohWiAvtQP1PBepMMmOpEZF9saVeJzxdEZCbUdH5GY7vWtH2jcBlX5jqEIy9eiSE
	 PgKULMvczvFjppU8yZJbLEo4KQ++AJMovdtvlNNzg9hboMKC8XDUH9TZecE4DnmO/oBM7
	 QhgRDNEeNqVFuobKjmaGmRMZN2fTeNVRuSdnwG0ViCZ2elsHv1eodPb/QRRF6mUU7sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725799;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=7CXXSJTNETr7NA8+9GxcXazVjf6ccQ0xhxszXoewgjI=;
	b=Y8W4FsFu2Lzpcok4fccHKEKvJsyxSAFmDkYHHxaVMQPjUFQvS5fqYE1MxqlgeGVVyXII
	 c2Q8AcuJi1ENDIZOBbHikbka6pP8GfkfltOYHi18qVxMFBFIVDdVPXBPnxKHa2sTMM1+1
	 xTyDNSQq9LEY4GC/fG+woJiPw1PtecfPOs7XtFsRgokFx7+qUqMnDG6RdHjLRiwipVdCx
	 dlzlh9ZJ3cVXnKsE/ZPaVr5KW/k+YMddJr9hM5uZ1cJTEmn+V2c8h2fOOMX5We/6TlBOH
	 ygFqUTAj+Ol0/vi3+xrOXaidroNIDjwij5ZjSitR2LFpufFh2TIs4ubbuP4lBI/gNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CAIHMZ7I;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F1B606A31D;
	Tue,  8 Dec 2026 10:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CAIHMZ7I
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 014954E41908;
	Tue,  8 Dec 2026 10:29:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BDF3960259;
	Tue,  8 Dec 2026 10:29:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A2AE511EA0C52;
	Tue, 08 Dec 2026 11:29:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725792; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7CXXSJTNETr7NA8+9GxcXazVjf6ccQ0xhxszXoewgjI=;
	b=CAIHMZ7Il/mJA5kG1/t140mCLK1qENK7PaoeYd9/5x5gt+ku1homgWUNAhd/pUcgappjRT
	MVjotSv9TUDlVK8BN5UVPE7/bs8zWetFNfqm+fxFMUWlxIj/utbfasc/I2Cb6+xp7+u+CR
	u5bHcf36rw/r38tlDHoCd4lrYq2qwNO2ntJtymoUYkT0LRZtGYQTRWwqCMn4skhM3MgEHS
	5CFXggXDLPmh2hz4e5dicgruWKZ9RUM7a8dpafxSmkV/d//eX3CRL1/gSsO8W2ULkDH6be
	HKpi4bBaqHb+nyd6Hil2Tod1ba0tuUuk/j2dWW8HDFH/UwBT6pj9/KymYNboOw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  linux-arm-kernel@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Abhishek Sahu <absahu@codeaurora.org>,
  Andy Gross <agross@codeaurora.org>,  Archit Taneja
 <architt@codeaurora.org>,  Artem Bityutskiy
 <artem.bityutskiy@linux.intel.com>,  Bastian Hecht
 <hechtb@googlemail.com>,  Boris Brezillon <bbrezillon@kernel.org>,  Brian
 Norris <computersforpeace@gmail.com>,  David Woodhouse
 <David.Woodhouse@intel.com>,  Gabor Juhos <j4g8y7@gmail.com>,  Guennadi
 Liakhovetski <g.liakhovetski@gmx.de>,  Harvey Hunt
 <harveyhuntnexus@gmail.com>,  Hui-Ping Chen <hpchen0nvt@gmail.com>,  Kees
 Cook <kees+treewide@kernel.org>,  linux-arm-msm@vger.kernel.org,
  linux-mips@vger.kernel.org,  linux-mtd@lists.infradead.org,  Manivannan
 Sadhasivam <mani@kernel.org>,  Md Sadre Alam <quic_mdalam@quicinc.com>,
  Paul Cercueil <paul@crapouillou.net>,  Richard Weinberger
 <richard@nod.at>,  Stephen Boyd <sboyd@codeaurora.org>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Vipin Kumar <vipin.kumar@st.com>,  Viresh
 Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across
 NAND drivers
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org> (Lee Jones's message of
	"Mon, 7 Dec 2026 13:38:53 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:29:45 +0100
Message-ID: <87se086p5y.fsf@bootlin.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi Lee,

On 07/12/2026 at 13:38:53 GMT, Lee Jones <lee@kernel.org> wrote:

> These issues were reported by Sashiko.
>
> This series addresses ten critical and high issues across Ingenic,
> Qualcomm, QPIC, Renesas FLCTL, FSMC, and Nuvoton MA35D1 NAND drivers,
> grouped by driver.  The fixes cover ECC register offsets, return codes,
> and buffer bounds, raw read and bad-block error handling, command
> descriptor validation, DMA completion and unmap paths, and per-chip
> subpage buffer allocation.

Thanks for addressing those. I believe patches 2, 4, 5, 7, 8 are fine
(at least), there is a bit of rework required on the others so I'll let
you set up a v2 for that.

Thanks,
Miqu=C3=A8l
