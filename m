Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652804;
	b=yykFO9SxxF4Lt2cFWmnNI1P6ZsjfXn9yoVDC2a/gMXrlUuRwZ0taZZbA8dRJbDmlo0HF
	 AGhE+VR0V+Zl7MVrFmrscjsIrHW4Yaom90khQzow10XjQubFrcvXRUrnrhErhOE6bmAPI
	 07tJl0WqrcT2f9YkBP1clstp2YbARXf9aFfQ0BCulXHAeAxThzpD34K25/3PTl073L1cH
	 EwHDKkEOARKzfw/K8Yr9kJByGR32R9k0nmSpPnUiPLqWXM1vLeJR8mcWGTC5Pk6M87m7j
	 uo20DT6/9HMmFdEaRcU+RFcjJ3/8+Xpkh8p81JNYFZf5Tz21N3RZPbMTSjnsGrakaug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tq/3Bg2E01PccGbXkg/YemVE1FSZZHiVYx0TNyRLiRE=;
	b=fTcA0FHHcH409o7/AeoJdBUBLX55KCh4AoCT86W4jfIklvCoDoawXJYUFlBlMzTcBKvY
	 tzxe2pzevk6sYvd6NeuMGzIflPyB97cBaSa2TYL1+k1Zd/5jJwRCsv8634u87NIIUcSJf
	 vyc9ibqzTokQjyWucofkey4Oss3IjeRprOlUpOFXUZB7FMmR9k6ZEP3deHOJfgtzi4OQO
	 e+h+KLLj7QFsekZC5PdwtQCjxE8Lf6zxdirl6KIBCUZkrTcBdEqikP7S1qMPAX8H3pzMs
	 Al3NfC5LN0JCjDfoIfJckUXzgk9yZ9jmY+E/qFQyzPYLc+qSWzouzFPdF3SsnpeSg+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yv+NK5aj;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFB4606A68B
	for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 17:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFB4606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yv+NK5aj
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so3330474eec.1
        for <linux-mips@vger.kernel.org>; Wed, 30 Dec 2026 09:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652804; x=1799257604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tq/3Bg2E01PccGbXkg/YemVE1FSZZHiVYx0TNyRLiRE=;
        b=Yv+NK5ajnoQ9JHn/aoLiakKZkOnQXepa3cOja95xoDOAyrIpblod6eMChtDkwVdQ7F
         M4vLBWSCBFYz/dqBEyUm2eBkyu26/pH3bqBvsyDACSjHGuF3VFd5Nv5CQ0NOSAKWlnZa
         zThVo8JdE8aCXvPTUwbC0gwA06uj51iHGVxQhxZyKPglMb7INxH1YWOTAA5WJ0JuqVDS
         zzA0447cZGUAga4zGBGrrASw2Ixw9BM3bum0eIHvc+9vpVVrKbz8vRMEtGuo3nMDCvls
         6e6JH0t2XNlXJid4SmO+QBGV10OaLXS9xMMYYJ1K0Aqvv2gJrrwoNQSwYmZHVYO0M6uZ
         txFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652804; x=1799257604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tq/3Bg2E01PccGbXkg/YemVE1FSZZHiVYx0TNyRLiRE=;
        b=KJ+UY10+7OxdU3VhHgG9ZxZ1XfJTXbxxDXVViYafAeOdd4n+8IApc1HfVvTcOG+cMo
         E9ekFt7syqGSj4hglbOka0lx2s3UNTXQQdGAyQlU0NDWHMPAx0G2L7VkihFE6F88DlsW
         6kpiseqxM6K5DWpMu8JCWCyJapKIjTajMqPLKmjJGTTXxPmNp2nkNzHiIdhIT0sLWzrD
         pFNpmv8/ZlFEBSGOp/fHukXp66Khj8iY2Jv6ufyPs8mYGLGTpfG2adA7agNS7QWk99Ql
         exB+BAecMApp0JGI6VovnemlDA0hVNcepGFPmYUhnMeNJCwjOja2S59xjJd+8jSpTBF3
         PPTA==
