Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750534;
	b=J51t66nWOoXNlanmr6RKARLrDuT6aaPc5BocHb4WLdv6SRp76rUC22ZY1fk2j9swo6gu
	 j+uTsvhNu6aR4gvd3uGpqQTgLW29s8SFLqb+KuoXKuo+HMVS+klCCVkDOf9Gub+Lbp7Hv
	 2ftT1k7u+b7kAaO2MbSdgxkFxk/SaAw4O6ZHCmY/YoX+yPlU3ZiGKZqr2ESk5D3O6JTOv
	 ckUdwUzCh/cDgPVNGS1ReQPSwGFZEh7M2BYN7A4ioWGh9eQPZjehWSvwTg5gS/Bth4d3g
	 rjKbNY+Mj28cZQ9iAAPmXQWc22QxgxXcIziIC8LpW94bdLgGutXpL5oVsXnJJJcDdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nA/sHmTLij+jIaJAm+xoQtOy5mqcvLAnR1MMYNwmK6E=;
	b=29f6uaYib04xrUN+Q7deNYXNbweB+cFt1oM9mOeeMA2LyxGzu+IyeDNrtOX/bgAc8M26
	 bgXrAkC/zDaKHLsLP6EnSDjHVZcj5pWV57SSHPMeCZSIq5VS0NQwcq8RKxSXugUl76bQN
	 Qs+XXM1NypGKe97IOzcNisPXR5jghcT7ReAaLPiTHSxUcGS6hHPrN8Q9rK/Wwez5674rT
	 PWbqQlWftXQ4axYXSOzHYsSrvZgyrkwqY3PiGcVJ6TTFO81ULpcN2dGCK+UhIFcUC3bQ/
	 oCbWzBXPKVLV19fnT6W9MvcNcxegvCiECRqYGUF+Jro25ERu5WJa29cOZ2YD91QmU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5wtIiOz;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5778606A684
	for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 20:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5778606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5wtIiOz
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so17190268eec.1
        for <linux-mips@vger.kernel.org>; Thu, 31 Dec 2026 12:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750533; x=1799355333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nA/sHmTLij+jIaJAm+xoQtOy5mqcvLAnR1MMYNwmK6E=;
        b=H5wtIiOzibfrlAcDOMrPMTE0JQswtU9bGwtgbFK3e65/ubl4Kr+IPyK2AZSD22PwTI
         xgj8HajRx5zLSodpSd7knx/qSRxiVMa53/9/E31d530B0ID/ULPPFjIhTVTMdNlABYXN
         ucnPoYsRJafNpv75NzUWNvpFTlCIcp+QLlE8BspLLDmXvU7baKVWIE+Wwz2rm5Fr6IwN
         upoY9SWIVJd/BKYDnyn+kdyPRiWkN+mDpE9XwdQ9/gbvmALBSrK07zRrk3sqcnCpV/EB
         EAwswoLnDmyzYizqsca4kfGWOBxYCfpQtnVtu9PupX8vnYJcnbd0byZ/CSF+R37AKrBB
         OAug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750533; x=1799355333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nA/sHmTLij+jIaJAm+xoQtOy5mqcvLAnR1MMYNwmK6E=;
        b=LFdJixK7t+JvAJzdEwcEiqJFev/riy/FG+nxddyyAj5oFHUKVMgNIKbZrYBaVahare
         smpFMxNQz/itQHB0rhbKX/WsG1HmukUz0zbqpkwUe8SRUVZYXkiX6o1FGOPt2RkoFQVq
         VFjnBNWm0CUqxumUlo1OZLg12WRNBQIh5arAEe2BT5VZyp8H0K/paAxy50iz7VF6xvv/
         4kjusJEmLfAP8iUCQfh3xs9TZRNI3drk28K3mB1q8VNqK/xrHMPXonfiPrLXYY2obNoD
         L6H7qBEp3ziPqz8YZ6L+Di50EoTlNbe58iuASFr76fIMcDPBU3G51+Nsacmn83K/COeC
         Btnw==
