Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876078;
	b=2GBv8A1zrgkFAws+IIwOR6GQSaM1nO3xR2v4mep0Vg+TxHx5Mobu5+GCm0iB2a6WTj89
	 1siHeiV56wQz2j9lWa9p0D8GyG3q2cXzOwirwgaIdnyqpXL1dEM9xAWYDw7sxoOW4daZx
	 mOpcNYlMwb24A4YmVk3HwrLaRPUQPfbjWL0kcYNHbulwy2rSIWJsN9TdBpPFtvPuKMx/b
	 MvTcL1oE9x0AXpGD99F8tm68imfrXnGKaHIBmL9K9xNa1/VE2cN9/EcvY4hm8LFc1ySVQ
	 5RqmhkgM7a/2xxeB+xW+GNTV9B45VXrNnfavXkdR7O4+SR7ce2iHTofmWBfmAnGO7Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vOXQtdro7Y5CJalFac/ps7Sa6gkIgJEz6fByXj1+Okg=;
	b=Ags/VTUofsPyjtNjY4Fwk98Gu/c8F35lVOVEj4mXvTf7OMZbEscPgl7wXJbLRDAFCCQU
	 LSzEbEY9ikqDf+Pytr3MUhw3UBh+yghOW7Cu80RmhIADC4JBe4u8tiZFXzcAHcDUPponP
	 o1QLB9cOXUQCKg5rp0vlB2ES2J79njGmeE1VcyLJD7bVqCQfDtEKj8QFyPb7D4LtfmqqT
	 QU/IAtawxko0G5NbPfmBYxcQfFKH4uSE9ef9RETiPed0mr8HDq0Owzta3bNQaW5csans1
	 Y7lOMkhFBbLY+gGV+IKbOhkFVE7rtsEKmAYi9J5pkIkTSU27QO/Mjwv5OyvYKuVSyAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIiRRA4J;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461806097B08
	for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 18:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461806097B08
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIiRRA4J
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso7654155c88.0
        for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 10:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876077; x=1798480877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOXQtdro7Y5CJalFac/ps7Sa6gkIgJEz6fByXj1+Okg=;
        b=ZIiRRA4JSisEWAOSl0yMdA9/sgPiO7WHyTizlTS6RL0YB6Xllr0krvb9ZEkXisH8o0
         ipSO9Gl7ZqXRRUDfSTWfPG8lHVZNA6aeVL+StOvp5UdA/68p/SI9wCfLvWQEdN0CWI5A
         Ll7vXYxYwhcBy24NWbNKP7I4OdDcAmSEfH5UDhJ54b8Qsxqw+a0Tml+o4NBELRyJzxJZ
         6tz3FbmsS18Ej7by1mZLzlGLgPDKdUdBY8b6t6JQFuVHNaGRWUuz/gNK8+xyzKEjKHDj
         6UWWQlvErZoYamDzF4CGfiVoVJO6tKShXPTPo28b3V/KWBYoL7ZK+aUKrXxwvfDO8d32
         sqvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876077; x=1798480877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vOXQtdro7Y5CJalFac/ps7Sa6gkIgJEz6fByXj1+Okg=;
        b=Vtkf++x1/v9AoGRi9XdtTGgNouye91B8tf0vy293nqf1mDj4GuxlYtQ0w0bbH6YFcc
         mco7KU5DdfHqpDi63DHGZdFFZTolAhp4Nyp22oSpSmPbBoD+zASmN5aCWp54yCp+NNMF
         GB2c4M0Rj8ZPf1V+cA38+syw+KhMtsg4p+cka7IHW6hhUV7OnpNCF/lAO9QtGCzP5oaS
         H/zv7X8aaKAOKeZsqGjhJOnsf+e/xBE13HGYU9SNq2nhgpiCCQiTnfKwdhZrnV70gce/
         rRylXl1smI4sTYImFvYzEW/GuLAjI9zZWbMXFZH7sT4QRiXboOzq9/sfhZpou3i3sSvj
         v2Uw==
