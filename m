Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068586;
	b=z30o1Y3xRTXyMs+9OhLgBiz7P9iLHQ6H+H+wkRO8IEdup+Mtv+C/MARsXHoFyIyRrFQE
	 2HJORTodt+ZpISs25qy714euV5U6GgXGLd2QFmOQbOP5PO+Wy6XnVDaJZAjLivUQnEDqL
	 P4ZTj97JBJDDvP3B9xOp+QWB4T128F5orXqWhfF1sDOIYfHMOnl63Y6HeQm2949lVB+1E
	 NDx62ohYPg6eO1njhQIU1hL4VCKID3qEASssim/J3aj7mMQ+qpy6bNZ4g5oJrStBZOmWQ
	 bpHG6/Bdq9hLxozOTOmRaQMAtp/lrfJfM/Ptswy0IcThcUGrJPKhYqEEJleZ5qSWxuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HaniF7ZmpuaRNAFl50BqX4suRB+PTmvwc1JFmcginTI=;
	b=rgwpWOHRzyA9/5yWIp80ygr4Tr2rtlHMgE2B9gPYwCW4ZpTfbKBc0qnTBpMzPnWuMv1L
	 dyjbR0I26ChBOoZtj/FIx2bE+RdwmaIc974qeTLCeklPlqUh+RzEEIy4M+ccfdhfUBFyc
	 r2M559UnwuTz/ulL8USVuuGWSRM1KSvrNT9htnMtr0WtqrqVMP4nIJIgKSfxjA9Guur65
	 fLU/no829EQiSEa9ymRAXxlF8qe1GubAPF9gXFU3CLtOiY6MYsYS5ZtkPThvH16zjC7Rx
	 FRO0jzxYrPezAIMnMSdQVrCTpaxPDz3628uGVI9V8YpQ1ONRZ5g7vGn4FZTkXCsCYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY5uY4nP;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A750606A32A
	for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 19:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A750606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY5uY4nP
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38644aedba1so18408583eec.0
        for <linux-mips@vger.kernel.org>; Mon, 30 Nov 2026 11:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068585; x=1796673385; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HaniF7ZmpuaRNAFl50BqX4suRB+PTmvwc1JFmcginTI=;
        b=KY5uY4nP59Yx8J3LOb0L/zAbWiKa65xl1HGbcCNc8JXRc/MxGwlZhibuaLp53NOv3X
         fsfnVyA8wrXdeHZyo5dX316xM5V7N9O6HPhgakModmxJSUVByjbxdyQSZDBMGu03NDrm
         fRf0AtaQ6Rc5GhUm2w+bEfS0D4yYFi9SGN3xQD1rh/R37680/OvCZORbVBos/2kYOZu9
         7GCpfrDSx7/phKpHdkCf6UToxdboYVDtYFKJOVzCTsr1K2e/ivKLIQqVe7aIW18P3nV6
         VRe652tNgs6X8OpSRMuWMsOUdR0swd+Enh37m2rIUI+tK61bgS8YBKpRz2h3R0lvEw7w
         tcZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068585; x=1796673385;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HaniF7ZmpuaRNAFl50BqX4suRB+PTmvwc1JFmcginTI=;
        b=W+K3+B5j63K8NxjHt9SZbXw/DpuQLsxKCyd5Wr0CV4LDXr5520lTM2bOJsn4JHE0BF
         vmVtUgjIARLgt0qiaGNp3uuJv5Y6ErlpG3gsiGDDQPc2VM6l79HNjZxzva1Y+Yl1q8GW
         xINbjk7IvGmiV1v2lGUZysmfsW6h0JCll/+i+4OCqF2Zkk9SpX5kgIeF7M7zMNSiCx2q
         qzVyJ8yTCKx/U/BpTuZu6x2o9HngkO7x6cVeXUyP5heD6yka/xgKl4Sp3an4zlqWrCZG
         /voosV2bRAWMpUr9OXfd9MYO+AsgfoNRsWEKCRSaIP0Oiz0LzWsQOQyqtmw6e88Jv3LH
         H5dw==
