Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351478;
	b=hfhSQLgdQM7k+zBWmcj0I3Seq1fmhGZj2Uo7rE625Sbyebqo5mUDSwVTvdOWbDn5pL2a
	 FJg+IMjm7stv+YsZpnxrpUjN2uo4DV/7gjG++UvUwufP7PEtsv01NmPZ1YV227kRYtweJ
	 KIa1shanwUC/r0KdcpMTvqvWTRbGbueZB7fY2SaDqcVxr90vLQ8bEhRyS7TpddLHe9P8R
	 IfsoXQ72du6C/uk6Zq9MMXDDehF5nq0MjQH5xFRk4imTJ+rnpHbsqATdtGEpEFn8Z94iX
	 lPVYu2YWo4WQ+uTnLRoA1+Zw/tIZG90e3GN4G4hdr2NxDPxmaPFGx0gowe0RVSDx+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351478;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=l6uaQv7/xVyUVnF947VMGF9xbD5OgoS1wUPjJJdKjGc=;
	b=ZBD/LHlwerHemmeXMwRl/g/eI109gWShAJEtMvbxsJN1Nkf4D1PyJdWj+POEthZuzIsk
	 BYJTlrL6FwW0a9+bhwjlC0JVMlIthRrwr5rj5Q1pnyBZUNF5xza3WUJUXDqd9/7fbDknp
	 /IQUgpkOfjOsBcsNQ12cr/EH8c3qDPoIIwUXND0iJkwX+z9E3s3hSzNXrs1H9ekbT7Vws
	 IqFwWO+Yxo8JGAgJ9PaPQNYbmA7MFVgn3YikCeKYoUzczNSVCu/Ue+ix5rzxSLK2g7qLf
	 gruoFiOeAeCUBTNfiueJjsZ98LiyNd2VzySO8rtW4d/3j6PGXVJ7WzArhfW8LJ1ms5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f0qwiNNs;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614EC606A322
	for <linux-mips@vger.kernel.org>; Fri,  4 Dec 2026 02:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f0qwiNNs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=l6
	uaQv7/xVyUVnF947VMGF9xbD5OgoS1wUPjJJdKjGc=; b=f0qwiNNsBQSpnZupzd
	fjQzBNTXuh8lZqhchI7GODwe/J6y4TwQHMLqKNwSaKXvVhpP0C6Vz/0vy035qcCQ
	8esWgyvyD/62+ssx4uwLsXOLus6Pvg6EhQDW2+C7ftNWVoTmWO3juYNua0VW+xu3
	DAVLrcSyc+D+PFLbYmlSv5tLY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDniZPoJRJrq_kAJw--.37020S2;
	Fri, 04 Dec 2026 10:31:05 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] MIPS: malta: use IS_ENABLED(CONFIG_BLK_DEV_FD) for floppy activation
Date: Fri,  4 Dec 2026 10:31:02 +0800
Message-ID: <179635146281.74470.806921509153881113@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:QCgvCgDniZPoJRJrq_kAJw--.37020S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kryxur13Aw4rKw4fuw4rXwb_yoW8Cr18pF
	Waga1UKw4DGFyj9ayxZay8Z34rZ3Z3Jry2ga1aywsrZa1YvryIy3yftrnrAF1UJFWvq3Wr
	ua40gF17ZF45Aw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUhvtXUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gniq2sSJenVsAAA3+

The Malta board setup that activates the floppy controller is compiled
out when the floppy driver is modular. Some firmware already enables it,
but the board code exists for systems that still need that step.

Apply the same IS_ENABLED condition to the helper and its call. No
floppy module entry point is invoked by early setup.

The issue was found by our static-analysis tool and manually reviewed.

Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original Git import already contains the built-in-only guards on
both the helper and the call; no specific introducing commit is known.

The patch was prepared with Gemini and revised with Codex assistance
(Assisted-by: gpt 5).

Built malta-setup.o for MIPS with Clang 18.1.3 and W=1, using
malta_defconfig and BLK_DEV_FD=m. With the same resolved configuration,
fd_activate was absent from the preprocessed setup code before the
change and present afterwards. No floppy controller or old YAMON
firmware was exercised.

 arch/mips/mti-malta/malta-setup.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/mti-malta/malta-setup.c b/arch/mips/mti-malta/malta-setup.c
index 816570514c37dbc73a2172f4ab6698aa59a20f4b..db8e296c486037dea0b7a9caf0a97707b8a991f2 100644
--- a/arch/mips/mti-malta/malta-setup.c
+++ b/arch/mips/mti-malta/malta-setup.c
@@ -68,7 +68,7 @@ const char *get_system_type(void)
 	return "MIPS Malta";
 }
 
-#ifdef CONFIG_BLK_DEV_FD
+#if IS_ENABLED(CONFIG_BLK_DEV_FD)
 static void __init fd_activate(void)
 {
 	/*
@@ -227,7 +227,7 @@ void __init plat_mem_setup(void)
 
 	pci_clock_check();
 
-#ifdef CONFIG_BLK_DEV_FD
+#if IS_ENABLED(CONFIG_BLK_DEV_FD)
 	fd_activate();
 #endif
 

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

