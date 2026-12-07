Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675366;
	b=Qghxv/MLwkFF+hX2DeZZ/A4QFN6X/DHLwwmIoaV+aPQJLO3atny+SfeNybDRYJnCmeXH
	 AFZHaXuQc8mtbnIkEDL8+dzV6rs0WClrbApx5Z3MDxyDq/Dn1wU9kVLj0Q9UHaSNmQyQT
	 BcsXfd5Y4s+sm/1F3fIl3pQyac0AUqgTnBJROQPejl8EJFmGQp8PJ+eKKkB8ImF66E7Xn
	 uwQ5Nw/P9RlROlIvWqXqtZGJx+x1NTQ1gJiPrR9+HubuZwM3LV8F2VkknteUsFXwlk6Qm
	 OGTpYerVVss/UA4GETiFzwBQy2oRN2u2unKhGrjAkGSdD3nRtzhnd6uNwv7T1K7KKBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675366;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kJ4YWstuiI49PbvDdN8LFQOlJwnmokQLvnJwEKvGoLg=;
	b=eXGDShZj8XX6D87nYBmAH/n/VwDjAafO4zJK/lk9qnPsLmxjXCz/YWjQBwnNaDQaCNvZ
	 0Xz9ZsTf79fKCS/UsE81USHQE4GMhgmxWZlSeQ1ZiPU8o8PjIiK7bMtLoB2wIgnO4SKWb
	 +hH9QwppG8TDPGXaBSr7C6v3/6sQtNgG+Hl58UDLCJpDWMFXEuHuFCP/e/O8HJLC62+ZE
	 7i69N3N0b21YxWx05k/1FFxWrckIUD2ExOTPg8TC9YPKuRANbWz882hKPyEzF7EnhaGHy
	 YMxCFiZ1peHCqi8Q461XHG1UYPOzQFllwuGxbU/3haEzem8PZoWYVZsp6j/bWzOBpHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vma3Bbh2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF003606A31C;
	Mon,  7 Dec 2026 20:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vma3Bbh2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796675366;
	b=W1D1qATSuGMsaw9P7gcIsDKVxqiuRPzqwTbKvTpHwRfdGIFS7HCoS8ap1n+vUXIXFNml
	 qph4CjRobRaNTiNBY4NqyrRn1xqSAM3V1rSIGJwyUE+3R9gHvG58Ri3Ms9UXWFVhHd8qc
	 KvHf2+ic1LgcPqtZrkRwCs9zb/DpC3HnaHg8FUa3qJ/Q+Y/jFw3WfKGdhkqssZ7em4FvM
	 QF46sAXvEC7tVncoo/wPEsORQpxQQ019jnecrAHY23zvDFbZsS60D7DouvmsPwhTLufcX
	 wprjkA0RgAyltoy0Nxy7xrzzbcBF/fm7cCYYrRgRNoJa5FZgOhz4BGGuss6incKTt2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796675366;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kJ4YWstuiI49PbvDdN8LFQOlJwnmokQLvnJwEKvGoLg=;
	b=PaxUf1g+MWRFtNp2/F8F0yMhMRJLmzzsyFDCK/DJP+h0Brxw4E7VYDOM5iqV1Iy4JXB7
	 /5pmAbzvj0B3R6SL6NJ11DZg1BJjUNoCNv9WNC/8aBpOb5wdtHMstqVMGqj4zFdiWUD8A
	 WWIpDCkxEc3PmU3pufrOGvGXcfm23Bcz6/kciv08bBOPKZZBm34N3CsO/rHPK1hc5fshe
	 JqeszVswNM7c8LNJNX1I3arxrE0OSBSVUKlm+4D2POl+rZXsuQYlambsLJ1+HXjSej5w0
	 IHjaJjQaJX/BOSu0JZ8P6pvFkK+s23lUUEkI46TlTwHRHelXmHaFsM8c/krXvXNnZgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 036571F00936;
	Mon,  7 Dec 2026 20:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675366;
	bh=kJ4YWstuiI49PbvDdN8LFQOlJwnmokQLvnJwEKvGoLg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Vma3Bbh2BbRKdaZ3631ygM+id6Rqn0q3sztLVDyJafLzOGk3LmN+kqujTNP/h8J8/
	 JpNXFde5T+UIN46GriCqSqnVOYapGb51NCOJF5AcKNZEkicgYjR/3B5SeNpAp9ZPEO
	 pj1oo58aLWPQEPzwxP7DXjx77Dg42lETQ2ne/hCkT83B7/XINtZROYs9dCPvrL06F3
	 RTCI5mttKztgmeNL95/MVgmqJRnKmw+gXaC8hcafUkxvCa2z6bqxvgGBq/YmBWW5Ti
	 6+bp3qmjc6/HfjPGVawU3l248sAHHwkDn8X8b482MiKphbRs9WCMX1JL2GGYokXxsA
	 pSgP1+I3RrdlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6470450EE1;
	Mon,  7 Dec 2026 20:29:25 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 14:29:25 -0600
