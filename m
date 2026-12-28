Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459319;
	b=UZQh/uGnnmRR+zs3isgPrKu/tzq2yfp1r9WLUfw4o68/AZ883VLDzvSBtW/H4VpljlLz
	 rDYSLTx3OCxyu9Y+rWuxTW3pdBfJzSw7VaP0YRTp0x8NmWLVD9IgctAFQEVNgY2I/4Xzv
	 kcvcdlzU8OFY+QoZKTNxh4irPdCqeWJwB2anZyyvcv7kNFaOrWbhfHeCwEe0EL1bqbhJl
	 +8vivzIj5AcgwLcPOGSNCqfSGnY7sBylAmXbjQdzg9tb2dQWxELiQ6blLKgeC7wi0GMUs
	 HBoHqLAoA0hjXR6uSwazDUeN5QE2LOnDzavw4Vc2CWLJfDCNMFd38ON+U5jYgVuGuTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lEDzx3EhVg9su5ROgenN/FOfDA+A4fY4EVsPzgOIR5U=;
	b=ovZu5WtMl4OiFmblinPHAqUsyNSy3P8dzc5X7zNRzxwqDVZPj8EKOOCftdJSZZ1Z6ZWj
	 rheGDj9dcvS8EWngevlERsg5y1rt574w3kA2kTA0NDHnqTon+zpEeE3SzbzhJqgNU9oZQ
	 Irr9tX84MjvFgCrd0juQoXivVy/y16IvIosqpIs1D9NFMUvxKZpoBPcx5jgXCFtZM+1Vl
	 uZ3LG3ACmVr4C1Wccw54xwd2iCHf1t5F5qbrP8GN6mp2fLJnUnybI3zRHM7j91BzLD/TJ
	 CGx6/kDcTazmDL2RnsXiKHTao+Pen/XmOtWUD7E/OiFhhd69ST4oDmmDo/gclXnqpqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5B08rim;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BC9606A68A
	for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 12:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BC9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u5B08rim
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3101826f8f.2
        for <linux-mips@vger.kernel.org>; Mon, 28 Dec 2026 04:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459318; x=1799064118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEDzx3EhVg9su5ROgenN/FOfDA+A4fY4EVsPzgOIR5U=;
        b=u5B08rimOXGwev502dDxE9MdQEd3A/m7DQRbPFm3974shUEIkv0qev2Dig0O4diSWI
         C5e/D+RpH8uWgQ+gY2rrQjfYaZ2WeWGpY3LhsX67d9HntX142b38VAbzeA9Uh7yZfHiF
         IH8mYyyUKH0lv1NDLVa1Y2Lb2Wzc/WzUWW6B2I6YIMrVxSXQPNGgzKEmOa5qY5oQU6Mx
         iiEaCpHrpo/wXpOnz7pbsRPEAT83th/7PLFtiLekCxbGKx/eCBSR1PPdZ3+dPc14lBeU
         zeLtBM1dYUPDiaMnBj8aKvm5gURVtoErianiFvT0FHO0n8GQs2ERfF75UqwdK7UTBOuR
         FEcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459318; x=1799064118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEDzx3EhVg9su5ROgenN/FOfDA+A4fY4EVsPzgOIR5U=;
        b=LyF/zY8BkiY8/gyWi/EPNhj5RQhbbdN+HdPvmY9WqPByZa4Nd6m7lKMN3mzPuNg9fM
         U4gLaQ+TaM/ZFPuXA2zm9fyI0d4T2g6pA9Z1QSfW4t446QDMvZP/k3VcjIqVrsSSFG6v
         8kJKogG9XdAGhkJnVqb49RBqjqhC/PciLOURuNe3jywfJ1m8StEgLyDcJ3kiaknrTx3h
         hFsADfrqwLYA3ZomLgL7cnrPuUjPe4uZtkjSfQ9xjOyRQE3XPNuGZXgQ6VNJMTW//K21
         PvR9GafyVvpEg8eYPiAHuDRra0XZ4Gk4wr2zeGVcgv+D5dgKDvoUI1zjP/tPEYBj9d39
         0A2A==
X-Forwarded-Encrypted: i=1; AL+hErEmFhIC8HfublovV/E+jREiEiME413QjUYyo8P3fK0lHfOH6hMO6pXxDx7VOQybsMAL85njMNy2pN+l@vger.kernel.org
X-Gm-Message-State: AB4q+uFDALq/lHf6CgN6Aadq0upwQNCbC10shqDT/jRb8VEg5298MMx2
	Dd61sO4yxXvXzBp59DxDrFISmqZw1mtjL41//sD3JoKcFeKJqUfLd5G8
