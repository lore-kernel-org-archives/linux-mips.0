Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584205;
	b=qkGWa1tGm8o5Iwvk6Uu8EcSGaEgOv3ZG2Dedq+mxZK/PNs/bLdCJpwoaLUTx4HUzIPWK
	 +bORf0do9Oo5W7s+Cqgf/4kwiYr0fXt+8MtCjnUWgJz6gYDjM3HxsDj7sij/L1jLGvwGt
	 1KlZT38SEuNp6Rpp6stIQbzXd71Y0gTq0Ba1WoBjWkeuLDBkBMIe4TGqERi3JrJPb9Qg3
	 rwFjGjb1I9KRjKRfcS0pMlaGBAhAOGeAh40COQtC4U+w91hJHG1Rc6LSNQsN9pfZY4wzj
	 tsPeNVLeVYJk8kvaagD/46LZrAZYa6YLbzWHcKioie8Wiuo/adKFPthDUFP6WbV8IEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
	b=XxQ0DCcBvgnvRvhIUwJqrC9s3JMHfZprRUbfb7qY70q2Q7GyqNXK4uPjhmeCKqa+DSEV
	 7qOwd1VS0ZDmh+B0l5WbMVlwCK+zytBRWvWCp45uYiifnpekDC0753G95ZiZ203qqF4oJ
	 TuJxvdraBpA8zPu8wnql8p1OEmaI4/8hmwL5IXtxvyWMLLu5QkVBVqK0PmivEkwdbSwQG
	 /1weqPABMysqNoLRXSlyqb8oc50PVbUDtGIWVP7nWuJl6tNw/+7JDcWzZu8gOBmM/C4Wc
	 rYj3d42ehN+L8ARbEY3coDhLJ2najAhSJirV//bR+IBZqP8+hVlIojuiE7oYfesHjvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A15606A335
	for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 22:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A15606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhQbK7CH
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso107686166b.3
        for <linux-mips@vger.kernel.org>; Tue, 29 Dec 2026 14:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584203; x=1799189003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=lhQbK7CHGU7BwES1ySS5ng9Yx4kkVCdrYSxyt0LkI1uYfqVGwFr6WiP72ZY2fwCPtJ
         A58TQQCZAAdULmnIqcUYbucCHJd9d8Qys3Ld3SeMQe6vI7Uww7OgSHDbmB6VMUmJXfJi
         lD2+8d0Yzdd7NEDvDjVaicrM1X8e+vsVxSofArKqVgEPklaHQnn/O3VkWaL6+/7akSW1
         IAmDoG8fpTzoES+C1oPU/Q9SPSaFLWGilOd49a4STYdT6CiIE5qfm+kZnDJUDdlGrAK1
         d/Rt3avftFr+m5cv5atAZq17XXZgjE4xN7VRCAL4s7mOd/34JvjG68O6Yy3vZeuWTxtf
         6FAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584203; x=1799189003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWasWaTYM5nC34knHt9JFbecjxePj5IWUVJWZp13tTo=;
        b=TKZyei5W4acPxgXqo2fGryZAJUkmFKO9f+Ogtj3bcK6EUGNC7bdoCsXVcgxXg6tj1h
         hSpk/9IZnS3F+zoX5Z2QCHyJPco5qmo83QI1RlflWGPcIlZ7sf2UZsHLYEThf1yikoBK
         gcutpPd4xKr/wm8HV+7bcW8FIJ7Q/vM1fiB5cbPpk1nSVFyEGiQH7ymY1v0zK5cANDMQ
         6ZdjxB1AGMrgTNJGIegbYU+zsQEL3EcOQiEUXuT5AHaptIuE+20XkmMtIoilZFZe83qf
         1ZK+QOciqyXxNoKqBxUOZmxOk9f41QC9/mBytpDfjUFjYH9j+Zse83ZxTrYG/R4NbLQm
         aPjw==
X-Forwarded-Encrypted: i=1; AL+hErEgpd62oHvOTKkqseeJBETqtyqP6nWasgSmj0mE3pywh+v7CQcO4xWTXdchlWarh5ksaR9m191hPpCI@vger.kernel.org
X-Gm-Message-State: AB4q+uEM8sB7VUrrMLiJQnZ83uYWaMyfY26FywhnkDnFKZanzX4kQTVZ
	5QQhl8fZo+rq4+fix4RF0V/WuoxkG6RkL7k1kFqemsyny/GTIIbBeTUe
