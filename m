Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681568;
	b=QwhhE6+Zmdm8WTzXgvDt06zs/pR3gBHNZeq0nwisfjobw6Y2lMCw1PsX8FxTKXtuG9W2
	 m+EgrOcOWO+1jAmR4hldJ1ReeYm4U7ngiwAl8AZRyWcV8N6gMqlJyFyydbOVX45ReeQb/
	 iuwKTGJKH7eqvYmyYnPRBDNiSOuGwwIr1BZxPvafsx/Mg7IF33lS9bD6X4TpPGpUDb1Hz
	 b6+72iMB6JUvnrZKp9C8GZaEpg0e3uDE4bKBLcwnduqUd/5W+/zVTQ670DkBz87PnOEjj
	 BDv2qluvabMvtzKyY9a5u4MrUvgdyNUTCAm5166JFramJyPEEfO238JXufOJ04UtX6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8hcm/isYlTz+2hgIgolza/GwVQDHQS+GaRYbyMVgkYk=;
	b=KIq0odn+XDRNK2xeGAqnDV4YzoWjNJNyWr4UhvKlIQUuFJKsOMo64MiXPFcRRJfs7CK4
	 uXjFSWj6ib3iNVf8kYB5/7ZFp28OLXFZmUNCoz3xHb9X1CEYd1NmqvTVesFXEyg0Q2Pl3
	 PfHUPOJvy/FnUsdFXYlWrCmBHx6KpOHbT/JjNzIyxXKLl88yu8Z4m5gz4T3LNj5M0cSs/
	 9R4qBaBmqERUuihwNkZzAVO9ZeljjANSINazmBBuaO2VXkcj2lFYscqQaJAQudJZbwf8I
	 dNc2UjvG7gR/7p/1CSmRo6W/Nkos4tPny4j47lhMj8DjS0lb0Zl8qI2F5nuLIcMPk9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ClMxBNm0;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83037606A33F
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 22:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83037606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ClMxBNm0
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso3482437a91.0
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 14:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681568; x=1797286368; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8hcm/isYlTz+2hgIgolza/GwVQDHQS+GaRYbyMVgkYk=;
        b=ClMxBNm0jzHP2RiQngFCYTukMtIjuMoFo9YtKYB5x8IHSQ7iO54jkP6WK5wDWaLQ8H
         yHI49KhbJLpEDYW/IyCe7twLh3xSSrZ5P4X8ZNva9aq+sqUSxSisnkvbfAGnkAvImCIY
         Ak2Iu1+bwLY5aPjp7wZquM/jzTUC+4qKe/E8SkU3rKrxug+UzelbwmKWANRzlPE6vXz9
         +F/Pb3H2ouyRbuhe4wW1z/xACTUhVYSF9l30kQClYUfwSiPf+tiCx5cjjGnyEqRCFGXo
         qSvciqGZuxKiqyaHztv0fraqX4tP5Bh3THzafylwzdFub6C0fON5pgVXyUEaGz2AK2m7
         Ssbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681568; x=1797286368;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8hcm/isYlTz+2hgIgolza/GwVQDHQS+GaRYbyMVgkYk=;
        b=Kqx6aUxcIw4IpTFj2YYue9+ZzuW43HZAGRevY930ssQLz2UifPs+Sfad0mMZ2wCfKf
         zbUiHzL84DmXy64uRKarsWgYboeGZ0Br83ppTZdFpDs3ygHvH42DK+CnWyCbeLLE/Ggm
         kmfMTgFL4PZHn9pT0RX5FvRMXaBzWHdsDJrMvlvZkmAFW1Q3rjk7jF6H0r8ccfA3ed/k
         1O0mgHAZBoGCjVXD0XBsK2E+TfNzg1T/h2HAI9a6BFe5K9L5bbiHO5T3HCJLxwpKNdnO
         WlFv+2AnH2feBMHNfZamPViA7WwZjqX5IpZPbDkfK3DVihmvGpVffwxoaLwfkQITmfpa
         wCdA==
X-Forwarded-Encrypted: i=1; AL+hErF4iqy+fc5MmALmgyYcVfPm9hje5Aly6Gt/vLRyBhilN47628DXdjmLDLxDO3w4HOonJtLYiR0x614M@vger.kernel.org
X-Gm-Message-State: AB4q+uHuSMU+CFtEL0R8x/dXMEiDiFsaq+YYJHM3F/OqUKfzu6xPN4XO
	S23Za03gW/QA04thQToc1Ir/0zbllPf+gVMk9Lffo1Oizqi0C9yb9lcZMEUU40DUjKpZnUnv1PZ
	zhjXBTA==
X-Received: from pjyv15.prod.google.com ([2002:a17:90a:e98f:b0:3b3:aa49:9102])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3148:b0:3b5:a01a:2bde
 with SMTP id 98e67ed59e1d1-3b5e0600522mr9454593a91.20.1796681567651; Mon, 07
 Dec 2026 14:12:47 -0800 (PST)
Date: Mon,  7 Dec 2026 14:10:59 -0800
In-Reply-To: <20261119074752.1027729-1-fuad.tabba@linux.dev>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119074752.1027729-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668133024.59704.1707842770202080083.b4-ty@b4>
Subject: Re: [PATCH v2 0/7] KVM: Documentation and comment fixes
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Janosch Frank <frankja@linux.ibm.com>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	linux-mips@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>, 
	Zenghui Yu <yuzenghui@huawei.com>, Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="utf-8"

On Thu, 19 Nov 2026 07:47:45 +0000, Fuad Tabba wrote:
> Changes since v1 [1]:
>   - Various fixes and rewordings. (Randy, Zenghui)
>   - Collected tags from Randy and Zenghui. (thanks!)
> 
> This series fixes generic KVM documentation and comments, mostly
> references to non-existent functions, structures and constants, plus a
> few other one-line fixes and typos.
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/7] Documentation: KVM: Fix references to non-existent identifiers
      https://github.com/kvm-x86/linux/commit/0ba1a9b32a01
[2/7] Documentation: KVM: Fix lock names and a lock type in locking.rst
      https://github.com/kvm-x86/linux/commit/7152619cec8d
[3/7] Documentation: KVM: Fix the function that implements halt polling
      https://github.com/kvm-x86/linux/commit/a022a78f9884
[4/7] Documentation: KVM: Drop the stale number of vCPU request flags
      https://github.com/kvm-x86/linux/commit/1004f7ff25b2
[5/7] KVM: Fix comments that refer to non-existent identifiers
      https://github.com/kvm-x86/linux/commit/19a7b5de45b9
[6/7] KVM: Fix the range of reserved arch-independent request bits
      https://github.com/kvm-x86/linux/commit/8e0ab8f7faed
[7/7] KVM: Fix typos in comments
      https://github.com/kvm-x86/linux/commit/99899e108a88

--
https://github.com/kvm-x86/linux/tree/next
