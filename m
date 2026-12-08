Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705146;
	b=YTIgsVbn3/0b7Z6eOTCuaj9zeVXILfGP83utSZbeuDgN+17tJPaNK34Vg5hY8pMYYGrJ
	 ANPYXf9mYB0s6oNyB9FSRRObza8BCTFhwVC+CZe2DO17Tj7SgAGf2Y2aZpikI65O5Kq/N
	 9ydQwX0++6Fs0WCRiTKKGfiSLSjiltX9vv9vS624lJejvfz+KFZClAo9vQenwAFJj/3Mx
	 u2bwoCWIandIMJiwmc10jMkmm0CsbIhCBjdEBv8brJw6d5Afwd+kzdn8HUg9KAUX4Xkcw
	 EDV790nDPEXR/zLyDlPay65dAYVvlWdqJNUiOu5194rrcxspqihckiWq09VRYntC7Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=HVlUeo998Ynkjd77281yN6WFkfb2YhhxbLbZF/mdNoM=;
	b=Ky0T8MUumIJFF3ndJvxzBr8eppPduBjMKrQmf+QQS2cqVlzPlqFXjP3EENKapb/0uPG5
	 nP6tjGZdQIOzlxm9qns4+rgQGdO/tAs04Rk1M8yUDTANQsLtky7vy0nsOOkFxk6QeaL+o
	 t52BxlVRh5hk4upmaPF6ylFu1htXyqrFCJwH3NIO9l/RgQM92CTF2YuOixM9qwDvH/4JT
	 xwi0JmFlbd0S046GyTo4BjWL9HusPSYBukPX7g5rRUCmmz1bSBxjx+qHnsgTDGhMcAbmu
	 R2tr7H9sWeNTriudl4yI9BTvKwxTLxuKjpAyXehNeC8sYY8DCuBDSpBlAM7Z2sA0E3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cWqw/2f6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7998A606A31D
	for <linux-mips@vger.kernel.org>; Tue,  8 Dec 2026 04:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7998A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWqw/2f6
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so5411467a12.0
        for <linux-mips@vger.kernel.org>; Mon, 07 Dec 2026 20:45:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796705144; cv=none;
        d=google.com; s=arc-20260327;
        b=Se+PwIs2ZmskABl6qbB3NgqxEZ2QAbEsGZFgypI4Y9gDqtJv3e2BdmM3uwvA6vhMnp
         KEaD2YDUjA0YG4zKoGAwoPmShbXP8P9gVnY0Ge/qsyhflthaRHoOXnDW4y4h8OyYzQVi
         OCSkwuJXxcvcVWTMuSuanTVy2uWhlQ41gp5Vj1xRs3hMGDRPn5e2YHkMeVjJEoIyUVMn
         z3uYBy7x33LcwDbAkFRpzc1N/LBUqsFeNBahaVo3qWdcgM/xJHiH7bMl9wqhrusH1oW3
         Na4IQH+Jkb1Vqt0rmiEosUQPMLyZlL9+QfV2ksDShOse2IjJeDhZOkgDeq4xA8kPWnpI
         63yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=HVlUeo998Ynkjd77281yN6WFkfb2YhhxbLbZF/mdNoM=;
        fh=gqiyGVgjc/n0HYsHdfw3WZMe8eyg4+VWQDY5xmh5qSg=;
        b=V+OVbZMxTxb76sEsCCb10Xr5i1kwaJrer/QCkoFlPh5bEALcGKu5Lm9CaEb9ARbqh7
         up7ZOG1Q9tVPi6RuPCqvk6gM9o8uk2e+1tlxJMt8GpSxUDDOMy0n4mNw85L8VyRC67Q0
         Yw/fq7HtvuXYa8GLI4qvNvbByCtB/Eed4L+hGYsj/UySZvyVVNguDtCiouE7ivk7rDfO
         2LthEDVlvD1cCoh0hjKFUrP1Q+Rsc/1ZOZo1oGAeXJ8LPINGVFYOov32/1oxCq2kmSpw
         qkpHNSquN/7m5HOIi6h5qoXUf/kUvf3wDVoDMGLOEyFhEBEBEcvJPcOFYbNBtLhCZLw8
         38tQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796705144; x=1797309944; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HVlUeo998Ynkjd77281yN6WFkfb2YhhxbLbZF/mdNoM=;
        b=cWqw/2f6R8WX3RYfCuqu4W/AwQQl/xokmW47RBi0gWeOXUZEAlWaHzM2tkgkjKvsNv
         rfr1ETK0TIYWLxQNOWsaHv6byXyj5m9qeC1S42oWJXG4QtarLZeYJvvDQBOnEBgayVLY
         n4vJ4+4znVs4LiKEksO7WsM278+OmcBFhwe1lzVQtYUwCA2YCNKiSAlbt0nT6tmkdPWx
         x22YWpgfTkMdWSb4cLsuon017mTokbNcGwAWnmX257ttNX9GGklEXr9H3Hs2+h2Y9NYR
         r3mr8rfMY6GvEJkiHvgAMfIISpj05YoBIJ+03DSSVhijUgN2L9QOZpFE/J0rIOwZLJzm
         /eCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705144; x=1797309944;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HVlUeo998Ynkjd77281yN6WFkfb2YhhxbLbZF/mdNoM=;
        b=z8CkHdvbkxdI+ZQDDEEwuwhOLaGJmMAE9f0SuzQcDZ8Se4RbVjOrhFQbRHRvPGY6CR
         uv1o1L3Qcxz7lx4t0/QBIT5P7K5hYAuWYbf+4ZAcVXKeGmRIp6CBnvxO8kf4uSLGpZyV
         03YEcLaNzbvKln3HfuG9nE9ZFDWyQZn7aGUEgr5VAiGVtL+waeZh8s1mVNP/3Bnoa5X+
         WnomYiei+1TpG96Gx7uymhxr5AOum719t+fHi2DkC9Rl6jHs6XyVfW4AsSLfvqHhd6FE
         5vd6vINcwU6ogiJV/2BogWeC6LTf+4FfuLpvB5i+pcgQc6m9Pgl2//DE6RKGisDRjZSD
         kSuw==