Subject: [PATCH] MIPS: alchemy: Fix double free on devboard device
 registration failure
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-kbug-l922-v1-1-bf12914249b2@gmail.com>
X-B4-Tracking: v=1; b=H4sIACQXF2sC/yXM0QpAQBBA0V/RPNsao4hfkQe7ZhmEdpGSf7d4P
 HW7F3h2wh7K6ALHh3hZ5oAkjsD0zdyxkjYYCClLCHM16r1TU0GkqEBEa9PcUAahXx1bOb9XVf/
 2ux7YbO8A7vsB8yw17m0AAAA=
X-Change-ID: 20261207-kbug-l922-29000ff37c26
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Manuel Lauss <manuel.lauss@googlemail.com>, linux-mips@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796675364; l=1773;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=jIzN4IzMqThlB0EcK9aKcOoBaWLGsVT4X+yqopomSC4=;
 b=r4vhNnfeuKAWpnD29yLuzF9avPGGd5iI6FJNf67LW7SWckulX20pV0rI23EXiXka/QTzMBk3F
 fyP9i32SQGdAKOE4R9YbuoTq79GYaneWrCUG7t6zUUuPUnu3LCPciPr
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

When platform_device_add() fails, db1x_register_pcmcia_socket() and
db1x_register_norflash() call platform_device_put(), whose release
callback frees the resource array and platform data attached to the
device, and then fall through to kfree() the same buffers again.

Skip the frees of what the device now owns. In
db1x_register_norflash() still free the partition array.

Found by a static analysis tool.

Fixes: 27dd65ac9afa ("MIPS: Alchemy: devboards: wire up new PCMCIA driver.")
Fixes: 206aa6cdadad ("MIPS: Alchemy: physmap-flash for all devboards")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Not compiled: arch/mips/alchemy/devboards/platform.c (mips code,
  cannot be built on x86).
- checkpatch.pl --strict: no errors or warnings.
---
 arch/mips/alchemy/devboards/platform.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/mips/alchemy/devboards/platform.c b/arch/mips/alchemy/devboards/platform.c
index fbc93d729c50..a91195b0ed63 100644
--- a/arch/mips/alchemy/devboards/platform.c
+++ b/arch/mips/alchemy/devboards/platform.c
@@ -143,6 +143,8 @@ int __init db1x_register_pcmcia_socket(phys_addr_t pcmcia_attr_start,
 		return 0;
 
 	platform_device_put(pd);
+	return ret;
+
 out:
 	kfree(sr);
 	return ret;
@@ -239,6 +241,8 @@ int __init db1x_register_norflash(unsigned long size, int width,
 		return ret;
 
 	platform_device_put(pd);
+	goto out1;
+
 out3:
 	kfree(pfd);
 out2:

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261207-kbug-l922-29000ff37c26

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


