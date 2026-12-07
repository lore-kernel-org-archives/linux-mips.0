Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664273;
	b=GkvtG5Q217UxPJwRVA7I1b4/wPi2DlgubPJMrp/x5SboUwOK+BO6zeBhIr2w1vtsThf6
	 UT/yG3XtnwxQKM2JRlaqJAoa98CrHldafpkOeWiLPm83Uh/NWIL/YrtBnWbgyM2T/2xdy
	 FmYFDNDYzZY0BTVCLtO/+gt+bZWuiRbvgaOivM5jU5l9cp4TjZGhT5sF28R+Atql3c7pH
	 MIDOiNQRYlxyskD3C8/4NJZ1/3bDmshUVpVDJf1VqIu56yTdidCoTuNEqLNtgnbQyaq2v
	 SgvbwQNLPni1juKWdq6U49LqChOP57w8EyGQI+4Df10RBEYSLV1PreVr/5H51oRw16A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
	b=JlcZwGjKnjDekH13SxQhnq97m3zdrCYf1Lhz05fS7BwxaL9w+mHCW9DekNL9XyoZh6rM
	 3hzBBZ35PBjvLu4QdNOF5KOFb0llfuwqFI6ZZ40q+1Hf9BjdaNRy+tS4W570T/iEqTqCd
	 sPje+LQYOxNJV6k2d8eh8zsvAdmZulonFfafuZGoJap5j9ID32y6xMebG1vcQoOS6r1DU
	 sXbqQbqtT6A/5ddt99c18gwYT5eE1hBhbPR7KQrZpV6qwkb9Na81gPLWNHyhLHsDrO8Si
	 DfcaNmsXZqrmeIN3w9P9or4SaQyMDLu7midOdUz09kXPXgtnDx2Oul+CFMfbA5uEbiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uwKEx7Z+;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEA7606A324
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 17:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEA7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=uwKEx7Z+
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55b8cd4e2abso35401191cf.1
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 09:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796664272; x=1797269072; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=uwKEx7Z+o29TuGVSSWd7irQZ9sg8M6q3vQBtVc55JjtIJRG+TRNo/SC0K33GHEFG+3
         uEtgjS8r6eWr1Pj9aY1spWkz+IafbJlMYYfb85+MpOvwittJ4u1s9gNQUSUcp+kCAmTe
         qIG+dSbku0+XawEZgYjbVO6Tt5dA+heBiAXl0VZnfJFgBK+5YemUa+kyBVBL/9KWfkpf
         RUxfOc4N9fVSn7aRv9s9a2poYud7BCue2lmU1uTKYZt8ipm3NLJdP0q+ysCU+8yKQfOb
         cGW5VNjaT2Cpz9EQx8AvzQNiNx/zV+mUQYcViRsTUxqUDrj/aNSfSXKLASmW3rdCQXrk
         RYeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664272; x=1797269072;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=2j5Pe2St3aT3wNVHPOzQtvFH+rbuF74EvcjCaRXKE+fm91+iO3+Lgpmk9KBmwYls6J
         SCyBqQ0kUKAlgPXigttLrmdBK9+EsZAjuNWxD0a46F804JRf5+sOIj8Us2HDNLjRfCTA
         04+/KPeO4JI2S2MHreDZidKMpDPa6uNQHsTHudDxMEmUrdElruBek8uEqB7o/2HzQpUa
         KK2wj0FCiLcfkMcANmkHp/tPROxBbT36L9VlwhN7vPNEa4BxfKCm0xQeV85dU8x4rvoC
         wN2/Dp8NAYsHJWXcgLqjgip/k+ZYXKTSLIsQIeke3C1xZKS/ntg/CvakdLRyjRGvB/Ju
         E+ig==
X-Forwarded-Encrypted: i=1; AL+hErHWmYjRxhmaJanVfp7wrsxWH66mtQKyHRZg5GMg035T5CNY3eXjRBQXBft1ceoxKvSm+3JHje7dcWuy@vger.kernel.org
X-Gm-Message-State: APuU4Z9rdWCQpIo9BWQ3uOntc5gLU2lIMfqaRaoeJ+EIeaEsl1/KQYjp
	GxNKneJRQ0cZJgEqv2ISlIFwUPR/rGeGIBVGCDYBzr/5JUgzsHoaGZnhTrmalkIrUCE=
