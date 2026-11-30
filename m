Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067862;
	b=yuSiDFFqGiwy2eJVAO3ilLd01kZeoLVIbmee7qx3PwVy8GXoaIJkTnSJyVtJYFWB+6Jf
	 9jTYLx3DO3AL0TKaXP1gUBUtbY8kpat5YBRuxGCR+fbiU44uv/xOOgX2gpeP+TCinaU54
	 060iOu2XJe+DtgyZhualBVFlFgaZsIKyoQFuhag8LDin+3o9+zRLZ2FT643s9q1KtbsSf
	 nLjtmEukXpVfQlwKtHhiCq2/fk+AF2aoDaG9oWFVMM6EDgYiQFeegfM1EYoKvu5Jad3Es
	 NbGzFrCrqMx5uWOyw2eY1IGrQDF9MSk2mrb0ArpDKtlx+9e33cKxFF1B73rk1bowfwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
	b=gxjMLSLLvKXSKYTS+3Tna/95V42uvvwUzDF1GIopZ6FCsOFl/DkelHyaHfskFWMlPqLF
	 At+44rH0ONx9bRymRcSRj/Auu18Xf8PXCk5DinQp768bEm4JmNugl2byaq8JH/wKu4fc0
	 PuxoSlhqtwm3pE0zO1aPlJ2yhEkI492H91CYbtA2j71SwotLyMMxwoLx6Hiy7amfD1gVJ
	 FD6Vg+kDmfpSzqIHfR+RqxbGEmJLorOjeXwweFciCsbwObe3nZlyIs+9e8tIoLsKeBNsb
	 /J3+CEgpKa88AKJrctAYgUCunecEToKjWJOVIYtt6svLGwuGEQJhdswgf2gra8OIgVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=koU4ndb4;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF3B606A32A
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 19:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF3B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=koU4ndb4
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92123971d1bso81386706d6.1
        for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 11:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796067861; x=1796672661; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=koU4ndb4k+B8k88hd9HhWnGJYV60APqA7+gZIFPfVbTmjnrxB9RPqcPizKeLYD/vtq
         QiuGajt48M2TGr6ExdcZtKrS6kipWoAfY10GsYhlhcKw08bLaqEaVT0wljhJmivcJlvs
         vuKJE37tmOxwWp99n4Ikv7zMieBHIuppNRmi6VW32OkV3EikCPd2t9IaTBZ87Dnpm+v8
         h3kxc4nsmF9j2Yaf/MklA/BdgK6kETnN71eBWFNqefqdzvDUedk+ybmDzDPMBPA7pjUY
         2FHpnwPcsiWaPn/5fhyk0LFEMxNFb1RHsHkO3AEk971jr9E0//1hxC+MnIgL07W8L4GV
         NhFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067861; x=1796672661;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=so/44WrEjJCz4SGN0a/ZOINudaKQQkyAnPCWTV2OWb8xZ86ATgSMloiEclygO3BNKb
         53tJPAQi7btp4WudRU9SqtRR/F5rhwf00o/a4GHpUhEzpAi2fXPL5bBMPRI6ds4P+v0k
         RcN59SHuEB7XO/p/tDf02yWXwyb4qU6vOG9GlN8Ir4H8MWjzF2jy/2ZJk+aNzqxhAjo7
         LPUZO0zytrHd97+PFMvCviRw/CAwy81I1s4BXgLvYGxGN6CVU3rFSWHS/B4QkPf2SHrY
         rGWobebo3jMWbe6rcoHjag9H/UzRNT2Ns0Wk7VnvcbhHGlznVxLKKaxms+qMrh41nzwk
         OJ6A==
X-Forwarded-Encrypted: i=1; AL+hErGoJRxERduCHnaF7LB60RsBw4MDwyCKD+RCo0XUuLZQsfegREdL+NfRB+McTh0uJ4alSnrOpZDwcv03@vger.kernel.org
X-Gm-Message-State: APuU4Z/ublwcKenK14lwuznUWcep30oU8IOzYT+qpzA0gtWECaNBKl7t
	lMFMS9W6VYV8j0fU3p7S7JX/1qnthqKy4BsDrV7OzA+XETSDX2Zk+yJu4/RCUMZ9LZQ=
X-Gm-Gg: AZFdTZc5mJGi7DsJiBGI7xc9OSeCmGNgko7C05L7ZN6s+3vjCVkUV68n1leXivYq0j3
	kHx2ZbVa2CO3/2YhRVUCopVYi137a3kceDWtBG3Dkpk0wAT3HxCVE1tf9fn77K6A84dLfHMJULX
	gTxZy8bnD0g1Ue5VxqkM+6ooOgNqJrvS4y30PJH5XMFN6FvTU+wUZ+UgplG27NVVPnva8XWBYXb
	G8GS4s0olz4e5TVAKrPVCf9ZdlxGG4foGRdgFcbPq1mOQIK7EXaszfAM/+TvA4fPU2LSSXvMcHm
	m0rJ+Op7yqG1SeSGmCEeSOhDuE/xwxcNTUk5Wh8Q6WBCpCuAv2gCUGg5V8mfVBGrC4O9aeyKuT5
	C1aIHMz8+yzt3Lw7EU4aFhgOmlvRGnpwNouGda+j0yfr/qWXt0desLSwtvzLlnga0su9K0OuKUQ
	fSiwlTpZNgdWjb3Ldvq0TZwz1kQKnK9kcoa4RQ3IOkEnTSnRY1UAAppAGxbgoOxW+FJYSemNK3c
	XJpgiHXjFFqZrAwsM3DIIBKSQRz11u15IFh58U1Anpf73mcZeaYD9DpFn+SaNNt5Alfb4AvJ5aH
	NhemF1nGRy/hUxAKI8u8UzBjOD1EnxcxL0LrtZxMC4HonsMm4DHE7OXsESN58s+3dY4fPuyUkrh
	Uds/79tGWVwkx0R+6qWQlQQ73urj6
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr146460876d6.38.1796067861223;
        Mon, 30 Nov 2026 11:44:21 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm300319356d6.9.2026.11.30.11.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:44:20 -0800 (PST)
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
Subject: Re: [PATCH 03/11] mm/mempolicy: reject migrate_pages source IDs
 beyond nr_node_ids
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
In-Reply-To: <20261127230128.111933-4-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-4-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:44:17 -0500
Message-Id: <179606785774.412063.4544398580306436192.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> The runtime nodemask conversion limits source iteration and weight
> calculations in do_migrate_pages() to the runtime node range. Reject
> userspace source masks containing node IDs at or above nr_node_ids
> instead of silently ignoring those bits during migration selection.
>

So previously a migrate_pages() call with:
   nr_node_ids = 2
   possible_nodes = {0,1}
   source_nodes = {0,65}
   dest_nodes = {1}

Would have successfully migrated memory from node0 to node1, and
this change now returns -EINVAL.

> Check the full MAX_NUMNODES-wide mask after copying old_nodes and return
> -EINVAL if any source bit lies outside the runtime range. Keep the
> existing destination permission checks and the do_migrate_pages() API.

Can we just strip those nodes from 'old' instead?  That would keep
userspace behavior the same.

-- 
~Gregory

