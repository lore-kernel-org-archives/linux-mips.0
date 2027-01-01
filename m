Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798845895;
	b=lrmmxE6IBEdQ36Mv/supdgPSAl9lg75Nsx8Z8wXWohcJy7uF8kJgQO2WvVh1UsPlegJf
	 leOINdfrxUYeFWwzLzYisZsh4+9TTRt4t8KuamYKYSqfoA7tB/TuleRFY5tbrv/LCvmDw
	 G/PkcgTuoh0SJpCVPC8GxtWfIkaoGz/PRHEHUEqoOU6nBXdtAaD3ljfVj5qJ4K4YuKdpq
	 L4KGx9+a1frki2tHKatdmgSbXkCWjTb2p9PWgXvqXwBOYpUQ0UocGi7sE6mq7I1FdoRv6
	 yxaJfnbyRiiCuDssT8Hhl1t9xGdRiiViWy9q4gFcJeC9VZPL4HMF5DqvJWmDIpO1+6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sYPPYo2nM8Ef9J8VbsfHsfBsncm4tfs21a7FZv+30sU=;
	b=HlE21r9XVu6QSTNJmIjFVfRTCvLp8XPS3Omubqk+DyJtRCBaeTsCuX872Qnb1IqX5y0a
	 ZzfDqhSLj3FdWFaRtoGYcM9zpUGIqJcu2BupysnzwmvDcWBzkXMLLbHLepsGnI0LbYF6P
	 cKlTNdDqRZtT5s8+dr544uePpoQxje+x+uKOw9FoNUQILP2/OOyo6mnYH5bpiWvqCtJrw
	 IYUvq0DuErD3ibzfyxf39T4c8l62x49QLE/NtJud2OrP34zwRWr6BWzMAiaIOw0tPiZyK
	 3KsMP7GXoLsrPvlhXxC4dkSTWxhLrB20cOVKdj4ssfSaNyDWYT8pJk3rIpCreK6J3Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=aL1pwxBX;
	arc=fail smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588B8606A31F
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 23:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=aL1pwxBX
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so2756856e0c.0
        for <linux-mips@vger.kernel.org>; Fri, 01 Jan 2027 15:24:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798845894; cv=none;
        d=google.com; s=arc-20260327;
        b=XCUNjXgafWFZ9pWVnyYJqy/TLG+eT/TcDs7qJfZ6QPUpF9hjInV+i3Fbq4pVOIlEjg
         4jS/WfEFTVcO28h2EvlLTklgd7vIE6MIrCZQHStevw8Kz2+eEmwi+YQbQy/+19fURrxB
         +L3870pEZnwltT2h/pE3klrllJq1JMd6nJOUiMmypfKtte8QNRhG+VHqQ9+ZLuKyB8Uw
         SSpsXkgtcNYlWnUsjRchls2H5dvD35dhOBQ7IxCN5Bw/O7P+bvY3BPLEzBqs1vxYOiY8
         7diAYE2GZrz9VUTqExW87K5WHZnlFO8ZJp4qnvzBHlkScAi61YZLqM02PhvfArQnH+uM
         aYsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sYPPYo2nM8Ef9J8VbsfHsfBsncm4tfs21a7FZv+30sU=;
        fh=tvSGGmZMnaD3esYVI8XBh8vTsMK1iHx4qiNNdrNFcRU=;
        b=dVZsxji8QvKXeNQm8bhhMdIjltn4Y6+BRIerOllm4k/ZIQcjl74jKCLKTRDQ8VKzkI
         mYMuCSq7YlTEoz8Mv0tgJLm8PBAhYr5gOB9tdRYqGdItUBxR88JChlFiJj+IoycI3UkF
         H26e+w2ZY1939pYrVyu/NTBpw+F/UhtmRd1ZGd/wuBiYTXZWz36hYiS6k/EdIKFZ3Pih
         HCd2WXK2ltPuBcESm01Czb36xRpy9H4JRwCmQzOq2NAIkFJgxn/NcYC/apX++dZ+mzfC
         mZpPAIdLA+lA/hwG1svvICoUtFXwFhc5/FFKW4yMxB9LNoaIMsDKFhSxUE10QHYRu+d8
         MIcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798845894; x=1799450694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sYPPYo2nM8Ef9J8VbsfHsfBsncm4tfs21a7FZv+30sU=;
        b=aL1pwxBXRvIqUrH62ge94jhO2WKDBV9vfJim7ZgfWygNAzxUMh4wSCcUdhUDnLilc2
         9lYI+DLuS6cuNUJR8FbfZFShTnAZaC5KbYeBD2s6rjL+IpZd78Khv/hf2ccCsd2LugTj
         FVULBgH4NjktT07xBipZ6Wws6maZ0IvklJeheramGUj37lsPbdfkzeKVjbf1VvQvcWSY
         48XX5HAmSl1fPaVXomGY2l4xxN2zjJu4NH6jlp4RJnPg77e3h2moJK98MZqMIGEFespW
         FqRlEch9C/2MxIA2k6gsBwucN4SjR90JH/gqLM9Pm4Ozs7frzwQEhMv+s8st6bB/SgQ9
         qYjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798845894; x=1799450694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYPPYo2nM8Ef9J8VbsfHsfBsncm4tfs21a7FZv+30sU=;
        b=YKQTUI6HE6+7v9vMXJS2GhTFKPXd0amdj9Rq2t9C+CDYqZYHTIlP3Or6KVuYGf8Xxz
         6UlEGplDjAd9ABlobVXWV0mFL+zbxprTTchdD1jWsROSUpSkB9SM7rKdhteyDkj56uzW
         BvGFD+kNOkn8lTUjX1y49z6KJqdG08vFm2me6OVoAqjqBTFWoHCinag3f82oz3uBeSIV
         7RUpR6FpGUFOTtzF3mJWcaRJcO3zOTi4299oQol/C/Prv1I+FI1LexVjlIUGjWIz3PZ+
         1PHY3/Enox7B+uGzWGMLzAPnJtTKEjU6J5etN0rRd5Pmrzaf3rPZ3+Vivwp3+y4xcmt2
         ss0Q==
