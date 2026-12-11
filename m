Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987959;
	b=HtxJi/Gy1c5AgyNcwNKjP/42qFzsRdcRy1THWeZqIH06muq7dp80VmDLfmkLbSrexaE9
	 Y2RMOYEmYv1qEqTruDPTDOQXSm/ll246IzatkfmDGToRw8cTzsn7RBiwMKiilu4t61Hc1
	 Cyd+/lSWr374//t2CuJZgX8TWL5umDMyp6/HUU21RqP87+2JJ5afbgKYAN0Yhzcch9Rtj
	 T2kHYoQLlKt91jpqaPgCVXlKBtLBmQ9a0gTcn1chDTk0BdqvzdC3ZGIzfasaia4Y2cwMt
	 KZEzADT/d7VrQJsr03YG3ewZ2YQY3MksaiSSZQgseGXLB/DMDRUz00XMpePMPJ9cJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987959;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UrfgLgrhdtgt4o+OG3+4NCA596Khl/i0eErKUTVNIVk=;
	b=3Op3Qswt5sxjFCBfYoDSSTazHcDA2lS5ShSLgu8GLq+Ynj2SGUsIwHy4q3X78fp+ia+l
	 VAkjfQZXAAhoRXs2xULsp86baWrOctBmMBIOj6TgUzKkmUC0l682xC9G9pa8Ff9BZsyLe
	 SkHW3wLHhOdhEKpBZULpm/1LMK5BKA7LhBTUruUmXBNlM6aX0PwSuamjOXaFrNWgmcukK
	 qYsPsRo4zuwq2VLyTl8afN/VTy1EH8uXW+p3tm92t+ArxvuWfdGvRdCUptnYc6yTD1D/x
	 u6AcxRliIOJsDf7Ov+lOF7t/FzhSqUmpnQMrrp5sfiQYJuPzonMzXfTYYcdyZlSlTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6532D606A6A7
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 11:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6532D606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id E4995100458; Fri, 11 Dec 2026 12:19:05 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 1896CC0EA5; Fri, 11 Dec 2026 12:05:47 +0100 (CET)
Date: Fri, 11 Dec 2026 12:05:47 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH] MIPS: replace GPLv2 license headers with
 SPDX-License-Identifier
Message-ID: <axvZC0P8RucFqqdf@alpha.franken.de>
References: <20261207032554.17287-1-enelsonmoore@gmail.com>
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
In-Reply-To: <20261207032554.17287-1-enelsonmoore@gmail.com>

On Sun, Dec 06, 2026 at 07:25:38PM -0800, Ethan Nelson-Moore wrote:
> Several files in arch/mips contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to fix a few formatting issues
> noticed while reviewing these changes.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  arch/mips/alchemy/common/platform.c         | 5 +----
>  arch/mips/include/asm/txx9/smsc_fdc37m81x.h | 6 ++----
>  arch/mips/include/asm/txx9/tx4938.h         | 7 +++----
>  arch/mips/kernel/kgdb.c                     | 5 +----
>  arch/mips/txx9/generic/irq_tx4938.c         | 9 +++------
>  arch/mips/txx9/generic/smsc_fdc37m81x.c     | 7 +++----
>  6 files changed, 13 insertions(+), 26 deletions(-)

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