X-Forwarded-Encrypted: i=1; AL+hErH8PHePceyrHOGJ1dyweFq5VdNcaugNMY7PY+N02ZOZ3bo2ltI13XSOao87pFwR592mtSXPLrSEbTQr@vger.kernel.org
X-Gm-Message-State: AB4q+uHktS4eVExp/I8c7HR5WUvjM2Jell+UzodNYlXVOIVaeC89KlRq
	IYNTWnOT9Nv099uxvxaY4fhB+dCe57OdGR0SgNYDr/jRArtTcK7i1Wcy
X-Gm-Gg: AZFdTZc42nB1t4+KNCR+5Bkzl/GJFvnHRnOyEd0GxV04IG0t+QY0QQ0tHqW+ntPrMqY
	oZ8NHuMjSAPxCKuoSGrtkdLeM7Oez/JtF/VimOtQncn3VOX22qI0PthnzlwpL1dZNTz97K06J+F
	ehvNtWsl17Hrz4hCDXwpsfjdSXLZ+om/66z7agZ44cyg5mwLQ3SOXLWBIueJo1kbVi8mUrltbnD
	F+1mGNyQlo+2aNyKC9hdplfTGg63cxZx1CCrGWtaeKXSjVZbhi5yJh5ZnbZDTULOb174cjP/RPJ
	dRu8QOzKtxUVNJkpMLOiNXesHLB1uENZhLm0Zt6/8SENugyGIUMPVgoSceLJQwZ2GWmdvCHdpAj
	CDPwbun6DVCnEP0DO6vpEZMk7U6sXYUX6EwQ9yjsclYaUhzHHRXuJk1zEn1DJ6xw8hcK9hExc0q
	NgXKCOYhtYgkO/ZVB4qSvBSEfMHPsbIy9p5uiePDzE62c5JTIpThy0Evn8Qeid0zEGDKB2RkkKQ
	A3uP4ZqwKl6FOiJkYLNZJCivqdQM5BElFHDIzMB5pz7d4nyCvpDKC5CSYXjzwnuNaNfrPs4OpSd
	unO8+AhaIql+AiD0wP7i5KThMxzZIrvFgiahbsO08CoVjnnwsFk=
X-Received: by 2002:a05:7300:7312:b0:38a:ba87:714b with SMTP id 5a478bee46e88-38b278cfe18mr46760719eec.11.1798750532702;
        Thu, 31 Dec 2026 12:55:32 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:32 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Simon Horman <horms@kernel.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 00/15] net: au1000: Bug fixes
Date: Thu, 31 Dec 2026 12:55:04 -0800
Message-ID: <20261231205519.1376908-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

During development on a Meshcube MTX-1, I reproduced a hang when
bringing eth0 down and back up. The interface stopped responding.
The Au1000 MAC could run while the LAN83C183 had stopped supplying
MII clocks or was still recovering from power-down.

The fix needs both the PHY recovery delay in patch 10 and the MAC
sequencing in patch 13. Patches 11 and 12 provide the phylib changes
that let the MAC resume the PHY once and stop traffic before the PHY
powers down, even after a failed status read. Patch 14 applies the
same ordering to system sleep.

The series also fixes RX descriptor handling, receive filtering, PHY
teardown, MDIO timeouts, TX ring synchronization and an unchecked copy
into the TX bounce buffer.

Changes in v9

- Serialize MAC resets and clock gating with MDIO transfers before
  adding the write completion poll. Move watchdog recovery to
  ndo_work so it can take the bus mutex. Recheck the queue and drain
  TX before resetting the rings (patches 4 and 5).
- Skip receive filter updates while the MAC clock is off, including
  during close after a failed resume. Move the all-multicast message
  to debug level so filter replay no longer logs on every open and
  watchdog reset (patch 7).
