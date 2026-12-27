Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366160;
	b=a9i+vNJ33t/k+aEmbAKZjrYssqZuQ+0oa8NuDjaA81SImBtlU2ULsWhcHBCOX1ggUAFV
	 e2x8+BjbXA/G7fYSdVUWxWFet+xEoFG5ddC3mmUGYj2/1/pyxYcYTOXZdcH77T6GfJUcc
	 uJYg1RLKlcrPockgBFDpjXars6fK57J2lPb6X4KUequptxH4RNCouiOKYn0TlGOXZP9M6
	 t0Daf+anOtpAUt7GkV8KHNNFrjM26NPGUkoE1jzS+xItPAzWhfQ84j5nCsXDib+j6x4fd
	 VzjftkWoXIOB3isZAyXfSt7jt8u87QJTX+co/kYErHFsyQEm/HqTXM8pKTIqRVrX2+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=C8AuEnoC4unHcpqxZqYjrHru5j3e4PtdBiapEENmyR0=;
	b=qFu+/F8rvBA26GWvNC1EkE5+LdWNKy+LkX7/enKtqjr//qfA3Jd/PPbncOO+dxtSv2V5
	 zlH863Q3WPPllfcDRals/UOhKOj1VImS6b2uazH6ReU9C25sByMAIxbMJq4R8dRpCxOdK
	 clUQwFqIFbytv8ap3O71i5egrqQvv+O54Kevg6Flp6B6tYq3jMzWFDtJYW8iN8SZz6spK
	 0BOgnTTkKGRBxUD6ZCNuX3CSz7wOqoDQuVdfIaxU4WSnYLfsZqQVO8qWbBm5CozeFwECK
	 5mJYulgRIXZmonAZh+7+zppaYGk6o5SZbhcF4P3ORA6JIkwhOIWjeG7IQoPDsaEVhgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9cnYr4s;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677CA606A31A
	for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 10:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9cnYr4s
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so29817535e9.3
        for <linux-mips@vger.kernel.org>; Sun, 27 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366159; x=1798970959; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C8AuEnoC4unHcpqxZqYjrHru5j3e4PtdBiapEENmyR0=;
        b=l9cnYr4sK7lUU7d616z4HFgCGeIEDowsYA/Mg+xyADSQ1NHCMCippOdS8brSOKc9VB
         8EEjtjjF7afAVjwmSPBFx5iehgtezX6EkBq2qLXhDWPFja3DawZde7AQo5oJR8M2nUi6
         QbQqJXk/QkoLxfj1lOS0Ek4WGBKMrFpHV4aJ6bZsqXlWKBRkTH5dTST7mqyDqBM3Ccv+
         jmLRahI6DW/AK6bhbgf0RmjlMWpSYRxqU/dndixA7O6NtUTZ3k79yJ2gu5j5s8XnXsGW
         u1SbEZ14BFp94omRVBcfX1fyAk2wAjO4qdLjEF/pcT/oefUDJYCpQZYfVV85Vq5KgKbJ
         N5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366159; x=1798970959;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C8AuEnoC4unHcpqxZqYjrHru5j3e4PtdBiapEENmyR0=;
        b=GaG4kR3+2tGkaAh0ukAUnHybaabFijiiDE+yk5LJZ92j05ftHTyZmxmpxaxakRW3Hy
         t7Egp8IG+PsHVMjfkF3AzQY0DROTRptV2NhUqqxOYrvCQfWWXgUEitvXYd7H6A+19McZ
         RZMe4RR+7wgij76VwVg33sNU24JOB7O2Xe3zrOjFg8rREGSoS0Ft8j2XwRHaFQRLg5rO
         WDWthJK/7nD6ds+kv57iSdkfwAF3m+uGrSx2L7KOX0bgPxDGDUANzNEbXL1AsIPZGSwo
         Q3NgLG8clb9DyK2xof1fY9+pRxZEkS0f/lOz4HfvuM+NoTUCSpc5E11q2MBTLNrXqtbo
         W8xQ==
X-Gm-Message-State: AB4q+uEqlG4Av72OfqDfh22FvYfOOq2oF21TQ8Hyt85iVi5W9zyXeZ51
	fluZydGQSHkLPU2KYoHvpKBN9NU3twoZGTFsyll+GzOduY/fZAg70KhL
X-Gm-Gg: AZFdTZf0S9bdhXIVJcdE8YO7X/hM09j6NMrPoH8w7LFaMwnYiN9kHK0MlNdguyWkJC+
	fdZ2RO5BhChEIWNbKfQYn6g98spwCGxEEnExuYAPsxtOHhW4Q1olEE9q/5pJIiwyOwx+VdqwNW6
	y9k0mDDu7aZgP0+WTvjqFYo5ZZ82ANzrnHV+feKFzDGDeQI1a3hY25SCQFBAa5QruHlXfiVGwyh
	EggEngm8S/rROllIMgFrbzqPIgNw0sOe0tGe5LQgecU9hOBv3/rblZgZawCbkcFWnfhEF7EN0Qt
	tWmRJU3xzsC5ax87whtS1dmIQ/ZSzmUMLmh0zz+/FNu0/4NV0onZL+Ekoo4uN88Ars+LUlgbjNF
	c8TUwG8t0y+aTnvJrOWZVquJWCQDIYSSUerhx14tvQ7TXo8jy1xfxQ+0J5hyrSorMcFEwWucoZn
	k6+X+n+T0atKj0QC7C6YSx1sQ7go9kaq6lsmQ5Ms2VT1pt1WhmsfHfKJcgRHN0hwfoX1kVnqQQN
	3ODR1qh4/ungDI2HTYDyJcUBfP8rXS/jmvecivQUzECoal9aHyvUj1Co7S8s7vWR3hhZLTWEadx
	jFPzylG5EtKTSL0pTIru0ugnNuI7AQ84eNoynEEaPH4A3jkvDEpuSUoFypGOpwmKQwQrqLftRbJ
	nZr4y
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr294565535e9.8.1798366158755;
        Sun, 27 Dec 2026 02:09:18 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm353818805e9.0.2026.12.27.02.09.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:09:17 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Sun, 27 Dec 2026 11:09:11 +0100
Subject: [PATCH] MIPS: rb532: drop unreachable 'break' statements from
 get_system_type()
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-rb532-drop-breaks-v1-1-ba0443151824@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgM2tRW8ijiojRoEKymIULy7x
 fEN/2dIrMIJ+iqD8i1J4llg6gqWfTo3RgnFQA15Q9Shzs4SBo0XzsrTkZCD863z62K5gdJdyqs
 8/3MY3/cDT/fOEWMAAAA=
X-Change-ID: 20261227-rb532-drop-breaks-ed56456fc3e0
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The break statements in the get_system_type() function are unreachable due
to the preceding return statements. Drop the dead code.

No functional changes.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/rb532/setup.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/mips/rb532/setup.c b/arch/mips/rb532/setup.c
index 51af9d374d66..e42469b01f34 100644
--- a/arch/mips/rb532/setup.c
+++ b/arch/mips/rb532/setup.c
@@ -73,9 +73,7 @@ const char *get_system_type(void)
 	switch (mips_machtype) {
 	case MACH_MIKROTIK_RB532A:
 		return "Mikrotik RB532A";
-		break;
 	default:
 		return "Mikrotik RB532";
-		break;
 	}
 }

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20261227-rb532-drop-breaks-ed56456fc3e0

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

