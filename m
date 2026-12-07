Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665970;
	b=KqdBos70o12Pb8rnHV0F6tZLkUdNCjOjTVyBEvzs71RE7zhqNS97NAkX2zq0szbuVEmi
	 4Axh4CyUD/BI+9ZczQE499WRqiow8Dl3hu5FXsr04eAejW/0crVpCXL1cuHaz4B2KsxYi
	 M4/rgnRpDKlqdByFqXwX+2SV2Oec7MeTHN7CeNC8IXHRhv6hplT9dXgJydgJs2EVB+wvA
	 ULh2b/3vybwaNmrx5VgiQOEYEh69iepBsQWOgkk5oJCf60tONwdxhC5I5dfn+sLU4NspK
	 +WnqkPi315OtN3KD7FTDICebJM3llML0W+Mvg76K90q7cRs2/wZmKaq8HnfDfPqXBXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
	b=nuuoVR1ehD4KhwTh26EmMMh+KIoEtbr+HxTih126N+4zc8ZljWAn0/Mio0i67ojTBPvy
	 wrxetjGJDSIQpMoEKJQ4VWEOwiaOjKWwQqEIXQh+5Ohmq3fgXN4bMsO/hP4OSX8H7yKP9
	 1F2MMySH+yQNr0xdqOSpM8qG5LzMUiJaoAARhZ95hdwsN06hP+VF9QCPrTllgfmbHN+Oi
	 rBsJgGrgJawNV3ZFAtrXWjXKrzYODTGB9vUgr+GVXMdvmSph4i7ejnrO7hpDf5J6ifrH2
	 Jh5bqccJgxaLENEe6ujbr1iug+DhJh0VJ93Nu1X8SYIbLFRX7LWfnVU0f08wyCH3amg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=p9VUnAVy;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167FF606A31D
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 17:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 167FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=p9VUnAVy
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53644b28706so62116391cf.3
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 09:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796665969; x=1797270769; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=p9VUnAVycp+UIVFA6PHX4p/efL9mcfTG6y4N+Qw9DgubUDzsRT01Xv2i64d+qhYTZ3
         JFioEOZzg0gvR8KvP98zWh9EDfcNbp2+RQEc33A6PmRaFyxCvQXUPhtqMun6b//3Bq7E
         f1dLpMm4OliLE6V8n5253RroTgbXPLsHHZHvw5h4DROLE/x7t2bybw/FmarW6SGaXVMw
         Z5g7s7Wr3QlanB+69O77dpm+sYOD0SHGqQgbizZN8e1451J0JHGnx6q5mf8CmIlmgnZd
         +iC4G9KTZKc//sdZlz6sE5hNWYoi9QvBhQ70pnmaT+pZ9i/+e7BMjXpuvWiS8pO7DtS8
         RnkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665969; x=1797270769;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=rW2Z9pTxv7QIQAIZgwVcn3LilrphJA7pUnFPlncVrV4LCisLjTdG+JRFukDKTX57ug
         lpe9Fbw8i1PtS5fWQaRO7YS/HvcJ6tozuUqzsWE5lYdyxlOD32wdDnGUQAkyqyWyN06k
         jAMwHF3IduLtnWpNUc7Q19D/beoqtR/75dBAScQnLu7rs+OTJmxpQXlvzM9OpMrECJH9
         wl/znQrGt20EOCYRui3zIYeu633dwO0ySPkMawlYH9aD/QDdmZY3t5DGdGYuXfZCKAz8
         Tf5g0MxfpqOZiVnlstwfgO/07v/wMCFQSxpcGBiTa3bzp1/O/auBc6onzGR354uKv95m
         7u1A==
X-Forwarded-Encrypted: i=1; AL+hErGV/Ki5DzQ5SUGluOp0YSQMrj66xl0UiWhom+bapjUL22P2jLZXTOa/+FxPc/lBKfjI9oS6j1ztP6ym@vger.kernel.org
X-Gm-Message-State: APuU4Z8bc6OcwjwIDy17s4t8hf+Oc3V7oxm0Xavitt9VAaTqS3non5wd
	vmmPFoUnIm5v+0HGOeqbMinfkd/UMvtCl1rG09oLn1I+lPfvam0hv3infvoUVNZPOmw=
X-Gm-Gg: AZFdTZcrU7Ic5U/gZhZNWZBlH6NyTITu0YrsmcXvfsOeG9QUOpDBDHcQwJbNI3kfdet
	junKvI3kxkqF507bGC1IiHg4ecL0qfhonImdw1REs1ADCNDDEYqJjylzkvrRTYi7pjkBZgvCChv
	GSN4nsS5eh5BgtOsJLj87Y/O3awX3tVl4u0DNw62cB/XLeJRMZtr4iF9/JPcQwZc6PeNr1kFxg6
	wAWSlQJOA/Up6dlw33zhKH+KoBE1mz8SBnEpKms7mMNlgua19yz9Yh1JTTT/U1IHlsgZtFEkHkk
	T8VvhTuVCEgNUVmV79NWU9M/yucNjNfpiUoJqcn7KI9DYJQ7WUBgO1fZg5LRDXl7RxOa2GhidTI
	sQwGiAt5pNjprd3sLNZw47/HNqMRb+teUH/9GEV4OVuHL3UCnHD5OEVcljHicsAQFfkOIBWp/b5
	KEbuyD7uAolIKA1Phx4LgHYMNzYAjdX/y7YM5Tt7k1h5wDNIG5zCx8r1d6YdTOAzq7e/fYXotCo
	QLnJ8die1cdkNj5RIcEt3uz0RBQ5b2Tkw1r8G2iBvCUd+5KLsYNdtpt6XGzZ8/z2/qf79brpjvo
	sc8fqd9heVeCJ5ehXTHJcWcLlPeTSN0a9skNz2lFxnkdb0dgGOZ4j8Vczx/3OrZnVJynRV/Q6G8
	vUvc5hhs=
X-Received: by 2002:a05:622a:4d3:b0:535:a5f7:d586 with SMTP id d75a77b69052e-55e38d7d996mr152829651cf.64.1796665968307;
        Mon, 07 Dec 2026 09:52:48 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm93587736d6.38.2026.12.07.09.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:47 -0800 (PST)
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
Subject: Re: [PATCH 05/11] mm: switch to runtime nodemask length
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
In-Reply-To: <20261127230128.111933-6-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-6-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 12:52:46 -0500
Message-Id: <179666596673.2841792.5088745516095122436.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking conditions.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

