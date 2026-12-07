Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633971;
	b=NCWseoGtdUqBeQ+4/pGRag1DzSHvWnvAzROWa2OC8AdBZi3zEe8m8GAsByXcLLgP+odQ
	 bk2+JnZCnnHolcUFeK7HZejKW/gvRzAYO9LDLf2StOzs0xcjBCRCzr70EMdfqnsgNv4Yf
	 3lSJDUyDJbTZSF1JXyEd/QxyWxEK9JEurqFyQ8/7PIZWCr16AC4AHomTATObgse3Gs3Uh
	 ODWOpTxdZT/u/kAOcxPjs6dxV5/j/01nUfRflG3viD7uW1Rd18L+Z6ynkKh3mhcBIuZrN
	 Y3evaicp4JUUBgTqgOZMYfGX9XxtmbAe1z8754KNRitm6gJzDsilYHzU6PUww01t1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pIYZJKDytRd1swlWGfb4+FjROj1PxicrK5UFh6Fi13Q=;
	b=4xnju1tCcGK9Sbr5XKR3yEFoZp/aO6//j9KYjam7m3bOP2cCoGiPY2kz27almG0cfLac
	 gGyGLfYhYlKlZ9hilVG2qmBojEiiY1RPj1I9tvgAPfDo0cp60QFno4PfqjS6aEoKFYHX3
	 w8gdRMSCCODe/8RX/nMuf8HO6CWVhdk3+9hd7hSAGftp95YCvqiTGQhq3qMCA7XTN5N0K
	 YKeYoi+nejqxDou1QsMIAunDLGZrRExSRJjkm/sXkCslIii11pxwS1SNd1iAFdmVkKA7t
	 x1NmIxpkQZk0bOwcN1I+OTnFdsG0jD5wXf/k7gzQSR/WX+T/pR1yAUn+VC/WwXAVHRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcTAzNSA;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1F2606A31D
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 08:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcTAzNSA
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1929843a91.1
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 00:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633970; x=1797238770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pIYZJKDytRd1swlWGfb4+FjROj1PxicrK5UFh6Fi13Q=;
        b=UcTAzNSAtz6lCkLI5qjQ39DYJIOASlnJy5ZnKio80lw6qNxSKgS0XwIza4FZQs/Sku
         eMnL6TDv/Lhp1AryvYp+rnN3Fko9IfOOrsh9b+B/iPcNYde4OltUkv1v+kmjNgX8RbKG
         dgaplUWD5RUxMVgcNhw16OceVjk/f8TRKz1r+1+gInjz1IWqtoFLLrz85Of2Sd4rEo5m
         GcsCPi08FAARnXHVWq+x391UFsWemWfkOXeLre2jDLo56A3l16LtEq+SoHwLLd/gKU1H
         It7l2qaqZQpLLh4DA3RRZZjOjqofbjNVgHq8O03f8GLDQdb6kq5TvJ3KbtQ5AJubSZt0
         ZEZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633970; x=1797238770;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIYZJKDytRd1swlWGfb4+FjROj1PxicrK5UFh6Fi13Q=;
        b=q6Xp1QWz4xWjZtF/lVZlbK+zKs1KsenuBJ6q9qr8+fotPz3I+ea8pAh5JgOhCvsI7x
         M1s5cWMp/zplOwgC/BvPF31Wg7pIfA7+mCCbiAxg0LN7zSqBSCeQUYgSxEI9MdVIASLG
         mTRy8S39vSi3qZCNKUI9Mmio/JB8q0s+MChE1hBlprHkvJE6vtLm8J0OE0ZnasFzjMaN
         7rwn58do8drkY/R7WwVj7YBicA2TzJ9lILjIQaF+a1CQETpMmGpyiOwD3+9GV6hPvYpm
         pYqfukyGQcho+RLbmnKC0kvRoVFK+TGExhgmKzLXsaGk9bdeYjyhy4kf3tY2bFEIXvmT
         Psmw==
