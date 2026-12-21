Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897013;
	b=GDqOWYi+uO6SLqcmiOZjPFKiA3Aomjxq38W+jXOmoqKUtu8EVriKK/kYD+01DCrl5ND0
	 ddF6GRyJT4P+ql4hmuZkirxxB2iXNGvbOd1pVlq/USH2z6EmRkbmvcSNVvSWFxo0UtqLj
	 sDdI8eDrCvDJY98O+KakDd5z+l6bHmjUWfFDiIbT1EE64mg5q9+qUVAcsVdYpfBl6Zt7e
	 VxkZrOMmMNgGeNEG+6Hfiio+CJc5NI1hKGLCNDwt3Jkd0NVD+tUK5oB1GP5lBHStgRbJ6
	 XZdRhQalCKdpRuT+aEjmnLqjSW/9u8qFoN7kIy+2jO4aCCsZlxLhugyyH8/JEIdhNAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897013;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=9LmKWSsGszaV/nUgwoLRpXWI1iDMA/CFzU93h6dtWMg=;
	b=zzVrufKx0XUmOL3nlxVCFUbOka3/VAySJTs+yvEGN9NxPQnqyA4KVaRpFPMkIL2jfwjT
	 BKFCS73ssBrCW5T6U29wD8QuJhN2fBQPlwtSBBzSKSEpMqJeUWCqRBT0yNtrIVNccBOmE
	 rr9d9VK2wW8R9951T/riJ9AZtczqMvLXqQlUYmQYp+VRMUCO3I4DyX1L6nLGp5yekfeEr
	 ymjkzzW0LBB4xskTKPcDLtB2Y8L1cry1C3GlcgxUyWPUEcnvt33culC+1K+z5Koevm9hE
	 ztV0FoBrfRChRfBG2iihXZ9ZI0Pgxi/2mZ+tgRDiH2IWOUcpwvUKHjWE5A8KGCQgBfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WBtLz8/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2260A606A334;
	Mon, 21 Dec 2026 23:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBtLz8/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001501F000D9;
	Mon, 21 Dec 2026 23:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897013;
	bh=9LmKWSsGszaV/nUgwoLRpXWI1iDMA/CFzU93h6dtWMg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=WBtLz8/4yYJFrKSlJ5HGxZfppp/wo3DHPle3qn0iffhn8XusijbMQkl5dfXRUqMOm
	 WKmf9tjgtCL8MfpF+Z7Cmud6X9FV8bMeaEGUtAxobAy+3/hQ//vLuBJSrkw9nCM59N
	 Bl66PFe7VfoBtFhmWDWHq4z3+F4i+eVHez0D5TcZW0tMxmF8x/Pztxq6Wgnqd2eFxf
	 cBXfCbXTEbF9ezh6HSSmAgllJIMyYMCJvv0GtyAXculxSMa2IQ3HQ/9h/KHAyw+qT/
	 y2aCBOtgav8mhcADut/6zhx1BlGKA29RIZnupFcXU6ZbiPuBj7JXtAbDP1+fXXgITf
	 2vOHQ1U1x/bMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E9A3808236;
	Mon, 21 Dec 2026 23:50:12 +0000 (UTC)
Subject: Re: [GIT PULL] MIPS changes for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <aygd6E7TalmoMaav@alpha.franken.de>
References: <aygd6E7TalmoMaav@alpha.franken.de>
X-PR-Tracked-List-Id: <linux-mips.vger.kernel.org>
X-PR-Tracked-Message-Id: <aygd6E7TalmoMaav@alpha.franken.de>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mips/linux.git/ tags/mips_7.5
X-PR-Tracked-Commit-Id: 75a4086856ce8dfda60e09466f28820f7ac1070c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 271afa609f6b51486ca22c277acd5b6400c6af8b
Message-Id: <179789701149.470419.1935594606716111617.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:50:11 +0000
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: torvalds@linux-foundation.org, linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 19:26:48 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mips/linux.git/ tags/mips_7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/271afa609f6b51486ca22c277acd5b6400c6af8b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