X-Gm-Message-State: AB4q+uEJIiBPRjau7Gn0BgEoooQP8aNWEXsNNsFKwzVKbDS3CclQCH+0
	IhiWkz5MMv/nwlf0z8KbTAs0lyNycV45Vdc9d6UcgJt+c1NEgEXwKv1obPhNtQ==
X-Gm-Gg: AZFdTZdcBm7honeRzVp4wB0jQOzoOslUfOikd64dR3e1Cw4YvLKo+uDNcf8f7sUCcTY
	rcAWPQU3pssw40KXbMcOQgg1TGES075Okv8LDkzHKfDuLP+dGe5iruM09yfQ2Cseo3X86+I9IRw
	ItA10eUWr40s9/Rl8xla7sxEPNAmP2eT4sCHnis64gn2xMqe7YWhTae3YWA2Ly4ADIb4j5cltMe
	4Qrrb7fqLGIdi9LD5xgGaavXFZMRNs6Ga4i9A7RPe8NvOb1zt2Ci7yiPYDxn0H5LrPQjX2MKv1Y
	BN5106eD9XshISM28/7NnRAh6te5w7MxiebyMfOvFerYlQ81BalK4rzUGD5nwsiE1h+Cl1sEgQJ
	f1PYGvUdPmK/JXaniTRwYbLw0JrDehc/oYEJxxJCCcM8QArPIhfbFerd5qRFDXLVRT9r9IW5+jL
	wSP1RC8r929fmoz6fRp+b1rGbnQDxesWw6Gpv1VE22vsZFKNxr7MjdQVOi7NNaUaqKkvDfNw04a
	Mn0slaRxne/USKN9nQBBv2kEElUlFbo+uG15MFDZth/yY2wqQ95Xc+QT8YNxVvqqbZRjwL1AX5N
	J27IcAEUsfugqD6HR4M/CmxvWDAn+g==
X-Received: by 2002:a05:7022:b156:10b0:1b7:89dd:56fb with SMTP id a92af1059eb24-1c14fd130d8mr7651570c88.26.1797876077157;
        Mon, 21 Dec 2026 10:01:17 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm27093253c88.0.2026.12.21.10.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:01:15 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	kaloz@openwrt.org,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 2/3] MIPS: Use the generic compat signal set definitions
Date: Mon, 21 Dec 2026 10:00:58 -0800
Message-ID: <20261221180103.2650564-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221180103.2650564-1-f.fainelli@gmail.com>
References: <20261221180103.2650564-1-f.fainelli@gmail.com>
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

The generic compat header takes the number of signals from _NSIG,
which is 128 on MIPS. It also uses a 32-bit word for the signal
mask, just as MIPS does.

Drop the local definitions of _COMPAT_NSIG, _COMPAT_NSIG_BPW and
compat_sigset_word. The o32 and n32 signal masks still consist of
four 32-bit words.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
Changes in v2:

- added missing Signed-off-by

 arch/mips/include/asm/compat.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/mips/include/asm/compat.h b/arch/mips/include/asm/compat.h
index ec01dc000a41..7e0a9e848ce0 100644
--- a/arch/mips/include/asm/compat.h
+++ b/arch/mips/include/asm/compat.h
@@ -20,10 +20,6 @@ typedef __compat_gid_t	__compat_gid32_t;
 #define compat_statfs		compat_statfs
 #define compat_ipc64_perm	compat_ipc64_perm
 
-#define _COMPAT_NSIG		128		/* Don't ask !$@#% ...	*/
-#define _COMPAT_NSIG_BPW	32
-typedef u32		compat_sigset_word;
-
 #define COMPAT_RLIM_INFINITY	0x7fffffffUL
 
 #include <asm-generic/compat.h>
-- 
2.53.0