- Build the Au1000 MAC and SMSC PHY driver into mtx1_defconfig so
  the LAN83C183 driver is available when the MAC probes. Handle
  timed-out power-down writes that may have reached the PHY and
  allow for recovery on retry (patches 9 and 10).
- Drop phy_init_hw_and_resume(). Resume a suspended PHY before
  initialization so a reset cannot hide an outstanding driver
  resume. Use phy_start_resumed() to start link management without
  a second resume. Require a polled PHY for this sequence on Au1000
  (patches 11 and 13).
- Restore the previous link bit if phy_read_status() fails partway
  through. This preserves the link-down notification before suspend.
  Serialize the MAC stop and the full 10 ms wait with the PHY worker
  on close and system sleep (patches 12-14).
- Add phy_stop_for_pm() for polled PHYs. Propagate suspend errors
  for a running interface and restart it if suspend fails. A PHY
  kept awake for Wake-on-LAN still allows system sleep (11 and 14).
- Manage only the attached PHY from the MAC. Mask the spurious
  response at address 0 on MTX-1 and leave independent PHYs under
  MDIO bus PM. Gate an idle MAC again at PM completion if a later
  MDIO access enabled its clock (patch 14).
- Retain Simon Horman's Reviewed-by on patches 1-3, 5-8 and 15.
  I dropped it from the LAN83C183 patch because the power-down
  error handling changed substantially.

Previous posting
https://lore.kernel.org/r/20261222174133.2885567-1-f.fainelli@gmail.com/

Discovery and reproduction

The reopen hang occurred on hardware. Code inspection and regression
testing identified the other MAC issues. Sashiko AI review flagged
the TX buffer overflow, MDIO and filter races, and several PHY error
and sleep paths. OpenAI Codex assisted with review, implementation,
test harnesses, regression testing and patch descriptions.

I reproduced the MDIO/reset race, missed link-down notification and
unbalanced PHY clock operations in host tests with simulated hardware.
The analogous hang during system sleep was inferred from the ordering.
I did not trigger the probe registration failure or the oversized
AF_PACKET paths on the board.

Testing

- Built the updated mtx1_defconfig and verified that the SMSC PHY
  initcall precedes the Au1000 MAC initcall in the linked kernel.
- All 14 boot checks passed on MTX-1 with the lab configuration,
  Buildroot root filesystem and a separate Alchemy PROM fix. The
  LAN83C183 driver bound at address 31. I exercised 15 reopen cycles,
  unbind/rebind and five device PM cycles with the interface up,
  down and never opened. These used freeze with pm_test=devices.
  I have not tested suspend-to-RAM.
- One of the first two pings went unanswered. The next two runs
  received 10/10 and 100/100 replies. RX, missed RX and TX error
  counters were zero. Intermittent ping loss remains unexplained.
- During v9 development, instrumented MTX-1 kernels exercised MDIO
  contention with watchdog recovery, PHY status read failures and
  suspend and restart errors. The diagnostic changes are outside
  this series.
- Host tests passed 76 PHY and PM cases, 32 receive filter cases
  and 432 TX cases plus busy and oversized packets.

Changes in v8

- Split v7 patch 9 into phylib helpers (9), MAC/PHY ordering on open
  and close (10) and system sleep handling (11). Patch 10 names the
  companion LAN83C183 fix in patch 8.
- Preserve the suspend state left by phy_init_hw() on error. This
  avoids a second driver suspend when initialization fails before
  resume. If the resume callback itself fails, still try to power
  down the PHY after dropping the PHY lock.
- Add phy_suspend_for_pm() so a PHY kept awake for Wake-on-LAN does
  not abort system sleep. Propagate driver errors, including -EBUSY
  from a PHY_ALWAYS_CALL_SUSPEND driver. Existing phy_suspend()
  callers keep their previous behavior.
- Retain Simon Horman's Reviewed-by tags on the unchanged patches
  1-8 and 12. Patch 12 was patch 10 in v7.

Changes in v7

