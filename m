Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970410;
	b=xrU4VIN4SNMagf3RuzgEQyU98sXwPLK4Ih6lIJMmWsgtxrm7SXaFAFZ0SVx4O3bfg+pp
	 olqfatABaTk3jEOsYmGXvOA+WsLiDmKmalSi4QNv1s/QGcN9ZHkw8kkbHm/n8AE2rZ9/q
	 qebgD5+1Wq8FOYVVYCOCrhP5N5JrbZwpYWNqnGesA/vr3M0LoB597HJC/GkOpvYSBG7TQ
	 RfVGh3gRxcrlN8rmoP9k9WAswYd8Sv9Ja3ysZG5kbwPmNn8/InMLx0Wc+/JuLS6AtDrsp
	 anA7jQcBHGgESaT/qcJ3hzxseZ1NSAnrTarFwvscpKCg5qERyN6tRuVeEN2SXtwXVoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
	b=VybYAY3pPw6YJPSp/d2L7N8k8u7vhZwO1UIXsiVjDvuj8GQNeAerzGmqF/EW8S6oKNe6
	 ms39+5iYO7WLXIuH7ypivRbg90+9yeSU6RR9Tck4BsmmipNIejuOXB3HZklbTAEMxCVIb
	 H2qNjITpeyOGcjA4hG8D0xXthreCpnColPdv1izAPENU9dckhFXg/UibZ52ngIXGN8JdM
	 qu8U/wLvfqQ5opZmlDd41K2F3BxpYG8AX59WXkZ1BtbMkvSGRoM1JmPVakpnHqYtq0Ebv
	 6PLJ4v4kBzuCSSCknhztV/bSLeqh/BEwnhh1XsSfD74gWRMg/SuPid1Uno87iXtbP1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ca6RAqMD;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890D5606A323
	for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 16:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890D5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ca6RAqMD
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386cf1041cdso8024103eec.0
        for <linux-mips@vger.kernel.org>; Sun, 29 Nov 2026 08:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970409; x=1796575209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=ca6RAqMDKKMVzbHlFZ2v59aLPQ5wvldMquwzVHpE1wTMGL9yC+nszYsigbyXi3Mz8E
         abiW+FllOMNoIPwm9ZjlirkfREzVFWupTGYHCKGWtX5sJUi3cpIriCNqJ6M5uDC6wtnH
         9mAoER8h+wqVRfLYFYMZwoHshHZ4cpeF8ZWE5m7dkbN9//dliJWwS+axtLG2WOxGJZc+
         rMYm1EBHVbXO2WlhmvWGPHVlqQqLXfG1mDw1XqAp35zLaqX6ISlc+NX/h3KkrN4oDMaF
         5S4iwuZxu28hxqruQ/dTKjYnQdZ4s4ndlh5UJ/iI3Drbcvuxww+lSzQ7cYla0T/GXYJU
         XT0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970409; x=1796575209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=iBI4dUDyJCbNRM1onZnTFezyaLxwH5MhZYj6yc62f7Qwj91JLuMQZ4EZhzJu5gmG2j
         oHXV/aTAgOvoivqIA3Fvt6y9/PfrMfXXefFpy3zAofkrANheDBjUfJzWP4+mvkOl5j/p
         bZJw1XRqLqS74jrWYi0TYWO69b2A3b+Ep5dGaOZcro+0otKqIOzNnbIJOfMqo9oRtz1Z
         IzH2KJSAre1U20LcEcTFLTWiF/fvjYZfrDInxlW04Htlh10h1zi/yIDNE17AJh+5k2Ef
         8ingSud2oYiDa0ChUMxGxC/RGCAICkgahwRNVY1kyjljplI9IKIOrc+Ljj51okKuRh1c
         rEZA==
X-Forwarded-Encrypted: i=1; AL+hErHGpofg2eDumIxSn03UFzC6QoDwblxPNMNcOict9rPi3/w9frpjxUfl4Y8Q+900t+CKDCi/A38wIbeK@vger.kernel.org
X-Gm-Message-State: APuU4Z/yVc5PYgTpCRwKtLdpmhRroLLLMxmwDSym/MtxFMZkjSpuqP3z
	TAdjsiKgqFRJMQ1Qf1YR6TGXuUiNKrjfagi3B8xRvFz2bS77nIKLx0vM
