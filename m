Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721456;
	b=0pPQIR2Sm2tD8ytls1I+GFk8J3hFJx37C8TD/0vhp+ydGghnYb0NTsxyyKkY7wkrkl4V
	 XfezVag3Nxk+suqRimx6lsp2chJ6YAYeg471po9gl0jpSv7mKIFNuNzaOFUIBeqvdd73j
	 Vj4r0YBTJaJ56qVu9QXtzcnyeBcM/MJeyzCEKf3uaOj3BpFDuf79ga9KrEeynbf//FdkY
	 0VMFdYFLoy1fX8xhklQVxWStz6OFkeTVSltnKWKWE5ZEiwTOig6F0Q0ns5CZ3cnYd1aF4
	 0CzNCufOW21X4PDpuraz+NkUV4A9FaxzWm5gmzNJdRh1T3cGlaRSsiOkfS3cLFMz6nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
	b=zcL3FZHCYYYcULtGWIPq1V1hVY4b3vHhJemoUzDD044GD7UB/9xBawiD6z1LhC6sOiD3
	 4TxMqluOZgwr75W6l8CAsI7hvA3fYNALc3mpRAHqSZPptHt0j9yBfcYqVf6X5R2hARXnK
	 MzGd+VWDcqcmOCHb8tYl6OyDkgRPt2LPqGoXsylPpVgo1HhnIPiHlJjKvaLveufFAIY5i
	 yErFyxqHomhztaz1S8oG+JsBGF8ZQz/RYpldArs7mM/Pb4cYOQSLBmR/gZqpbhM1CAUxb
	 kAoCAKFuhNF5SScPlwt5zkrzHwcoINXzDLnX8ZtjN7WE6pdfbh4wP6xhpy5tDUn7tiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4OEe+R4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E625606A32D
	for <linux-mips@vger.kernel.org>; Tue,  8 Dec 2026 09:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E625606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4OEe+R4
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921d556c05dso8690246d6.0
        for <linux-mips@vger.kernel.org>; Tue, 08 Dec 2026 01:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796721454; cv=none;
        d=google.com; s=arc-20260327;
        b=dt93armeBrJ4AHeQtSF39Am5ul0AxqAnziNR1/6Sqpz8Rp+rtBJOwfrq8OtpQ8hGBg
         NLGzT/0c1e3Ruc0hZe1HENoWDr93hLVFszWncTOKTt+G+pPWedUFP3fCgVbHg2gul16I
         cMyGNpmvffKTbG1y6t6L2ViXutDXR3oCJAZiu9hp9z/Pngox6sHhL5woOg+0L5Ip/LWh
         vWXC1c8DV5HdXQk/dEU04s6/TI+nJapATyfs0fUTBwvKRNKoMTBiLXOabdXB9ebOJxiB
         x4MeEBDZwmxI11KOjHmEmYplfrRVmOg+12Dip3L2UysERdj5uwX6Dxj4b7bpZBqnW+SZ
         /smQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
        fh=LSq7XV7cmMWJW5RGFUT2d4QagQKX71H3nnby/l3VQlQ=;
        b=C9KFzuZHjhb/Boe5vpqwM8ukJF9B5wiOmEJEizG4Cz25jQ9tDkwlFRDIfo6EW+I/x6
         /rA5Z2XpF7yTCR+ete8fY+FIWCY9Uhhbni4h/tYiIDtaQq7owDtuAa0Dbwe7n7FhVMCR
         Wjs2daDCbJGwCokCiZhpwjvra2ZPeYunytTx+/9lkJ9DwknbFoMarNWXXVzrsvC82x31
         Y5jIaIoCPRsBjZPuY3FdSe4/raKV4QWBDoqTYH98v6byj6mxFbDL/4hRMM99oscRp4T2
         e30gEa3rsf+tlbFBv7SLMwfCuDmrQep54LL/Ho9GfS0N60UnpAHUhEP2NwYwiqPnXGHf
         3l1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721454; x=1797326254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
        b=w4OEe+R414kwxtBIj2YjpFfVPjACwbkINGZEANaBTBlewMFqVgFi7f6080DOilsEgu
         +jYR4mtjNiUpW/c3qzaqFQo7hEZMi3rM4bw+jnzstMg70VGZshn8kRh89caWGXkdaEDv
         Ugf71k3UwlQxZw4GrLqhEfoyUDKTbtdyRtKzXTUWFqRy1hgVl5aQkEu27ItkVOZuknI1
         pjITFkoQdKU1whPSvgmwqssANAxLqQeiDTUXiaV8YLw4c5QLc1F/izUs6WsItyQVoFWB
         KnktVTfTdwYkbPJ4vsimvpL9HcbSopfGGhIr46TsJCqV3yYhVaU3syenPbh36D0fuJ3L
         3sXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721454; x=1797326254;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0vCJ8Yas0jfAUVZaaZSVglGj8r5jtohswdTABdz5Rc=;
        b=lklPDMl1REp0OGsqcXr/Kd6iHoivDNuZRG1iszjju7bK4X1S+e9mYZsEdvruR5V8d6
         Ma6KRdZZjhRfZQE9kUVhp4vIIAfjf2qkXOQby2CQ3vi2HomRacQX1jILGxJGfuvw79H+
         eezAZoBKL//W6VqfTD0T2oCEV4h6QnTjO0x6nGS+NqgcjiloKMBmnGqQyMF7qrDlix32
         vt6LbRYf+kxNl9hQLrf3hBkRoX/n3CLbfYl65YCh45IBo/G6eUui7s84PhPUeoW5HXrH
         PP6BiGPCw6x3UwoAJ2U3WMxYv9SNgqjYC8BXMI3ZBFv4pVv+QCiKu/3oRJ5kAOEdV4eZ
         gzhg==
