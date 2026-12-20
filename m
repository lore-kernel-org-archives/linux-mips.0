Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785782;
	b=itjr9F9LyUx0CcU9Pnhy1/fZwb/Nyu7MJOtAeotLV6sdw7YnKLhHzvyhoz9PZvof2JPV
	 4s6tK8s2W2XWM1yeZnJODMGUDYvk18tPefQq9MnIvg4dgJFqX8TL04m8eX4gYLFubxmJL
	 qCfD2g0ia03+C5RUxgJXyi5dO3ioJMVGfx5/ihwWKfVBB13yv8Ifnt6eKguwE+t+Ioby6
	 jVGDHK7dT7D2WGfIbAjtwDcSZXerkJSUfeM3xOHWniYbgLW4F96sxP5WmR+OQeNsRICHY
	 jY7RZxfML3ZSfLeLR3TMiV9BbV8h0m92tkwEwmqGu6b2AbIM+PSv3eanwUlTNcKJj+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IWjyGiQPGcuRdY5h3aljqM37Hl/QlgdApzdINraPmRw=;
	b=NBPf0X1f4rp2hC+4BI/izsqj08Apfot+GvVBvNKd/PzVW1i1RpMyoKcK0oIOHYx/42rP
	 9T+BXvYdASckTo2Pdk/N4SwHdd4XHfFpm9mJP6rMhwzu079fIey8vf2FfjtPqUg9RFjtk
	 efeoc4+dcJyqY4noXY8ohWD6YJa+KBONDvjEpIInB0aRglpBDeaGpSXMsKTcwNDEvHdVg
	 vHlH82rkZ+2nxrDT7ShVL32AR2cTgwL2pD8PLwhhdBmwqltfOlXGd+6sgyb/9AsA/3lt0
	 9nCEuEbsW2QGh6zJ6aLGkcAuZqboFRpfAE76jx9iey0g5VbnCNYNK2+LJwKyS1ixIBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuNe8n1M;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886EF606A338
	for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 16:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886EF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuNe8n1M
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso7992768c88.0
        for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 08:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785781; x=1798390581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWjyGiQPGcuRdY5h3aljqM37Hl/QlgdApzdINraPmRw=;
        b=cuNe8n1M6U+WaiglehSRdcJBiCch4U46FP8PZ4MUV/KeDfVaHJmdmV5VMogzgoXUuR
         IWvUQTH4/3/G0Gxdsue9HBqnDohbSKlBE922vTjv4LzDpbwoNPoxtxDmY0OVbUn3S8zQ
         zbYrSSwTPo/BtD87nbDM+mYm9uHLVR2DxnTXRPoxhZInZeg+Zpg6EJ3QUH0uSmjF6dJ/
         MMTosEfXmSmsL8VODb8uqW6ujpUry2Qmo4BSUACKXTu7I/c3om4AOMy3yDqpOlKThpsH
         QQUFZhkkxPoE1LJNsgGJN/VLREih4p3iCdL381KU/6zGkEM1S+vEmOKktRu3vGslqumV
         tcOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785781; x=1798390581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWjyGiQPGcuRdY5h3aljqM37Hl/QlgdApzdINraPmRw=;
        b=LX0Vv9OBWPMA3bznOvF26jGYstat7xzkipWpQjsq1nfJDyzq/lQUE/NqGALt1m0wkQ
         SWoiQmlUwC5n+bm9j0qoQi9wfh5JqnTzhtOmO2AlXQsyJsEIR3n9wKiuUMGzP2JDqx4h
         SVR4GGHMhK9MMvVBmDw+PvxOFqqQ532VgLkEZoHKYSjE3wAKUVd0IKWZ91SG++pCJcMf
         pDaEfRWCo5uGgqwQe9qvtZX6Af0E9650EkXFK/JqtioeEJR9JOmDp4MJrhrJP9Wl1zQd
         oG1egBeiGYY0zuaCVkwAe5bN0F3OaquZ5dhsbMxQZPIPNLhCXAxM1mncOpaC+G0+T0K3
         xehQ==
X-Gm-Message-State: AB4q+uGNu6JQe6fSA8cYLv4dkurngeQgGcr0n1+QTxnsJuVUbOCw5uu0
	g4n6U3f3M7qJD6gMJJa2LQL5oNK1CRsMgQQ+m5t19KYAqtGfZerrMcSkxnrqzw==
X-Gm-Gg: AZFdTZcsAvke8S+QoSFTwixRR+kNZC77Tva0vfTAjgZV3MPoaHW6yX8IgeQ3l74HHHd
	j0+fqCBQ7ckFuM2B21qKCmaCwBbYmeia8cU+rIH5k4YR1qZ0DfCEsE+BUGOboV5oEJB3pYXF3Lw
	F0Lxfl9uLkGKS6pggRSiZHQ4WCHWQo07BAKUqqxqR3bgt5c39e3xt1VGtdcVi0zFRt+wmcINK2Y
	JOT8F3QLab5IoPnsHCvu9L3ozt20gITIK8787JnxeUpq/saCEA7VQRcXLt1NWb9gZYJQBuI88bq
	ssRuLBz0xL/zxZD8tO4/sKzcKez/RRP6IpKBPUhLc3wYCR05ul1TF3juR8zTWqt1VcVNsdMpbtH
	cnCSJKEfAU2QGfbyX7x0x8AQjE1RVAlZ1u9qZJHEinjxqQdemq1wq+xBAZXPkbiWsBGz2gl0Tv8
	Yh4ONAPAHIgU5q/xLpTS0uOCoIu4ytVZZ4YmYeSi5DdIRRw0Hsts0s8l9vz5fpwaHax+ZAhDuHJ
	K/I9PpEdWLDd5/poKb9KwP45pbNkMJFj8ImwaAeiix/zGpyflXbQx40U7PVXAEuyP9WqPCU2rCK
	8iu0TE7d45Q9WjuhqVpGlAWPAMdr7A==
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr4730826c88.7.1797785781553;
        Sun, 20 Dec 2026 08:56:21 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm16516250c88.14.2026.12.20.08.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:56:20 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: geert@linux-m68k.org,
	kaloz@kernel.org,
	tsbogend@alpha.franken.de,
	Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 2/3] MIPS: Use the generic compat signal set definitions
Date: Sun, 20 Dec 2026 08:54:35 -0800
Message-ID: <20261220165444.2601479-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220165444.2601479-1-f.fainelli@gmail.com>
References: <20261220165444.2601479-1-f.fainelli@gmail.com>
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

OpenAI Codex assisted with the conversion, testing and commit message.
---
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

