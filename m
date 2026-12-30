Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798670168;
	b=Dh9SvBOzpArEG2MCVt4Vtyet6+PNxkBdpvjdTOrMYAMKxxbhxU6AsJQuOfUDCL2R7REW
	 lMQ+TYSyea2xVDDRp3I4NmJ1CG7M8YqtH1XILIXvhhPaJBKIXd9VIM07WDkwn5ob0mFRl
	 BKJ1K72yRFRlUAPQGZNvIILV8ru9dc5CuV+r3FF3OhVL2JsQpoIw1rRS/BfLHgDGvggvq
	 Oi4c5XIlqvYab9uIPfLWXL5rv+69g+9xWO5BJ8hILu2aqFJ6KoPvoVpRyZOu1WUZxAC2c
	 P9DS24WsD/9s45i2qGcuPvipAJCiFt0Ng3ioKlw9LJ6WYm3mlm6I+ypvk7L4/n7bbQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=LIpyElmGDXWVej84gCV8VWnSlI1RSkk9PA8O15e0VGI=;
	b=ScXCHfejTVBQ0DARYbSCmVHPowfa6UNJ1EjpJsdaGV5rygBuHMWmAewMF+Vwxke+GkFA
	 9ZWYcIMSl3JT+CH3/R8kwCz3LjFjkEua57ebidGZD23UZ3j3G5QQ4FNnewfwtgd3uMzu7
	 ri8wgUzIRwdKWrhR39/mb3fo7y7+3/vlnIbYW/GWrjLo6Ap7983onywNTWfJ7dYSXUora
	 3bc2MHu5UVwS5uqaEQLHSf2YytL1Ba27Njf0ObgZ9X2ohhBcDQTUAFoEdz9Acd4V76jTK
	 jGoEFBUqZYfFLDJEoZ1B4a0FDgHaxKwSoATnbRFvwoAqm+ovx/sQ9+N7Q3hZKrrekGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DBhlCeRW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E80606A31F
	for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 22:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19E80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DBhlCeRW
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68093fbb824so5028555d50.3
        for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 14:36:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798670167; cv=none;
        d=google.com; s=arc-20260327;
        b=VO9Q9vFZDo/kTGU61lwb+CTppjxFEIjCsqKCY24CKYo/KhiUk3Dr3zLs1P/2Cltm7j
         zNbwA9o4VtF7hG7AEqKc9BEm5V3A2HHsCw1s4WMZ0h0pgOqH1iBSTZgtZ13PzOWnx/et
         66vEl6md0q91oG0jh+u3wz8hLGRSyOYTmS3+1GV3ftsaZwk8mBW1HebNJAXFRSe1jVXi
         rvvnV/ouuCwqVDEI9oAet8pDYQdKxrNAU+Tc+kyPPWbg6+YtMbZhsBvFpZnCzjNPAAkK
         5uAx/3sVR7cw540qRrCZ3UjmcxmZN9w/A7x/HnxkkNnnOhUvqssyWqF+Ju35bJl1j5j+
         U2Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LIpyElmGDXWVej84gCV8VWnSlI1RSkk9PA8O15e0VGI=;
        fh=FVeWiHqHMXCremALWz+H7XjWJlm12HojCLUjUhXSXj8=;
        b=Z8cs3fuPow5iMztD3BLpZ+oQJByrzgVKq3s3sXxkTD4iuVKBQUcwuAnhYnj8olHz83
         FLIlD8z7juK0w3KK4Dn+8XrJ6Vx/hVWMPcweYy8UA+M/cIfGrSJWk5YFX3Jtzn0y2IIS
         t/gzhpVl4c6mTns0ALw2qm2bs6ql+BpS+Drj5/wXIrlDiVrVCVeqKHbb/fqBcOaF3I8n
         cCaVH5nmar5SLJUvth+w6PNj6x26dleFsfl9RSS4dsXGfVA0EAuBhQPLktxDIrY1aGNb
         NA2tqlW//L5Trsuy0rofp4f1TGDRgd5UnBGoNcowsolAyNfVHY4T9GBGFcEdPcXKftP9
         o2qQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798670167; x=1799274967; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LIpyElmGDXWVej84gCV8VWnSlI1RSkk9PA8O15e0VGI=;
        b=DBhlCeRWmVFftjj52VJpAEIzfxlDGeDX7q6EuVYdc1T2tQ0b9ftBz8ieCJOoAwpfKI
         ZOwOa6iRfop6XTdwrU0jNldgQt8V7EWi7LMFyH2t9JHFAhn/cNHwR0WGIUwaGBI4wWjh
         ZK9Mg4OysW0w3eAIIxtmlhzGOYEEQzq2M43eGyNw5V2RR3BLqhLnZDPudiL+r1DzzSoV
         jFAgstRbWh7aG4VTAkOzFLa2k/f0SNGksBEgvyCyn4EaKBmGYdSv7E0AoDS8zmWTvPAO
         a5zy8Xo32Qn9sbc4EIS+LNzYM+d72Bcevdz0LhtCw985JoBR5y0NjbIy/77A2rv2pvX6
         OorA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670167; x=1799274967;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LIpyElmGDXWVej84gCV8VWnSlI1RSkk9PA8O15e0VGI=;
        b=IOLfO9doc+PXq8ABuAS1YjJkg7GkUVEDrOPrCRAkD+Fs2N0nR/NzjuaACTU35+Vyu6
         hn/jd0ck6lJeixRxgI6SGk4Zn1pXm3V8eONlvtgbBuZm8j26p+NqSTr1C8Ge3O5nZ2V5
         mrCnFZy/LU1xTYrQqaowp/r6fUcKg05bO8opnSBCzVbZnhNP1gh9RAHV9vX/g1bHejxq
         kdAAiEgkdIMBZuEGTOExWtjkgA4oKLodTw25pGYVZyGMbx+sSy1hr9/2w/+JLWVgNZ5b
         QXAi3nNQKFLMtJhNXFslDkb5JE03/LCunoxRIgUr2wwR4XdlG8HmDJv14DCYzm0N/oX7
         h0YA==