X-Forwarded-Encrypted: i=1; AL+hErEUPy3CicJvT0i6H10alowGSv/6oXDf+lMfZK0rWwarSyoVFdO9QgT4xWz4gxIm/GSPcziymYwHzF5q@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ3MEYjm6p0BbNxyxHQuaAhXZLxS9y8OQULpO7J6GYbF/+SCFO
	n0VUou8LLy2Z4fPrxF3uYax3YYZoLNGOvrQmgKQy/UQGp861i/qMjoI1pKzHMb0OnifmRAm00nE
	jDK5QtSjc0SVGsjeup6tQxcNB1kMxHeA=
X-Gm-Gg: AZFdTZcm6eXqhhN08e2fqChdPgnfgHQLzU6ju7kXjuoQLMnsJJG4eTvFSEPxF9w7oK/
	fOTQNjMwi3ApwPc8NOXdrv9yTRUlUrgLmQ29pEFDpdNRAfrPey5U7SHLjHJhZ1aDtBe2RG14Vve
	NDd4wIjeGjUlPu0f3O5H5ZnwwZ6Obcok4MZwEgKHH4wRigsSYjo3Zmg2w6x4OFrYKn5SuxYEQHL
	OW0DzP/cc1fD6NCBgf0VzFjjutisWCmIS0fS0lfHE3EqALKNCLJ/7GpgTksdO1RlBJHkvyD+jUf
	IlhA0lKLFuonzdMkMI1wQIjPkmnlgfGRHShlbNV+Qak6t5IJCKQbX8CHTnC1eBERTfhLdZFQ5hW
	vljr284wiLKG3qyAlKRqjBBkhQwUeOo0uAd+7m6Qr7wkkvAIsTyVSm7h5ZFGTpRVMAxvM7vfxV/
	EHrjuIERM1/dIvEDeIVibk1nyBFmbfBKvh5pCbTHZYgsk3sNHU
X-Received: by 2002:a05:6402:2488:b0:6b1:ca87:c588 with SMTP id
 4fb4d7f45d1cf-6bcc1837616mr7300135a12.37.1796705143516; Mon, 07 Dec 2026
 20:45:43 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 07:46:07 +0300
X-Gm-Features: Aa3M54oGq0UD3uUGk3pwS6ShvHGsanYjoyiTiFFxOAZmFn1l9BGfbk5lrozg6p4
Message-ID: <CAMnMt5aYwh0PabuwY_f3maB5YEkw+QFyEky-qsS7HqtQ6Qb+EQ@mail.gmail.com>
Subject: [PATCH] mtd: rawnand: add MediaTek MT7620 NFC driver
To: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	linux-mtd@lists.infradead.org, John Crispin <john@phrozen.org>, 
	Sergio Paracuellos <sergio.paracuellos@gmail.com>, linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH] mtd: rawnand: add MediaTek MT7620 NFC driver

Add raw NAND controller driver for MediaTek MT7620 SoCs using exec_op
and hardware 1-bit/512B Hamming ECC

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/mtd/nand/raw/mt7620_nand.c | 914
+++++++++++++++++++++++++++++++++++++++++
 1 file changed, 914 insertions(+)
 create mode 100644 drivers/mtd/nand/raw/mt7620_nand.c

