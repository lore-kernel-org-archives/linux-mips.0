Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555387;
	b=kuzN9VvYe1q4ecJO4hFTSsQITGm8/rr/E/cmCb6sWiGdDc+wsJJuOig0kun1myyf7J2f
	 1U6agAArBDje+nEmzEQAa0RHIE39SwotAjykp+Zj+GiSh1CfFYKXhPbU8jfXxeYY9k9Gn
	 rSxn82a4Zk5YXCKUJaxGCDuF66WoUzhNB0kho11z58oi+kdk4cz5bTc5MqhfhuG+wJhtZ
	 3tejkfGEtMI7U5Iaca2kmV3dglcE56dFs2sh6P1ImdnoPk44gx8NyN+lMhz+5f1gyhLxX
	 ROW6r4Ph+0lOluCr7Bybio9F19sYS0nmv6/Bc+sO+ohQ67yyAOYV5OjuGjGOqZo0SKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555387;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=684T+KG+xg51hR10joiAS83DMiBOagaQDyOzlI1z92I=;
	b=qUCwMpYyZ13v9MhmNBZkrgBmK6HChioCEDb/3PYXvhCVM2Pry534fmohpc9tzBmbdaXB
	 yJ8yu6LnIe6/y0+2Y9qyNvI9ZxmxWU8ZER5WSLzXF+Zo0TTeRP9LNbN0ahCY+ENgkAKFd
	 1W38pViWbBLXq6A9g279hXEGDYDxpmj5jpgxQaDHGN6eXUcahXgsAc2whaaZY2p4ns+j4
	 2sVUp78mqEDOz4tiwdiCP0Z2AliNS3mL+YGAzkcwqRCcM218xohz6qzSQkUrKorbiIbpf
	 EVvTq2QJ7DMgbpRSeJwi5lAp0YwdGQJ+WK5ATTmbPfqOg2YdPIUVB9P8uQaf2mSGpzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7A0606A31F;
	Sun,  6 Dec 2026 11:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 0500710045F; Sun,  6 Dec 2026 12:09:44 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 3FB3FC0193; Sun,  6 Dec 2026 12:09:35 +0100 (CET)
Date: Sun, 6 Dec 2026 12:09:35 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Borislav Petkov <bp@alien8.de>
Cc: Aibing Chen <chenaibing@cmss.chinamobile.com>,
	Tony Luck <tony.luck@intel.com>, linux-edac@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/octeon: enlarge the L2C error message buffer
Message-ID: <axVCb8cPgDKIr-3u@alpha.franken.de>
References: <20261114121516.1306-1-chenaibing@cmss.chinamobile.com>
 <axP2Vz4eg87Tybol@alpha.franken.de>
 <20261205181924.GAaxRVrOE5VXIlb8n1@fat_crate.local>
 <axRsZT8JY1vsCps4@alpha.franken.de>
 <20261205220020.GCaxSJdPF6fAxai7YF@fat_crate.local>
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
In-Reply-To: <20261205220020.GCaxSJdPF6fAxai7YF@fat_crate.local>

On Sat, Dec 05, 2026 at 02:00:20PM -0800, Borislav Petkov wrote:
> On Sat, Dec 05, 2026 at 08:56:21PM +0100, Thomas Bogendoerfer wrote:
> > I've reverted it.
> 
> Thanks!
> 
> Btw, I'm still open about fixing this buffer thing properly if it is actually
> a problem but not based on some heuristic only.
> 
> Alternatively, we can deprecate those drivers if no one uses them. There's no
> point in wasting energy with them...

[    4.656628] EDAC MC: Ver: 3.0.0
[    5.024039] EDAC DEVICE0: Giving out device to module octeon-cpu controller cache: DEV octeon_pc_edac (INTERRUPT)
[    5.034536] EDAC DEVICE1: Giving out device to module octeon-l2c controller octeon_l2c_err: DEV octeon_l2c_edac (POLLED)
[    5.045544] octeon_lmc_edac octeon_lmc_edac.0: Disabled (ECC not enabled)

while it's disabled in this box, I do have (offline) machines with ECC.

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
