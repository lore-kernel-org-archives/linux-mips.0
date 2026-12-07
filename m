Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667319;
	b=sQzEpeqMrA2VnF9l00tIzVIXBE1mT/T8T70wFzCjcL2TutI1k7Z83E9BTN3AN6z1PBEU
	 GMUvilQqtFjlgkFplb3X/4E3YXY2cUJoGbP6pHtUpi3niBmZPqxI3iAx2Wxqpw4kZoFw0
	 W9y6COdvffGYnAMgDghvfVmDa5i+ukDgJRwY8D8zsL9HMMYVQ/SCCqUk4oYtyeE4KmIsf
	 xsxaEZmlfyQp1KpEBaiQ+ewGS2JcSjRrhG5DTMidp/jKgMfu7M3LwSq5fFGJm3b4pZB7p
	 dCsTm4TL7VGwD72TXxNUEcqNRF3TkYhMF5E+WjvCbypbbfN4J0Y8g5qHQlHR1ctKDTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
	b=zEbfXDjk3i+WFEWFzBkfb5FUlaWUvtTjDEcHw9A220dQvr/VFXqDRo2epOpPFiHwZvz7
	 aNv/YbTosDlLi8pUcOS+oeXwCW4TxO8MjsBz01kz1WUJzpBg8nl1HJCDgDc5recTV6vVY
	 TEGWkaeZZ4qoD58nia1VD3nRhr6McLge2rvN9UbpsEe5MgEqf93QQU5lV4odSeYWlIV3v
	 1Yo7tuWJu6uRPm2t0Z7iYSYCC7gq49g3XRDhgrB0CY1Q+U0znCsMoGqAHKzPlqNQbhRdI
	 vLIH2DWZVDBuF+qtpF3FtWNilaYttig5F5twbOJ3laQJXZqUC/Qi+MNLveZfvb9Zzdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10665606A335
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 18:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10665606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uELIKIYl
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949680e6d83so322534985a.3
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 10:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796667317; x=1797272117; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=uELIKIYlHgJoAZoughXMOU0bIO9cTFfLT+9VtltGFKlaCXBxI/BQLAzg3MotodvlNl
         hOVhkWTAJKFxXg7cUPqiRuPYyxii0U2jr4hV91wfezorBMDf2wPk/hcgIFztMfMmeqcp
         lMF5KBanYJN32NYAcVBYOkpdnx87X4lKl0jcE//5bVMwQrWdcmxBlcuQjZlcqMONeFk+
         ZY7xDZuopwu0X38FKRHV5cn8/p3C6/geAsIBnFpJCh6b4dBBllL6x3sOcryOe/X2KSNG
         z8mA3XkPoelzLp1zwlRA+f9d4105a40iNiD0FZrfzJbLApq9UBDY2ljuXDVPI74+unks
         LMNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667317; x=1797272117;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=aSpHOupuHMmTy/BVtypKliiT4y1SeUisURVVe8V0cwI35QBcfoVauZCgOckCTOzN88
         HP0HAT9675Qj5+vrBldVuBhdg97j1MteEffKOEBBlRF6TKV7S8fba04tksQqzpQcnM+O
         /aC4c7A6Vp8yGM8DylYEsBKUpn5/qCR2jDcFd3BWepQZlPqTng3GKvWV6k+rxApdAktG
         sxPVTXfieP7H0q3Kx9+ji2rKFkKoY81wXCbgiZVFVe31/zR2dHBseZXCsbD8MnHSMA/E
         694UKPIDQRcAU+PGXPQwj6mslYH3dnbqzSy0ntS0n6qtsjSAPdG1zk3KLHdHFlCBKVlA
         RFkQ==
X-Forwarded-Encrypted: i=1; AL+hErFYZ16ZrtKkMtkJIdPxvjAVesLw8ZtsaTHmxCdnKk+jbR6x78NfKFzcbFlzCwYhgGZX5hWAB+yPgJQJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/kX6eY++DAjoD8tchGW/6WusjRR4xj2nH6MmGC83Ar/gerU2dJ
	Px933vzifgvG45eGS+QLX8YvwL3uq0MmC/iSzoEYvXbhMbow92Wr67tlYiA6IvQlVMg=
X-Gm-Gg: AZFdTZf818rDzzvJLS8Gk1RIcGMHchOmz2T9nSkoEZoyGnVwcdGTzXgMabETi3jDcN0
	qJO/jXu8qljKbhrJ+D7xy8TeJ/I8Ed4l9pmmpWOby+Xvs7G8T1/1y/NLPNiB7dy3q/O/O5Sll1J
	CKJW+pECLZO6TZSOnV3wSw1NgeHiXC+zj3S05IWZ1cUdmIjbq/vWENl6OYjizkvlLOROZXpfEpb
	tRTyNamhRceXcn763v/tAXl+fiwClm1aK4mAZAisgmAggpOUoPvED/nHKHmd7bDqTkvxOLAR7Qb
	ty0rn5ahAUxLbQN1PnqcBl+So5eLKC+JSo5nfz9muqCyDtZXcE1gFu7xAHRLHx/7htByZmFNil9
	T+9lM6VkJ61eca2dBm+HqxFwklZFQYAWWZXqKSmAaq0a6PD3CPXVhJKtkFd/TVpjQS7BU3+CZM1
	Q5U+/AlxXywAn5ORq7lPuPAq/Vl26cMAeBc2hr/QZq2feBAZ7Rw0TlqLmsfCl6SoJLK8Y4cX/4H
	nfGjshW0NTa6jB2CnGXaE6Wvb/eJf9TVd5UdTSyeAYDXw/Ol7+ipbDCJbSbPXFTvk4kQ5KXYP22
	H+uJC1S4lMcATVYXMiFRdgqLEYMGXDUKpnwP8PTtdAyS1uNuKshpPRItXyPjZDje6A9ngnaSrG4
	mOwKdvGs=
X-Received: by 2002:a05:620a:618b:b0:947:8354:c694 with SMTP id af79cd13be357-94a82df5783mr1643579585a.49.1796667316959;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49f2c5sm977321185a.17.2026.12.07.10.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 07/11] ACPI: NUMA: switch acpi_map_pxm_to_node to
 runtime nodemask length
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-8-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-8-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 13:15:10 -0500
Message-Id: <179666731037.2841792.15795392216532420375.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking condition.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>  drivers/acpi/numa/srat.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/acpi/numa/srat.c b/drivers/acpi/numa/srat.c
> index f5616830f5a9..d7acb2e973a3 100644
> --- a/drivers/acpi/numa/srat.c
> +++ b/drivers/acpi/numa/srat.c
> @@ -74,7 +74,7 @@ int acpi_map_pxm_to_node(int pxm)
>  
>  	if (node == NUMA_NO_NODE) {
>  		node = first_unset_node(nodes_found_map);
> -		if (node >= MAX_NUMNODES)
> +		if (node >= nr_node_ids)
>  			return NUMA_NO_NODE;
>  		__acpi_map_pxm_to_node(pxm, node);
>  		node_set(node, nodes_found_map);

This code is used during __init to actually fill the nr_node_ids map,
which makes this confusing if you don't know nr_node_ids=MAX_NUMNODES
during __init.

That would have been helpful in the changelog.

I doubt we'll ever allow adding a new PXM at runtime, so this is fine,
but please update the changelog to reflect this nuance.

This is another example of "subtle changes" that aren't laid out in the
changelogs. I agree with Lorenzo that these changelogs are incomplete.

-- 
~Gregory