diff --git a/drivers/mtd/nand/raw/mt7620_nand.c
b/drivers/mtd/nand/raw/mt7620_nand.c
new file mode 100644
index 000000000000..111111111111
--- /dev/null
+++ b/drivers/mtd/nand/raw/mt7620_nand.c
@@ -0,0 +1,914 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek MT7620 NAND Flash Controller (NFC) driver
+ *
+ * Based on the Ralink/MediaTek MT7620 NFC register specification.
+ */
+
+#include <linux/bitops.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/errno.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/mtd/mtd.h>
+#include <linux/mtd/nand.h>
+#include <linux/mtd/rawnand.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/slab.h>
+
+#define MT7620_NFC_NAME "mt7620-nand"
+
+/* NFC registers (base 0x10000810) */
+#define NFC_CTRL 0x00
+#define   NFC_CTRL_WP_HIGH BIT(0)
+#define   NFC_CTRL_BUF_CLR BIT(1)
+
+#define NFC_CONF 0x04
+#define   NFC_CONF_LEN_SHIFT 20
+#define   NFC_CONF_ADDR_CYC_SHIFT 16
+#define   NFC_CONF_ECC_EN BIT(3)
+#define   NFC_CONF_GDMA_EN BIT(2)
+
+#define NFC_CMD1 0x08
+#define NFC_CMD2 0x0c
+#define NFC_CMD3 0x10
+#define NFC_ADDR 0x14
+#define NFC_DATA 0x18
+
+#define NFC_STATUS 0x20
+#define   NFC_STATUS_BUSY BIT(0)
+#define   NFC_STATUS_RB_READY BIT(2)
+
+#define NFC_INT_EN 0x24
+#define NFC_INT_ST 0x28
+#define   INT_ST_ND_DONE BIT(0)
+#define   INT_ST_TX_BUF_RDY BIT(1)
+#define   INT_ST_RX_BUF_RDY BIT(2)
+#define   INT_ST_ECC_ERR BIT(3)
+#define   INT_ST_TX_TRAS_ERR BIT(4)
+#define   INT_ST_RX_TRAS_ERR BIT(5)
+#define   INT_ST_TX_KICK_ERR BIT(6)
+#define   INT_ST_RX_KICK_ERR BIT(7)
+#define   INT_ST_ALL_CLEAR 0xff
+
+#define NFC_CONF1 0x2c
+#define   NFC_CONF1_PAGE_2048 BIT(0)
+#define   NFC_CONF1_ECC_OFS0_SHIFT 8
+#define   NFC_CONF1_ECC_OFS1_SHIFT 12
+#define   NFC_CONF1_ECC_OFS2_SHIFT 16
+#define   NFC_CONF1_ECC_OFS_MASK GENMASK(19, 8)
+
+#define NFC_ECC_P1 0x30
+#define NFC_ECC_ERR1 0x40
+#define NFC_ADDR2 0x50
+
+#define NFC_CONF_RESET 0x000411
+#define NFC_CONF_STATUS 0x000101
+#define NFC_CONF_READ_ADDR1 0x000141
+#define NFC_CONF_ERASE 0x000511
+#define NFC_CONF_READ_PAGE 0x000511
+#define NFC_CONF_WRITE_PAGE_2K 0x001123
+#define NFC_CONF_WRITE_PAGE_512 0x001223
+
+#define MT7620_ECC_SIZE 512
+#define MT7620_ECC_BYTES 3
+#define MT7620_ECC_STRENGTH 1
+#define MT7620_ECC_OFFS_2K 6
+#define MT7620_ECC_OFFS_512 5
+
+#define MT7620_PIO_TIMEOUT_US 100000
+#define MT7620_DONE_TIMEOUT_US 200000
+
+struct mt7620_nfc {
+ struct nand_controller controller;
+ struct nand_chip nand;
+ struct device *dev;
+ void __iomem *regs;
+ struct clk *clk;
+ struct reset_control *rst;
+ u8 *buf;
+ size_t buf_len;
+ u32 ecc_offs;
+};
+
+static inline struct mt7620_nfc *to_mt7620_nfc(struct nand_chip *nand)
+{
+ return container_of(nand, struct mt7620_nfc, nand);
+}
+
+static inline u32 nfc_readl(struct mt7620_nfc *nfc, u32 reg)
+{
+ return readl(nfc->regs + reg);
+}
+
+static inline void nfc_writel(struct mt7620_nfc *nfc, u32 reg, u32 val)
+{
+ writel(val, nfc->regs + reg);
+}
+
+static void mt7620_nfc_flush_buf(struct mt7620_nfc *nfc)
+{
+ u32 ctrl = nfc_readl(nfc, NFC_CTRL);
+
+ nfc_writel(nfc, NFC_CTRL, ctrl | NFC_CTRL_BUF_CLR);
+ nfc_writel(nfc, NFC_CTRL, ctrl & ~NFC_CTRL_BUF_CLR);
+}
+
+static void mt7620_nfc_clear_int(struct mt7620_nfc *nfc)
+{
+ nfc_writel(nfc, NFC_INT_ST, INT_ST_ALL_CLEAR);
+}
+
+static int mt7620_nfc_wait_idle(struct mt7620_nfc *nfc)
+{
+ u32 val;
+
+ return readl_poll_timeout_atomic(nfc->regs + NFC_STATUS, val,
+ !(val & NFC_STATUS_BUSY), 1,
+ MT7620_DONE_TIMEOUT_US);
+}
+
+static int mt7620_nfc_wait_done(struct mt7620_nfc *nfc, unsigned int
timeout_ms)
+{
+ u32 val;
+ int ret;
+ unsigned long timeout_us = max(timeout_ms * 1000U, 10000U);
+
+ ret = readl_poll_timeout_atomic(nfc->regs + NFC_INT_ST, val,
+ val & INT_ST_ND_DONE, 1, timeout_us);
+ if (ret)
+ return ret;
+
+ ret = readl_poll_timeout_atomic(nfc->regs + NFC_STATUS, val,
+ (val & NFC_STATUS_RB_READY) &&
+ !(val & NFC_STATUS_BUSY),
+ 1, timeout_us);
+ if (ret)
+ return ret;
+
+ mt7620_nfc_flush_buf(nfc);
+ return 0;
+}
+
+static int mt7620_nfc_pull_data(struct mt7620_nfc *nfc, u8 *buf, u32 len)
+{
+ u32 val, int_st;
+ int ret;
+
+ while (len > 0) {
+ ret = readl_poll_timeout_atomic(nfc->regs + NFC_INT_ST, int_st,
+ int_st & (INT_ST_RX_BUF_RDY |
+   INT_ST_ND_DONE),
+ 0, MT7620_PIO_TIMEOUT_US);
+ if (ret)
+ return ret;
+
+ if (int_st & INT_ST_RX_BUF_RDY) {
+ u32 chunk = min_t(u32, len, 4);
+
+ val = le32_to_cpu((__force __le32)nfc_readl(nfc, NFC_DATA));
+ nfc_writel(nfc, NFC_INT_ST, INT_ST_RX_BUF_RDY);
+
+ if (chunk == 4 && IS_ALIGNED((uintptr_t)buf, 4)) {
+ *(u32 *)buf = cpu_to_le32(val);
+ buf += 4;
+ } else {
+ u32 i;
+
+ for (i = 0; i < chunk; i++) {
+ *buf++ = val & 0xff;
+ val >>= 8;
+ }
+ }
+ len -= chunk;
+ } else if (int_st & INT_ST_ND_DONE) {
+ break;
+ }
+ }
+
+ return len ? -EIO : 0;
+}
+
+static int mt7620_nfc_push_data(struct mt7620_nfc *nfc, const u8 *buf, u32 len)
+{
+ u32 val, int_st;
+ int ret;
+
+ while (len > 0) {
+ ret = readl_poll_timeout_atomic(nfc->regs + NFC_INT_ST, int_st,
+ int_st & (INT_ST_TX_BUF_RDY |
+   INT_ST_ND_DONE),
+ 0, MT7620_PIO_TIMEOUT_US);
+ if (ret)
+ return ret;
+
+ if (int_st & INT_ST_TX_BUF_RDY) {
+ u32 chunk = min_t(u32, len, 4);
+
+ if (chunk == 4 && IS_ALIGNED((uintptr_t)buf, 4)) {
+ val = le32_to_cpu(*(__le32 *)buf);
+ buf += 4;
+ } else {
+ u32 i;
+
+ val = 0;
+ for (i = 0; i < chunk; i++)
+ val |= (u32)(*buf++) << (8 * i);
+ }
+
+ nfc_writel(nfc, NFC_INT_ST, INT_ST_TX_BUF_RDY);
+ nfc_writel(nfc, NFC_DATA, (__force u32)cpu_to_le32(val));
+ len -= chunk;
+ } else if (int_st & INT_ST_ND_DONE) {
+ break;
+ }
+ }
+
+ return len ? -EIO : 0;
+}
+
+static void mt7620_nfc_pack_addr(struct mt7620_nfc *nfc, const u8 *addrs,
+ unsigned int naddrs, u32 *addr1, u32 *addr2)
+{
+ unsigned int i;
+
+ *addr1 = 0;
+ *addr2 = 0;
+
+ for (i = 0; i < naddrs && i < 4; i++)
+ *addr1 |= (u32)addrs[i] << (8 * i);
+
+ for (; i < naddrs && i < 8; i++)
+ *addr2 |= (u32)addrs[i] << (8 * (i - 4));
+}
+
+static int mt7620_nfc_reset_chip(struct mt7620_nfc *nfc,
+ unsigned int timeout_ms)
+{
+ int ret;
+
+ mt7620_nfc_flush_buf(nfc);
+ mt7620_nfc_clear_int(nfc);
+
+ ret = mt7620_nfc_wait_idle(nfc);
+ if (ret)
+ return ret;
+
+ nfc_writel(nfc, NFC_CMD1, 0x0);
+ nfc_writel(nfc, NFC_CMD2, NAND_CMD_RESET);
+ nfc_writel(nfc, NFC_ADDR, 0x0);
+ nfc_writel(nfc, NFC_CONF, NFC_CONF_RESET);
+
+ return mt7620_nfc_wait_done(nfc, timeout_ms);
+}
+
+static int mt7620_nfc_read_status(struct mt7620_nfc *nfc, u8 *buf, u32 len)
+{
+ int ret;
+
+ mt7620_nfc_clear_int(nfc);
+ nfc_writel(nfc, NFC_CMD1, NAND_CMD_STATUS);
+ nfc_writel(nfc, NFC_CONF, NFC_CONF_STATUS | (len << NFC_CONF_LEN_SHIFT));
+
+ ret = mt7620_nfc_pull_data(nfc, buf, len);
+ if (ret)
+ return ret;
+
+ mt7620_nfc_flush_buf(nfc);
+ return 0;
+}
+
+static int mt7620_nfc_read_param_or_id(struct mt7620_nfc *nfc, u8 cmd,
+       u8 addr, u8 *buf, u32 len,
+       unsigned int timeout_ms)
+{
+ u32 conf;
+ int ret;
+
+ mt7620_nfc_clear_int(nfc);
+ nfc_writel(nfc, NFC_CMD1, cmd);
+ nfc_writel(nfc, NFC_CMD2, 0);
+ nfc_writel(nfc, NFC_ADDR, addr);
+ nfc_writel(nfc, NFC_ADDR2, 0);
+
+ conf = NFC_CONF_READ_ADDR1 | (1U << NFC_CONF_ADDR_CYC_SHIFT) |
+       (len << NFC_CONF_LEN_SHIFT);
+ nfc_writel(nfc, NFC_CONF, conf);
+
+ ret = mt7620_nfc_pull_data(nfc, buf, len);
+ if (ret)
+ return ret;
+
+ return mt7620_nfc_wait_done(nfc, timeout_ms);
+}
+
+static int mt7620_nfc_erase_block(struct mt7620_nfc *nfc, const u8 *addrs,
+  unsigned int naddrs, unsigned int timeout_ms)
+{
+ u32 addr1, addr2;
+
+ mt7620_nfc_pack_addr(nfc, addrs, naddrs, &addr1, &addr2);
+ mt7620_nfc_clear_int(nfc);
+
+ nfc_writel(nfc, NFC_CMD1, NAND_CMD_ERASE1);
+ nfc_writel(nfc, NFC_CMD2, NAND_CMD_ERASE2);
+ nfc_writel(nfc, NFC_ADDR, addr1);
+ nfc_writel(nfc, NFC_ADDR2, addr2);
+ nfc_writel(nfc, NFC_CONF,
+   NFC_CONF_ERASE | (naddrs << NFC_CONF_ADDR_CYC_SHIFT));
+
+ return mt7620_nfc_wait_done(nfc, timeout_ms);
+}
+
+static int mt7620_nfc_xfer_page(struct mt7620_nfc *nfc, bool write,
+ u32 col, u32 page, u8 *rx_buf, const u8 *tx_buf,
+ u32 len, bool ecc_en)
+{
+ struct mtd_info *mtd = nand_to_mtd(&nfc->nand);
+ u32 addr_cycles, col_cycles, row_cycles;
+ u32 bus_addr, bus_addr2, conf;
+ int ret;
+
+ col_cycles = mtd->writesize > 512 ? 2 : 1;
+ row_cycles = (nfc->nand.options & NAND_ROW_ADDR_3) ? 3 : 2;
+ addr_cycles = col_cycles + row_cycles;
+
+ bus_addr = (page << (col_cycles * 8)) | (col & ((1U << (col_cycles *
8)) - 1));
+ bus_addr2 = page >> (col_cycles * 8);
+
+ mt7620_nfc_clear_int(nfc);
+
+ if (write) {
+ nfc_writel(nfc, NFC_CMD1,
+   mtd->writesize > 512 ? NAND_CMD_SEQIN :
+  (NAND_CMD_SEQIN << 8));
+ nfc_writel(nfc, NFC_CMD3, NAND_CMD_PAGEPROG);
+ conf = mtd->writesize > 512 ? NFC_CONF_WRITE_PAGE_2K :
+      NFC_CONF_WRITE_PAGE_512;
+ } else {
+ nfc_writel(nfc, NFC_CMD1, NAND_CMD_READ0);
+ nfc_writel(nfc, NFC_CMD2, NAND_CMD_READSTART);
+ conf = NFC_CONF_READ_PAGE;
+ }
+
+ conf |= (addr_cycles << NFC_CONF_ADDR_CYC_SHIFT) |
+ (len << NFC_CONF_LEN_SHIFT);
+ if (ecc_en)
+ conf |= NFC_CONF_ECC_EN;
+
+ nfc_writel(nfc, NFC_ADDR, bus_addr);
+ nfc_writel(nfc, NFC_ADDR2, bus_addr2);
+ nfc_writel(nfc, NFC_CONF, conf);
+
+ if (write)
+ ret = mt7620_nfc_push_data(nfc, tx_buf, len);
+ else
+ ret = mt7620_nfc_pull_data(nfc, rx_buf, len);
+ if (ret) {
+ mt7620_nfc_flush_buf(nfc);
+ return ret;
+ }
+
+ return mt7620_nfc_wait_done(nfc, write ? 20 : 10);
+}
+
+static int mt7620_nfc_exec_op(struct nand_chip *nand,
+      const struct nand_operation *op, bool check_only)
+{
+ struct mt7620_nfc *nfc = to_mt7620_nfc(nand);
+ const struct nand_op_instr *instrs = op->instrs;
+ unsigned int n = op->ninstrs;
+ unsigned int timeout_ms = 200;
+
+ /* Pattern 1: RESET [WAITRDY] */
+ if ((n == 1 || (n == 2 && instrs[1].type == NAND_OP_WAITRDY_INSTR)) &&
+    instrs[0].type == NAND_OP_CMD_INSTR &&
+    instrs[0].ctx.cmd.opcode == NAND_CMD_RESET) {
+ if (check_only)
+ return 0;
+ if (n == 2)
+ timeout_ms = instrs[1].ctx.waitrdy.timeout_ms;
+ return mt7620_nfc_reset_chip(nfc, timeout_ms);
+ }
+
+ /* Pattern 2: STATUS + DATA_IN */
+ if (n == 2 &&
+    instrs[0].type == NAND_OP_CMD_INSTR &&
+    instrs[0].ctx.cmd.opcode == NAND_CMD_STATUS &&
+    instrs[1].type == NAND_OP_DATA_IN_INSTR) {
+ if (check_only)
+ return 0;
+ return mt7620_nfc_read_status(nfc, instrs[1].ctx.data.buf.in,
+      instrs[1].ctx.data.len);
+ }
+
+ /* Pattern 3: READID / PARAM / GET_FEATURES: CMD + ADDR(1) +
[WAITRDY] + DATA_IN */
+ if (n >= 3 && n <= 4 &&
+    instrs[0].type == NAND_OP_CMD_INSTR &&
+    (instrs[0].ctx.cmd.opcode == NAND_CMD_READID ||
+     instrs[0].ctx.cmd.opcode == NAND_CMD_PARAM ||
+     instrs[0].ctx.cmd.opcode == NAND_CMD_GET_FEATURES) &&
+    instrs[1].type == NAND_OP_ADDR_INSTR &&
+    instrs[1].ctx.addr.naddrs == 1) {
+ const struct nand_op_instr *data_instr = NULL;
+
+ if (n == 3 && instrs[2].type == NAND_OP_DATA_IN_INSTR) {
+ data_instr = &instrs[2];
+ } else if (n == 4 &&
+   instrs[2].type == NAND_OP_WAITRDY_INSTR &&
+   instrs[3].type == NAND_OP_DATA_IN_INSTR) {
+ timeout_ms = instrs[2].ctx.waitrdy.timeout_ms;
+ data_instr = &instrs[3];
+ }
+
+ if (data_instr) {
+ if (check_only)
+ return 0;
+ return mt7620_nfc_read_param_or_id(nfc,
+ instrs[0].ctx.cmd.opcode,
+ instrs[1].ctx.addr.addrs[0],
+ data_instr->ctx.data.buf.in,
+ data_instr->ctx.data.len,
+ timeout_ms);
+ }
+ }
+
+ /* Pattern 4: ERASE: CMD(0x60) + ADDR + CMD(0xd0) + [WAITRDY] */
+ if ((n == 3 || (n == 4 && instrs[3].type == NAND_OP_WAITRDY_INSTR)) &&
+    instrs[0].type == NAND_OP_CMD_INSTR &&
+    instrs[0].ctx.cmd.opcode == NAND_CMD_ERASE1 &&
+    instrs[1].type == NAND_OP_ADDR_INSTR &&
+    instrs[2].type == NAND_OP_CMD_INSTR &&
+    instrs[2].ctx.cmd.opcode == NAND_CMD_ERASE2) {
+ if (check_only)
+ return 0;
+ if (n == 4)
+ timeout_ms = instrs[3].ctx.waitrdy.timeout_ms;
+ return mt7620_nfc_erase_block(nfc, instrs[1].ctx.addr.addrs,
+      instrs[1].ctx.addr.naddrs,
+      timeout_ms);
+ }
+
+ /* Pattern 5: READ0: CMD(0x00) + ADDR + CMD(0x30) + [WAITRDY] + DATA_IN */
+ if ((n == 4 || n == 5) &&
+    instrs[0].type == NAND_OP_CMD_INSTR &&
+    instrs[0].ctx.cmd.opcode == NAND_CMD_READ0 &&
+    instrs[1].type == NAND_OP_ADDR_INSTR &&
+    instrs[2].type == NAND_OP_CMD_INSTR &&
+    instrs[2].ctx.cmd.opcode == NAND_CMD_READSTART) {
+ const struct nand_op_instr *data_instr = NULL;
+
+ if (n == 4 && instrs[3].type == NAND_OP_DATA_IN_INSTR)
+ data_instr = &instrs[3];
+ else if (n == 5 &&
+ instrs[3].type == NAND_OP_WAITRDY_INSTR &&
+ instrs[4].type == NAND_OP_DATA_IN_INSTR)
+ data_instr = &instrs[4];
+
+ if (data_instr) {
+ const u8 *a = instrs[1].ctx.addr.addrs;
+ unsigned int na = instrs[1].ctx.addr.naddrs;
+ unsigned int col_cyc = nand_to_mtd(nand)->writesize > 512 ? 2 : 1;
+ u32 col = 0, page = 0, i;
+
+ if (na <= col_cyc)
+ return -EINVAL;
+ if (check_only)
+ return 0;
+ for (i = 0; i < col_cyc; i++)
+ col |= (u32)a[i] << (8 * i);
+ for (i = col_cyc; i < na; i++)
+ page |= (u32)a[i] << (8 * (i - col_cyc));
+
+ return mt7620_nfc_xfer_page(nfc, false, col, page,
+    data_instr->ctx.data.buf.in,
+    NULL,
+    data_instr->ctx.data.len,
+    false);
+ }
+ }
+
+ /* Pattern 6: SEQIN: CMD(0x80) + ADDR + DATA_OUT + CMD(0x10) + [WAITRDY] */
+ if ((n == 4 || (n == 5 && instrs[4].type == NAND_OP_WAITRDY_INSTR)) &&
+    instrs[0].type == NAND_OP_CMD_INSTR &&
+    instrs[0].ctx.cmd.opcode == NAND_CMD_SEQIN &&
+    instrs[1].type == NAND_OP_ADDR_INSTR &&
+    instrs[2].type == NAND_OP_DATA_OUT_INSTR &&
+    instrs[3].type == NAND_OP_CMD_INSTR &&
+    instrs[3].ctx.cmd.opcode == NAND_CMD_PAGEPROG) {
+ const u8 *a = instrs[1].ctx.addr.addrs;
+ unsigned int na = instrs[1].ctx.addr.naddrs;
+ unsigned int col_cyc = nand_to_mtd(nand)->writesize > 512 ? 2 : 1;
+ u32 col = 0, page = 0, i;
+
+ if (na <= col_cyc)
+ return -EINVAL;
+ if (check_only)
+ return 0;
+ for (i = 0; i < col_cyc; i++)
+ col |= (u32)a[i] << (8 * i);
+ for (i = col_cyc; i < na; i++)
+ page |= (u32)a[i] << (8 * (i - col_cyc));
+
+ return mt7620_nfc_xfer_page(nfc, true, col, page, NULL,
+    instrs[2].ctx.data.buf.out,
+    instrs[2].ctx.data.len, false);
+ }
+
+ /* Pattern 7: Standalone WAITRDY */
+ if (n == 1 && instrs[0].type == NAND_OP_WAITRDY_INSTR) {
+ if (check_only)
+ return 0;
+ return mt7620_nfc_wait_done(nfc, instrs[0].ctx.waitrdy.timeout_ms);
+ }
+
+ return -EOPNOTSUPP;
+}
+
+static int mt7620_nfc_hamming_correct(u8 *data, u32 calc_ecc, u32 stored_ecc,
+      unsigned int *byte_pos, u8 *bit_pos)
+{
+ u32 xor_val = (calc_ecc ^ stored_ecc) & 0x00ffffff;
+ unsigned int i, byte_idx = 0, bit_idx = 0;
+ u32 crumb;
+
+ if (!xor_val)
+ return 0;
+
+ /* Single-bit error in the 24-bit ECC parity itself */
+ if (hweight32(xor_val) == 1)
+ return 1;
+
+ /* Every 2-bit pair in the 24-bit Hamming syndrome must be 01 or 10 */
+ for (i = 0; i < 9; i++) {
+ crumb = (xor_val >> (2 * i)) & 0x3;
+ if (crumb == 0x0 || crumb == 0x3)
+ return -EBADMSG;
+ if (crumb == 0x2)
+ byte_idx |= BIT(i);
+ }
+
+ for (i = 0; i < 3; i++) {
+ crumb = (xor_val >> (18 + 2 * i)) & 0x3;
+ if (crumb == 0x0 || crumb == 0x3)
+ return -EBADMSG;
+ if (crumb == 0x2)
+ bit_idx |= BIT(i);
+ }
+
+ data[byte_idx] ^= BIT(bit_idx);
+ *byte_pos = byte_idx;
+ *bit_pos = bit_idx;
+ return 1;
+}
+
+static int mt7620_nfc_read_page_hwecc(struct nand_chip *nand, u8 *buf,
+      int oob_required, int page)
+{
+ struct mt7620_nfc *nfc = to_mt7620_nfc(nand);
+ struct mtd_info *mtd = nand_to_mtd(nand);
+ unsigned int steps = nand->ecc.steps;
+ unsigned int qsz = mtd->oobsize / steps;
+ unsigned int max_bitflips = 0;
+ u8 *oob = nfc->buf + mtd->writesize;
+ unsigned int i;
+ int ret;
+
+ ret = mt7620_nfc_xfer_page(nfc, false, 0, page, nfc->buf, NULL,
+   nfc->buf_len, true);
+ if (ret)
+ return ret;
+
+ for (i = 0; i < steps; i++) {
+ u8 *data_chunk = nfc->buf + i * MT7620_ECC_SIZE;
+ u8 *ecc_ptr = oob + i * qsz + nfc->ecc_offs;
+ u32 calc_ecc = nfc_readl(nfc, NFC_ECC_P1 + i * 4) & 0x00ffffff;
+ u32 stored_ecc = ecc_ptr[0] | ((u32)ecc_ptr[1] << 8) |
+ ((u32)ecc_ptr[2] << 16);
+ unsigned int byte_pos = 0;
+ u8 bit_pos = 0;
+
+ if (calc_ecc == stored_ecc)
+ continue;
+
+ /* Clean erased page */
+ if (calc_ecc == 0 && stored_ecc == 0x00ffffff)
+ continue;
+
+ ret = mt7620_nfc_hamming_correct(data_chunk, calc_ecc,
+ stored_ecc, &byte_pos,
+ &bit_pos);
+ if (ret == 1) {
+ mtd->ecc_stats.corrected++;
+ max_bitflips = max_t(unsigned int, max_bitflips, 1);
+ continue;
+ }
+
+ ret = nand_check_erased_ecc_chunk(data_chunk, MT7620_ECC_SIZE,
+  ecc_ptr, MT7620_ECC_BYTES,
+  NULL, 0,
+  MT7620_ECC_STRENGTH);
+ if (ret >= 0) {
+ mtd->ecc_stats.corrected += ret;
+ max_bitflips = max_t(unsigned int, max_bitflips, ret);
+ } else {
+ mtd->ecc_stats.failed++;
+ }
+ }
+
+ memcpy(buf, nfc->buf, mtd->writesize);
+ if (oob_required)
+ memcpy(nand->oob_poi, oob, mtd->oobsize);
+
+ return max_bitflips;
+}
+
+static int mt7620_nfc_write_page_hwecc(struct nand_chip *nand, const u8 *buf,
+       int oob_required, int page)
+{
+ struct mt7620_nfc *nfc = to_mt7620_nfc(nand);
+ struct mtd_info *mtd = nand_to_mtd(nand);
+ u8 *oob = nfc->buf + mtd->writesize;
+
+ memcpy(nfc->buf, buf, mtd->writesize);
+ if (oob_required)
+ memcpy(oob, nand->oob_poi, mtd->oobsize);
+ else
+ memset(oob, 0xff, mtd->oobsize);
+
+ return mt7620_nfc_xfer_page(nfc, true, 0, page, NULL, nfc->buf,
+    nfc->buf_len, true);
+}
+
+static int mt7620_nfc_read_page_raw(struct nand_chip *nand, u8 *buf,
+      int oob_required, int page)
+{
+ struct mt7620_nfc *nfc = to_mt7620_nfc(nand);
+ struct mtd_info *mtd = nand_to_mtd(nand);
+ int ret;
+
+ ret = mt7620_nfc_xfer_page(nfc, false, 0, page, nfc->buf, NULL,
+   nfc->buf_len, false);
+ if (ret)
+ return ret;
+
+ memcpy(buf, nfc->buf, mtd->writesize);
+ if (oob_required)
+ memcpy(nand->oob_poi, nfc->buf + mtd->writesize, mtd->oobsize);
+
+ return 0;
+}
+
+static int mt7620_nfc_write_page_raw(struct nand_chip *nand, const u8 *buf,
+       int oob_required, int page)
+{
+ struct mt7620_nfc *nfc = to_mt7620_nfc(nand);
+ struct mtd_info *mtd = nand_to_mtd(nand);
+ u8 *oob = nfc->buf + mtd->writesize;
+
+ memcpy(nfc->buf, buf, mtd->writesize);
+ if (oob_required)
+ memcpy(oob, nand->oob_poi, mtd->oobsize);
+ else
+ memset(oob, 0xff, mtd->oobsize);
+
+ return mt7620_nfc_xfer_page(nfc, true, 0, page, NULL, nfc->buf,
+    nfc->buf_len, false);
+}
+
+static int mt7620_nfc_read_oob(struct nand_chip *nand, int page)
+{
+ struct mtd_info *mtd = nand_to_mtd(nand);
+
+ return mt7620_nfc_xfer_page(to_mt7620_nfc(nand), false,
+    mtd->writesize, page,
+    nand->oob_poi, NULL, mtd->oobsize, false);
+}
+
+static int mt7620_nfc_write_oob(struct nand_chip *nand, int page)
+{
+ struct mtd_info *mtd = nand_to_mtd(nand);
+
+ return mt7620_nfc_xfer_page(to_mt7620_nfc(nand), true,
+    mtd->writesize, page,
+    NULL, nand->oob_poi, mtd->oobsize, false);
+}
+
+static int mt7620_nfc_ooblayout_ecc(struct mtd_info *mtd, int section,
+    struct mtd_oob_region *oobregion)
+{
+ struct nand_chip *nand = mtd_to_nand(mtd);
+ struct mt7620_nfc *nfc = to_mt7620_nfc(nand);
+ unsigned int steps = mtd->writesize / MT7620_ECC_SIZE;
+ unsigned int qsz = mtd->oobsize / steps;
+
+ if (section >= steps)
+ return -ERANGE;
+
+ oobregion->offset = section * qsz + nfc->ecc_offs;
+ oobregion->length = MT7620_ECC_BYTES;
+
+ return 0;
+}
+
+static int mt7620_nfc_ooblayout_free(struct mtd_info *mtd, int section,
+     struct mtd_oob_region *oobregion)
+{
+ struct nand_chip *nand = mtd_to_nand(mtd);
+ struct mt7620_nfc *nfc = to_mt7620_nfc(nand);
+ unsigned int steps = mtd->writesize / MT7620_ECC_SIZE;
+ unsigned int qsz = mtd->oobsize / steps;
+ unsigned int idx = section / 2;
+
+ if (section >= steps * 2)
+ return -ERANGE;
+
+ if ((section % 2) == 0) {
+ /* Reserve bytes 0..1 of section 0 for bad-block marker */
+ unsigned int start = idx == 0 ? (mtd->writesize > 512 ? 2 : 0) : 0;
+
+ if (idx == 0 && mtd->writesize <= 512) {
+ oobregion->offset = 0;
+ oobregion->length = 4;
+ } else {
+ oobregion->offset = idx * qsz + start;
+ oobregion->length = nfc->ecc_offs - start;
+ }
+ } else {
+ unsigned int ecc_end = nfc->ecc_offs + MT7620_ECC_BYTES;
+
+ oobregion->offset = idx * qsz + ecc_end;
+ oobregion->length = qsz - ecc_end;
+ }
+
+ return 0;
+}
+
+static const struct mtd_ooblayout_ops mt7620_nfc_ooblayout_ops = {
+ .ecc = mt7620_nfc_ooblayout_ecc,
+ .free = mt7620_nfc_ooblayout_free,
+};
+
+static int mt7620_nfc_attach_chip(struct nand_chip *nand)
+{
+ struct mt7620_nfc *nfc = to_mt7620_nfc(nand);
+ struct mtd_info *mtd = nand_to_mtd(nand);
+ u32 conf1;
+
+ if (nand->options & NAND_BUSWIDTH_16) {
+ dev_err(nfc->dev, "16-bit NAND bus width is not supported\n");
+ return -EINVAL;
+ }
+
+ if (mtd->writesize != 2048 && mtd->writesize != 512) {
+ dev_err(nfc->dev, "unsupported NAND page size %u\n",
+ mtd->writesize);
+ return -EINVAL;
+ }
+
+ nfc->buf_len = mtd->writesize + mtd->oobsize;
+ nfc->buf = devm_kzalloc(nfc->dev, nfc->buf_len, GFP_KERNEL);
+ if (!nfc->buf)
+ return -ENOMEM;
+
+ conf1 = nfc_readl(nfc, NFC_CONF1) & ~NFC_CONF1_ECC_OFS_MASK;
+ if (mtd->writesize == 2048) {
+ nfc->ecc_offs = MT7620_ECC_OFFS_2K;
+ conf1 |= NFC_CONF1_PAGE_2048;
+ } else {
+ nfc->ecc_offs = MT7620_ECC_OFFS_512;
+ conf1 &= ~NFC_CONF1_PAGE_2048;
+ }
+
+ conf1 |= (nfc->ecc_offs << NFC_CONF1_ECC_OFS0_SHIFT) |
+ ((nfc->ecc_offs + 1) << NFC_CONF1_ECC_OFS1_SHIFT) |
+ ((nfc->ecc_offs + 2) << NFC_CONF1_ECC_OFS2_SHIFT);
+ nfc_writel(nfc, NFC_CONF1, conf1);
+
+ /* Ensure WP# is deasserted */
+ nfc_writel(nfc, NFC_CTRL, nfc_readl(nfc, NFC_CTRL) | NFC_CTRL_WP_HIGH);
+
+ nand->options |= NAND_NO_SUBPAGE_WRITE;
+ nand->ecc.engine_type = NAND_ECC_ENGINE_TYPE_ON_HOST;
+ nand->ecc.size = MT7620_ECC_SIZE;
+ nand->ecc.bytes = MT7620_ECC_BYTES;
+ nand->ecc.strength = MT7620_ECC_STRENGTH;
+ nand->ecc.read_page = mt7620_nfc_read_page_hwecc;
+ nand->ecc.write_page = mt7620_nfc_write_page_hwecc;
+ nand->ecc.read_page_raw = mt7620_nfc_read_page_raw;
+ nand->ecc.write_page_raw = mt7620_nfc_write_page_raw;
+ nand->ecc.read_oob = mt7620_nfc_read_oob;
+ nand->ecc.write_oob = mt7620_nfc_write_oob;
+
+ mtd_set_ooblayout(mtd, &mt7620_nfc_ooblayout_ops);
+
+ return 0;
+}
+
+static const struct nand_controller_ops mt7620_nfc_controller_ops = {
+ .attach_chip = mt7620_nfc_attach_chip,
+ .exec_op = mt7620_nfc_exec_op,
+};
+
+static int mt7620_nfc_probe(struct platform_device *pdev)
+{
+ struct device *dev = &pdev->dev;
+ struct device_node *np = dev->of_node;
+ struct device_node *nand_np;
+ struct mt7620_nfc *nfc;
+ struct nand_chip *nand;
+ struct mtd_info *mtd;
+ int ret;
+
+ nfc = devm_kzalloc(dev, sizeof(*nfc), GFP_KERNEL);
+ if (!nfc)
+ return -ENOMEM;
+
+ nfc->dev = dev;
+ nand = &nfc->nand;
+ mtd = nand_to_mtd(nand);
+
+ nfc->regs = devm_platform_ioremap_resource(pdev, 0);
+ if (IS_ERR(nfc->regs))
+ return PTR_ERR(nfc->regs);
+
+ nfc->clk = devm_clk_get_enabled(dev, "nfc");
+ if (IS_ERR(nfc->clk))
+ return dev_err_probe(dev, PTR_ERR(nfc->clk),
+     "failed to enable NFC clock\n");
+
+ nfc->rst = devm_reset_control_get_optional_exclusive(dev, "nfc");
+ if (IS_ERR(nfc->rst))
+ return dev_err_probe(dev, PTR_ERR(nfc->rst),
+     "failed to get NFC reset\n");
+
+ if (nfc->rst) {
+ reset_control_assert(nfc->rst);
+ udelay(10);
+ reset_control_deassert(nfc->rst);
+ }
+
+ nand_controller_init(&nfc->controller);
+ nfc->controller.ops = &mt7620_nfc_controller_ops;
+
+ nand->controller = &nfc->controller;
+ mtd->dev.parent = dev;
+ mtd->name = MT7620_NFC_NAME;
+
+ nand_np = of_get_next_available_child(np, NULL);
+ if (!nand_np) {
+ dev_err(dev, "missing NAND chip child node\n");
+ return -ENODEV;
+ }
+ nand_set_flash_node(nand, nand_np);
+
+ ret = nand_scan(nand, 1);
+ of_node_put(nand_np);
+ if (ret)
+ return ret;
+
+ ret = mtd_device_register(mtd, NULL, 0);
+ if (ret) {
+ nand_cleanup(nand);
+ return ret;
+ }
+
+ platform_set_drvdata(pdev, nfc);
+ return 0;
+}
+
+static void mt7620_nfc_remove(struct platform_device *pdev)
+{
+ struct mt7620_nfc *nfc = platform_get_drvdata(pdev);
+ struct nand_chip *nand = &nfc->nand;
+ int ret;
+
+ ret = mtd_device_unregister(nand_to_mtd(nand));
+ WARN_ON(ret);
+ nand_cleanup(nand);
+}
+
+static const struct of_device_id mt7620_nfc_of_match[] = {
+ { .compatible = "mediatek,mt7620-nfc" },
+ { /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, mt7620_nfc_of_match);
+
+static struct platform_driver mt7620_nfc_driver = {
+ .probe = mt7620_nfc_probe,
+ .remove = mt7620_nfc_remove,
+ .driver = {
+ .name = MT7620_NFC_NAME,
+ .of_match_table = mt7620_nfc_of_match,
+ },
+};
+module_platform_driver(mt7620_nfc_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("OpenWrt / MediaTek MT7620 contributors");
+MODULE_DESCRIPTION("MediaTek MT7620 NAND Flash Controller driver");
-- 
2.55.0
