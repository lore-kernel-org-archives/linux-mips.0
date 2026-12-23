Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034303;
	b=WczQ5WZzdRv0fK6uR8Z66Ol8FkUb5v8PFvg8fZqGRwZWRpIiXKnN32RX7CU6rj+L7eqM
	 YhW0WMjYDH90Co30UbRVAyDXhI1P4hXOMK7h3enJURTcKCIdEd59ldXCwsRb0Sn0HxA3Y
	 rflzt6NW95Gw+C5nrclKSr3LkCEfbdeBUF5Wm3QkfZsq7yjK7kOxzAVZguM1uueROc2Nq
	 xsjo0Qbh3bdl7ddFMKjgUFoPmlLRu9AqEdrOTw0c4obhDJGZt5BVKukfGE8mEBbYu07Lg
	 mf8/VmYRx20FaI1XVMkLX5ZfIpe1v1+8nLwJeRx3mvEeC58K5/NXnSayiHL0NBOuB2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034303;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lq1IapzviGBAHqpsK/AqbfF8BKuMsH8y/4ZK0BVpDOM=;
	b=nr6n/eDik6i8UZ40/xLcsc7ErnKq5eE1PczRDVWPnbiml9bQ7n94/OnKxDw+lEw51psy
	 mhFpur/7iMkgNBR+KZwlN6H3APu4+yTIIpn30zQzV6vXUUsXmqtSUl6uGaKA5DuSGlsxH
	 5R1uFKY/0Cc+6D1EjPDfEoscOokZJ3VIyDnTJGlU19wbUrDEd7woGZuFjnNbVxkxmB3SI
	 VEUsG/LzCC33ToIX2bKEoC0ZZO430hcEYv5jcNctH8NifEpHAowbChenF+Sd1ifFVzWNR
	 r8XmzTWdJL6m11OK6uMSFEAJyyiGfAyd8zjjkLWkrb3+Z/5znTbgNyaIFmPiIFhlS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8ZjgMZW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D25606A334
	for <linux-mips@vger.kernel.org>; Wed, 23 Dec 2026 13:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8ZjgMZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1A61F000D9;
	Wed, 23 Dec 2026 13:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034303;
	bh=Lq1IapzviGBAHqpsK/AqbfF8BKuMsH8y/4ZK0BVpDOM=;
	h=From:To:Subject:Date;
	b=D8ZjgMZWhp7ZwJVHCwQjYu7jP7djcJ2MU9jHI6P89NSL/stX640cBsHS83XwW3fn5
	 NZ61dgkb0eFVE6r9F1qk9/evU/L/Gq+SxqWvLXsQKMOaB5rd9tyxP7u0vJ7a0RgvdI
	 h16w72HVRTPajs00xHbrKiAKCgqbhemQFw8IjrJZP3SrT3lDqCae8evEFcQzfACXgo
	 4wyJ+xjRiqu+7ows/Cq20lefuWiDWdOznVkFdNd4xPSo3e3eZIyU7K189VSI9PjO1C
	 WWrrfVnQqvMpct0o+j7nKb6ZNiVTwm/hlge2Z8LjK0YqhnQisCbx2luB8HclUkL0a2
	 0T+zljhx5iaUQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: Octeon: Unmap the watchdog boot vector before a soft reset
Date: Wed, 23 Dec 2026 14:58:20 +0100
Message-ID: <20261223135820.28987-1-kaloz@kernel.org>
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

octeon_wdt maps its NMI stub over the reset vector through
MIO_BOOT_LOC_CFG0 and leaves it mapped until the module is removed.
The CN68XX soft reset keeps the mapping, so a restart runs the stub
instead of the bootloader and hangs.

Unmap it in octeon_restart() after the watchdogs are disabled.

Tested on a CN6880.

Fixes: 4c076fb41ac9 ("WATCHDOG: Add watchdog driver for OCTEON SOCs")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/cavium-octeon/setup.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/mips/cavium-octeon/setup.c b/arch/mips/cavium-octeon/setup.c
index 7497be7b9431..af723eddfc3e 100644
--- a/arch/mips/cavium-octeon/setup.c
+++ b/arch/mips/cavium-octeon/setup.c
@@ -438,6 +438,12 @@ static void octeon_restart(char *command)
 #else
 	cvmx_write_csr(CVMX_CIU_WDOGX(cvmx_get_core_num()), 0);
 #endif
+	/*
+	 * On CN68XX the soft reset keeps the boot vector that octeon_wdt
+	 * maps over the reset vector, and the reset would run its stub
+	 * instead of the bootloader.
+	 */
+	cvmx_write_csr(CVMX_MIO_BOOT_LOC_CFGX(0), 0);
 
 	mb();
 	while (1)

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