X-Gm-Gg: AZFdTZfEyZAaSu3YFhEWMJDIEk360VyhLJEH3MJIyg0AVEnpA40Tjnr+m77nQ+GdYmV
	KoNcWVugx8V2ABVoAW5Yfhas4Tv78iHbz28rQPu5kkoAp3n9buVlIPQ+lYrhQLL/B208G5PaDH5
	t+sEvONvFr7vrZCZyIRKhMMC/fmeEMgMizYgwq5aIq+4qLrSIxVPXxPkGlm1ao7Wp3Mtj0FIiZW
	bO9QFKrphjwBk2tYs9KpvYia/+2VTyfdqcqMrpgsHK5jTkyij17eqiGaodv2AvOPIEPQXuoDkyg
	xIw9yImr+mNGy37aExx5C6epCfOhtMVqSKa3FVn57H+POolhyuScYYyrz7cOfUIsholt6PPXEw6
	w3x1wO7PXUqw7YDAE+QFejBvuNt3fuQU+BXIJJs5SX8wtwLg12/uhjVxO+xqj9a7uY52epkAJGg
	Xn7S55Nc7StdxvEDwuI73q2TLdWIyoy/jrrgV36uS/pyH4T+fkQaixEZmf0UILytL9CI4jz59qs
	780sBgA4TEeh3wqKLFyQjRUDTs4cGb3+o6ZdoTO1NcEawlM2r02aNxlT1KD5SYoX8ChZC9OnFNz
	bd96xQnfqGJ5lo5f+89tlk867jgTSd4Y+LtbO8eqgldKYr8hlFkXqSEaHIStpRoFFtvQySXohZf
	vMtiGdJHI
X-Received: by 2002:a05:622a:4017:b0:536:5696:165e with SMTP id d75a77b69052e-55e384a3896mr169053781cf.2.1796664271440;
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm96458761cf.4.2026.12.07.09.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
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
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <axbL5UqJuopSuMZ1@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury>
Date: Mon, 07 Dec 2026 12:24:29 -0500
Message-Id: <179666426957.2841792.12489590114591138616.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-07 11:12 -0500, Yury Norov wrote:
> On Fri, Dec 04, 2026 at 12:53:03PM -0500, Gregory Price (Meta) wrote:
> 
> > if so, calling set_mempolicy() is not particularly hot-path behavior so
> > this isn't really useful data.
> 
> Lorenzo asked if this change has visible userspace effect, so I
> demonstrated that with the most obvious syscall. I'm sorry it's
> not a hot path in your workload.
> 

set_mempolicy and mbind are not hotpath in any reasonable workload.

generally people aren't changing mempolicies at incredible speed,
and if they are they're likely migrating memory around and that's
the primary overhead.

Patch 5 has a lot of runtime hotpath changes but they were using
MAX_NUMNODES as a terminator which was likely being returned by
helper functions when nr_node_ids was already reached anyway.

the answer can be "mostly there's no real observable change", and
that's fine.  However:

> Nodemask_and() measures like this:
> 
>  Configuration  Unpatched        Patched 
>  1 CPU, 1 node  0.2567 ± 0.0043  0.2580 ± 0.0046
>  MAXSMP         3.4804 ± 0.0408  1.0016 ± 0.0073
> 
> Now you see, the patched kernel uses runtime nr_node_ids, which is 1
> vs MAX_NUMNODES, which is 1024, and it makes nodemask_and() 3.5x faster.

Seems great.  I imagine there are some hotpath uses of the ops that
will benefit.

Don't see a reason not to go take this as long as the uapi pieces
are dealt with.

> In the HTML attached, you'll find more data points for different
> NR_CPUS and MAX_NUMNODES combinations. The overall conclusion is:
> switching to runtime number of nodes would accelerate most nodemask
> ops 3-4 times with this series, and switching to the sane configs
> would save another 4x.

There is no HTML attached and I don't open attachments from the list.

-- 
~Gregory

