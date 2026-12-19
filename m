Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711201;
	b=pSvhDrlypGyS35WOa++3L4dUdWyKfPA3zx0/NSaXrciu5oBoqfVd930q74/oIWnefsVS
	 NMr2bhlQMKwp/g07K2MMpZnmg3twic0nzdpcx/yu0kT8NWWzpyWQpjIUs4FLUpwr/69Po
	 g+LEIpcG2LgboecYXyjEFp/YPWUVb3z6/xyQJnnWrs/aSU2J2qfQmUNryLUOLq1PIQBwB
	 pKSmanxKOhhsmRWTI3jnpqhSCCiQowdRNjety2OvSgicmsWLVvRKTRnQGTQiEV9CN1r7l
	 g7PChy3eVoOuZlhLtBi3U+cECn21uL10RkkkQPslV21DSXSuofoKcRrff8O8Al7++Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3jp40uFdg7qnMh+4zw0IFK6pNlJcVIs8zHIqoDRrnkQ=;
	b=30VIFidi/fohVYCjHs1tePf6T+CyE3Ykca2/xkLyOfKIQO+Iu9kZbehihX4VQjGwsxv4
	 ikq7BU390mkuH8vN62dcxVQdDwCjVGD/IMpXJqZjwQJR/1MZqVgjDWYja4On5vRACSSTt
	 r+oOShpFctQH+dT5dNHYq/IBUnUPnNDh9FJyESg4KovNT3VZfXo9BCh7x7AIyf8TucaHU
	 qmW1QQFPf3FrMBC3IRVkxzqy7jXWdk9XZzoVukRxnxukA2r4kCOmelh9MN53NWnkH0XMg
	 XD55uQSjn3/wO7mAGa6F7aalTiIX0C4vlqf8afXTYTSrcit84mG5w6z4UG+fXDs3k/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgN9aJLt;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EB4606A334
	for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 20:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49EB4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgN9aJLt
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so7497567c88.1
        for <linux-mips@vger.kernel.org>; Sat, 19 Dec 2026 12:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797711200; x=1798316000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3jp40uFdg7qnMh+4zw0IFK6pNlJcVIs8zHIqoDRrnkQ=;
        b=MgN9aJLtSpsxC/5sw6VyYOY7+Tpx6taTEBK3PxeuZPoM0h3oyOh+/C95UW+c+4v3DS
         4hLT+2DKTHonKZK1UTk9RBdAldPYUwT4ZA5cEOaRf7/Bm71ka8fsJsNh7kbXECTj5E5T
         WKkbU14VT4my4IMhEwGaMw5NffBu4fuKaD9jlXHmqaGKXKC6bcTIaxeqz37O5kg75Wy3
         K27A09dtY9l2ueuMEXFIvZk8A+qdGV5oBeywwb8GeCho70VcOrIu0cBKSdLKIk/zttEt
         ZLhj0xrS4QNFHD0HYpNY76H5CSCrpuG4P+gUzLE+XCIP1/2t6bshL6RzrViUAzdgjUi5
         0eXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711200; x=1798316000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jp40uFdg7qnMh+4zw0IFK6pNlJcVIs8zHIqoDRrnkQ=;
        b=ZN2w4V+yqmjKsb5anbhH3+dODH9XqHZpkETImKgrqlHiPXmWmmLODjkBcF0JkPnWfN
         V7HSobyyDZbhHVGEHHK+rWXHHCODBHxWajJ6C5ccrDUb/YG4hJLGIZpefcDpXEe/rPCV
         ACR32yOR44zwxEL2sf9I1FNLY6HolmGMS34j7mZ8D9oFiSwnF9pSQbYourKOEDIPsesD
         hphX6p7gSmthmnEhWzpSpoQEsKeoxECVcgI738mWzfAILoOh8SeJy0rmsnWI0YRXEfA4
         GNjqnTA0ZSzeWCaK0KR4jbXSQI21K4cAFuZsf4xVxV5PbweSgIvQb0+Zje5A79ETx8Y2
         1BFQ==
X-Gm-Message-State: AB4q+uGlpUqIXc9mtSP1vMeosWz9xnq7N+BSGyBH/6DoiffVgKEUp+l5
	NL7DCrDVAl31aMjP9uHDR5jY9HFX9DJSzGYoGaZDG54nL+v8b8zLLYv2I0Wwnw==
X-Gm-Gg: AZFdTZfsXYK2OBgadlBYQabjBLpabo+zpQcOG6dFy/fMwDP4y/m+6vRRspV6SfkuLih
	aNGpPYXaZgW8r/pg8OSZ+b+7SgeJFLbyVzmJ54CcBEWC3zG7wy9yiKXYtHEoIMuU+6r7DM3eANu
	LcK9k06q7z6fcEzxGvGXgKE+7RHZ1j/b/8K6vp7Bq7ndqh/Tdz1+MBjt03pxEDYFCDNcYPQOulL
	njdhT+WiFOC95A4Ik/JOMfc8g5TERCxH4moGH4t7UkpQymP4CtEo643KjI9cT6SvE0hlopZgm1v
	mM6Lp1PrIC0wkIDenbgXq5JnH4i/OAa71WuArN0Lld2oe0eD5c9CyNA0mwmtnLo3cmA7TCo0+l2
	ZDMNekVNu1SbWbNnnlAToCojlNBiSIRiXKshy1i+w5XNob19sLS6fggLT4+9iO79IzFQo1QYfXz
	v3nmHBOjcPB+LxUxYMCrNUZZX46/m2c6iVgZDSs4o7FVfbGZQ7jSxvVHuSsO23b1oI4q6DJKEuX
	7KGD6FD8wr/hdJf0EK1C03HJH8uWZsaKXSDPv4f/cQnXMEUREIiD9ukRvZs+/vGq210w+yaOkE1
	1VlSefAED1Jwq3gZyBlMuO8AJuhu0eH0BSvmVORfIezPsTatROc=
