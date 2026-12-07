Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640072;
	b=L2NI9YqW0jOuF7A5OjaxflSi83itMfDikA5Xjl0VFv6TfMy48t5MaT/N78XIAKeM1+JZ
	 yaAxyH6CfRKwJY8Ht1PlTEDqoY13fYxoZN5ZTWq1HnFT6X22+qysDN3KMQNPVpA2Fb/WI
	 duj3QOYSaJTzteq3mI5o4gnwVw09cAxHs6K8EVBc/uvogtYTnAaAQWQwN8hO9Bph3F5la
	 shpLvkHbeYQRlaWwSx44tr3pDpVk+X8ELjRj+9kWrL3GzliXbh7Kf9sjmTMACpCG0z1bS
	 SUnzYq+9NDzSoBI0l16M8CtaeEp3GYEZjmKuXr3p317gDVPWrmta+L/mjvfuXCnH6rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=RYj5SdyUh4Scewt68kJ6kykDM8CD6ZTyTs0XE/VfSVE=;
	b=BWrbl0guJfBnKxFEzeo5wYY67sj7IZBLZg/kKtXbB1OIE3I/ynNCi6vhL17ABmyQrneX
	 Byfj09F5jQZCPFuaPPjBBIG2IAksicvFXcwrMO6/UyNKvK7740DfN5cXzMyf8zFzknXPW
	 q4VZylRqQBDDklsUIQK8/ZK/FK3qN3tu8j4Sdc052iqOt7rpjlgo2rdqoWXixfpyS0LJ0
	 02eVz/5DeoQ8iZwyy6mNKqoaK1qHuS+1G4vZOLPsl1Zx2A3soeZyz12soaXweFyPDHs+W
	 nLDJ4WrGP7c+y61y80Yn6kJEJGakHf0yKcjjHUsKH5MvtfVIPrFAc4b3Kc1TVPY/tDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+rhnrIV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4B0606A33D
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 10:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+rhnrIV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 987781F00A12;
	Mon,  7 Dec 2026 10:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640072;
	bh=RYj5SdyUh4Scewt68kJ6kykDM8CD6ZTyTs0XE/VfSVE=;
	h=From:To:Cc:Subject:Date;
	b=j+rhnrIVNx5Q7GKzszcFwdAX3/icFj403+/8lFaRIxNrBYdurYT2gzfCieqadFsfm
	 t1X8McDzCbA0XT8EH+oAKilpEeIppjA6ViiwI5uoVNeOpttXY36HaBg2nyJF+lD0jP
	 i7od6YeDyUesyXHquduAgITfckglNd+5STlIQ6bGJ9ZuPmDlogRrFddTwLlKfq842o
	 yiyxzXQqlQ1HmJTfl7OXBgGdc1IVjs6qLtGIdLqvwCrsnuLrrwyN7xAtTQETk3nlyd
	 0dEIFSuowhXYR1WszfjCLabBkzFNDwKwv0hhhOqzVrJZCeUX+H7dsomqX8WnqpEPaG
	 RIajv89fADPDA==
From: Thorsten Blum <blum@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Wu Zhangjin <wuzhangjin@gmail.com>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-mips@vger.kernel.org
Subject: [PATCH] MIPS: decompress: Print full 64-bit addresses in puthex()
Date: Mon,  7 Dec 2026 11:40:48 +0100
Message-ID: <20261207104049.349029-2-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1046; i=blum@kernel.org; h=from:subject; bh=qzvvOTTUlWlYn0K2LnN7eNjqPVXvX2JMX2SB/IMmTXo=; b=kA0DAAoWXqtxINjMdS4ByyZiAGsWjTGhRUFP47LYC9QoZ9UYXc1P47Rcxwdy1owwnaeyiXJwL 4h1BAAWCgAdFiEE4Jr4mE11fHmyNFi5XqtxINjMdS4FAmsWjTEACgkQXqtxINjMdS5MVwD/WNrV Inkme+Rk0TYBrc1ZdiPyZZ50EgF8Sp5yFTepQvQA+waAlu5cLqYwfhp9zu7XzZz9k2+TMMLvXE9 ERJzbcMoB
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

puthex() only prints 8 hex digits and drops the upper 32 bits of 64-bit
addresses. Use the width of unsigned long to print 8 digits on MIPS32
and 16 digits on MIPS64 instead.

Fixes: 1b93b3c3e94b ("MIPS: Add support for GZIP / BZIP2 / LZMA compressed kernel images")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 arch/mips/boot/compressed/dbg.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/mips/boot/compressed/dbg.c b/arch/mips/boot/compressed/dbg.c
index 95405292accd..b49e24bbbdc4 100644
--- a/arch/mips/boot/compressed/dbg.c
+++ b/arch/mips/boot/compressed/dbg.c
@@ -27,13 +27,9 @@ void puts(const char *s)
 
 void puthex(unsigned long long val)
 {
+	unsigned long addr = val;
+	int shift;
 
-	unsigned char buf[10];
-	int i;
-	for (i = 7; i >= 0; i--) {
-		buf[i] = "0123456789ABCDEF"[val & 0x0F];
-		val >>= 4;
-	}
-	buf[8] = '\0';
-	puts(buf);
+	for (shift = sizeof(addr) * 8 - 4; shift >= 0; shift -= 4)
+		putc("0123456789ABCDEF"[(addr >> shift) & 0xF]);
 }