X-Gm-Message-State: AB4q+uFPVTRw0x+6uxqMESp86/biM1xlcKTuYgy2rqD5lQaMhzPgQpSn
	CqYyzC6fwFmpzVRA6I5TQ+4rAraGCjRWOzZ5rb6cn5cVutFwcc0/gjoqEEct1YwUrrrRfvMMVV/
	ESI31Sds+IqnQiE4e0M9dCCd8g/GjqKg=
X-Gm-Gg: AZFdTZflXnoQtIg0TKWt9QV6BFKefyonv4V0GXCViSyMv8UYvn8RLQBYT/ZddVSDWyE
	HQyE+NTksCvSMmUI5KuhyPN+wh9Za2YKfMZ7bByn6B2KRdxo35Rz8Y4h+BzFtKDC20fQd1dfpUi
	ICYFQbCNKtF1ggyucLQxhqwZL1zSbXzoY9iqOTvaLzb22ITKS8Zta7C0nwolTDkzeiS6YeLlMeu
	1KVdLhUnOkUTIDOIrMttToot0nQ8AQdD8541D1UmOoBRwumAe38cu8v6A/2egoEUWiiKYmNGucG
	HpRnWy3CNJDPHKfwJYTH4Eh6TtJ3BiwWpbvkdRUrfg8Y7t/UMeg1i2p7B9dXDJ3r48Vu0jX+U9i
	P9bkR18dslvKpRKnppLshC8eABpGlEF1pjTfnrWIlSt+X2+wWzhaK6sCvqJwv0o0aJ4jHppZLAr
	qnwP4rwnPGJ7d6/Mm4PVzwPoR7HkKUShy0HKs9TgptX7LkzQTb0B/lGpGAMK09azlNM3QGMz6W6
	DYr70Nj2jZBbRGYBdkzHrLhPaiLkLfVos7Z+poJ0mrGH4SJDM7R6tDwMWuLofAS
X-Received: by 2002:a05:690e:4845:b0:682:2754:3b60 with SMTP id
 956f58d0204a3-68227543f46mr2906109d50.20.1798670167075; Wed, 30 Dec 2026
 14:36:07 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-mt7620-restart-draft-20261208-v1-1-bab2a3112913@gmail.com>
In-Reply-To: <20261210-mt7620-restart-draft-20261208-v1-1-bab2a3112913@gmail.com>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 30 Dec 2026 23:35:54 +0100
X-Gm-Features: Aa3M54riHc3nSmMMr-xkSZvLrPiq4rosk1loG6in9OH-XfC0rtTymDpq7VAIcmg
Message-ID: <CAKb52UTx-3_CA9sjvPJQ01H4VeWzXnXX94gM4=XmxWin+-Y4qA@mail.gmail.com>
Subject: Re: [PATCH] MIPS: ralink: reset MT7620 network blocks on restart
To: john@phrozen.org, sergio.paracuellos@gmail.com, tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please drop this patch. I can no longer reproduce the failure it was
written for, so I cannot justify the change.

The stuck TX ring was seen in July on a D-Link DWR-921 (MT7620N ver 2
ECO 6) that booted with the vendor JBOOT loader. That board now runs
U-Boot and I have no other board with JBOOT.

With U-Boot, the same board passed 130 warm restarts under traffic
without the patch, 40 of them with a kernel build from July, and 20
with the patch. A WE826-T2 (MT7620A ver 2 ECO 6, also U-Boot) passed
20 without and 20 with the patch. There was no difference between
patched and unpatched kernels on either board.

So the changelog claims more than I can show: I do not know why PDMA
stalled, whether the boot loader was involved, or which of the three
reset bits matter.

I will come back with a proper analysis if the failure shows up again.

Sorry for the noise.