X-Gm-Gg: AZFdTZdeO70hZuyKVdIELRkpwK75a0xhDEz66XU7Smqn5ZxqAqkT9OSFHsVCkn7l/ZO
	87mxZMQhvV14KHFkIfJJ++k9l1G35n1mQnUQzkU2TiVqJeDHMnyAg9yHzKcXmDgmSpifcCAIvk3
	7VdqaECSdHNTl/JlHN+TEzo38SLYeOm2L+MYmlpg2vlKrAfvKXiRBtKJWoQEk4gJvJosvOd/x/M
	aNRLK2fcV3YA7OyWy+iwUrOjqkbJ8Fvp2NypKU4dMp0rZOuJifCZvz3WB5DwMalSeqceLBnLA3v
	ufJqMy9WtmvQii9PFMCSh9XZPLRIvr4nXW2VJKP6EiNV3q/Evjc8MxIqB2qarBI1I08ipdgmMt4
	crtel/vzszTtXGQDC44yZme45M87jynj5wem2siRKztyLqtlCW570e9MgZI2k/lsdzk9xpCS6KU
	xh7E+Zc8EU0BAHi6YHHTeIV/UPz64L2n4OIy/YBob64I9UQAJREpF9ST6hj9tR99/OD3QLXLzlO
	CTqE100hOMaQwXJny4Nj1TuAwc9/xTyWRXSKW3LASAs/LdFXmQTmqALizaAk3e4lYUBnH1C5BL8
	snvtJSyWnQEEEF8voBbYtM+ixQhATvXiCZfSxr2YfRLWIIZCol6LQPXOEhKLrYY0VymNj/NGhZf
	wmkLQyRhdXBBPFRq+Ex7Ruabxjbal3nl1NjFM1fGTR3bFECvM8YQf19xQP+1AeUO78U1F2hMe9J
	ijGl33tbZzLPSZ8uSt/LVFSCulWgta/xLqJMudDSEHlqvydc7k1Gv1yBviX4t6nd30LzUTQE5qR
	CmWd+b8piwzrSp0WGYImOND
X-Received: by 2002:a05:6000:1889:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4f0066a8a8amr30893297f8f.11.1798459317570;
        Mon, 28 Dec 2026 04:01:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm28086500f8f.3.2026.12.28.04.01.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:57 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Paul Burton <paulburton@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>,
	Nicholas Dudar <main.kalliope@gmail.com>,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH bpf 0/3] bpf, mips: Fix the use of gp and two hazards in the JIT
Date: Mon, 28 Dec 2026 13:01:52 +0100
Message-ID: <20261228120155.58498-1-pepe.schlehofer@gmail.com>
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

The 32-bit MIPS JIT uses the gp register for one half of BPF_REG_AX, but
the kernel keeps the pointer to the current thread_info there. When an
interrupt comes at the wrong time, the kernel hangs. This happens with
constant blinding, but also in normal programs, for example with signed
divisions by a register. Patch 2 fixes that.

Patches 1 and 3 are only for CPUs older than MIPS32. The JIT ignores two
of their pipeline hazards. Patch 1 has to go first, because with patch 2
more programs restore ra in the epilogue. I do not have such a CPU, so I
made the JIT generate code for it and checked the instructions of all
test_bpf programs.

Tested in QEMU (Malta) on Linux 7.3.10 with test_bpf and on bpf-next
(204d9a62039b) with jit_insns from the BPF selftests. I built jit_insns as
a small standalone program without its arena tests. All 14 subtests with
constant blinding pass on 32-bit big-endian, 32-bit little-endian and
64-bit little-endian. Without patch 2, the 32-bit big-endian kernel hangs
in one of them (xadd_chain), and in alu_reg even without blinding.

Josef Schlehofer (3):
  bpf, mips: Add a load delay slot to the epilogue of the 32-bit JIT
  bpf, mips: Do not use gp as a temporary register in the 32-bit JIT
  bpf, mips: Do not write to HI/LO right after mfhi and mflo

 arch/mips/net/bpf_jit_comp.c   |  3 +++
 arch/mips/net/bpf_jit_comp.h   |  9 +++++++++
 arch/mips/net/bpf_jit_comp32.c | 16 ++++++++++++----
 arch/mips/net/bpf_jit_comp64.c |  3 +++
 4 files changed, 27 insertions(+), 4 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0 (Apple Git-157)

