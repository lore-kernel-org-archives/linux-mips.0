Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664980;
	b=i6kTb8cQ7Q6e/AWdWGZbIfTZG05X+vRa5l3Xfr3idREkpW4UdcMP30bUx4JiUxwAIatB
	 st2WZZPmprA8ubYt1Wt+DgL3CvXs6bq97qyHKJ3PoYe3GISEzkEHImN+O8wfoohF2UKkI
	 9AWzqc7IUr24J6jZcJQ6iKOt0EOKJgeH4SqG5vNphbopKJepRP7vKcrWeeRt9tL3Vr8HB
	 h5rISdd6OtDtXcr4l0mwqe7SDXXZLx0C00vgwbHZhuNb90IM4T2zWaYK7WKSCcdnRyHAZ
	 GDRutgt8bJijqsAiEgANg0jVPK5To02YZ8nSaclgd4Ri9U4PfQ9spKflPyQanNpsVHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
	b=sRcHyLPcIKTz7C9hajEpc8zc6L/uc7mR3kcUob+pYgtCixShdcY3sJL29OMZcHRx1q78
	 glXpDUPOiyghy2JTzEMfxQt8xvfjcQAMyLKbJ34mlbQB3lL5PYjWT9QiLo3AZgTxR9ukB
	 H0XoBr/pOFL08SIiKnmhmYU6opK2ESCsvR/Xxyxnm0tT8WQg/S2PlysO4V4+Jbl7o0amV
	 B0Wh0VudfBqRH1iIyCPdsABkBCVjLsflCenOwgHO48DHbt/g1wuVsfVCKBiznDdZ3jUQz
	 OLEX0djG0dnpcaIQsxcmJpEFXXUKCul1wpYtPUcFP9sQF1UyHbXNobsw7OgyxqPdcAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yhz9eeEG;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8A6606A32F
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 17:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8A6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Yhz9eeEG
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9495d543c42so328757485a.3
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 09:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796664979; x=1797269779; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
        b=Yhz9eeEGgIUMIzhb7x8S+CaV0vdCaHhbISpYp8XLMwc+PGJjFpZJA7cMAiRpsOvf6P
         1253LSsJoBR1ypWS7ipUKFpxRfpRGZwY0+dQzZK9NXK0rLOZuUZMCG0D0pICepTIh9W9
         wXMIAeY0PtYc3xHHSHBmVz8qvuuSM1Vpc4jL0ZLHt3sa61a9kUQE1MdNCsPM31HJjI0m
         G0XyhNPt+uMDgrnAaGI6cFBK/LOsg+lNyvR4RGOCbROw2/Mqpi4hmEfJjey0acqr5XuQ
         nNqdeCjvncJc/5zFCTDvfWQn2+8QDvccUxq2YPj55MbRCcq0fjmJ4io+2uCmq792QD3j
         owVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664979; x=1797269779;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=15hzb8niPEQD4Jh4K8qJvmkNBjHKccmFAEJCHX19FHE=;
        b=fEaqEMas59o72HHKTr5RbzK3u6byGB18iDQnTLsg1V8P+UvNTwFwnlwmUKYTRUIJ0N
         GkL/BLCB5gKJK9CLkGGQyyODahg+JpuXzRHpb4KTvoX4oskV0UGC3Be9zzSlLlTZIvJw
         /LPzGpm9jQV8HoUd7y6bl0CWbJ86bGLwI7UjGn2DJYdv5Tae6Ki5lkeKubn2lL47rrkL
         2XmwMGq3ZRgtE/QqaUxOzzH818CGXR+SN1I+EPEnG55XI/GZ1HjU0olp2GvXZbsc1jpv
         +jyvqD5fCWRSY/CRUxmUr4DljnPiRj75magxC5fKxQK8xXeNqS1lsKGrQ4aJZ8u/eU3P
         Q+Tg==
