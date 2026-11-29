Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795926464;
	b=wZXIGsCnBDaf94H8+SlAPMaH8RvzBVx5E1bCRN55rmO4qbQostXO5jP7ZnsGOuJqWZ9k
	 D3y3vNQQZmDcTOI2pekAUIywjVbQA0+rcVOBxIgzvJhzA8AVD3DFUzMspLcc1LIzkz5Cj
	 rt9r6JixyJSaLpkn8USZJIu9qd1Y54/V+39HPkoWt+TmQWC+mC1EiJAgQbYpVy9rOzEMN
	 DiM6AyivKa4W4h5/n4AlN2WZhVS9Ng/iUW6NOxSmn94Net9rp+xEzs9xAWG/MDfWr0cgc
	 imqyX578to+EqsCIB9HUJgZEfbaFOTu3KwDUN+zdHaZCWWr7ecaxJJZRz2Cpt1ovpxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795926464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
	b=WhbK77+LXz/glOmjJ0kyHUlZtknsvcLNUhT9Bvd9X7gI0pRiiQY6niL9otyBcZok+fuD
	 Kj3XIlSABboylCc9+Q81bRd4PZQrSzeYcm7f1JAyX8h7saswTkBPFSCVJH+k9tjqi4Fu1
	 p/9j6M4GaK6tuVjF8IyPUgEyrpdF05ETq+sBj1ZIlDo/ScxYSpkFB/rh3UHE+1Fio/lE5
	 KGvBb8CCdzusfYVwef3rIVG66IdekqBxCQI7OD3JDh+0VMXSk/72CMFn4f4IuaHRGwoMO
	 R44Gjeti/Wej6yC6B9yZbu0NdkvFbwic7DPbLQAFL/fpf+x8ZUXBLFeCjon73l+EzGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iIYKhTEs;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7534C606A31C
	for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 04:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7534C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iIYKhTEs
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so12064747a12.0
        for <linux-mips@vger.kernel.org>; Sat, 28 Nov 2026 20:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1795926462; x=1796531262; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=iIYKhTEs80Y3V+gJt1NB21hV76/xZJVlyPITwlbR6Em464q8UhPqXV0rNa8bKLBoYv
         i901SYruDzdVj2MWqwprVbKFVqXA9/SbgvfD5GRTzzC3DTQjTqP7UE+XobuumLl45yXL
         AIMVIS7v37GFKesOUs/jIhl9IjVS0EQvvcb7M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795926462; x=1796531262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vwc9ylwkU+jYXo4AIKK4eBXUYl3jI/byQQbzMCUxBwI=;
        b=hXJ9IQM12gd2ytlxGYIrlROiy52oRtvHJBIctwNVjYOM2NueoUpA+70XlfrhsncooY
         5a0J6uOEEBuj7gQxYkkpvWfkhYRXBydL0O14fjfp1RvEAGa0SGTVKLWSIk41odVXwyVt
         iVAozy5fRSkkqgdSd4sC2Dcegenyoq1CgziJdHZybsD/86OZO6X+fj2QGMcuSvjZ5e4Y
         KgdQidl4QmUo6IWxDdFAEsliHYywrvIwdt1wNbrOs+uUYJfMy30oKJvd0JKsjfuDwN43
         baFECOXXvCezmusARi24omdR5/58sXMKOqZSPmR4YGBd439oqnTymb/XnDM8y4/7RjD/
         18UA==
X-Forwarded-Encrypted: i=1; AL+hErHS5TOeUcQpVtpBR34QSHxQNR6oJsY/fnS+wFnovEuYQOH58swGkaB5BpKAaZFnFY8SOuqbI3Ck0bPF@vger.kernel.org
X-Gm-Message-State: APuU4Z95HNlCVT8M5AgpmquNcKX4grBwQy6jFkALpu0/MrIJo5hRT0B7
	rV5cfi+Ny/OkfhNEr5fyPebC6cJ6AwW2xPhn2bBYw0aFCsW+35vmZ5hR8vyGM3l37x5NRIGfXWJ
	ZlIJDu3I=
X-Gm-Gg: AZFdTZeRBMSrIfL9DaMjWqUqy1M6DMhowXIFbQ5+nUpz/Dwbofn7wNXwrmkxjVAXLc/
	rJgFLRGgl+X1Epkvd5AvKiFD4+WyZd5OnSJLRPbN1nWWyXzip6Z/9EhStoEobLO626G57qx9n2H
	s0ZQAT+OEGYimIVJwMy5VVy6gD0JLlb/3YgHJ2OaXpQtaB2u9HMrrKLZiFQeYS0zK/gCECS64yR
	ZHB0xk26hIg2UM3Qp53k/rIBic8dXqAhYmOAB4NJHRTOpoqeEivqJDgM2UnAPnPn7qwZyNOAic+
	Y1s+BGRxiDZgOPL1lrCTd+GrMZutLvRuOt437TDIBR1Wbm2/M+jJjqMtdXO7iLTQ3xDUn9iCi+f
	iZrB7AlNIxDQtHUMhrnTtCALWahDPP2w8G6I+FFnedO6J9KfM6Fx5W4QrjzTvObFzLoMGyqhGl4
	Y//c9dvMio6QIBRd9ESsPmviewfUucG9+awiLzguDfyRuvZsEN8Lf3duGpIMs8RQ/hMy2MYauvz
	zQGIm+ajCgO2WCZNoWQwkBV+OOJUvtjJGR8ddgwWsXx8Wfc9O4kmaVr0m/CPUAaj6Qai0vTFPLv
	mwCjr/K/l5LCPcIVQpBiQP1IbnHk2ueYzTFbUTA+pgMt5kAVzBkCxWRkBW2APzznufFr3tilqIn
	TzYVf
X-Received: by 2002:a05:6402:c285:b0:6b4:21f6:ff48 with SMTP id 4fb4d7f45d1cf-6ba37c75f71mr14128196a12.3.1795926461682;
        Sat, 28 Nov 2026 20:27:41 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm12629732a12.25.2026.11.28.20.27.41
        for <linux-mips@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 20:27:41 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c51373ae637so554210766b.3
        for <linux-mips@vger.kernel.org>; Sat, 28 Nov 2026 20:27:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRM1TUSvthWSqvUJXhAcDhBrbHVkpealDkNEvMseb4v0hTovLqNalLzZftziqCkWzOIjoNxTIdaFqu@vger.kernel.org
X-Received: by 2002:a05:6402:ea9:b0:6bb:57f0:6912 with SMTP id
 4fb4d7f45d1cf-6bb57f06ee9mr7437147a12.41.1795926133205; Sat, 28 Nov 2026
 20:22:13 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127230128.111933-1-ynorov@nvidia.com> <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury> <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
In-Reply-To: <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 28 Nov 2026 20:21:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
X-Gm-Features: Aa3M54pM1vyMhwS-Ru4hoStPt4tsT8sVqtyni4KzyDf6TMpNajHzoL8nMtDqZ44
Message-ID: <CAHk-=wg-yRn_ZYHMnG1FrWKfoD5_W7v52Nz2jdAUUxxPgdvF7Q@mail.gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
	Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Yury Norov <yury.norov@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 20:20, Andrew Morton <akpm@linux-foundation.org> wrote:
>
> otoh, I'm sure our downstream have considered all this and have good
> reasons for these configurations

LOL. No, I think you're giving them much too much credit.

Their configurations and complete random noise. Some of them used to
just set CONFIG_MAXSMP or something like that.

             Linus
