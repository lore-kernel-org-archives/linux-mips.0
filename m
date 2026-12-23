Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047110;
	b=QHn2GvgVGchmJyXe27alndtksuuicHXlyvlMnxoTZmMhojILsHrDFRLedhhpeM1ETFcz
	 0pcFwJoBwhw/lGCUsRJfFNshwsgdWfFVjmPBfiA/3DAbAbcIIG+qxFoI5QAA2U7tnBlDa
	 q5Iv+gFMmPlTcjG98x6cz1Vu/F/XyMt4rce1KA+sPrA5mwlJMSvYf9L6hNsk8+waE90XL
	 o9xfRoQ1NXO0+zjyrPw4UnuzT2XftjUDQir8t/5UV+4fL/ujNh5E/cRsvWHRHfs6CKaij
	 pusUzO8Y0Qjk8avhW+I0AeMW3bcUmb3x5zCy798+YKuZ7xoGIfCVi99LmwP/RN5jtNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047110;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=91wYH8NaVyWQJU/RS/zQ8Xu4mc3So1D5MNQ0JnGTuOY=;
	b=2RnwQPK06eMqp/O7DAvQujvH+1kxVm02q6Qj/qorjTaCuapvUu1vx519yvQFLqxSpKCs
	 aijBMjJyQ15H0iJDA01Q2HXQ4YRs3yMtX7gLr5pBTFy7svi3g2VhYzIViSRSh0nT1LLuv
	 qyKuy94dfmOpUGHQavzt90NWS0CgXjWODiBzLQ0d21rO027imy1M2kA5jJrN07kFtK5/7
	 frzqXj9rB5CBlhw7XWhsu7PMUEILtOHv84DUSYVmgj2ecwd8JE30RI+G4Co6p8WSHaUBh
	 eb3288H3G3nIzgsfIb0vvzyvJFGQ06XHioRtVnshhn7dBETd04mYAt+YO7GWCqxXcIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuUVUNd3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B782606A31A
	for <linux-mips@vger.kernel.org>; Wed, 23 Dec 2026 17:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuUVUNd3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C505F1F000D9;
	Wed, 23 Dec 2026 17:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047109;
	bh=91wYH8NaVyWQJU/RS/zQ8Xu4mc3So1D5MNQ0JnGTuOY=;
	h=From:To:Subject:Date;
	b=BuUVUNd3XNsWtEy4S3Pjkniz45R2uBtGs1GZPHxMGqeaFlEPgzKDvHY7UnEF5e43A
	 v1z/si6f6moObA0P4RBdyPBUH410Hf93ewdkgsa0MG7Lb0kgcMr0wbl2/+S7QVG4D2
	 B+uA5IY5t8b4BCB7mdsUuz5s+Nnbed6mQFCAoSfVoFO/w7/XS27+ufTYNzW67gtLvm
	 GBOUNNul3CjPRQTPeZFdsy5TnDkzF1o5nMK579O8XngJtWaUt61TZ/inxXRiP9pmqs
	 /DLcNSc9uRMjNfdgU8YhdO4OHhWXgwKziPrWJtq+EDA9jN4q0WEYy6nmG7dJvpWMJk
	 hSnW/HFyaMa0w==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Subject: [PATCH v2 0/2] MIPS: Keep emulated FP condition codes on R6
Date: Wed, 23 Dec 2026 18:31:44 +0100
Message-ID: <20261223173146.9669-1-kaloz@kernel.org>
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

Changes in v2:
- Patch 1: include asm/mips-r2-to-r6-emul.h from asm/fpu.h only under
  CONFIG_MIPS_FP_SUPPORT, where fpu_emu_cond_mask() uses it. Without
  FP support the header's static mipsr2_emulation was unused in every
  file including asm/fpu.h, which broke -Werror builds of
  econet_en751221_defconfig (v1 review).

v1: https://lore.kernel.org/r/20261223124153.31917-1-kaloz@kernel.org

Imre Kaloz (2):
  MIPS: Keep emulated FP condition codes in the R6 FPU context
  MIPS: signal: Keep emulated FP condition codes across signals on R6

 arch/mips/include/asm/asmmacro.h      | 17 +++++++++++++++++
 arch/mips/include/asm/fpu.h           | 19 ++++++++++++++++++-
 arch/mips/kernel/mips-r2-to-r6-emul.c |  2 ++
 arch/mips/kernel/signal.c             | 19 ++++++++++++-------
 arch/mips/kernel/traps.c              |  3 ++-
 5 files changed, 51 insertions(+), 9 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

