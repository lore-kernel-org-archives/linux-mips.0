Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500622;
	b=qF44WCFw++r9RtyaQO16MrtGbC1WSZ5Rce7OLlwq7Jo1gN/3kn3vLyOzk0+wfzHnPQjr
	 G7S5PnwtKMbyqchMT5rt9OASNm5WQ6DAs9qfIKLUvDgBBBT4OlpPj4H0nhpIvVxAqOU3i
	 Z0jbYmH1DL7S2Zp4qFsbLJOKfjTQ6Tgo8t211mXGPPm91bHC8g8ZGfb5Tu5nz2KppUqmt
	 xcgH0nWu87iD0Nj6oxFcgJxDq1B1ENJNbR9TporLMJtjomXYYgUFCpb2i/saWxZBwdET/
	 81N6glWlloeNWKGYZMjMzzL17JfchEbkOwo6WVFwj5t8HzKFmRTJtG8AvcxbLzu4erw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500622;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5c0NDrQqY6AWXlZ+QP0tIG8P8aIYTLhXbGN6DzehvTc=;
	b=Ed5xmnaLZetx3YAmGtLo/WgwDjxM0loFNPtixrF0OK8aVER2CWztUuGvs1AhEKXWowJw
	 i6zrXbn65Yj3kDJBijecuPYOQcgzKjFFqp+Bd2ylNk4E3BAiFz7JZn/a6y4ycUW3hkmLL
	 RjJx595iiBlWYo4QGS0HV8ciGZ9GDUlF/nwSdmP/WWs+J+zLyOdpLgWx8GPClVqAlHrgr
	 b6vPiiNHwi8zUe0vEoFVUrcPZLUGTF9Q/D3spmJe92KNIsrlR9k0zY7MgpYUi+2tP/ZGt
	 P0GA0V6CCMED5VT+//Tj8QeUPrdMgHmlyrq9KMV/cz/gkCvNIkRwgy5uQPA+AjkVrFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85489606A31F;
	Sat,  5 Dec 2026 19:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85489606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 12B8D1004A2; Sat,  5 Dec 2026 20:56:58 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 35D47C0193; Sat,  5 Dec 2026 20:56:21 +0100 (CET)
Date: Sat, 5 Dec 2026 20:56:21 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Borislav Petkov <bp@alien8.de>
Cc: Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Tony Luck <tony.luck@intel.com>, linux-edac@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/octeon: enlarge the L2C error message buffer
Message-ID: <axRsZT8JY1vsCps4@alpha.franken.de>
References: <20261114121516.1306-1-chenaibing@cmss.chinamobile.com>
 <axP2Vz4eg87Tybol@alpha.franken.de>
 <20261205181924.GAaxRVrOE5VXIlb8n1@fat_crate.local>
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
In-Reply-To: <20261205181924.GAaxRVrOE5VXIlb8n1@fat_crate.local>

On Sat, Dec 05, 2026 at 10:19:24AM -0800, Borislav Petkov wrote:
> On Sat, Dec 05, 2026 at 12:32:39PM +0100, Thomas Bogendoerfer wrote:
> > applied to mips-next
> 
> Please unapply it:

I've reverted it.

> https://lore.kernel.org/all/20261202211435.GAaxCKO984UgP1llg5@fat_crate.local
> 
> And for the future, it is enough if you ack the EDAC patch but not take it
> through your tree so that we avoid cross-tree interactions. I.e., imagine
> we're doing some tree-wide changes in EDAC-land and so on.

noted, 

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
