Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796515845;
	b=E24O4pHjA4a7mj+bUIms9ML24k32pCTsH0M+kQfPGKuoSDI0mQQ/F5brhZAc56sXv7wS
	 qbr4eg3vPiVXyj4TvEJ4hYZZUoIPCFmKVtK4QJ18dI0kTcx4pOrTtNF0XPpUAq7vpQx1Y
	 jNQwzBLwPSQchoeHo9eaX+X5Kc84ZaPyH8VUhEZ9vrIOJiJzJx+V/K+VB4GW2NUu37sSw
	 ahBqhAMRxPoRUDETBxTLxdecY6ffVrOg7bw9BG7WQwXPeStKhFq2+D8Lw5pg6CXDSwioC
	 Ii49ua7C3fc8YPPgITUht1wrPZqOWREu7Bo8qsJG8sJfI6xYAosc/RcZQlxii0usFyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5GSPQIOn5ftOGcsenXhwPAwFh96KQAqlgm8Ul4FPeaM=;
	b=crNlFukrnz7WmKiqcr7AJD+LrbDX1ICZhxugd5iPI+m6EGLQ07ELqD4xBJKCY0gcftge
	 ORnwkM+PkJVUvOHYBUtOFRCZQsPyZC77p3h/DutgCFnk/X7RNLfwu+Nw3fRqSEtFLjkGi
	 jdcluc0ZitnXh6qfMhqM+NBHhqgI6flVuxjXDBzLtTiMHak/VyQlOAVeqQp/kwQbrb70D
	 GLKEe11THfTK8Ivo/MrhV7huTsrFroEs1p1KMFIdDNnsRHqq4Db0G0/koLvt6sX92w4y3
	 If7WGBi/I2T6vc/aRJKOiyFMsjYjgPYeF5vk5NqmH4QeOID2wmazTFh+FOnZg5/1AEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rR9Axhxa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.135
