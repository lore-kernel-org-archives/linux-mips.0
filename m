Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832945;
	b=0QF5/sHvyS1u856/0StN8Aori8o7oUwXN4mCuYWlugsCC/p7BRkTs85M4GSqvciNLcjw
	 MdA8kIKxrc4j2/pNAjvjxHv9Am7yF0aV0zzk2qPuE+vwPu0tQFKtvitrjqXREz8lv6Lxv
	 yLwJQ0utu0gtbmXk3SLvtFmNUd29SremH6gfhbOEb30r2S6BG7c5tlpZlTpHMLnHDmn/z
	 GnjxNUF2nDdaFRNF6zZPFyO5QblVW2+VmKWvGUinFP+hBVRmUtJ3tis5PxaSEC1EVuTjZ
	 23edKdTyzfHHB3xtlhXw3uE+ogtpY6ixzqnqsO8depfZ/3kOrZscHWIDDq9cv8VMHmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7Q/Vj32B1PophGRbrenZVXq/KTA2caVu/mcUuayLSVw=;
	b=MybolLQKtpNxigpKw1ivYYVB/qiXyYznKtnmQwZF296sxZJvVFGRKVFPalk4LNYw/k+E
	 0+o55P0KXm2K8ZbbZs0Pn15a95Ob04XeClZotUyrWpPm+gWFRikvp42mjE67R0nQqr/xw
	 YqiniwibW5cgRfC0BIptUlAA8p8lcbBDgrrf6eGqaNezv9vBgv9y7Jn5IZnnC/gui7TWX
	 D0Adie6krMCCRl2W0cnRQiJjRTG8N4qhMi0WD2UFmnUFKmvxoeIKgZqOZUnboWC6CAY1t
	 A6JSLYG3TfRojp5YsYIa1TnIHxEcH24ut+F7cmVroqiVx5EfyHlHUtepsSNTpy8jGxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaZqfist;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F330A606A31F
	for <linux-mips@vger.kernel.org>; Fri,  1 Jan 2027 19:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F330A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaZqfist
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56225046fb7so50544761cf.3
        for <linux-mips@vger.kernel.org>; Fri, 01 Jan 2027 11:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832944; x=1799437744; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Q/Vj32B1PophGRbrenZVXq/KTA2caVu/mcUuayLSVw=;
        b=KaZqfists8iqW/Ib84jLShYft4mNlmLSt+8yRp7i3LfEVRfF+JKT7nFeZsJJ4zHE0S
         VKbqnPGD1S/RhGeRQ8UISsngKDjpsJ6V3nH31XufSqB1fGDAWAOax5fXChF5M1ioHXU5
         XsB5+Oth0u74OGg+ogSVTA1nRJeseWT4feY4joEjRr5c+YfgO6CsDCUFNdsBKnZaXBgW
         Caa2WxrnKNr/n0qPl8p9rOIsVmo1KLJdaZKa/Cjjq2dM6gYribaoEtOsrL67oFlCqZT8
         5LnpedehMet0MyukGeXzzjhiVIYfeAuXgEObgwXLp0PPv5mfxnfeQWNEqYKh5sCyB75x
         IBfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832944; x=1799437744;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Q/Vj32B1PophGRbrenZVXq/KTA2caVu/mcUuayLSVw=;
        b=mTYwMXLcg0F7iOYIyI58istAFqo60+Z8PR3JfTRgbuNN2OEDu1fVaklIgXPi8eJAR6
         NBc0Thf2FsLbrV1mPeKmkuKRhgpV0RBjg8OhUh5gv4wQPCU0EUYT5kHMMvg8jHKwsLFh
         d1DCUky0a20rf7OBZST2SvhbLYKJU+e4YIXSfSVe8LaXunZffL2Q0fYcKDWizfPQeEDy
         7JmMGPA/kSh+stW8aUGVbaKMSmHSB5Mr/HrQjnd+qKdznJ9hnxF/0zTpVX1IjVjchjFt
         u3hUAI7sPLytOcaVnK1ktCt8MeKv5H7NYyYFKYacgKF3ZVHMOl0Dl6aBbmxc7H2tBhGN
         BkOA==
X-Gm-Message-State: AB4q+uGIUyWEGILLbkNXsWR0Kf9wic8ogF9QnofpyIdN7ZlvBbRajPkC
	mdi1GVWaH/MhHcI9b1StRwjoPqV+eBzrzl7IzmbHSIQG6mWanWq5RSAL