X-Gm-Message-State: AB4q+uFbWM9Ix79LpJA2nTQ7CEjBQsUJsuiMzPNq5QI1iftj0bf7B/Lw
	FBlF5/8UVxLecMeTmE5+RkPIy8myT5WUJGQvR2GYbWQNDnX9KueS8HuilD/QAw==
X-Gm-Gg: AZFdTZeWoIDGB0mG3sm2FY3fy0VZfqEEwVuE28Bg3v+WJJiOxHlokFb1YM7Isgy4UcN
	JRxB1KcVWnc2S6fRrU+MlhHCTZDR9uTJ36kLNyv0xKVYDTi28/8DOPoQ3EKKPpdgCPYQq0Rc/V5
	avK1LkbC8PxxKXOqQlEqaUNc4t/9N1p5okRCzIDX/usnQtqX5a9Z7jJruZfXJ04fK2FOF9pf2vS
	6Lzx+5JrTPfc65hJ/Kve7H7gv1N1ViDqXLjbdAyhKYIHS0ewbyLiWIY0KAptLkVh4Xqqz92HnoM
	Yj7rgREbN99eqgnvuCnQbcTtExLTDiWHTyPE7F8n++FjONOCIdMvEkzJFGDVtl+VPblIue/fgbu
	EHF5YT1d3dwNME7GpuLl/vZQhdMlJYDhfFBjWfPpfHSGZkwrQi24X5bRIPLMlb6JVDyApksts8o
	8yIjFKJXGHdtXx5FMnld0IKZyOOwCjHRQMahzbNYO4w30rGUU5awu8dhTto1lM9qzlQmHUwhPrT
	Jthb5SF0Cs3roULsbU2wjnywQpZXS1y9ICX1X8hejnSGgg6MEoQnsDBjTlZ1ra7CsCgDVGmfhiu
	wue5MQPpeg3DMvYbJsVTJoayzLTjNTjmewxd0R7dedUEx5Q1lPI=
X-Received: by 2002:a05:7300:a14b:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38b27839a19mr40586665eec.31.1798652803452;
        Wed, 30 Dec 2026 09:46:43 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm46576292eec.18.2026.12.30.09.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:46:42 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org,
	Yury Norov <yury.norov@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Ralf Baechle <ralf@linux-mips.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	kaloz@kernel.org
Subject: [PATCH v2 1/2] lib/test_bitops: Benchmark atomic bit updates
Date: Wed, 30 Dec 2026 09:44:58 -0800
Message-ID: <20261230174459.1131808-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230174459.1131808-1-f.fainelli@gmail.com>
References: <20261230174459.1131808-1-f.fainelli@gmail.com>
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

test_bitops times fns(), but provides no way to compare the cost of
updating a bit. Add two benchmarks that exercise the public bitops so
they measure the implementation selected by each architecture.

Cycle through a private two-word bitmap, using the same bit for all
three operations in a sequence. The first sequence tests the old bit
while setting, changing and clearing it. Only test_and_change_bit()
should find it set. The second sequence does the same updates without
returning the old value. Check the return values and verify that both
words are clear after each batch.

Discard a warm-up and report the median time per sequence over 12
rounds of 50,000 iterations. Allow rescheduling between batches.

Suggested-by: Yury Norov <yury.norov@gmail.com>
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 lib/Kconfig.debug | 13 +++----
 lib/test_bitops.c | 89 +++++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 87 insertions(+), 15 deletions(-)

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..3e8365d81518 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2629,14 +2629,11 @@ config TEST_LKM
 	  If unsure, say N.
 
 config TEST_BITOPS
-	tristate "Test module for compilation of bitops operations"
-	help
-	  This builds the "test_bitops" module that is much like the
-	  TEST_LKM module except that it does a basic exercise of the
-	  set/clear_bit macros and get_count_order/long to make sure there are
-	  no compiler warnings from C=1 sparse checker or -Wextra
-	  compilations. It has no dependencies and doesn't run or load unless
-	  explicitly requested by name.  for example: modprobe test_bitops.
+	tristate "Test and benchmark bit operations"
+	help
+	  Build test_bitops to exercise bit operations, get_count_order()
+	  and get_count_order_long(). It also benchmarks fns() and two
+	  sequences of atomic bit operations at boot or module load time.
 
 	  If unsure, say N.
 
