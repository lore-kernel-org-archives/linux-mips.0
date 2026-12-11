Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972597;
	b=DnYiIqbxtsoQS8+7xIhvNWhdeDwApe/ZQShnVl489LeS3utqcmF08tC9fPNzBF/SPBuk
	 Gg9GgImxsOSBvvcpkR4gF6Y9fBpAaTUAed2RJJV1hX62qESpGOVembafXycrQOQGHkvH6
	 UEyzg3WlqjkFQksDf6DkY1Q2LpmSf0PXQC5W4eqpObp+W4S+OjbqN5vHGHfMM3/jXpMqO
	 Td1vkXHEt0mASx7W7gQR6lAE/Pw/E0L9oTLwI3mFyaTPxzPcN/y71QsLzH79SNw6g7Ltm
	 kCo1loGnpkNWX57VAwZP2KUhSD7odOmRJb8xyU27TxgBC+KPinrKyAD7JizOCRXJziw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972597;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vQT9D+28DLeYDGL1n2YvA9Mfzl90bWt1Zq8I4d35nk8=;
	b=4aVtt9tpUGbGrvnqTRcuqYo0jIiGfttObdo6WDGGyWAlQbBdsRqwwvwogpQzgDNtOliI
	 VjFFLx0gT6UzVrafx7Ma9YwxTUHKAuexsBU0VfymJ3aEUiI2Qasapbsm6DzbD8sIqT2Gz
	 Hwd4j+sqyqNX3OWu5GvOKSDsCafeL09O07HxXCqxOtfiP//0XIp3L4NrZVUY6mTXsMiFy
	 u1dwzStPA6oBxXMmoDk8hlMeNyVKRiPM6mPAGCuZQzh0mTbXKosNp4trH+riMeO7HN9cN
	 CR2LVzaz6iHR3YB9Cktu6Y3JaOK7ukBuTSXZQCqx3myvaDke0n+CZuFPUJ82/B6Xang==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5nYvfhl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B3F606A31A;
	Fri, 11 Dec 2026 07:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5nYvfhl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972596;
	b=vXpCsuPvINY41s5VRaJZz4Ek+MLE1CnljMJIkAXNqa2s4AQimAZ0lmu8KiDM2iDDuuiQ
	 HD4Z0iYmuFiqgzmq+1JhAFk2NCpS/2PDXtbgV1uf/ikB0kB8yksxk4PTfU2leZakTmgr8
	 ChgGrB9NdOH9TtkZo/+zJwewlGCDIw1mZ+hya5IjLw1N9dfIwb4kuGt8Kml1hAwfn8WUl
	 zeHCumewkG6QbHLVhLV2Ih0P2UsIMKa2slPIA3DhmBox6NYvUWy0yOjRcGCjcHoHzFOy3
	 dQ7L0jTzjegm3Qj7o981Bow7150ZLRjzziW6seuD2qsDB0ES/5jd5LZr0lvvvNr1iFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972596;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vQT9D+28DLeYDGL1n2YvA9Mfzl90bWt1Zq8I4d35nk8=;
	b=CWbmRrUDcC5R933V++l6wG5hCFmW142NtgciFaBTWvbovWebaozwCJKfYHUc/raoEb74
	 0DUB890uLq/P5hWFrWY38rHep79IRG4Ud+DnIQwA7OLW4ytgugTWYlzsMjBHu3BqZZsiA
	 itL0z8uuU1o039QkLb6qcvQ3Q6swmwi6hNDQ9I8hbeSQUNvY41iIB/LL3rhI7ZzeexRpD
	 ANNXgw+Jn2IGuWw7g1eOq+a6HS+N6zGbs5fASuCYeb0I0XknlGuow4eRdLIOucsRoa22v
	 wxaHptqdFxZ2gX8wJ/YWhARddrX8T2E1atcQ7DXPAx+1rrIwPfPUgz7BLB+iWTu2tSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5225A1F00A06;
	Fri, 11 Dec 2026 07:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972596;
	bh=vQT9D+28DLeYDGL1n2YvA9Mfzl90bWt1Zq8I4d35nk8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=L5nYvfhlnMl7Vii+mfs57OniOS9NyHibz4v/4QF2/uixvYR/8IbglqtBnWdGWGiRw
	 zYwhVqbDbKWNtUJ+jf3soADxq7sPyX0B8d4t8RxiIWt2IpRWApxO05CQI9kAhZ1cLI
	 DrXRiKuw2H0Zxx4ARKLDce4FmQ/1X7TsztYIa/VEYNgLAWQbTl5pOaWZkIHkG5CkuU
	 25dOIxsQcAgDOCK34o1imD+uWcrYxH+ibFur9hMWkciN2gf06TwghG9bYE6ixocm3y
	 94jhnxM10ey8vY9U6wePtYbFr9kEk55uXdksIMa34d5jRVXzHjIdEl7+Px991+rpGQ
	 lA044p5xwxvdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6D65525C2;
	Fri, 11 Dec 2026 07:03:15 +0000 (UTC)
