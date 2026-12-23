Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029717;
	b=dInAoG6NhHQOrQV2SYwIoT4yo4H0prKqHQP1D6HMFERtA1MNhE62QFRft5Uy0GPg7vUn
	 Bch+Fz5ylWVXNnCxCCbD62tux9ydjRIgeNJC6F5G7hxJKW8Z/8oyJ9lCa4w95BAjOVqiA
	 DxTz1leGm3AqTj+Z3kmgDAwm5vXvZDUr3P2HEmEiOXrP7TxlzvLs94TZ6r74I9I5mAmND
	 CP6Wr+aRiMNGKU3GvCke3sL1QqbJGYikw+cqz+0KmTYWwxfssNa0kGmpuf8bwNmxoooWn
	 +YOQVjBxoNUSJdu/rOAnglfY3JOyF6Om1wrzVJjQVSo6qCBw0DIQHpuGAWkQkD8jiBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029717;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BMdJsXRCEFGwrFt2syQzMyB/eXivgaGjSXKdOxGpA1I=;
	b=qnSll0bOHhCIr24ny90wPPM0i9zCle6QyFvjupK8hXw0+zac2aeaKFnfILjsf6nOQmiZ
	 2X0g8x7JZIVWHCpqbvA6tnmnRIh4qL8IHOvuL1dMK8tfjfL5u9SYCVsGNMulIg4w0sXEJ
	 Hm8wPGajrkp6clXWqXtyw85so0M1N6ug/bGPWEC7d8Fs9YwufiasLXtkbDVU1ejMwAflC
	 ctRSe2Cy/5aPRauScSY9VjLrP/TQjzyEBMjGoWDsn7rZsldzRWZnavERavUS9N2LZX443
	 bx/hqOFKX3bWD5EUo/GwIgUiaiUwuO0DoEMN6+tcP4bJEBc9aHj/jLxaY73Y55KXctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp8VX+ES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D31B606A31A;
	Wed, 23 Dec 2026 12:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp8VX+ES
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422B31F000D9;
	Wed, 23 Dec 2026 12:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029717;
	bh=BMdJsXRCEFGwrFt2syQzMyB/eXivgaGjSXKdOxGpA1I=;
	h=From:To:Cc:Subject:Date;
	b=Bp8VX+ESR9UEw9opSL1H0SpCQJ9K2ioYRBOVF0pXfYwTSgRWnU6uqKA7HEwkPVcA0
	 FNhqO3w0wGVXyiASfz2oXpcZw3StZd1dJeQ5bGG6OYLpVhU9vs6zxGHxNb2DaRMD4u
	 YrOev9jbwKe00G1FEBnfh5xu51ZSuQ7jZHWJRCcY0RA8yjl8OcpaSCUvua8MdnsqYX
	 KEaOiy5hxaqLx8lIgdE+7iqTQW+eTK5LRSo2q3LB58hBDc/4e6nKSWlgcha0oRXwK0
	 cYysYgxgxws/Xlvbe+57UASNDTZPM3f97gsDAZgggtROuf6nXDAc+ZWnJjIzy9eo77
	 cOja5JnpGVtag==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] MIPS: Keep emulated FP condition codes on R6
Date: Wed, 23 Dec 2026 13:41:51 +0100
Message-ID: <20261223124153.31917-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

The R2-to-R6 emulator keeps the condition codes of emulated
c.cond.fmt in thread.fpu.fcr31, as the R6 FCSR has none. Each save of
the FPU context, and each signal frame built from the live FPU, loses
them, so an emulated bc1t or bc1f can branch the wrong way. busybox
sleep built for MIPS IV or MIPS64r2 never returns under mipsr2emu.

Patch 1 keeps the bits in thread.fpu.fcr31 when the FCSR is saved and
leaves them out when it is restored. Ptrace and core dumps read
thread.fpu.fcr31, so this fixes them too. Patch 2 saves and restores
the signal frame through the kernel copy when the emulator is enabled,
as EVA already does.

Tested on QEMU's I6400 (Malta big-endian, Boston little-endian) with
mipsr2emu. Pre-R6 test programs that branch on the condition codes
across a context switch, a signal handler and ptrace fail without the
series and pass with it; with patch 1 alone only the signal tests
still fail. busybox sleep hangs without the series and returns with
it.

Imre Kaloz (2):
  MIPS: Keep emulated FP condition codes in the R6 FPU context
  MIPS: signal: Keep emulated FP condition codes across signals on R6

 arch/mips/include/asm/asmmacro.h      | 17 +++++++++++++++++
 arch/mips/include/asm/fpu.h           | 18 +++++++++++++++++-
 arch/mips/kernel/mips-r2-to-r6-emul.c |  2 ++
 arch/mips/kernel/signal.c             | 19 ++++++++++++-------
 arch/mips/kernel/traps.c              |  3 ++-
 5 files changed, 50 insertions(+), 9 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