X-Gm-Gg: AZFdTZcXPyOC6j6nllxvYU2idKNdqu08Tc4Xqz8m8OlcZ8oTSDWJpojhJ9h4r2NPN4s
	foj/0rFdNaTzBdCqo/dBUhnppSUjZR6wgU4gTZ74dJxctbfHCn5+C/U13iK6IdYMou05CylQgYx
	4JvHOHVD0JqKmykDY0kYBy8fvy7HyFDPrjk5wUJeaujwxJ7UWRa0ukyLCzFwCTnhXLAmuuMqkx4
	zZ61dLtfdtqtihyYCrYJZa7prcCKOoKEymSWRy7JsK7mXHZLek7w+Bo0tsDFGi3x8GLvRjBFm2K
	S8xCZL2E2hA3yN/NEFVQI88PM0A2zcsSxTRcuta3dRkfK3f1cLASyzARDSFJxLQxywGGq4yq/uq
	9Tsw6TDXrLD11JYsHJ8zM3+A9A+zP7CKUhhleXAIMay0q/U0aybSJlATS4WUk/wGVl7h/5TqFRS
	l4qP9Pn5j9BjU6lP0/tq+DNzbkIeExNzngbD0Di9gYS7aDq0Y/g1G8hIKZ+tgQodFOUsAplm4bc
	FoRGdF8GjhK94V2xqiiPNziaPes0VOX4hU1aIyMERMqvQNb8pN2kf/guFK2SX9RL8lhmqUXArey
	0YKZPLzJ/XPGahsJ3YJ3YYec0c9V+8SE1adbDt2PufPkrPow5ked00v6H/xy7/tgqerq7Yayyv9
	28VnC7tSESTzjh/UV8WaXGHh8T72wC/tw+opEjG3H7znvcoyU95dlpxfk/VSs9R/okivUQwucTE
	CvTdsCkzcOxSESpY8nJYo5D0ldx8NAFfIvKaVO7gbI
X-Received: by 2002:a17:907:b41d:b0:c59:a8e0:5280 with SMTP id a640c23a62f3a-c59ea82a182mr1305046566b.32.1798584202818;
        Tue, 29 Dec 2026 14:43:22 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm919317666b.50.2026.12.29.14.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:21 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: tsbogend@alpha.franken.de,
	linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org
Cc: mic@digikod.net,
	bpf@vger.kernel.org,
	paulburton@kernel.org,
	will@kernel.org,
	peterz@infradead.org,
	boqun@kernel.org,
	mark.rutland@arm.com,
	gary@garyguo.net,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] MIPS: atomic: Fix truncated return value of atomic64_fetch_*()
Date: Wed, 30 Dec 2026 01:43:15 +0300
Message-Id: <20261229224315.1656672-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On a mips64 kernel built with clang 20, Landlock domain IDs are wrong and
its KUnit tests fail. The IDs start at 2^32 plus a random value, but the
audit log shows, for example, domain=ffffffffac68650f. All IDs seen there
in three boots were sign-extended 32-bit values. Over six boots, 3 to 6 of
the 12 landlock_id tests failed; the number varies because the tests use
random start values.

ATOMIC_FETCH_OP() declares its temporaries as int also when it generates
the atomic64 functions, so atomic64_fetch_{add,sub,and,or,xor}() return
only the low 32 bits of the old value, sign extended. The value in memory
is correct. ATOMIC_OP_RETURN() uses the right type.

clang emits a sll for the conversion, which drops the high word. GCC 10
happens to return the full register there: with the same config the tests
pass and the IDs are correct. But GCC assumes the range of an int as well,
and folds a comparison of the result with 2^32 to false. The path without
LL/SC truncates with both compilers.

Use the type passed to the macro.

Found using my test setup and fixed with AI assistance (Claude).
With the fix, all 12 tests pass and the IDs are above 2^32 in three boots,
with both compilers. The interpreter uses these functions for BPF_ATOMIC as
well: with clang, 2160 cases of a BPF test of the 64-bit fetch operations
returned a wrong value before, and none after. All tests were run under
qemu-system-mips64el (malta).

Fixes: a38ee6bb14a4 ("MIPS: atomic: Use one macro to generate 32b & 64b functions")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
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
2.34.1

