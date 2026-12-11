Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023951;
	b=FIsQTpvXK6JSN+vhDLs8Ux0wCobuh8uEIhm4+hLK0Nbj4Z+SBOK5xdU+q5PyQjqf7BS0
	 7D86nGqBknO29q4Ph4pn9I9D3mMU+7SLgsvNp6vu7FTyJ//EwOED0i/tm0rtzK9Aw7rcm
	 GszWxquPRqZS4rlJmY0Knip6PSri28qFzdzCPRFDillTwxK0UrexrJ+fuiGt5o5Wg9/lX
	 VHydA0PG+3bKuqhdqyCj5m+oV5Cw4M286WBlnAj++tAQhBvE5XAjQCObabWqZVmNePpBy
	 0nxijdozemCz6603qDMNnFuitv5mkUXmaui9b/2l2fN7wEJQxulzRvY5NMovYo+JY0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023951;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NMcbBOe5vQI4cCedghUZf2QHCYl3JIM3bLd73k6RHrM=;
	b=MM3eIcCw6ChoeRA1/Y4jpNu8QbI0q/PfFJIpTfhheE7xt1EP7Y+3OzYZlZwEALQp/Yp5
	 zLK1oymt8MiklKQqDeMnDG66CrF05xBRGSlsazHg6NWQOFPViHJis4rQCp1HTalCerv1L
	 s+9MVTp3bWwxaJxJq4dd1Cm7hM4l+Vv/CYwLMQW9gyIrVIEa4lxcaDOkTyJdARyaE8h4y
	 ZPWs9bDAgRX7EhGaU0FA8GgcnWL5i2vcIwbrs/nd9B7EVz+2+SQ7lz0EjizDWZkuj7bdT
	 9Xljtxd7R4nFdzNKISL28vHyGfbD7nENqX5ENru9rW/iURVX/f+qUz0vO5+QRpy4HOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OSypSAPn;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72063606A31A
	for <linux-mips@vger.kernel.org>; Fri, 11 Dec 2026 21:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72063606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OSypSAPn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=NMcbBOe5vQI4cCedghUZf2QHCYl3JIM3bLd73k6RHrM=; b=OSypSAPnzd4kMHr7XugnmB4GQu
	otLu5PExN76VN+pdtqaASTsdcuRy+t7YJnEwQaX6MPPLgBtk5uSAz1iXpIV0umEa2jgRfXZGDM2ch
	EP1Kx7iq+LTWo9iSV5h4On1VvU7DbML8ImQ585syCcodTBCamPrkNzNq6yzKm8jb+6rHAHYntAWPo
	CvxYYGWlixQ9DRaEWOxIyIApaUbNhAYCSCOvV+mbZ8QbbPA4m1DXR1oAJL1t4Cqz7QaZNX06YvFia
	gdaCV7FqT3XC2rY3fQ89NPVM9tom1HBtrjNqcCZaAOcy6eqjUV+XwstU/ALoo8ML9F3LuJRnb62rk
	i4H/QNrQ==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc81E-0000000205P-3KvB;
	Fri, 11 Dec 2026 21:19:08 +0000
Message-ID: <efb68b61-6797-4919-b4a8-fe87c0a1752b@infradead.org>
Date: Fri, 11 Dec 2026 13:19:07 -0800
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MIPS: setup: Fix early boot crash with bare
 rd_start/rd_size
To: Thorsten Blum <blum@kernel.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Franck Bui-Huu <vagabon.xyz@gmail.com>
Cc: linux-mips@vger.kernel.org
References: <20261211210409.159880-2-blum@kernel.org>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261211210409.159880-2-blum@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 1:04 PM, Thorsten Blum wrote:
> When a bare rd_start or rd_size parameter is specified on the kernel
> command line without the '=' separator, early parameter parsing passes
> NULL to the corresponding handler, which forwards it to memparse() and
> can crash the system during early boot.
> 
> Reject a NULL argument in rd_start_early() and rd_size_early() by
> returning -EINVAL so early parameter parsing reports the malformed
> option instead.
> 
> Fixes: a09fc446fb6d ("[MIPS] setup.c: use early_param() for early command line parsing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Acked-by: Randy Dunlap <rdunlap@infradead.org>

> ---
>  arch/mips/kernel/setup.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/mips/kernel/setup.c b/arch/mips/kernel/setup.c
> index 1ae6d0c0e1d6..4ade558ee0b4 100644
> --- a/arch/mips/kernel/setup.c
> +++ b/arch/mips/kernel/setup.c
> @@ -121,8 +121,12 @@ void __init detect_memory_region(phys_addr_t start, phys_addr_t sz_min, phys_add
>  
>  static int __init rd_start_early(char *p)
>  {
> -	unsigned long start = memparse(p, &p);
> +	unsigned long start;
>  
> +	if (!p)
> +		return -EINVAL;
> +
> +	start = memparse(p, &p);
>  #ifdef CONFIG_64BIT
>  	/* Guess if the sign extension was forgotten by bootloader */
>  	if (start < XKPHYS)
> @@ -136,6 +140,9 @@ early_param("rd_start", rd_start_early);
>  
>  static int __init rd_size_early(char *p)
>  {
> +	if (!p)
> +		return -EINVAL;
> +
>  	initrd_end += memparse(p, &p);
>  	return 0;
>  }

-- 
~Randy