X-Forwarded-Encrypted: i=1; AL+hErHSrM7Dht8gqJ64WuPyVar341rAX+ul/UpsN/4ETd8anDOPeq0zK7WRlJPDmCxK9JBaH5FCZXSybYSy@vger.kernel.org
X-Gm-Message-State: AB4q+uEvwqvGhaer0VDdyIa9riM5qxqRm1oBA9n0SSd1wYamFCCMkBuX
	sGDde6laTAbpMUrXvYx7aP+vnhY5VbKiFsNk/rtKBVvhzVeRtzmCijNoMGCQD1QRoiDpriVsiI6
	nhocoGImBDsMGJvFZJA0Kah2eDdC0NuQ4+SZMJuA25w==
X-Gm-Gg: AZFdTZczvJJA2fHZrK8UfWLjOSD8uLlk1I4qFNq41cEc7EyrD2C8YcSFbv3gIaCuN2e
	SxC25eIPKHf2/dY5Uuy3G64/2rtvH/xrEkKMVNfDMqaekErMDlpcce+IbiVstykz9opeKz8QSkH
	wvoXzQoKECGUQXQ2HMHq/jaawwRVURUc6h0GkactE5KXyFAj0EIn4p1NTbAaKMV5iP05EqEYoTP
	9F7WrhJdXs1IYOmm+yuSPZjRpgo4DOio7AsHEOknbT7e5pX1HYm3JTxiMvlB5K5DKcxCH/svXji
	rA2zZSxhVzwcTLH7hFgtX40Rlpu5lVe0AsvStBkfZG58WKpLLlDvso0TTWB/jecfsVaLqg+0rQj
	Kd07KfVJ844epHR4z5piqSzHao9tUPQrXxDuZpfd+Kx3FbRILG5VKalo98g==
X-Received: by 2002:a05:6102:2c01:b0:7db:7fc3:2510 with SMTP id
 ada2fe7eead31-7ddbfe66d31mr9102557137.2.1798845894409; Fri, 01 Jan 2027
 15:24:54 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229223714.1655609-1-utkuerol71@gmail.com>
In-Reply-To: <20261229223714.1655609-1-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Sat, 2 Jan 2027 00:24:43 +0100
X-Gm-Features: Aa3M54r0wpdhibci266dfwU1PlojY4nrYwZR1QNtkpwd5Bolpz4Rkb-QerIb_Jo
Message-ID: <CAM1=_QT05tSP4YGx53RORmyBCQhrw6KiRDadcE5CehT3O9E1NQ@mail.gmail.com>
Subject: Re: [PATCH bpf 0/2] bpf, mips: Fix two JIT miscompilations
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:37=E2=80=AFPM Utku Erol <utkuerol71@gmail.com> w=
rote:
>
> Two independent fixes for the MIPS BPF JITs, found by differential testin=
g
> of the JIT against the interpreter under QEMU:
>
>  - Patch 1 (MIPS32): 64-bit shifts by register overwrite the shift count
>    when dst and src are the same register.
>  - Patch 2 (MIPS64): the tail call index is compared as 64 bits although =
it
>    is a u32, so a valid index with a non-zero high word is not taken. No
>    out-of-bounds access is possible.

Thanks for the series. I have a few comments on both patches, mainly
regarding the commit messages and missing regression tests. Please see
inline.

In particular, I'd like to see selftests covering the
register-aliasing issue in patch 1 and the missing zero extension
issue in patch 2.

I'll review the updated series once these have been addressed.

Thanks,
Johan