X-Forwarded-Encrypted: i=1; AL+hErF7WnLWqyBLZc5IWwQk6YhktCk3289OUdx4Cy8TtAKottNtk6po3oEXCUzoYh2ChqrLh7ZgtkLPp96B@vger.kernel.org
X-Gm-Message-State: AB4q+uEANTw2Qize3Iyk0X1U5SzDZNaQF1ml/FXM6TiwjkmIOUPtQXC2
	dMeeYgnNqgVE8Qbg7zi607HH/VGlTsYUflYVnm13EfeepzuPL+1CmwnzQzIb6oX0uZcZwHCfy50
	6vFok0FKl5WlVl5NUnM0UtXJWZTCpC/8=
X-Gm-Gg: AZFdTZczIXsJ3Pk1eZpxJB26bvD5mAaHC4OtWhYLZhfzQaOiTpevmbLJgv/23nUoGOP
	VC8iHISZTKLzLrBUpYNFMHbEyc9HS4tA5qkqDGbhP16DfvZv6Sb+pFCt3xMEnSGHwdZiQuf0Ita
	G4uVBWoh3xebJBpBDRLt01/s7cD3sQ3ju7WvL9rVoSwyxcLPtfnCszqwbAhGavjTCdMhdHMNdwL
	vqXa7EVsQYa466RZ60K3YlWUUepLoPm6CITOmnFnawHdeOeCh4Ym1hAal5MbwaMOn9oRzW8X8NQ
	qjwPbAKcXHTl6RlIIWQuBCpr9ueONM0RvccXkDSC9563OBUPAxlgogE0bhlb9kUKGO2eh/3vO1l
	HrGeIOXxEHoW9YRuSg7/ApgDWQS7YPnIHHv3O
X-Received: by 2002:a05:6214:4b0f:b0:923:b3b7:4b76 with SMTP id
 6a1803df08f44-923b48824aamr28991586d6.7.1796721454096; Tue, 08 Dec 2026
 01:17:34 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179664250136.7144.6299811304789215638@gmail.com> <axbYEr-KBWZPRSr8@SMW015318>
