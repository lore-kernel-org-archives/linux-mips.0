Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406790;
	b=KlCP2xqfN8VFJFUEJsC3OTAoS0x3nL62s9JA0y9b0znUnNl+ex9Sd/pjUEtuwPjV90Yz
	 rkExEG7GXo/zqzpUNVgA+lXYthKaNDqufr5S2nYLCBzZEFDuJgVFK43tyUiZkSGlS2J/D
	 Qq3EAPoI0X1JuaCDbx1cx0dQ6UjqDvDcWsxz/H95FFwRx1z1QmAnbDou4QRcgi2My0WVz
	 mIrGH3CahTVWFwJ8AXIOf4IWLFER8tRIyTsON+QqqEhk+DCqFN94/B/Hs+fM25lLPKUKK
	 3zPSO8BkNsPbNdaIQAUOAjUx0UPRm2AzrG/JpciAAQ2XkpcrDVZCvZAISLgBH5UnCbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
	b=Tsm3nIMKuceARjjiO8vppNas+vynZKB41mgXsaqpmjrEnjOleBrbVIjYdhLCaP+ajSBF
	 InTx10EKon//1WQpce0SdOPr5diKzTMaCvd6jNVxYf1wb8qx5tG2VIBIu44mUShxI09VH
	 jPnquscI0SDB6IBApY25J+s4s87gpWCQv1aIAGKmA3E303EyvhoEQdNuid6yQus3ooIDG
	 JjaVbDpjU0n9b55F4sFmBysfUsKndvcUHVweRAHjALAjC9dXJh1+L1O4+NZamSi0hNQpI
	 /9vKUsjOwJk7XklEdpKx8pp/gtN346XislfSyV90lJx7G8CGQuNrOcs0H3Uag7awdWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b="D/gdCxwf";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6484D606A322
	for <linux-mips@vger.kernel.org>; Fri,  4 Dec 2026 17:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6484D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=D/gdCxwf
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91c1f548f87so14861376d6.2
        for <linux-mips@vger.kernel.org>; Fri, 04 Dec 2026 09:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796406789; x=1797011589; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=D/gdCxwfQt1nm1pLaG+lThpd8BO5yvXQ3B7IpqhyL8IhqLW7SB+ttoad4s0bWIXx7W
         fw8boH04FM/y16SaCSlmLFNHbOjM3LjgjmrAgSR2/fzIQpUe+pHVu5hYUb3lVhBgOiWn
         7rWXy+MxJ9xuDUX1ipY6OZFQJKA8/x/63q6AU2yqhlhI6Yt2StF0KVZulxj+1spUV/8T
         TFs29eN6PRiPN+CCLwhmu8Le4nT7qO6y5OYvhUYWPjB9HpDbAS9eu1c/BcA6ys9FzAYu
         R9D1hxp2FYESk+h2s5q9aDlzNDDKFpJxaXnHC2+AQhEDBAtwmpW+0qPoFY3/IonAzlOU
         C+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406789; x=1797011589;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgs/qu8ZstMjyLayqzPBi0Lx5tX1SbNcrnjwYcYcAT0=;
        b=q5Y5qwmLqXNh/bBZM0k7I3TvrtDuGk7qos8Eips0j+ZszdYYFsR6R6T8jRMX967Ikg
         TZDxWHJqxhcf0EHfLDj9XQG8psP+GREUqQTUe1mNOI5thugtzma/OzIXHWBbSTSpfUOL
         mwDAklmmzaDXo5UeHaOFtWUoHC1Wzdo7XT/is2YjVXRV3TqT6ptyrnJHjK0ZQqjHQeKY
         bFVtQsOgoVNDkCHddsO79KXdZcBnLzlKNN6SDyx8HAnY48Ub3pnmZnVNcjc/YcZDLssV
         aaWzmENBdBC23hp16xJfSw659UHErgGT/KH7sfFga9l7wR2247oWeK/BUEhKcM+WgOow
         M1Kw==