X-Gm-Gg: AZFdTZdW3ZhOP0XYasMk+nmSIxVWNugYa0r36vpOL6hEy9pO8SoafFDQBZ8ikXOybAw
	Z4dgAbzZLixDXlYqG7Qmpbnts7lsKerD0akiqW/H8HeRvd+8dr97FDcQGSdRzebxL89W+tChij/
	QKC4cP4FGNdKUkffaYsHQEWYiG/UaEYnY02dSqbUl31TEw63crEL/0226GD7+lAyWb9LQuMBJIY
	S6NcqWzUVesO1i0i7iIbDh16l+ubdlTn82ZkZHVvHcRtzJ2f5fwjj6UtAVVrtuATeZbA/8IXo+i
	5vvaQViyqG8Nw69v2+4Nc2GMMrVH2vtR/wVTmriZqwau3Nae6JK4HQAWFcr4v6AZzv65EyiKzu3
	S+R2XllUkUuyi7ka1xCPjDB+kDIfjtzb4PC/eAV4OOeyO679t/zn6+Y8UfIKnqR011RaXyGTQly
	2G+5YJoPDDBtqF6ojJjiFzPn55vYc/v+V1vh319EkwimbPfIk5ohsijyrNijbtZQJ+T2i8vgR8E
	zBfirB9ecrB8VNM0trOYhBYi1jTgjXriLUj7iwJyAuUtWeC5rVT879YEhmU6VIyr2iugmhxqD0F
	2I/1Wjc+ju35MIqv7QXVJ7qxN7ivdbIA45orGY9EqOf78QMtWlkl94rxibr/l2nkN79XzE4oSnQ
	mEdupK9xxdZ10OaP3
X-Received: by 2002:a05:620a:454d:b0:94f:1ae8:1a26 with SMTP id af79cd13be357-9562ec8dc2cmr5779485685a.77.1798832943801;
        Fri, 01 Jan 2027 11:49:03 -0800 (PST)
Received: from [192.168.25.201] (ool-4355b2e5.dyn.optonline.net. [67.85.178.229])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4ca31sm3067229785a.15.2027.01.01.11.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:49:03 -0800 (PST)
From: Aleksandr Alekseenko <alexan.sergeev@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] MIPS: SMP: do not wait for the other CPUs in smp_send_stop()
Date: Fri, 01 Jan 2027 14:48:54 -0500
Message-ID: <179883293408.4136585.8863038640727984791@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When one CPU hangs with interrupts off, the hard lockup detector on
another one panics, and panic() calls smp_send_stop() before it writes
the crash record. smp_send_stop() uses smp_call_function(), which first
waits for the per-CPU call data of the previous cross call to be free. If
the hung CPU has not finished an earlier call from this CPU, that wait
never ends: no kmsg_dump(), no pstore record, no reboot by panic=.

It is easy to get there. The detector's timer interrupt had interrupted
smp_call_function_many() waiting for the hung CPU, as anything that
flushes a cache or a TLB on all CPUs does.

Queue the stop with smp_call_function_single_async() and call data of its
own, which does not wait. A CPU that hangs does not take the call, as
before.

Tested in QEMU, Ingenic T41, two CPUs, with a module that spins on CPU 1
with interrupts off, hardlockup_panic=1 and panic=2. Before: the panic is
announced and the machine stays there until the watchdog resets it,
nothing in pstore. After: it reboots by itself and pstore holds the whole
record, 55 KB with the register dump.

On a Wyze Cam v4 (T41NQ) with CPU 1 hung the same way, a panic on CPU 0
without the change neither reboots nor leaves a record; the watchdog
resets the camera after 48 s. With it the camera reboots by itself and
pstore holds 54 KB.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Aleksandr Alekseenko <alexan.sergeev@gmail.com>
---

Applies to mainline 4282ca8931bb; compiled there for maltasmvp_defconfig
with W=1. The tests in the changelog were run on a 7.4.0 based kernel
with the same code in this place.

It is merged in the thingino camera kernel, where gtxaspec reproduced the
hang and the fix in QEMU and on an Ingenic A1 board:
https://github.com/thingino/thingino-linux/pull/1

"[PATCH v2 2/3] MIPS: SMP: Wait for secondary CPUs to stop in
smp_send_stop()" (20261214162648.19704-3-rany_hany@riseup.net) changes the
same function. It adds a bounded wait after smp_call_function(); this patch
is about the wait inside smp_call_function(), which has no bound. The two
are independent but touch the same lines. I can rebase on that series.

Not tested: other SoCs, and both CPUs hung at once.

 arch/mips/kernel/smp.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/arch/mips/kernel/smp.c b/arch/mips/kernel/smp.c
index a8c749e..c4d8dd1 100644
--- a/arch/mips/kernel/smp.c
+++ b/arch/mips/kernel/smp.c
@@ -436,9 +436,21 @@ static void stop_this_cpu(void *dummy)
 	while (1);
 }
 
+static DEFINE_PER_CPU(call_single_data_t, stop_csd) = CSD_INIT(stop_this_cpu, NULL);
+
+/*
+ * panic() comes here with interrupts off, and the CPU to stop may be the one
+ * that hangs. smp_call_function() would wait for that CPU to finish an earlier
+ * call, for ever, and the panic would never reach kmsg_dump().
+ */
 void smp_send_stop(void)
 {
-	smp_call_function(stop_this_cpu, NULL, 0);
+	int cpu, self = get_cpu();
+
+	for_each_online_cpu(cpu)
+		if (cpu != self)
+			smp_call_function_single_async(cpu, &per_cpu(stop_csd, cpu));
+	put_cpu();
 }
 
 void __init smp_cpus_done(unsigned int max_cpus)