X-Forwarded-Encrypted: i=1; AL+hErFMaci4embM+8u4YD6l9A2knYywZID/K+XJWATwmBRteG8RSaFi24/QInj8GsdvZRHWcKsv8pgyvVdE@vger.kernel.org
X-Gm-Message-State: APuU4Z/p7t3BwyH4yzOMcJ7ZvB+lnxeTDBHUvNazfUQdMLyR+PhotEbi
	c8eab9dMGxGh3HXliksaZR81NOF/UiFHD6dYi0MgV5OZRfNPn9SEMYaanxZ8CfgmPdM=
X-Gm-Gg: AZFdTZdJvSE4yJ7+28dNhjmzu4g+FGNSnRm6DE77BSY9P2TKEcw6wNmfiJOMrHPXvjM
	77AUD6aCkNBL1V/YbnncWzc7B+nOuvfOOcs2V/VdJqawWm1WYpauUbDrhK2DdMRFrBXsU8z8a9/
	E+/gkw4TcMyMY9jxQe8foOEYnH5ywlaHXIEi8MXlKrwyPpFNqNczVPJWeiFCEBIUpVxFujoOKdm
	y6scssEFqJgdArxjc3P2rioVml0Umuglv1dji6CKOizunBqjS/s2F7LqA8kb99q2oxUU832+HJQ
	uTeXRZYG8Kw8CYGNzTEYhfHiJz/MUDEl+wYsBiuCVOyxUO4jLz2rtQZfo6xHYvvOhLqBVDVka8a
	0BinOBmCj/EPPCSy3M79MBguCwL/1B418C+wpJPbS6Ck1PCbeB3XPdPTG4uxfP6sC9AW7kNXDTm
	s2E2xa4f/tmJeuPIAMwiLh+dWnh3/RwUepdkQpESMClHcROQ+2aXvz99UKI8tOhO1bxu0fzGzbF
	saNAvgEStRaz1atoJoRsYqhwRtbvrl7C6J5fvPYOpSuGWr3P3fI6T2QRshTg/gVKHM2koI03W3i
	sleLokQLaIlOzuVX+aY3NhHqzubi/vQXqNGB3zsdRYaGU4syfHM4L26kO/zQRg762Q6JsxQnVMP
	Xxf8vpb4=
X-Received: by 2002:a05:620a:f06:b0:949:8aca:f44f with SMTP id af79cd13be357-94a8268d841mr1775245885a.4.1796664979145;
        Mon, 07 Dec 2026 09:36:19 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4cf03bsm975640685a.26.2026.12.07.09.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:36:18 -0800 (PST)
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
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Yury Norov <ynorov@nvidia.com>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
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
 Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <axbrjpKhfsZ--lQL@gremlin>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury> <axbrjpKhfsZ--lQL@gremlin>
Date: Mon, 07 Dec 2026 12:36:16 -0500
Message-Id: <179666497694.2841792.8004094931466633273.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 17:26 +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 07, 2026 at 11:12:10AM -0500, Yury Norov wrote:
> > Lorenzo asked if this change has visible userspace effect, so I
> > demonstrated that with the most obvious syscall. I'm sorry it's
> > not a hot path in your workload.
> 
> Just to clarify (my mail client highlights callouts like this...), I was
> asking Yury to actually mention the user-visible ABI changes here and
> explain why he's doing this change + how they were tested :)
> 
> Gregory, if you feel any of this is unreasonable do let me know! I will
> send you a nice HTML document with an apology in it ;)
> 

Set seems mostly fine, nodelist walks and operations can affect
allocator fastpath while things like hotplug events are holding
cpuset locks to update masks and such.

My initial spot of UAPI changes on syscalls and cgroups just has me
concerned there is more surface area subtly affected and I didn't
see any callouts for it specifically in the changelog so it makes me
think it's not well tested.

Might be good to test the linux-test-project uapi regression tests.

If those are good then it's probably fine.

-- 
~Gregory