- Move PHY setup and error recovery into phylib. Drop the PHY lock
  before querying WoL during cleanup and preserve the setup error.
- Detach even a down interface across sleep. Track IRQ ownership so
  a close during sleep cancels the pending restart.
- Exercise WoL locking, failed PHY setup and opens between PM callbacks
  in the host harness.

Changes in v6

- Clarify TX locking and test coverage in patch 5.
- Defer PHY initialization for a down interface until the next open.
  Attempt PHY power-down after setup errors before gating the MAC.
- Document how the MTX-1 hang was found and add a direct BMCR check.

Changes in v5

- Collect Simon Horman's review tags.
- Manage all PHYs on the MAC's bus during sleep to cover unattached
  aliases. Operate on the attached PHY once.
- Restore PHY configuration across sleep and allow recovery through
  ifdown/ifup after a failed resume. Extend the PM tests accordingly.

Changes in v4

- Clarify the PHY reference leaks and repeated reset on probe failure.
- Move TX copying and padding outside the IRQ-disabled section and
  prevent double reclamation while the lock is dropped.
- Document the SMSC driver binding requirement and the PHY ID shared
  with the LSI L80227.
- Manage system sleep from the MAC and wait for link-down quiescence
  with local interrupts enabled. Extend TX and PM regression testing.

Changes in v3

- Drop the defensive no-platform-data MAC address change and the
  teardown-only descriptor free-list fix.
- Distinguish MDIO write completion timeouts from pre-write timeouts.
- Clarify the dependency between the LAN83C183 delay and MAC ordering,
  remove unreachable initialization rollback and fix reset comments.
- Document the plain AF_PACKET send, TX ring and software GSO paths
  to oversized TX frames.

Changes in v2

- Rebase onto net. Reset the MAC after PHY and MDIO teardown and
  avoid accesses to a clock-gated MAC.
- Poll for MDIO write completion. Advance tx_tail on reclamation
  during submission and consume the skb outside the lock.
- Restore filtering under the address and device locks before RX.
- Resume the PHY before MAC initialization and use acknowledged link
  settings. Place the LAN83C183 fix first.
- Reject frames larger than the TX bounce buffer.

Florian Fainelli (15):
  net: au1000: recycle RX descriptors on allocation failure
  net: au1000: clear all-multicast mode when restoring hash filtering
  net: au1000: disconnect the PHY before freeing the MDIO bus
  net: au1000: serialize MAC resets with MDIO transfers
  net: au1000: report MDIO transaction timeouts
  net: au1000: serialize TX completion with packet submission
  net: au1000: restore receive filtering before enabling RX
  net: au1000: restore RX buffer addresses when restarting the MAC
  MIPS: configs: mtx1: build in the Au1000 MAC and SMSC PHY drivers
  net: phy: smsc: wait for LAN83C183 power-down recovery
  net: phy: support MAC-managed PHY startup and suspend
  net: phy: preserve the link state on a failed status read
  net: au1000: keep the MAC stopped until the PHY link is ready
  net: au1000: stop the MAC before PHY suspend during system sleep
  net: au1000: reject frames larger than the TX bounce buffer

 arch/mips/alchemy/board-mtx1.c                |   2 +
 arch/mips/configs/mtx1_defconfig              |   3 +-
 .../mips/include/asm/mach-au1x00/au1xxx_eth.h |   1 +
 drivers/net/ethernet/amd/au1000_eth.c         | 489 ++++++++++++++----
 drivers/net/ethernet/amd/au1000_eth.h         |   5 +
 drivers/net/phy/Kconfig                       |   2 +-
 drivers/net/phy/phy.c                         |  97 +++-
 drivers/net/phy/phy_device.c                  |  26 +-
 drivers/net/phy/smsc.c                        |  47 ++
 include/linux/phy.h                           |   3 +
 10 files changed, 560 insertions(+), 115 deletions(-)


base-commit: 145480b28ca82e9fae789427cc4569e596515a32
-- 
2.53.0

