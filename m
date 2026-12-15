Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341031;
	b=bCamZSNW+FPnISIXdbi0m5EjtiN6E7v4K+xXRJupZ/Qp9GANgAH0FN84oL7dVcd/li5g
	 mExPHSgaOjDmjb1o+B/6Xm0NhCV2uA2F7s3viygnEaEBPt/lXTWlIemijEVv8dmkiZssq
	 CqnWfRmTnOD39uhTOZv18Gcz2ZOS6+hkbi5d0Jhrl1ej+d5EGxbRk7lFpQtxJapxcUVOG
	 VG/4UVf5PVoaMAexcV1Yw3RrV0aXmYIyBS/fz/bO1mIYb0rZlN7qZiLSPcEaq5ZAgTSGg
	 l3/GOTa6p1iFIB/ZUiCbfGb49PMZaMxHLAetBIlrGgnSyhuF75U0l1W01jmt0t7GPWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=j0zue2EzwG85+WXQqMjXRf8T/04mJxPbEymvfWC2vGc=;
	b=fnqV43eoIkYMppRgTif0oHr4Vn3Th2gXxWGs47BOBXrFZ9BsC8zf94FS31YuQxpb1yMc
	 er1rsYE/VFc6MKs5fsFwdEiddB07vCkTH/gk9totpHfp82mTp3OTXf5ZSzgTKDbToSWBY
	 LSqY3+mkvFtJ8eNEn6448TqmZTHDtJ7CUDfYDONJS6uwajFHHAW9aoNhTf2hkjN4McMQq
	 2PwUiv3bx2uxPAjdWPuSp20nGlcdcEzSb2lzyCAWfT+GieLwgpViLCnrhR3vQv4ltaxnd
	 hpgx7RFlxRbYJU7z4otsROzMNlosLe0aq7sStduoNYIAt6OZ+tbuvUCjXwHA68fSqMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cn9wHDiX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B01606A31D
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 13:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cn9wHDiX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEEBD1F00936;
	Tue, 15 Dec 2026 13:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341031;
	bh=j0zue2EzwG85+WXQqMjXRf8T/04mJxPbEymvfWC2vGc=;
	h=From:To:Cc:Subject:Date;
	b=cn9wHDiXpS/g7sdZL7F0IoBqR7079VCt3ZfewmHuLCAPhzK4mXZ/Jt5GzuE2RzzMT
	 so6o/n8/yC7KHfqB9VkyOPm494xVqmXwh/LwRj8AbvXDex99Rks/LGmF+LqGiuTnG1
	 BnhYQqB6A3jaPqK/HGq7H492PEicAjQPbvh+SCtHmuXgfK2CcaBXUdqXxnzVcDagZR
	 ItyjAIo9x4CZ4IFmxwENyIeqF4ARxR41ehq/sXdJZ62vZC/aDGbFJKpSOBUyGXpq7B
	 y1Q0PYhiY9HpwhFSeP/DowBVBh45Ox5O3uwtiroHkEd0zLW/wNTp/oGZy/MTzIXLg9
	 Tv7g/T7DU6ovQ==
From: Thorsten Blum <blum@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Imre Kaloz <kaloz@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: smp: Stop sibling search early in calculate_cpu_foreign_map()
Date: Tue, 15 Dec 2026 14:23:32 +0100
Message-ID: <20261215132333.90813-2-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1034; i=blum@kernel.org; h=from:subject; bh=C4sGp0aq992fyNaedNPeQgIQN360XdjFGxi5ESx56z0=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNmK9qGCHTfKXGwnnzgg+Pzxx2mLeV6eOSC0tVmZ96D6a 7uWu6oHO0pZGMS4GGTFFFkezPoxw7e0pnKTScROmDmsTCBDGLg4BWAiTocZGW5M1Dtj+CGg3qBh qZI866dZyT2WU+vLReK+Vb3qYFnBu5uR4fsCVSnZW83lNod6t8dHLs66M11G9si+fc1OF7/reS9 eyQkA
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

Stop searching for a sibling CPU after the first match and use bool for
core_present.

No functional change.

Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/mips/kernel/smp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/mips/kernel/smp.c b/arch/mips/kernel/smp.c
index 0f28b4a62e72..d6c57a6bfc88 100644
--- a/arch/mips/kernel/smp.c
+++ b/arch/mips/kernel/smp.c
@@ -139,16 +139,19 @@ static inline void set_cpu_core_map(int cpu)
  */
 void calculate_cpu_foreign_map(void)
 {
-	int i, k, core_present;
+	int i, k;
+	bool core_present;
 	cpumask_t temp_foreign_map;
 
 	/* Re-calculate the mask */
 	cpumask_clear(&temp_foreign_map);
 	for_each_online_cpu(i) {
-		core_present = 0;
+		core_present = false;
 		for_each_cpu(k, &temp_foreign_map)
-			if (cpus_are_siblings(i, k))
-				core_present = 1;
+			if (cpus_are_siblings(i, k)) {
+				core_present = true;
+				break;
+			}
 		if (!core_present)
 			cpumask_set_cpu(i, &temp_foreign_map);
 	}