X-Gm-Gg: AZFdTZcIRts4t9iBj6S24Jhf+a1DOEZJ59crXezohSFL2+LND+RInFzWra+8/GUXYCu
	zfJzqxpAY1WPV0Jm1co+s5lSfTe5g0MISUBAdahnsV2tEy+pBao7t7mvF76EJCTqvKK5Zl2yQjI
	/uL97qGFJqerQle17I724IrX8chAtdsLAZnZI4yNtI56xqeNAfgZ9bSsu3r/acENJ3PolRbOsfh
	8947SxO7aTNkKxnhuY+nSqEl83kqSt1C+H4JExG+7PUyXeWtPY3ndYm54TPqGxwS9N0h2DZD3tv
	49JN4rOnqE2nAp95FJrgWbDjoxbOidz7gCXGCGe0KU9TEzfuWTZEa8xPk83uBHzFtPZa517O/iA
	SfHQrqSFBJ2KkUYzj0BzlzWV6xVrXEw7hpdl82sYNXAnt1chwnXy8SQ7jWx9+qtoomrnehpVGmu
	OKfIfaCN81orUsKMYSti0AhZdC3xuTgIlyCjQZtTxOJUpdhCkQlgKayPHtbeAenHR4FR4j52wlg
	6BhuQjWj+D1SVVFtO+td5FJjOkmzySqON7g8zLJUFPBuriUNxi+XZXllvGqLtLffh/gqmM/LlF5
	yEIhiYi7Pxubnogn1xm0Y3BqFSZKOw+MVjWS9gKT61muFvjQuPySjPcIbGdAmRC6BLZ8owrOTXw
	lMI8Y11XWwhoN/9fa
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr45182748eec.2.1795970408517;
        Sun, 29 Nov 2026 08:40:08 -0800 (PST)
Received: from dev ([223.181.113.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51901718eec.17.2026.11.29.08.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:40:07 -0800 (PST)
From: Tanish Desai <tanishdesai37@gmail.com>
To: dwmw2@infradead.org
Cc: joro@8bytes.org,
	pbonzini@redhat.com,
	seanjc@google.com,
	thomas.lendacky@amd.com,
	ashish.kalra@amd.com,
	michael.roth@amd.com,
	nsaenz@amazon.com,
	anelkz@amazon.de,
	James.Bottomley@HansenPartnership.com,
	huibo.wang@amd.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm-riscv@lists.infradead.org,
	x86@kernel.org,
	coconut-svsm@lists.linux.dev,
	joerg.roedel@amd.com,
	hmushi@amazon.co.uk,
	snambakam@linux.microsoft.com,
	dwmw@amazon.co.uk
Subject: Re: [PATCH 17/16] Documentation: kvm: Renumber KVM_CREATE_PLANE and restore the kvm_run label
Date: Sun, 29 Nov 2026 22:09:55 +0530
Message-ID: <20261129163955.17613-1-tanishdesai37@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113002948.53522-1-dwmw2@infradead.org>
References: <20261113002948.53522-1-dwmw2@infradead.org>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

David Woodhouse wrote:
> -.. _kvm_run:
> -
>  .. _KVM_CREATE_PLANE:
>  
> -4.145 KVM_CREATE_PLANE
> +4.147 KVM_CREATE_PLANE
>  ----------------------
[...]
> +.. _kvm_run:
> +
>  5. The kvm_run structure
>  ========================

I hit the same kvm_run label problem while reviewing patch 08:
with the original placement, the :ref:`kvm_run` in the
KVM_CAP_SYNC_REGS section rendered as "4.145 KVM_CREATE_PLANE".
Moving the label back above section 5 fixes it in an htmldocs
build, and 4.147 is the next free number after
4.146 KVM_SET_MEMORY_ATTRIBUTES2 in current mainline.

Reviewed-by: Tanish Desai <tanishdesai37@gmail.com>