X-Forwarded-Encrypted: i=1; AL+hErFkiQeqrF3Ee4NS4oF+dD8MLxBbubgO4Hu3vmRahrhgaUZ4zqPPC3IKOgJeB2Q2eEXJnD8JN7KiGmfv@vger.kernel.org
X-Gm-Message-State: AB4q+uGDo3JQg9EaNkHCB/npHwjc3FEPWFNrm6VaqvAgQ+lXyqIHhT36
	8FuNCpqgQwu6tZX+Xbs7Qi6jRGeDlXwmZTP6Hbak/wZ7OOIxyhHSaniz
X-Gm-Gg: AZFdTZcXzciKVhmoDgTzGKqA/EZH+FQn+Z3EzsgWQXWFyks5o3iy7N8HqqXsqSWAO1+
	dZRJuWhadh6bqKFTtKy3z1pglFLpmH8tp7G8F7PRhmdAJCdc0foB9p/kMZmBOYyMyqEBZDvlvzR
	5DAjjGFA5rI6LvFVX1rtz8ii4KmPbloBLQMFmG8kFXjl3Hlnepo54lZ8CTu9j/SKKWlUDCDtAMD
	OTbzWUIYrzRq4FaerSl6tdC1Y1c9zcY1XaM9sVXCykofbFQzy88zdJSejv1wvuLeseQryn/nsTS
	Iw0s2JxE93ZOQAZxaYi2QBiI3GFx/H7L1QLKrJZFGSaKCHHGQIRwOqtIFBxi3kbV7LU+JsO1UhX
	vQGGNzEgPR8xqed1JpmGHN8lO9W8Iw1VlhcGfYQ6+ChSZIA4YLKyHY3HynsKl4DjyVm7Mok9ym7
	xU368CPAGNkC8swUbgk2mCqUJa8grBgV/A0lQVaHZNcOXNiJmpY5qKxBnEUOFpOV8rZAKApIzKO
	qcY0igUNTgMHjUIFD3kIDewRitCFbq4h7hOJ+O4W3XBlCldXV5CvHoZHkfcqPkZJ8jFFujz6jlA
	v/8obHA9iftq+5fINSWtwCY8HwXy6Oqw1zAfJKp0CDywhlcO7wv/
X-Received: by 2002:a17:90b:35d2:b0:3b4:3d75:3acc with SMTP id 98e67ed59e1d1-3b5cbd25cdfmr9787457a91.52.1796633970369;
        Mon, 07 Dec 2026 00:59:30 -0800 (PST)
Received: from loongson_v3_patch2_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21366790a91.12.2026.12.07.00.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:30 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] dmaengine: loongson1: guard issue_pending against empty lli_list
Date: Mon, 07 Dec 2026 16:59:12 +0800
Message-ID: <179663395238.19732.16259198951903543691@gmail.com>
In-Reply-To: <<179663395238.19732.4617208337571372786@gmail.com>>
References: <<179663395238.19732.4617208337571372786@gmail.com>>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

ls1x_dma_issue_pending() calls list_first_entry() on desc->lli_list, which
can be empty and returns a wild pointer instead of NULL.

Use list_first_entry_or_null() and skip the transfer when the list is
empty.

Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
 drivers/dma/loongson/loongson1-apb-dma.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
index d24331292d49..b0cf307631d4 100644
--- a/drivers/dma/loongson/loongson1-apb-dma.c
+++ b/drivers/dma/loongson/loongson1-apb-dma.c
@@ -476,8 +476,11 @@ static void ls1x_dma_issue_pending(struct dma_chan *dchan)
 			struct ls1x_dma_desc *desc = to_ls1x_dma_desc(vd);
 			struct ls1x_dma_lli *lli;
 
-			lli = list_first_entry(&desc->lli_list,
-					       struct ls1x_dma_lli, node);
+			lli = list_first_entry_or_null(&desc->lli_list,
+						       struct ls1x_dma_lli, node);
+			if (!lli)
+				return;
+
 			ls1x_dma_start(chan, &lli->phys);
 		}
 	}