In-Reply-To: <axbYEr-KBWZPRSr8@SMW015318>
From: Wang Haoran <haoranwangsec@gmail.com>
Date: Tue, 8 Dec 2026 17:17:23 +0800
X-Gm-Features: Aa3M54qhTpDdtoZZQCVclkxQq32DtkJoRapby4ZejhLQR5RN3F0KUi0CQFJjWnY
Message-ID: <CANZ3JQSgvnAHjjn46Do_nJ-ssRakY5OHGStiO1Z_TeQFStE9JA@mail.gmail.com>
Subject: Re: [PATCH v3] dmaengine: loongson1: reject zero-length sg requests
 in prep_slave_sg
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Keguang Zhang <keguang.zhang@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, that's cleaner. I'll move the fix to dmaengine.h for v4.

By the way, apologies for the noise: I sent two different mails labelled v3=
 by
mistake. Please ignore the one that still carries the issue_pending()
guard. The correct v3 is the single-patch version (only the driver-side
"if (!sg_len) return NULL" in ls1x_dma_prep_slave_sg()).

v4 will drop the driver change and instead reject sg_len =3D=3D 0 in
dmaengine_prep_config_sg(), the common funnel for dmaengine_prep_slave_sg()
and dmaengine_prep_config_sg_safe().

One related things that I=E2=80=99m not sure whether it also needs to be mo=
dified.

- dmaengine_prep_rio_sg() calls device_prep_slave_sg() directly and so
  bypasses dmaengine_prep_config_sg(). It's a niche RapidIO path. I can
  add the same check there too if you'd like it airtight, otherwise I'll
  leave it alone.

v4 follows shortly.

Frank Li <Frank.li@oss.nxp.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=888=E6=97=A5=
=E5=91=A8=E4=BA=8C 00:00=E5=86=99=E9=81=93=EF=BC=9A
>
> On Mon, Dec 07, 2026 at 07:21:41PM +0800, Wang Haoran wrote:
> > dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver
> > unmodified. ls1x_dma_prep_slave_sg() does not reject it, and
> > ls1x_dma_prep_lli() then builds no LLIs (the for_each_sg() loop body
> > never executes) yet still returns success, producing a descriptor with
> > an empty lli_list that is queued as a valid transfer.
> >
> > Reject sg_len =3D=3D 0 requests early. A zero-length transfer is meanin=
gless
> > anyway.
> >
> > This issue was found by static analysis.
> >
> > Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA dri=
ver")
> > Reviewed-by: Frank Li <Frank.Li@nxp.com>
> > Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
> > ---
>
> Can you direct fix it at dmaengine.h to avoid fix it at every dmaengine
> drivers?
>
> Frank
>
> > v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail=
.com
> >
> > Changes in v2:
> > - Split the two independent fixes into separate patches, as Frank Li
> >   requested. No code change.
> >
> > Changes in v3:
> > - Drop patch 2/2, the issue_pending() guard. Sashiko's review noted tha=
t
> >   rejecting zero-length requests here already makes the empty lli_list
> >   unreachable, and that the guard's early return would wedge the channe=
l
> >   by skipping ls1x_dma_start() without completing the descriptor.
> >
> >  drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loo=
ngson/loongson1-apb-dma.c
> > index 10a1920ff6c2..d24331292d49 100644
> > --- a/drivers/dma/loongson/loongson1-apb-dma.c
> > +++ b/drivers/dma/loongson/loongson1-apb-dma.c
> > @@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, stru=
ct scatterlist *sgl,
> >       dev_dbg(dmaengine_chan_dev(dchan), "sg_len=3D%u flags=3D0x%lx dir=
=3D%s\n",
> >               sg_len, flags, dmaengine_get_direction_text(dir));
> >
> > +     if (!sg_len)
> > +             return NULL;
> > +
> >       desc =3D ls1x_dma_alloc_desc();
> >       if (!desc)
> >               return NULL;
