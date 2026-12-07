Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633967;
	b=z9UkuAKU2CSYhMeBi+eIJoJ9PrFXbpJ7Ppp9kLzF4R1KUlocW2/lreJrAbCLsFilOa8t
	 kD9H3POtndUePiT8ibpheyS8DSa38IX1j8skzsdkWUO0a/lB5F3t1GNDryUMkj3SLqBmk
	 n3kcBzzrMJIBoIGWwpAWK7uEql2MF1BjJW64tTTHvjTvvH7o8L3zCoSf+H4urPPdR/e2O
	 Ai+xODg1Jv+fsatba2uJ10+7FDNa7a7O108P1om/pOSgLTVquDywBTC5Ss+R9dPGs8CxY
	 vw7ivaMbNiEqINX/iscjwo8AVjdHCkRxvKwldQFe8UpsHbB7WcRERWhG5imN2/JkHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YBOxvp2g6CX9O2vPLeHEa7XwHHiadnTAIJ5rrFWqO7M=;
	b=WYeYWqtgLG2eu1zE50b72SEWH7vhSHUypenmEMUP8VSaCGWz1tlSOhBtdWgvAfbEhMXO
	 evUdZpVsexeyx5lL4stNsrGdx9BrgHvH6HUmASZlsuzGR2rtqt3vGHNXaPANEjd9wd2jk
	 kJgcrl7OBfkatL+EHp4+ZpbDpReDCOChyn3MofExkP4PRTvzHetdz3b2BW0rqfZKiccw7
	 RAx6ZeHtQ45CpJUmrFW3i4qAAKCv01/KUvDozItn7FUcBRK/G5QzYtlr2bYsFXt5zXlyX
	 lUneF048GYtDOjgqY+5q0hAxFOaFUqqm+GWQSzGQrCXtPp9K13uFIgthsZQq9dsKuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok9FGosB;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11864606A321
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 08:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11864606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ok9FGosB
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso468346b3a.3
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 00:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633966; x=1797238766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YBOxvp2g6CX9O2vPLeHEa7XwHHiadnTAIJ5rrFWqO7M=;
        b=Ok9FGosBkHih3jg5x9YUuuABz+2CX7xpAK9pqse0tsPs/TK6fwdg3TceuxU0bDaeDf
         5suj95F5NbU/4rlQQui8UoMISK4LO0jXof4tCaowaqPZW1xn9IYD7bLuyyI8Kc0tWZgi
         RA4/bPZGjyzkKjozoOYFpV7/gH0NZNkLNFGRsPPk/QiEP43c77yBTFjxn4MRJGntRDU1
         SXZjyKk4GGJBlbN74sau5IXV1kBnBkzoRB5IjNKR2YKxsgcm3AJirIsw4ea0ucig8oqN
         lmNNe2Q/jf/gcnnUGpNpvuyiJgyZHUu4liAhIqYlLboWimrp3PNzRz9ZFClYuYe1Rf91
         eqtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633966; x=1797238766;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBOxvp2g6CX9O2vPLeHEa7XwHHiadnTAIJ5rrFWqO7M=;
        b=TYrirFccYgQvCLXeh31RIil0hGCLePKmhyxpxT25lPPOI5qA3YUvuLD7QAuyaThHUI
         sjCJfqeFRXP24DrDsxsbbUWJSVftU2Ny1B7raKRU+Gl2YPGV0fReEabO89e2KmUtI6PP
         8izMO6tfR+/d7lSsHWfFnACn+sJpgrQEOu8MVYPgEAi19rO8VNqYwC1fO0HGbkdlvbLL
         f6geHI3qbHT4HOl7zOrNjNfxYJLsf+I8eVAJ/q7tkp1VHTtoU13zkvOAQ9eOwqsPWrzV
         sgkAdlttYI+n3ACFvx8OqsOs0lecmWg7I3TpGYpPq9UVMQkRqXYVCUqPKyeBLVfCzcBN
         cqtQ==
X-Forwarded-Encrypted: i=1; AL+hErFvUqVgiVFMQo93y0J2jWa50DfCbP2GCWbSw6yUReoCWbQeHjxeVtTWNIh4DpmAuFwSk6tLZ2TG1kXM@vger.kernel.org
X-Gm-Message-State: AB4q+uEd2dwBrJYbE/gczToeg165qS4XjmewbMm1ap6U55CpM/6LPCSm
	Fc2vJ/u8FEwpezdQ3/iZNHUA0Lv530RC0JYeIwT+95BOTbu2ayjdTN5f
X-Gm-Gg: AZFdTZfD4gzxn8uXbbGyOjxTl902b6sReGE3ruz1u5r6MKwR77YtTQbULOAv3cYn5+g
	V+TSzg8JkoXJlmy5UZQazRewYmhvNCZ4tzx8aUrrCNozG5bXbOcwIDFF3m0ta3HK4z54fWLDbP9
	IFRbIqUTPGUMaebHJhJBDeURhCtfQpFecOXGMfeD6jmY7TBQqXDFwxLjbh+Y9OZUreV3vb2gwOD
	HYW+n2gqziC8LD0u6B74viYhA38sMPIlixYGPxgL/t+pOlQaRCy9j7udbFf1KE9XYeZe2vmHZ6E
	e2YCt28CuhrsmgGBsYVNFfH3R8FEGFrOKobFhXT5soxHrt8QtwQJxNdHw2WvJTJI7B6bq+6/ifa
	gA5h55k1WNKGgJHFC8mjYiJiQOneYsT2ezlu0n2ucMWfQlQHX8BgUq6mh6scriw3T2/n8I/75j3
	b9FQ/KNyzGI+rermQWHM7jeCdsfErwmV/ZPYolMwg9e3IBe4+m3ECb9+DhslD2V+bpGa2WJiu3j
	JnDUicbxGn14MVhd6OuSA7A7FqRAcH2qHP8Mf1ToZIPrEAT6BUhjo/K7V8XKETS/b+DNE7fyTh6
	RSWJvXTwCNgewkytzAybpNYzafX3i9BJJARFeE1fQSxPxlL950Y2yOG74G4aL7bAa1TSa379ig=
	=
X-Received: by 2002:a17:90b:3ec8:b0:3b3:b915:2c03 with SMTP id 98e67ed59e1d1-3b5e0680de6mr9197475a91.31.1796633966299;
        Mon, 07 Dec 2026 00:59:26 -0800 (PST)
Received: from loongson_v3_patch1_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm15771752a91.14.2026.12.07.00.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:26 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] dmaengine: loongson1: reject zero-length transfer in prep_slave_sg
Date: Mon, 07 Dec 2026 16:59:12 +0800
Message-ID: <179663395238.19732.18267698097240982512@gmail.com>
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

ls1x_dma_prep_slave_sg() returns a descriptor with an empty lli_list when
sg_len is 0, and ls1x_dma_issue_pending() later dereferences the first
entry of that empty list with list_first_entry().

Reject the zero-length request so no such descriptor is queued.

Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
 drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
index 10a1920ff6c2..d24331292d49 100644
--- a/drivers/dma/loongson/loongson1-apb-dma.c
+++ b/drivers/dma/loongson/loongson1-apb-dma.c
@@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
 	dev_dbg(dmaengine_chan_dev(dchan), "sg_len=%u flags=0x%lx dir=%s\n",
 		sg_len, flags, dmaengine_get_direction_text(dir));
 
+	if (!sg_len)
+		return NULL;
+
 	desc = ls1x_dma_alloc_desc();
 	if (!desc)
 		return NULL;