diff --git a/lib/test_bitops.c b/lib/test_bitops.c
index e6f3987ca270..677fe7110be5 100644
--- a/lib/test_bitops.c
+++ b/lib/test_bitops.c
@@ -5,17 +5,16 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/bitops.h>
 #include <linux/cleanup.h>
 #include <linux/init.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/printk.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
-
-/* a tiny module only meant to test
- *
- *   set/clear_bit
- *   get_count_order/long
- */
+#include <linux/sort.h>
+#include <linux/timekeeping.h>
 
 /* use an enum because that's the most common BITMAP usage */
 enum bitops_fun {
@@ -76,9 +75,81 @@ static int __init test_fns(void)
 	return 0;
 }
 
+#define BITOPS_LOOPS	50000
+#define BITOPS_ROUNDS	12
+
+static int __init cmp_time(const void *a, const void *b)
+{
+	return cmp_int(*(const u64 *)a, *(const u64 *)b);
+}
+
+static void __init report_median(const char *name, u64 *times)
+{
+	unsigned int mid = BITOPS_ROUNDS / 2;
+	u32 rem;
+	u64 ns;
+
+	sort(times, BITOPS_ROUNDS, sizeof(*times), cmp_time, NULL);
+	ns = div_u64_rem(times[mid - 1] + times[mid], 2 * BITOPS_LOOPS, &rem);
+	pr_info("%s: median %llu.%02u ns/sequence\n", name, ns,
+		rem * 100 / (2 * BITOPS_LOOPS));
+}
+
+static int __init benchmark_bitops(void)
+{
+	u64 test[BITOPS_ROUNDS], plain[BITOPS_ROUNDS];
+	unsigned long bits[2] = {};
+	unsigned int round, i;
+	u64 start, elapsed;
+
+	/* Discard the first round to warm up both loops. */
+	for (round = 0; round <= BITOPS_ROUNDS; round++) {
+		int error = 0;
+
+		cond_resched();
+		start = ktime_get_ns();
+		for (i = 0; i < BITOPS_LOOPS; i++) {
+			unsigned int bit = i % (2 * BITS_PER_LONG);
+
+			/* Only test_and_change_bit() should see a set bit. */
+			error |= test_and_set_bit_lock(bit, bits);
+			error |= !test_and_change_bit(bit, bits);
+			error |= test_and_clear_bit(bit, bits);
+		}
+		elapsed = ktime_get_ns() - start;
+		if (error || bits[0] || bits[1]) {
+			pr_err("test-and-modify sequence failed\n");
+			return -EINVAL;
+		}
+		if (round)
+			test[round - 1] = elapsed;
+
+		cond_resched();
+		start = ktime_get_ns();
+		for (i = 0; i < BITOPS_LOOPS; i++) {
+			unsigned int bit = i % (2 * BITS_PER_LONG);
+
+			set_bit(bit, bits);
+			change_bit(bit, bits);
+			clear_bit(bit, bits);
+		}
+		elapsed = ktime_get_ns() - start;
+		if (bits[0] || bits[1]) {
+			pr_err("set/change/clear sequence failed\n");
+			return -EINVAL;
+		}
+		if (round)
+			plain[round - 1] = elapsed;
+	}
+
+	report_median("test_and_set_bit_lock/test_and_change_bit/test_and_clear_bit", test);
+	report_median("set_bit/change_bit/clear_bit", plain);
+	return 0;
+}
+
 static int __init test_bitops_startup(void)
 {
-	int i, bit_set;
+	int i, bit_set, ret;
 
 	pr_info("Starting bitops test\n");
 	set_bit(BITOPS_4, g_bitmap);
@@ -122,6 +193,10 @@ static int __init test_bitops_startup(void)
 
 	test_fns();
 
+	ret = benchmark_bitops();
+	if (ret)
+		return ret;
+
 	pr_info("Completed bitops test\n");
 
 	return 0;