Received: from mail-qv2-f7.google.com (mail-qv2-f7.google.com [74.125.230.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB996606A31F
	for <linux-mips@vger.kernel.org>; Sun,  6 Dec 2026 00:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB996606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rR9Axhxa
Received: by mail-qv2-f7.google.com with SMTP id 6a1803df08f44-921df3fcd6dso14889486d6.1
        for <linux-mips@vger.kernel.org>; Sat, 05 Dec 2026 16:10:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796515844; cv=none;
        d=google.com; s=arc-20260327;
        b=Tdyh/COAX+sFU8KtBwUfUam1+z39BA+E2p2RQa9uaRTPk5mRPFosQj2204xJhJJd1h
         aaw4JSVPF03hCEb8UKHlv1EubCw3k2KZGQZM7m3Nz6hHPR5+1QOR3KKb2EgEtVTE4v1o
         ORQUrFFnJGGjc6Mi0H5iJk6wdAbadop4vFKIOC0b7VjWri7IoL0x7K4JSHKP2F3You5z
         zB5EovhyxnRL47A1A4eCiybVAaI5cTlYbw73HpeTd5yWsrge4EYGPnFZer69DoMxh/Pj
         iRU1F646gfWEZiAQE1GE9FEuqzprF+fUj9PatBTgBPvOU5fHtZygMh94ShRfLJsoAnrj
         BK8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5GSPQIOn5ftOGcsenXhwPAwFh96KQAqlgm8Ul4FPeaM=;
        fh=Zc5OuRaMofBeF89GqEmN16QNV3BTie1BHS3KcHV7q4M=;
        b=VbgwT6/tqWMUGgqDn++ujMOZxGjY70ihdgrqjBaHJy4QrCVTeMu8+EVJceor89d+MZ
         yawud/Y2ydr3LvUr71qJaYKc3iqH+TfoE8baVv4EGnThFYx+TC39n23ympA1YG/hspvg
         t32/wzRt/5usKh/X6Noai7JHMbjIzaq2SHIwSKGxkXbhzLBWckRfBZ1gHZAl0tsIZFb0
         GgmVMjsGNhJHB/844MVp1aQBotUkAa3CB2ayptiNBcGelqr+uHVkgigxmJe220Fy+Qy3
         xWHFRCvMa4PfpJ/P2F33OK0INxCdwR40pPkz/lrdtNQhYrW9STt1xcP0T0Vs00f0gf14
         oXIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796515844; x=1797120644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5GSPQIOn5ftOGcsenXhwPAwFh96KQAqlgm8Ul4FPeaM=;
        b=rR9Axhxa6Si6zh/P9rTL2bqGrdzZtLdZLiIb53Iw05atBuWWrhvpMLOZ1Qx6q4lFjp
         XH2zMjEfG1dkvULbyJdytd6lNDPlxlZDDp/++jHn2G+VQicgcngUa7E/s/mdF20ey1hX
         /LC+oSpNiSIi+rH+iSabTJ4kX83pvg2YS5r/mvhvOdv1MIwE+Z6dF9C2ufDl90TBztw2
         zf0viq/NjOsiuZZpqkvTSsvX+mg25i9inFOwHlmPKyd9onOToTv+Ij4hgJftooAmHypD
         UEj3zaMMVoS2oOnD9TSlA2qPJqcTmN5xc+fKJOjdtNFOLU9W3TN9hSTqXEJt0ZEWDli2
         eZtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796515844; x=1797120644;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5GSPQIOn5ftOGcsenXhwPAwFh96KQAqlgm8Ul4FPeaM=;
        b=m2ZUJS1wzwni36i5h87hHFTRt/1DyDx+lPpFCFMaAaL6rqX3VS/JMPfi0llh3d4VWW
         hsaWzThQIGrrmz7bIgjHMsMx4e9OY9Vkh4li2jmCQEXEmI9vetOyOdfOGwdL0AKyNcN0
         DlAM4oBH39Q8/FshhO2FVh66kaVbZgIjSyI1c4jrfjk75bjBtSqWvAGoUTQq/0uqR9c7
         tg49CFBAHu9oapsJ2iRm4TGmZ8su/UNmw3HFC6kWIxtB7OHau3Y2fOzj5bSd8T1XjhhR
         g3a07h7F842h5UF0yW5sFPjE9sDA0BRQtHPYmHHYt+3iSuBL+QR4HjBW3LwXnJA1HtCb
         y/lw==
X-Gm-Message-State: AB4q+uFXwh5Ii1ckZknk3sHTWnM/zI0Tg/8D/I15KqAFAPZpHu/UEUCf
	rU8BWI3zV9ueKFQ24KfKYCqhGsdRTbt1RMAH+Wi1tV4sf/LW/TJA31ceP6nc2bJf+Func/AgWOC
	4VqAiqm/GoSt+6trS4UOwwJcnktx2aMTCvyr8
X-Gm-Gg: AZFdTZeEydDIh8RyNSd/dJBcUCBKfYj33HjjUQTKGk78ykAGjPKcXIiCsSITe4aCEiN
	dAINl6bNSg2QT9bp7/LebcPHX4r+DEc9DDmFGBm/qn8Z9L5X7KuT8YkbgOk0hiVGig8KY/bM18d
	hpr4tOOpRBm4pLxmUsfm+2Ce3Tzhr9/Jsj4KL6cNn1ZARqewmBfGJb9rMk1K8CkMQhkgUtzgnAh
	mQcMc5yE5TOTvq+3QtQmT/u0EXtTMzYqgflYmUt/7K/4g3u5qGlMm3ht8DDCzsVtybSa4Fl0mxX
	LCtKhYSPzInVWtIYmQ+qWCUAeVUkj00hL7QmmD+lpQ3yT126k23nm8Hn30iRUOyvgavvkueifeO
	DqHsWGZPefkUNI/NxzuKKQdFrB8SU5gkDna26GnAgb1Da0oD6mqkZhiYEmR+di3+Wo00vZoaZ9N
	TwJeAPfbs0JQqmX46noEUbwpo=
X-Received: by 2002:a05:6214:20a7:b0:91e:f3ad:b744 with SMTP id
 6a1803df08f44-921e24631d3mr105414926d6.32.1796515843703; Sat, 05 Dec 2026
 16:10:43 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260918035850.568217-1-enelsonmoore@gmail.com> <areS6cdgsL6UJqUH@alpha.franken.de>
In-Reply-To: <areS6cdgsL6UJqUH@alpha.franken.de>
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Date: Sat, 5 Dec 2026 16:10:32 -0800
X-Gm-Features: Aa3M54piPRModchTn14JUy4EKdWGjXiXYQ_myZKbt-3jcC-GusMc6Ytfpbhs1Ek
Message-ID: <CADkSEUgsaEoO3AQLc5kPUL-_UQPL9mg2qTg5Ju8Q8V=3AEJNMA@mail.gmail.com>
Subject: Re: [PATCH] MIPS: sibyte: remove several unused headers
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Thimas,

On Sat, Sep 26, 2026 at 2:51=E2=80=AFAM Thomas Bogendoerfer
<tsbogend@alpha.franken.de> wrote:
> while they are unused at the moment, they contain hardware information
> otherwise not available in public. So I'm not applying this patch.

That makes sense to me. Thanks for explaining.

Ethan
