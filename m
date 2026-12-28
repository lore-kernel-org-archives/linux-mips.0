Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446302;
	b=2qXD7nr+A7iHWfcbUokldSPsb/qV+TYee320sxyvheYkN9DCNXYWQ/Y+JbazPY414DJA
	 sAJNBhJBsmDwCRIr26UxqAeoQf1vhdJZtf7PPiGamhub81n4XPttEDzqCYaoNtpWZc5gV
	 jHjWTnlbCNWOiwj7TgkeaHh3P+8ZgQk4RKeZ8ZrPYEOJmzPOPiVMa14s7PbjAX67D7FQA
	 qtMLYTw7XYDjeHn+Q0YLoUqCIUSWwzWvKKyWL1riYc5uzT25Tyblsin5NjnrISVLOuBL+
	 fR4T9ckgElsY9d9aKcIEPRcpZRdMYt3Srkz999wvjtn7mWQxJVPDfhw/TTEaKTGQvOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
	b=ckJSy7AOovkX13TN0Ck9lC3ANb1ITivSWUex1RkRsDnYzDnX7PZ4bwTMd4eeFV+LrKfv
	 vdK7T58NFMDZDc921l1EcFXn/6cbpCmxoucXLX5u8cAyhKnpPWo0NdC0/LX4QhBmPqVNR
	 LrzovPNc2umTuNjkBHYOnmNLEbPE2xqx13eXgjPRfB0saVTV3yCU4eqG0kF7xQQghzpb2
	 E63Tqx99edqw+5svi6YW+yrf+dq6OR6S8R9Nq0lgli6P8kJhEhk5phgsWefiWSaxtN27g
	 wFC1qp4Y8+q3NDnukgiOI+M9Wx+pyB+AxvQshGtmhvcqYgKHTyDB4zmi+626TsBdMSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoc70qaC;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E4C606A685
	for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 08:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E4C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoc70qaC
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so2128819f8f.3
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 00:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446300; x=1799051100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=zoc70qaCikLH115f5jxPT5i3kT6lOUpQpha6bqqvmqgLcQD079dRdw4k5AJ+Rv8EoT
         3Gbhi0if3RewaF3+v9YQ0lud7zNxn6cZSezaNsP+k4pRUFHlJG8Zl3sUIGHKeDoYPXsB
         3gCX5XxSNVOBTy27itbpN/yHl7gOP9ZpdfV/YkU6iEFpU4JYYUBF0rjmJnuxu1WpyxeV
         NmOoUxtC+TEi07OIBv0JIaih8WdkhJQfADdpmwd5SO0/8zqYZd73j+Izuk2mjqFbJVLK
         lcJ6p+RUae+tJaVAcU5wZWPwCzw5QpSUbDWiNSkAE+d/RYPMgEQ9wgnkl0wnN/cpNF95
         rJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446300; x=1799051100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCGdSTHF5UZMcV+gENzYTSZ2ZQ73cAmRDZ8jVdzoaAM=;
        b=xAO4sauI9sqWsSEd6Q3cBvld1zr0kYJV7cm9wZG8P9UflKkvK1tOqfzP4CT9pqcF2R
         L16PDDEBTQFS+ONKPsD5bziAktiP+M+ZNan07V58F8+C+3kMskCzrJQnMkPXvdoHAXKV
         hDev2sU+WNxppzRfCfM58Z7nG5UxnHhfGFc0Wq0n0dhOpYWYGx14Y6MerHIZmAA0R+uJ
         rDcSubGvdvFooCdwdhCX1cH0qf32MDEA5JpDVcK6dPoaENrCPtNt+uDyc5tkZ/fKyzNi
         jyI9XlU/zVzg04J39OJCHW4va671iXYK5DYxb7cO4Lt3qn5HdhVz6aZkTr0bdTtJ/6jw
         5JFQ==
X-Forwarded-Encrypted: i=1; AL+hErGYNpoeXB5+ha7VWvxz5EIva+S+L7+3gyBLO319V5/nexKUUF/bripr25U5jIy9zl1uQ2d9MGNB2n4B@vger.kernel.org
X-Gm-Message-State: AB4q+uGaPJ/eOV6GVQmG1IhrRcAYHJ80Tn3zVHbnF6ofayAhootRvbNP
	/v7j1GVfXuC65zJYDH7kpp2VXOUIHkzGfUkrYVUO0aUzkDY7pd4Qt6i/
