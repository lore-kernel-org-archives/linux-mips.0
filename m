Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617865;
	b=W74lZLbvxT830U1o+6pKOfQNh4ZyglAavQPdQvp3FwPe7RlRsv7V056uMmZMoM77wqkJ
	 oKdUrZeDOqYSSlXVcWuXSWD9SbizO8x1NP/Tb6YFWiiT75fQCyqviUaXXoHMSSEOGocjY
	 Au9nHCcuOF0TrJeXQlhApX2khBJeuKpE4l4jbpZKKD+3hgyBPfpqfc/GvU8jAYcQLf1UM
	 Ik6tx6wHcRKNcb+zo0V/ThrwVe5SrE9bqeUYJknKEGg/XpmGujgFK0pfLjIKv6Wl9Is+Y
	 IJKb9LyfJH0SOqAimmW2jG+KFvfKNEnNvvwFhvEKy9kzn8O4Nv0iOFy38qEWnhffFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hSTYXna5r63PR1ycbxS5qLxcxB7viADMMlajVVt0ODo=;
	b=xz21SSPKIMW7/B7RRDOM1LK6c8mYVUNAgG8UrxpufMfIkU50haGRfpcMxXlvRzLwYUHw
	 Fcph/jAQbEaEzcaoftepR1CYo8qtHfYgsag0bN5Pgem9euE19leU7Tcinmh/6FaExN/RG
	 8DSVb+8bXeo8A6Cw108WobqKGgE75HC4uNjF78PpLG0/tsGo+5KRmwsD6DjVIYOFS95Rr
	 grQERXCQ5sAcCvLdhhQCEmz7IiyCFEYBYpxbyqFiZt6w6wQ6JPD8QvI6N/9F1grqbi7Hz
	 TRhX3S6jXVsTeSnhECrJUtb7Ob6fCT1nrIPQLtwNknk9km++g4LqIdbeOjZCP0Z7jQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jsSrx/6l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA7F606A32D;
	Fri, 18 Dec 2026 18:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsSrx/6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6E21F000DA;
	Fri, 18 Dec 2026 18:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617865;
	bh=hSTYXna5r63PR1ycbxS5qLxcxB7viADMMlajVVt0ODo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jsSrx/6l6/u/LodvS/Qe2eB/sSA4BlxOomC3t/ykI24D4/GkqdsB78ypy8W3KJRPP
	 5X5laCL5toX8V+LsKhxas7jURz97KXcvJ3phLxXshMu9jI5lr+n8xs8/av9rLoXd5o
	 KVnlRKCz4+I74BrWEAkjzLkHjbFb2jK4Tqydf6sgj5FuE3k4FRR6OzEVbUrTwoAVUF
	 UwtscP7VMuTtyrZDtNbdb2pO2//XO1BrBdJLXIAnbKa81vNeK44OH/T7bPL5ta2e4G
	 lvFVpIOWbHCU3hEPyxO72V7H0W6caf4prp7LtHl+9k3HbJAzped+D65olcJZ0fwaLv
	 h0cOw59yv3ITg==
From: Imre Kaloz <kaloz@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	linux-mips@vger.kernel.org
Subject: Re: [PATCH net-next v3 07/13] net: sgi: ioc3-eth: stop the chip under ioc3_lock in ioc3_close
Date: Fri, 18 Dec 2026 19:17:21 +0100
Message-ID: <20261218181726.27496-5-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179690360703.3148.6164397922570552916@kernel.org>
References: <20261207115005.32526-8-kaloz@kernel.org> <179690360703.3148.6164397922570552916@kernel.org>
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

v4 drops the Cc: stable tags from the series. 6/14 comes before this
patch in the series.


Thanks,
Imre
