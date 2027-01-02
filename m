Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897236;
	b=xqBcKJhfqpALN48rkXLYc2YJEk7n4TRZbC9AE3TC/4W/3mPZ8dSo7X2XBFPTSGlWdEyE
	 jKgPCJAtrffq3VVgE30yHyi3E4MRd8LCNa/qcDJUnygDEDMhrHVg7qiolBraM9EJ5KhDj
	 w8Z6fJkTV1czLmbjg2hM5ThKnkEn27IJrRdcVfIaz8dM/3CMzp2nLonYxj6SPWwmiQu7Y
	 ZgwuJUmiBPaGbr3gjDshqLcn+5521CI6ZUt87gJ82Y7rT4ilhnSsb6FCI2qdbdotL4fR3
	 m0ZwKYbhhUMPnwNuZS0jmrMPxvs55Kcd9I+htuqsU/qhJi+x/zK6maBG3sqfgsdlXsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897236;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=VbinqJmibx33uDYSk0tWrzRXcaOH3ffU8jJXRK2WpD8=;
	b=YIZja4C7HYn2x+GYEK1+EaS2ilnOXMnNN8HynW+za68D5SM9D7/FkA/kTeZd9x9+PGGI
	 eldWrExU81FLY7I9cB4BmF7TnJYy6y0EJ0FLRHsrVBJWUdqlSi0FKyLcpcP6qqVEgx65m
	 jeKjSKfLjedLXTd8mydZh6H0fDcpoYsVCUjW3gtxa7Xdfht4EgwpXeuniWO3gJfA3ydzJ
	 2hxvDo7/IL+V7HODLndG1iyk1iEs8mgWAms9ZbH+XJjzpfqrm/RLcKB3pSFXlWgUTSsKg
	 0jnY36NliO0YKxiPhCSvV42qK50QGnA0x62TWG5rlK/Oi72pTYEoIf70XCxlilQ2Qew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=Hw09sWST;
	arc=none smtp.remote-ip=136.175.108.94