X-Received: by 2002:a05:7300:3243:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38a9cfa4ff4mr3704713eec.21.1797711200125;
        Sat, 19 Dec 2026 12:13:20 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm9328032eec.12.2026.12.19.12.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:13:18 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MIPS: Use the generic exception table header
Date: Sat, 19 Dec 2026 12:12:22 -0800
Message-ID: <20261219201231.1920984-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

MIPS uses the same pair of unsigned long addresses and the same
fixup_exception() prototype as asm-generic/extable.h. Only the name
of the second field differs.

Drop the private header and have Kbuild generate the wrapper. Use
entry->fixup in fixup_exception() and do_be() for the address at
which to resume execution. This preserves the layout of both the
exception and data bus error tables.

With CONFIG_MODVERSIONS and genksyms, the field rename changes the
module_layout CRC, so versioned modules need to be rebuilt.

Boot tests on 32-bit and 64-bit MIPS hardware and QEMU confirmed that
faulting user accesses still return -EFAULT. The generated code and
exception tables were unchanged.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/include/asm/Kbuild    |  1 +
 arch/mips/include/asm/extable.h | 14 --------------
 arch/mips/kernel/traps.c        | 12 ++++++------
 arch/mips/mm/extable.c          |  8 ++++----
 4 files changed, 11 insertions(+), 24 deletions(-)
 delete mode 100644 arch/mips/include/asm/extable.h

diff --git a/arch/mips/include/asm/Kbuild b/arch/mips/include/asm/Kbuild
index 9771c3d85074..bf99fa191eec 100644
--- a/arch/mips/include/asm/Kbuild
+++ b/arch/mips/include/asm/Kbuild
@@ -7,6 +7,7 @@ generated-y += unistd_nr_n32.h
 generated-y += unistd_nr_n64.h
 generated-y += unistd_nr_o32.h
 
+generic-y += extable.h
 generic-y += kvm_para.h
 generic-y += mcs_spinlock.h
 generic-y += parport.h
diff --git a/arch/mips/include/asm/extable.h b/arch/mips/include/asm/extable.h
deleted file mode 100644
index 78d0ae156058..000000000000
--- a/arch/mips/include/asm/extable.h
+++ /dev/null
@@ -1,14 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-#ifndef _ASM_EXTABLE_H
-#define _ASM_EXTABLE_H
-
-struct exception_table_entry
-{
-	unsigned long insn;
-	unsigned long nextinsn;
-};
-
-struct pt_regs;
-extern int fixup_exception(struct pt_regs *regs);
-
-#endif
diff --git a/arch/mips/kernel/traps.c b/arch/mips/kernel/traps.c
index 19a8946e14ae..61f8830424f4 100644
--- a/arch/mips/kernel/traps.c
+++ b/arch/mips/kernel/traps.c
@@ -449,7 +449,7 @@ static const struct exception_table_entry *search_dbe_tables(unsigned long addr)
 asmlinkage void do_be(struct pt_regs *regs)
 {
 	const int field = 2 * sizeof(unsigned long);
-	const struct exception_table_entry *fixup = NULL;
+	const struct exception_table_entry *entry = NULL;
 	int data = regs->cp0_cause & 4;
 	int action = MIPS_BE_FATAL;
 	enum ctx_state prev_state;
@@ -457,13 +457,13 @@ asmlinkage void do_be(struct pt_regs *regs)
 	prev_state = exception_enter();
 	/* XXX For now.	 Fixme, this searches the wrong table ...  */
 	if (data && !user_mode(regs))
-		fixup = search_dbe_tables(exception_epc(regs));
+		entry = search_dbe_tables(exception_epc(regs));
 
-	if (fixup)
+	if (entry)
 		action = MIPS_BE_FIXUP;
 
 	if (board_be_handler)
-		action = board_be_handler(regs, fixup != NULL);
+		action = board_be_handler(regs, entry != NULL);
 	else
 		mips_cm_error_report();
 
@@ -471,8 +471,8 @@ asmlinkage void do_be(struct pt_regs *regs)
 	case MIPS_BE_DISCARD:
 		goto out;
 	case MIPS_BE_FIXUP:
-		if (fixup) {
-			regs->cp0_epc = fixup->nextinsn;
+		if (entry) {
+			regs->cp0_epc = entry->fixup;
 			goto out;
 		}
 		break;
diff --git a/arch/mips/mm/extable.c b/arch/mips/mm/extable.c
index 81bc8a34a83f..2d3791279ff1 100644
--- a/arch/mips/mm/extable.c
+++ b/arch/mips/mm/extable.c
@@ -12,11 +12,11 @@
 
 int fixup_exception(struct pt_regs *regs)
 {
-	const struct exception_table_entry *fixup;
+	const struct exception_table_entry *entry;
 
-	fixup = search_exception_tables(exception_epc(regs));
-	if (fixup) {
-		regs->cp0_epc = fixup->nextinsn;
+	entry = search_exception_tables(exception_epc(regs));
+	if (entry) {
+		regs->cp0_epc = entry->fixup;
 
 		return 1;
 	}
-- 
2.53.0

