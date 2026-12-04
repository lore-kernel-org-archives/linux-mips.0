Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355413;
	b=LzBkBr/KUY2YO/mVP1Dn/xh4fG+EzYWzZM0jmoUrXPbjh+Rmol4oDvh+D2gb7Lo/cVyN
	 QnSmljkXINwHJyIefscobSFSg9EbQj+h1gbCCIRGzJLyLDyV+8R6SoOKZIB9adqUn7jYQ
	 baUIBvThEKu9rMHsbty1y7da1CF9tH3FkTPbIyPzYejNYRa7JCFLleKjmBm16fNwTxgCi
	 ITzX4rT3lMJDwSx7IinbGlVuqS80adzRRTdCyOJVALV2cHWYYkLF+/lG85GCbEqyZbXgQ
	 EoQsH6BKxjphtzYEPXKprmoVbxYciSKHtX3maBWZkP0zBTUv8jZsAZk9tHH7bQPYZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6yLebVXJp/ePLhL0uuPU2fmdYrSuDfYSef8WY/aeNXE=;
	b=XE0xM304gmO7KZi7S3L/p00shtWP0FKl2LldHwftgsBvEDViOn9GwQoLtecNnnkGrHJr
	 VbISyrSI5XJa1M+xc1EaYiV5qRSxv99UIIrTZTY2xvQttv1wJXgSDtRcigZxdRm1TacHd
	 Y1QJpPaxHu+Ri2bd2pEFYu/bofCXpbXE6aluLQF+PaVMuCD+BONb66DJO5BHzL3BQgvYp
	 toS56nFyfPiuZCLmpcZsBCarOPOjtqgUncIAitNnVPOHh2xwS8OdLbF+CY+Wd18xU8/Gj
	 //DK8z/cKluulR+0XK3F+TUH/+Xb1ZfPjuSmkOumg8aZbDaKUuCvGrF8saVmeOP+bmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA28B606A685
	for <linux-mips@vger.kernel.org>; Fri,  4 Dec 2026 03:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA28B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94960131b30so40020585a.0
        for <linux-mips@vger.kernel.org>; Thu, 03 Dec 2026 19:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796355407; x=1796960207; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6yLebVXJp/ePLhL0uuPU2fmdYrSuDfYSef8WY/aeNXE=;
        b=m13MSw3uXDlyZRuJYpmDlap8AOOzu1SvH7kSFsUzdFg/klrgA9abskZp1+P4nDPZUk
         OVYTx7xr++NKc+j9xWuR/iKkTLdKEPtmSuHEpU97+eEXr/68GaUjh9f9oIaJYGwtV8Kg
         2xDpCTlrsdwmPHO3Hcphy8ZG6UN3Fy49TaH98NIRGEqHTSH1TCxQX7ydBJdEfwyP7W0I
         3rXPP38/bQaxOJ2YMNjhu9fOibT8BPbcKpBHQV2WO0ZcpPSQWzsvhUwDCzOvmPxcI2lq
         4WSo3MS7lX21q4seS/u+ZHRr+hoqoOnlnNwYMFYJahx88Utj26QHez+2fVfNR51KnyZv
         W3Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796355407; x=1796960207;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yLebVXJp/ePLhL0uuPU2fmdYrSuDfYSef8WY/aeNXE=;
        b=A1UrLN0E+KPpqGQaIHe5k1CbnO01GI/XrQu35CNijUkeHCussnYFdxlaSVKNuEcFwX
         q2nKBS8IssfIV9PJpcCCPr0XXFGH8hCXM1/nCOUo+kc3WLMavFRZP0A6i2JCu/AfFnuU
         JBjOfeodFsY8Peu1Mboxqlv5l8UhC6MpjtvVv80zDGODXZ3vfQat7IwErFdyR+bLTC0f
         zFiEfkHFyhI6rQyINJ5HlFVZmHcCErTdQ9mMhFUqWEN3Qj0yeTedDlc+8MsjPwBYvI0+
         9HHZSvwoy6tBRInXg5EnpukURRpTXaQMGjFQFeJlyU+wJ31BTBmTFp7Cq95VglFwXQKH
         71FA==
X-Forwarded-Encrypted: i=1; AL+hErFjx0a/TW32PgFkt58vfDie6GdhDhCY8NYsJNZ+pI9u3g7FD5XeF72tafd2WLiF7s8o0Dpbh9QJ6sRc@vger.kernel.org
X-Gm-Message-State: APuU4Z+LhQOtukZ4XOQKKQ9pNEf4ogdj3mfbp01chiY5fjkHRtKw4dDR
	CuJ0tpkMzqs2GOvak/yZkcfn2zvyzQRjcC90MFoeig/PFXLJzeFR0Hn4Ns7LxjtZzkI=