Received: from mail-108-mta94.mxroute.com (mail-108-mta94.mxroute.com [136.175.108.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F81606A683
	for <linux-mips@vger.kernel.org>; Sat,  2 Jan 2027 13:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F81606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=Hw09sWST
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta94.mxroute.com (ZoneMTA) with ESMTPSA id 1a2d6a158b7000b42b.007
 for <linux-mips@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 02 Jan 2027 13:40:27 +0000
X-Zone-Loop: 31a5c2d471dab713fc56d0f31aef8a3b52246435ccf1
Received: by filter007.mxroute.com (Postfix) id 4k1hdK6qCdzWZj5;
	Sat, 02 Jan 2027 13:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:Date:Subject:Cc:To:From:Sender:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References;
	bh=VbinqJmibx33uDYSk0tWrzRXcaOH3ffU8jJXRK2WpD8=; b=Hw09sWSTe+trT50qpjwvQF6thH
	zcd56DiwdEHb1JsyOUGZdhlTh6b+qUrBPxf5ieoId8+V296DL9OPw+R5dH4E8sxKS/nls79pyPAY0
	0ZWG5aznWUxjBGRs06XS9UgCGMfMR4i0uxRP7Ijo3sd6YWf+emIPZWIs6g1yZpBeib6U3iwL8B3Qm
	IegRomJNvCi+QAYck+hI8fNju8y5UFaTDQjYSuqiqvdCkTrVXbzNlpstrgadx7dQWB0nl+pmm/6u4
	IpAQFHynj9nexWnZOlL9nvxFCsPPiRlvoNBTfOzP/2GSDNt1c2aBypGl/HHNxsH8y5cuCx2MPbIGe
	MZhaSEfQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xjzLH-00000001gpr-338X;
	Sat, 02 Jan 2027 14:40:20 +0100
From: Dra <oss@bydra.dev>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Rob Herring <robh@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MIPS: Reserve the kernel image before scanning reserved memory
Date: Sun,  3 Jan 2027 00:40:09 +1100
Message-ID: <20270102134009.49893-1-oss@bydra.dev>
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
X-Authenticated-Id: oss@bydra.dev

arch_mem_init() calls early_init_fdt_scan_reserved_mem() before
bootmem_init() reserves the kernel image, so memblock still sees the
image as free during the scan. The scan allocates memory: dynamically
placed regions of /reserved-memory and, since commit aa05faf81583 ("of:
reserved_mem: allocate and map the reserved_mem array early"), the
reserved_mem array. The array is always allocated bottom-up, and so
are the regions on MIPS, which sets memblock to bottom-up. Such an
allocation starts at the lowest free address, and no longer behind the
image, since commit 2dcb39645441 ("memblock: do not start bottom-up
allocations with kernel_end"), which expects the image to be reserved.
Both are placed on the image if the free memory below it is too small
for them.

QEMU Malta with the kernel linked at 0x80000000, as on several ralink
SoCs, without the /memreserve/ entries of malta.dts and with 20 static
regions:

  memblock_alloc_try_nid_raw: 400 bytes ... fdt_scan_reserved_mem
  __memblock_reserve: [0x00001000-0x0000118f] ... memblock_alloc_range_nid
  ...
  __memblock_reserve: [0x00000000-0x005304cf] ... bootmem_init

After boot, 334 bytes of kernel text differ from vmlinux, in
show_code(), die() and do_mcheck(). The machine still boots, as none of
these functions is called during a normal boot. A dynamically placed
region of 1 MiB in the same tree is placed at 0x11c0, behind the array,
and at 0x1000 in v7.4, where the array is not affected.

Reserve the image before the scan. The array and the region are then
placed behind _end.

SGI IP27 and Loongson64 with NUMA have their own bootmem_init(), which
does not reserve the image, because their memory setup does. Leave them
as they are.

The problem was found, and the patch, its description and the tests were
written, with an AI coding assistant (Claude Code).

Fixes: 2dcb39645441 ("memblock: do not start bottom-up allocations with kernel_end")
Fixes: aa05faf81583 ("of: reserved_mem: allocate and map the reserved_mem array early")
Signed-off-by: Dra <oss@bydra.dev>
---
Found by reading the code, then reproduced in QEMU. Nothing was tested
on hardware, and I know of no affected board: no ralink tree in
mainline has a /reserved-memory node. The three MIPS trees that have
one (ingenic rs90, mobileye eyeq5 and eyeq6lplus) have free memory
below the kernel and only static regions. aa05faf81583 is not in a
release yet.

Tested on QEMU Malta, mainline f69035c81d74: 32-bit with the kernel at
0x80000000 and at 0x80100000, 64-bit at 0xffffffff80100000. At the
usual 0x80100000 the array only lands on the image once all memory
below the kernel is reserved, or when mem=64M@1M makes the kernel the
start of RAM. kexec-tools passes mem= in this form to a kdump kernel; I
did not run kdump. A region of 1 MiB needs neither: with malta.dts
otherwise unchanged it is placed at 0x1040 and ends inside the image.
The patch moves all of these behind _end.

Build: arch/mips/kernel/setup.o builds without warnings (clang 20, W=1)
for malta_defconfig, ip27_defconfig and loongson3_defconfig, and for
the 64-bit Malta kernel above. For ip27_defconfig and
loongson3_defconfig its code is the same with and without the patch.
IP27 and Loongson64 were not run.

One change in behaviour, only for a device tree with a static region on
top of the kernel image, which no MIPS tree in mainline has. A no-map
region there is now rejected ("failed to reserve memory for node"). A
region there whose init function fails is freed together with that part
of the image; until now bootmem_init() reserved the image again
afterwards. In QEMU, a tree with an unaligned shared-dma-pool region on
kernel text boots without the patch and hangs with it. From reading the
code, the architectures that reserve the image before the scan, such as
arm64 and riscv, already behave like this.

Not covered: the initrd is still reserved after the scan, and so is an
elfcorehdr that is given on the command line without a size. With no
free memory below the kernel, the allocations now start right behind
_end, and an initrd loaded there is not protected. Moving the scan
behind bootmem_init() would also cover the initrd. I did not try that,
because it changes more.

Related: "of: reserved_mem: Reserve /memreserve/ entries before
allocating memory" makes the scan avoid /memreserve/ entries:
https://lore.kernel.org/all/20270102032634.92576-1-oss@bydra.dev/
On Malta, where the entries cover all memory below the kernel, it moves
the array and dynamically placed regions from the YAMON area onto the
start of the image. With this patch they go behind _end. The two
patches apply independently.

RISC-V had the same kind of problem with its DTB: fc91dacd0c2b ("riscv:
mm: reserve the DTB before scanning reserved memory").

Stable: the dynamic region case is in released kernels; v7.4 shows it
in the setup above. From the source it goes back to v5.11
(2dcb39645441); I did not run anything older than v7.4. I did not add
a Cc to stable because no affected board is known. I can prepare
backports if you want them.

Based on mainline 4282ca8931bb.

 arch/mips/kernel/setup.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/mips/kernel/setup.c b/arch/mips/kernel/setup.c
index 3df085cb92..5489c3a052 100644
--- a/arch/mips/kernel/setup.c
+++ b/arch/mips/kernel/setup.c
@@ -289,10 +289,6 @@ static void __init bootmem_init(void)
 	 */
 	init_initrd();
 
-	/* Reserve memory occupied by kernel. */
-	memblock_reserve(__pa_symbol(&_text),
-			__pa_symbol(&_end) - __pa_symbol(&_text));
-
 	/* max_low_pfn is not a number of pages but the end pfn of low mem */
 
 #ifdef CONFIG_MIPS_AUTO_PFN_OFFSET
@@ -655,6 +651,16 @@ static void __init arch_mem_init(char **cmdline_p)
 
 	check_kernel_sections_mem();
 
+	/*
+	 * Reserve the kernel image before the scan for reserved memory, which
+	 * allocates from the lowest free address. SGI IP27 and Loongson64 with
+	 * NUMA reserve it in their own memory setup.
+	 */
+	if (!IS_ENABLED(CONFIG_SGI_IP27) &&
+	    !(IS_ENABLED(CONFIG_CPU_LOONGSON64) && IS_ENABLED(CONFIG_NUMA)))
+		memblock_reserve(__pa_symbol(&_text),
+				 __pa_symbol(&_end) - __pa_symbol(&_text));
+
 	early_init_fdt_reserve_self();
 	early_init_fdt_scan_reserved_mem();
 