X-Gm-Gg: AZFdTZewkZQ2L9R+3zrZf0nvS9QmYaJVlkg7D7bTCM4/ziceYJAXIGgnWJ5tBNIwB9s
	+71glb71L/puTCJ/JrdECEpu3ShhkZO3Ubl5BlfFtz867iFIxJo4Nz5deI80u+RdNl9LknACwRg
	F8vVpON5EB3COhYcflmffrbiPS28XeR8GTfrhnXqD5GR78omHaCscCl8FXXlI+YiUxfj/kufr0W
	YQ2ipnFWWHldvCNzdlO4nxkGbx3NLijNnf3bHdgXdYKeqYwHowpwL85H9U+BvsFxHMAObK1Y0un
	TeOqXC1XUW/CoUIAhTYM1bMgb30TbafRA1br7rAKrp99ZjzNkDWZkITP5/JcHAls7WSufPvuPBQ
	sUkJTc9K+ITITIY0l1XGVgkKE1iIX5Er5xrzG+vsZvNMxSqs1g91OHMS6/dBaFFSX7uduCc7uy8
	sAZdhYQUv60HI1gOioVZx4D2tMO84rHEY6iWpAC6Tq4NPZJvj8MBdDBbcIeCtDCmz9WQJHOW3t0
	mBUwbafb83+sIKAu5NIMGz+NdbXA+9Phtp+BWU2s/Ifg7PMitgEZVlXjg7SBGzANl4rpWk2mkUH
	SdKtiQSkpL6g5EBYTNIr4I/dmJRdt/bOBhlF/xmhW7euYPK2SBbBzpE0DpqKUmNJjOkq5Ch80VK
	2yXoJrnxe5muAJMk/KqGpZuj+eNtR4eugpJ0l+lR6GznLDPsVvdJ+ahO8BU2MSK/lmiFGsi1ZBq
	tqqFFXMzrWM/9uj4f+XBfDcyqhFi/jvDlFRZrly7EK22BxVj3VnFyKaiKNTw4fCoBrBfLdyxcyU
	g==
X-Received: by 2002:a05:6000:4387:b0:4f1:6ddc:e1dd with SMTP id ffacd0b85a97d-4f16ddce514mr1362119f8f.11.1798446299885;
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm35518575f8f.52.2026.12.28.00.24.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:24:59 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Paul Burton <paulburton@kernel.org>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Gary Guo <gary@garyguo.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix the type of the result in atomic64_fetch_*()
Date: Mon, 28 Dec 2026 09:24:58 +0100
Message-ID: <20261228082458.97820-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ATOMIC_FETCH_OP() creates the 64-bit functions too, but it always keeps
the old value in an int. Clang sign extends it with a sll instruction,
so the upper 32 bits are lost. GCC 14 returns the whole register, but it
assumes that the value fits into an int and optimizes the callers based
on that.

A 64-bit kernel built with either of them hits a BUG during boot when
CONFIG_ATOMIC64_SELFTEST is enabled. With Clang, the BPF interpreter
also returns wrong values for 64-bit atomics with BPF_FETCH, and
test_bpf fails.

Use the type from the parameter of the macro, as the other macros do.

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/mips/include/asm/atomic.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/include/asm/atomic.h b/arch/mips/include/asm/atomic.h
index ba188e77768b..9b246de2e2df 100644
--- a/arch/mips/include/asm/atomic.h
+++ b/arch/mips/include/asm/atomic.h
@@ -106,7 +106,7 @@ arch_##pfx##_##op##_return_relaxed(type i, pfx##_t * v)			\
 static __inline__ type							\
 arch_##pfx##_fetch_##op##_relaxed(type i, pfx##_t * v)			\
 {									\
-	int temp, result;						\
+	type temp, result;						\
 									\
 	if (!kernel_uses_llsc) {					\
 		unsigned long flags;					\
-- 
2.54.0 (Apple Git-157)