X-Forwarded-Encrypted: i=1; AL+hErHBiwYH645ECeslkkWXhcXovjfj3SXk+G8YkT3+dOdWnpnYPQ8CYqucPMomTllwdaqRpi8Lkm/3Woc3@vger.kernel.org
X-Gm-Message-State: AB4q+uH7G8Q0mzX/UdKGY2gKo2WOS4XvaOZyB+YUQBt6btYd4NWph67F
	nIFKHd2UeQ6d/yXGhjqzdrZ3zh+HrFN03E32PxTxc9hK1T3sYytZ6U9w9AE8bDN28jg=
X-Gm-Gg: AZFdTZfdzfVTF0LiT2sYSu+NgJbeBsgxJVKm5szwQJ/gadoI4klnxtb12Xr8CmHblhH
	L7axi0srwCOPXaNNzwNcnlDhwOtYPydRwqkb7N1zUjsbKD8lttkqxmR05lG7BG4V7rjYQOsu0Ec
	FUQCDGcJIZst3HIv6elitMQX9xfkH/mJDtQXOYcsWNF+mIbXR07nI44CM5Lyxxn24W/FZ7RFjxv
	8V0a5BTeS6MMGEp808lx/7xdl4JOuCXcRkWpn+MWN+nqZxGTqQqIkKVBtQlfvcwGIbz5yAlnARC
	WRVq/W2XdUlON+DatmynVLOHHfU0jTlD2mSCDQhNg6PK3zhSIqZzcKKOWMQEaGGAfMQ1Cl/of5F
	RwiY/k+b4n4xGp9jaMVWLIpFpE9Kn8YnvM9rMaL3NgQrMlr/kLv9xuYayQ/rM5fDcqF90MAvaOQ
	9qukvmVI6y1eQ/liwu+d7lJZ/QP2VtRpdskBnhdo9suwVG0eNo2YHT55LoVn8cYYOHn+GmLWOhU
	w9BNsOPS51ox8PKF9ewejMkKLdcVdlireOmpvMgiQfVZkTcz4dk1d3oApv5lJ/G6NY1b+MA0/gA
	VNkuYYPc3J9I9WLleuEENlt8k6PIzgZIq2sxmYgPk7AGavKoGyXDxpyD7darF2AjotvzzeAQjea
	duyE3Z+M=
X-Received: by 2002:a05:6214:2b81:b0:921:1ac1:34e2 with SMTP id 6a1803df08f44-921e269d0e2mr46847126d6.24.1796406789293;
        Fri, 04 Dec 2026 09:53:09 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05627efsm27335736d6.15.2026.12.04.09.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:53:08 -0800 (PST)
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
To: Yury Norov <ynorov@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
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
In-Reply-To: <aw8XThqaTZg_yJWR@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
Date: Fri, 04 Dec 2026 12:53:03 -0500
Message-Id: <179640678376.2841792.12783333256826172134.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 13:52 -0500, Yury Norov wrote:
> 
> set_mempolicy(MPOL_BIND) is 5% faster with this series for MAXSMP.
> 

just for additional context, you're saying calling the set_mempolicy()
syscall is 5% faster, or some other operation associated with the bind
after it's put in place?

if so, calling set_mempolicy() is not particularly hot-path behavior so
this isn't really useful data.

> Performance: MAXSMP vs 1 cpu x 1 node
> 
> Baseline:
>  - cpumasks basic ops are 3-10x slower;
>  - nodemask basic ops are 10-32x slower;
> 
> This series:
> 
>  - cpumasks basic ops are 3-10x slower;
>  - nodemasks basic ops are 3-10x slower;
> 
> Before/after:
>  - cpumasks: no significant change;
>  - nodemasks: 70-75% faster;

This data is confusing.

Baseline vs This Series are both slower? slower than what?

How can the baseline be slower?

Before/after what?  The series?

Please help me understand.

-- 
~Gregory

