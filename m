Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068780;
	b=2f390os8/uwcyzUSwRDIlBVHAZPgDEL8sKSZlNsKpCFWO/ObNZaJZah8NPfkbaeWN+zG
	 qhbq5erhK/kTemia2cAWmyW45gxc7Qdnhi2dCYjaAm1v12gAPC7NMnloyX71GAlHuTZsD
	 TajFWhQxOl9M28ruk+A8RXtGkJnRTAKT5cSBKPry/zLh7zQbCg51cRh02zuHXgQb4m/Xl
	 7Sv0+q4jzy3hyBjrRuYafnZiTvvq01UZ6wll/ziEdz0SNN7uc1R+KDT3h4oZzxPeU+e5X
	 VjUkLd31r+uMRvMqikbBaelkdSkTfb1X1XQgjGIM3JK7SgJ3hWd5dO5GgNBa43+hXEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
	b=cn2YUmcruCe6CXqJ4c2YwqkKR2HMsVJ1vzZcOkPZ/06qwQ9z56NTD80Ui7pV5JaTtvqA
	 OwvqG63yu+2Hd8HnAB6i8Z0joafy+6gv3lv9G068wFViKhcMZX0dbszxJNw2/Pca+Svwt
	 PYBby65bHH8N4Fuz+t+owfRbae5kv5tzZUAoFM02ot3BdgF46pj0u/qUqQ/Nknp74eYwg
	 47a/8R/lA7uh5YypNUDQ9wL7XXqKiLDfI3K5DgxcSEcM/iOqVONjufz0JypbDhZN4FYR9
	 nCA26CaAKnjP8Pi773QtY+dVs6Ae8lWzGGV8zVowOmUY9o98VGJiQYivipVmb+FPSPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AAF606A325
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 19:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2AAF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94965745d92so1070645085a.2
        for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 11:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796068779; x=1796673579; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=ik3yhCgVA3t9bY9VAfKag0UjqWRi72YHk/qB+SfuWNHSEO/DOU4yv/hCjYGMH65Xkg
         H7vp3cmcpxA0MO36D1ZS36gjAmSx3VOX9+QQGjVqrv09z+gb0Yvinp2wYICmveJVC95d
         tNeQfVefu6Tz0jqI52Xk55oahsUDPbVrqNRR4k1nN/Harf5i5gmLyd7gCNuIuatR72v7
         fCYrctzcXVfLDRnW9Zc1nmCbxOP7zuLCSZlcuWXEIDuakoTPjA6ZM+xtGTwQj5eOagCg
         MqmACyFhVzilgoGAmx5G1+e6/hz3Gn76cBXqVBcH32mMZTSo1Eyrsz6122mUdRJGmuV/
         HwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068779; x=1796673579;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=1SRo7qSikQT2yM0nUd5zxa46HHzAs9R3WHBvOBTMIzAkFNrfoCfxJp/NS5I9abx1hj
         h3XjRiBYndmv4s/bev8eJMiC2UHcIZt70MK4Spwp7AwIh0dI0owf/u7Dsfg/+/C11l5y
         Eu2ESA0OPsY+A4l0K9/qGMs9p4yqm3G1BifIzIwDzZOpksXQXMrjt4NnPrNgTi6HgRsw
         IxIyPVydDHNhCJV5W/9cnSN1oLY0TS/KfR1CsYxGM9m/lX3tZQXkSjjui43PSeGuQQGM
         /Wnx6b2Hnv0/0PSPamatGOzVlLBu/zytWlcfz/09k1k8/vCGKD51cqWXG4gzD/1R12tv
         4NCw==
X-Forwarded-Encrypted: i=1; AL+hErGWK5axxrKEbaMtbkPjfz18WlYJc/PCbXjZoVBum8cNsr+rVAs9Ct/c/fmKoG4LqmpxU6vthi/OVETv@vger.kernel.org
X-Gm-Message-State: APuU4Z8T8tP+mCErjfbB5TgOQiamJafT7zSngPpL86xV7VUil20ENNjC
	f17kMGr3z1AmMrZcbeZ0mH56WHI7/ew0WUaQnOJ7AKmPTlq3vbQ/s8AX5YVfbKP++oQ=
X-Gm-Gg: AZFdTZcQ2zeoqIBLxp0jic0yRXRQeJ9xkcszcEZSy8C/Ivo6ya/H5+XISYrOP/TxWYu
	q16FsYBOYGfXbYW7KWDk5mvvxIL6xItZ6Q4UwlSqP9I9Hi4xRUeDIwPXHz89OFliUFZJnPsxI0k
	PnyzJPexGY4Xmtq46NrTfvarnwzPtGFia5xFPcIlhHK4vYlFcCcrhOsw6kQ4H45qLi2wEFFhncc
	BoXRiyltXTAqj6TNY2NKZFfl5ST8q42VXlBWoJVKArs1Xs68YEoQ5z62rTXZ5mtCfYvKDGdd3PN
	qmBHTHcrQC/io6YmijiqyPEHCXViuaEQPIeu9/JX2+J7+b3EbDAjlBPQO0IjkqQG7iyFZBuwis9
	uSyVY+8TGqgNftHvkrg86mai+tTfD8PdGIXp/JUWzhlpzHi2N2AeyAqn9/apY5dLYQyqviue7Ib
	1FFBNQI4MpzN7Ju4cyI+28UoCs8YztVZW2NRwbnrFdOLTMgHey60WKeY9JRaC6vrASuLt9BDAKg
	nWaLlAmHDDRXP+XlAdv8ZVGmVxSDPzEaF2TH4vYtniUfBE6k7u0+trJoez6mVlp3ZeKGraocbbf
	l3h9IB/KPFJULn4jA5YF1ro6yCE/eb1Xwf1frCrvas9niQx+Psh1+ow9fU0goLerg5fm23rVGuY
	Ojiz+SXo=
X-Received: by 2002:a05:620a:a982:10b0:949:c532:c427 with SMTP id af79cd13be357-949c532c487mr4233863085a.10.1796068778834;
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2655922785a.22.2026.11.30.11.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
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
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size
 bounds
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
In-Reply-To: <20261127230128.111933-12-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:59:37 -0500
Message-Id: <179606877701.412063.14508847057119050581.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
> 
> Modern distros like Ubuntu default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask operations
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
> 
> Simple switch to the runtime nr_node_ids might hurt users configuring
> their MAX_NUMNODES to reasonable small values because the runtime value
> breaks compile-time optimizations in the underlying bitmap API.
> 
> Thus, switch to using small_nodemask_bits, large_nodemask_bits, or
> the precise nr_node_ids, as appropriate.
> 
> Bloat-o-meter reports 1-8KB decrease of .text, depending on NR_CPUS
> and MAX_NUMNODES. With nr_node_ids == 2 and MAX_NUMNODES == 1024, basic
> operations like nodes_copy() are ~4x faster
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

This breaks cpuset.mems :

2 node host - {0,1}

echo 0-3:1/4 > cpuset.mems 
before: succeeds - result: {0}
now: ERANGE

echo 0-1:1/_ > cpuset.mems
before: succeeds - result: {0}
now: {0,1}

i think nodelist_parse probably still needs to use MAX_NUMNODES or the
cpuset code needs a change as well.

But this also has me concerned there are other non-obvious, silent
changes this patch produces.

-- 
~Gregory

