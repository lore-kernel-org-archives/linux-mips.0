Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796466211;
	b=dYW5wchTlkAZz8CuJRn1cqVAYF/TRddve9Ys4KaJlPXkDqj2raTISBOQM7g5diPQEGxG
	 uTOF+CsUvPBNizmQhYcL1tD6FBMqj08qqBQMpUXNdWIAvGE4eV0YqvQkH7eMNlwjJBNzD
	 ysx5b++7uR29AtVm2HFKyeGiD/Dx8flyQNF9Txp2jbVmkVvwZ8jWkIV8bnJ8Ky1ULYg1c
	 15QcXs//qCghDMwqg5Yyghk7dtIb+V77Gv3kk88/XW1yadIhl3hH54BKr3/hjIKlAd/4i
	 TneP5ZZVq71gDeKGXgT1+nsGeGXQpKnWJ9dxaIPtfX/uR7pm/9OBKsXLX54qbOAiIhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466211;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DwQb2JXTrPjP78+zeS9vLJAFziOZr3zoyLlo4+YVHgY=;
	b=lEEXj2n2JACjwy26rgIk7ZghLS5clYvpFC/87opGznYpkTyJvDDT40H5N37MIuzqe5mA
	 0ba42uqItyZq6yb/RZymdxtxuuQS7QMQRG4VB6Yq9Qf6YfqpEx1DGIYB/cYKPes/Wpfn9
	 1WuxyBMZl1FRADUzQugEPuw/8QGvR6GfxUn2MgvX7SMCNsFUkhP+BIKO2UkdcRBr11z+R
	 blm0F5pf+iXfIoc3DmQBkSHVgbelj39XnYlqrBucRDlSeEzNYLFNJKP0FI/dixp7XRYcj
	 0FGMHn/2/APHrLDuoYuWFrr6b4pDd4EHkFGGhbl5+U6a7XrirEQDfaDFS783PPpc4sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6C7606A32F;
	Sat,  5 Dec 2026 10:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 570B2100451; Sat,  5 Dec 2026 11:23:21 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 0A73BC0A51; Sat,  5 Dec 2026 10:40:46 +0100 (CET)
Date: Sat, 5 Dec 2026 10:40:46 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Hunter Laux <hunterlaux@gmail.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Paul Burton <paulburton@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>, Takashi Iwai <tiwai@suse.de>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	David Heidelberg <david@ixit.cz>, Paul Boddie <paul@boddie.org.uk>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Danilo Krummrich <dakr@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	letux-kernel@openphoenux.org
Subject: Re: [PATCH v3 8/8] MIPS: Ingenic: Expand Kconfig by MACH_JZ4730
Message-ID: <axPcHvvn17dTTW0t@alpha.franken.de>
References: <cover.1795886445.git.hns@goldelico.com>
 <fb77b09fe64aab86a81aa139e3dfe30d955cc07f.1795886445.git.hns@goldelico.com>
 <a8706b933ed64eee14bcceaccda292a7e2ddf0a2.camel@crapouillou.net>
 <179606858453.2075982.13438930379264622106@gmail.com>
 <034CDC5A-2A58-494B-B2E2-568FECD96711@goldelico.com>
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
In-Reply-To: <034CDC5A-2A58-494B-B2E2-568FECD96711@goldelico.com>

On Mon, Nov 30, 2026 at 09:38:41PM +0100, H. Nikolaus Schaller wrote:
> Oh great!
> 
> It is just a little misplaced in this patch (jz4730 kconfig, and my fault to add it to the notes here during editing).
> 
> Will check and we can write an update patch (or the whole series??).

So should I wait for a new series ?

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