X-Gm-Gg: AZFdTZecXokmAfgRmCk01JoREU3q6RNDa+MbUGqwAC/UrUyGk+DqWTtAME9KnjmrCx/
	WkmSLw6TtOiCmS/Pk3epmg8o0I71kYRCQ1riO0RVe2+zTCZMMy+C4JYHxk0iOynRxxMGC2M7FRs
	pU5JJkJp3JlCBLkIo07gZiJI83ZZ4TmgUFFM8sHLwGssFytBxjPvJtoMlvq0+kU3blL/BQlSr8N
	JwBZb14Z3C22BEKDuXp66zWldc/BI6jf4jzmKwUDaoJcVpy5PDeReSRP8MXeRFh8IoIJkt8zEP9
	VsJvRm/L7f3Wi4l6o/E1FeLQXgdnakIKPxFRfe00djYTWgTAelWQGq4nyY6WU0qUVoOarDoZveu
	xu//7dagyCDFKQugY834uzPmorRpE37YD2CTJMAKZgk0cDLVVTOTrONKljhH1KzDD3svcyTHaTG
	9e2Sjt7yTAQE0+H8D0dCdmKiNli+WC+n4nyBFcLiJP2VF/8P9r2felcFpQE+jN2dSGz999aV/Jb
	aeyObDw2UcPm6jBEJREqS+LB4TYx/EGXFYsRU01i16I8GCRSt1e+bnP55gnf5YKPtPy3t+fRCfW
	7GlJBDUFp/4mmz1+Hbtu7kgF32FaAMKloy65FviOXOWPTMsCXHHlRuZxa04x7ynfIvg3uyVoczm
	ppZEU6OQ=
X-Received: by 2002:a05:620a:4889:b0:93c:a191:88fe with SMTP id af79cd13be357-94a82690380mr117680885a.8.1796355406678;
        Thu, 03 Dec 2026 19:36:46 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5166c5sm131422285a.37.2026.12.03.19.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:36:46 -0800 (PST)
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
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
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
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <aw9f3BAkEtF3-4TF@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
 <179606877701.412063.14508847057119050581.b4-reply@b4>
 <aw9f3BAkEtF3-4TF@yury>
Date: Thu, 03 Dec 2026 22:36:45 -0500
Message-Id: <179635540504.2841792.2005044088717378533.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 19:01 -0500, Yury Norov wrote:
> > This breaks cpuset.mems :
> > 
> > 2 node host - {0,1}
> > 
> > echo 0-3:1/4 > cpuset.mems 
> > before: succeeds - result: {0}
> > now: ERANGE
> 
> Here user explicitly refers non-existing nodes 2 and 3. So, as for the
> patch #3, it's unclear, do we erroneously accept the invalid input? 
>

You assume they're non-existing.  They're not presently hotplugged.

cpuset.mems can contain valid but empty nodes, and this is allowed.

> Any example with explicit boundaries is vulnerable. The above 0-3:1/4
> would work fine for 2-node machine with MAX_NUMNODES == 1024. But if I
> will recompile my kernel with MAX_NUMNODES == 2, it will return ERANGE.
> It already happens on master, and nobody complains. 
> 
> > echo 0-1:1/_ > cpuset.mems
> > before: succeeds - result: {0}
> > now: {0,1}
> 
> Did you mean 0-1:1/N? 
> 
> I'm one of those who invented that N notation, and I'm pretty
> confident that "2 nodes and 0-1:1/N" simply means all node".
>

Before the patch, cpuset.mems parsed range endpoints against
MAX_NUMNODES, then checked which nodes the pattern actually selected.

After the patch, it rejects anything in [nr_node_ids, MAX_NUMNODES)
before applying the pattern.

For example MAX_NUMNODES=1024 and nr_node_ids=2, 0-3:1/4 used to succeed
and selected only {0}.  Now it fails with ERANGE because the endpoint on
the range is 3.

Maybe we want that, maybe we don't.  We should be open about the change.

Another scan, this can also affect the tmpfs mpol= mount option.

At the very least, please note this in the changelog and make it
obvious. I will likely test this all a bit further.

> I asked AI to find an example of using N in the group part of nodelist
> description, and it found nothing deployed. I asked to check all distros
> and major apps that would immediately observe this switch to runtime
> nr_node_ids, and it found nothing again.
>

"clanker says this breaks nothing in distro code" is not good evidence
because we don't know else is using these interfaces.

It's good data, but not itself an argument to go forcefully changing the
ABI without discussion.

I'm otherwise ok with the overall direction of this, I just don't want
to overlook these rough edges.

-- 
~Gregory