X-Forwarded-Encrypted: i=1; AL+hErHYySz1LaN72CfqvcEJvczqWvajO41I62nFgbOxEs6+YVMxAiG+jJ/8+5ty333ecq9tJX7KyX+RroXq@vger.kernel.org
X-Gm-Message-State: APuU4Z/FwLTssvBUxdMEC785zMsObfYItCOs/bZMkjJtzRU+5UgWNQ/d
	GKFOpW4K6DyUKmNxF7HwgJd00Cvos10E9mFjx2nrsfqWzLndyjEvri2+
X-Gm-Gg: AZFdTZd7IMBj7hfZS69/omwlN02olD+8GZvZyhqemDmpyku1nXZ9WngGiiZK4B6KnYr
	/87brc1IoG1BzgoF6G7nt+77HAl62LuY65rRw6VkIREm/YnHJVGedLGaYyFkjIiDM8jLmpg23ap
	2v4l+PpUmJyeo9+WePGPLD5Q3aLQ7HnC4bUOGJZ43EJYCaq8sP9BVQmSjvNshk4a0V+5omepOm6
	XkTi7hBxazbDUAxTgkqUfylfO71CQcyNG3QGo3lhj2ns96ANzi+mVZM55sMKJhqOycM1LwZaCw0
	N8qFepm1ICENUNm9T+C4mApoFyce/WplNF97IZAaQSFZ3Ji8zYW0KvlF3TFnxw2f/PWRytkSauC
	zAWAaxseRRd8l45n6c2qO5Njse89T3f1UIUZdLyr5PX9ROqV1P3xgpN7yRn2V7NraJvMBexLHKM
	+KjK7wj96m5xg7MMIbNYeLpEeDLTbyNO6+qROy+BOMyDCIsRupJpO/7d14PA7dJoSUPE9PVyIZO
	G0d//hoCoIkA1n3o65cufF449uWgsVsQD4DR/hH4QQcCEQH9wPGJAIb9+1yKoJvCTxSiN61Rijz
	V/Qg1vsBuICAvAGaHYZCMeXxxfNLl5el/D/nq/CUuiJVhc4zTdD6jmmCd/E07v1WeICff0YSCPD
	qcCER8fZZ7NDDxtlLWsqLWBLTFEw=
X-Received: by 2002:a05:7301:4718:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-3857025806bmr35319805eec.26.1796068585072;
        Mon, 30 Nov 2026 11:56:25 -0800 (PST)
Received: from smalls.localdomain (ip-198-145-71-161.az.bambroadband.net. [198.145.71.161])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm62800371eec.17.2026.11.30.11.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:56:24 -0800 (PST)
From: Hunter Laux <hunterlaux@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>
Cc: "H. Nikolaus Schaller" <hns@goldelico.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Paul Burton <paulburton@kernel.org>, Pengpeng Hou <pengpeng@iscas.ac.cn>,
 Takashi Iwai <tiwai@suse.de>, Janusz Krzysztofik <jmkrzyszt@gmail.com>,
 David Heidelberg <david@ixit.cz>, Paul Boddie <paul@boddie.org.uk>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Danilo Krummrich <dakr@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, linux-mips@vger.kernel.org,
 linux-kernel@vger.kernel.org, letux-kernel@openphoenux.org
Subject: Re: [PATCH v3 8/8] MIPS: Ingenic: Expand Kconfig by MACH_JZ4730
Date: Mon, 30 Nov 2026 12:56:24 -0700
Message-ID: <179606858453.2075982.13438930379264622106@gmail.com>
In-Reply-To: <a8706b933ed64eee14bcceaccda292a7e2ddf0a2.camel@crapouillou.net>
References: <cover.1795886445.git.hns@goldelico.com>
 <fb77b09fe64aab86a81aa139e3dfe30d955cc07f.1795886445.git.hns@goldelico.com>
 <a8706b933ed64eee14bcceaccda292a7e2ddf0a2.camel@crapouillou.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Paul, Nikolaus,

> I guess you'll have to do benchmarks. I think _CACHE_CACHABLE_WA
> should always be better.

Store throughput to a 64 KiB vmap, MB/s:

                                   X1600   X2600
  CCA 1 _CACHE_CACHABLE_WA          1245    1598
  CCA 7 _CACHE_UNCACHED_ACCELERATED 1245     102
  CCA 2 _CACHE_UNCACHED               93     102

Of these, _CACHE_CACHABLE_WA provides the best performance for both
cores.

BR,
Hunter