From: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>
Subject: [PATCH 0/2] usb: dwc2: Fix system suspend on the Siflower
 SF19A2890
Date: Fri, 11 Dec 2026 02:03:12 -0500
Message-Id: <20261211-dwc2-suspend-irq-v1-0-f1ef86da4a7d@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIADCgG2sC/yXMTQ6CMBBA4auQWTsJnRisXsW4KO1UhkXFDj8mh
 LtTZPkt3ltBOQsrPKoVMs+i8kkF5lKB71x6M0ooBqqpMVRfMSyeUCcdOAWU/EVvLMVoLbn7DUo
 2ZI7y+y+fr9M6tT378fjAtu007os+dAAAAA==
X-Change-ID: 20261204-dwc2-suspend-irq-c182ff882a97
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Chuanhong Guo <gch981213@gmail.com>, linux-usb@vger.kernel.org, 
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972595; l=1686;
 i=joseph@telaak.dev; s=20261104; h=from:subject:message-id;
 bh=Z5EoBp77hNqbAMY+RtFQcNXbC1PM9maC4I0O2MUJ3VM=;
 b=YFwS7hGhArc9sxIkMEejJEHn2WbDr84U3oQIRfY4HgJYSLOqfqKobks/bcYxo+hoU7sk3+mS8
 MbdfVcbEYsYCeFBEYsylwe/VkDnmJgDpT4HKXRdLY/oYsXNJes7b9cd
X-Developer-Key: i=joseph@telaak.dev; a=ed25519;
 pk=oQI+UfddlZ0wK2ac4WKOGNjUl1ZEN8j9ZVFSqEDoNP0=
X-Endpoint-Received: by B4 Relay for joseph@telaak.dev/20261104 with
 auth_id=1404
X-Original-From: Joseph Telaak <joseph@telaak.dev>
Reply-To: joseph@telaak.dev

System suspend hangs the Siflower SF19A2890, whose dwc2 support is in
usb-next.

With a device attached, dwc2_suspend() reads the core after the root
hub suspend has put it in partial power-down, and the SoC hangs on the
first read. Patch 1 turns partial power-down and clock gating off for
the SF19A2890. After that the device was lost on every resume, because
powering the PHY off resets it. Patch 2 keeps the PHY on in host-mode
suspend through a new parameter. Leaving the PHY out of reset in the
PHY driver instead breaks dwc2 unbind and bind, as the core soft reset
in probe then times out.

The PHY driver is on the list, reviewed:
https://patch.msgid.link/20261116-sf19a2890-usb-phy-v2-0-df3ce9d23f5a@telaak.dev
The device tree nodes for the controller and the PHY are not posted
yet.

Tested on a GL.iNet GL-SFT1200 with these two patches on usb-next and
pm_test=devices. With a USB stick attached, four suspends in a row all
resumed, and the stick read back the same after each one, after two
unbinds and binds of dwc2, and after one more suspend. With nothing
attached, five suspends, two unbinds and binds and one more suspend were
clean too.

---
Joseph Telaak (2):
      usb: dwc2: Disable power saving on the SF19A2890
      usb: dwc2: Keep the PHY on for host suspend on the SF19A2890

 drivers/usb/dwc2/core.h    | 7 +++++++
 drivers/usb/dwc2/debugfs.c | 1 +
 drivers/usb/dwc2/hcd.c     | 3 +++
 drivers/usb/dwc2/params.c  | 3 +++
 4 files changed, 14 insertions(+)
---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261204-dwc2-suspend-irq-c182ff882a97

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>


