Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226282;
	b=5e9UwU8XEHPHvq2oMYn90iQ/tWin+R/fsTaVmcjJfDxS+8dIl0bVJvgjEvC3nKoV4LYn
	 GSK73y/hlBRt9D+LZm0y5Rn03xd4OFVSh1ifnj/lenTATs66un48L6rbhWaQNNQ5KtKB2
	 sySbBLaUHNoa9DJZf3CgwiCG2V4GQYhHXFF335LtKUdMEIlRZqXAoAxX6PSshjKuvDGCR
	 uqeQmBMsPh6f/KopDbqxznDBiJwDChZNUllUWMzrJpnpoWV9bx4MNaf+jHiiXxbBedjSI
	 Nyo/O6KLhv/w7d2KPUr58StIh1VmIDD3rkR0lXZ6dEHarlfKjZub93io8EqGmmYOwQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226282;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Cold-Oafish:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aJmYky0xBlCA4e9+/KaJd7TGEmT0KfwwYpCDouVgO8U=;
	b=T/vdiiCnBR3k/fca+4rjYu+VwGVnNjC8JCVnzkPD1JAUrwNy0P7l2A8BiprvckAHXixH
	 KGDs/SZpv8S2Uq6OfkV9ByBmzSHoQaxpGIMwwVgp5r7rccBKeSs23a+D10k8lQghz22sc
	 PwP3TiLDfPe6c/yiwDEOHbYHCX9xH/lM26UKhy2mDjxkacILWOlm5JOKjJRNSUZMbjv6L
	 S21Zo8mm5J5Zwp/pL+EyxWd/9NoJOO6OsmvQ6i+5bnDWcUHuULA5EMIBo5W7kGkX9GcXs
	 N5xSZ9Jcyogr56xh9VnXn1hbevHqgpfurw5TfIWtxD7muT6ZWmU1VMQvdg0dxiWYVgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=IN1GgoPR;
	arc=none smtp.remote-ip=23.83.223.141
Received: from panther.cherry.relay.mailchannels.net (panther.cherry.relay.mailchannels.net [23.83.223.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9538F606A323
	for <linux-cxl@vger.kernel.org>; Wed,  2 Dec 2026 15:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9538F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=IN1GgoPR
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 6967C42D9C;
	Wed, 02 Dec 2026 15:44:35 +0000 (UTC)
Received: from pdx1-sub0-mail-a229.dreamhost.com (100-96-7-119.trex-nlb.outbound.svc.cluster.local [100.96.7.119])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 1DF4F42961;
	Wed, 02 Dec 2026 15:44:35 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Cold-Oafish: 13d9e6df25115153_1796226275299_3768931181
X-MC-Loop-Signature: 1796226275299:3928728049
X-MC-Ingress-Time: 1796226275299
Received: from pdx1-sub0-mail-a229.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.7.119 (trex/8.0.2);
	Wed, 02 Dec 2026 15:44:35 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a229.dreamhost.com (Postfix) with ESMTPSA id 4jfhry2gB8zTC;
	Wed,  2 Dec 2026 07:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796226274;
	bh=aJmYky0xBlCA4e9+/KaJd7TGEmT0KfwwYpCDouVgO8U=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=IN1GgoPRoOo5qtfNo71GwjRyc3JhqIkDnTtE3imfUb7v/vvxih1BbkffQQT/gH+Tl
	 DH5OlaEO55fBgeD4pH/7nDGWJFB8XMk6PZMBGYRJBVLSsw5gklv3h9KPY5IjTwdqQZ
	 +GRyVezhCNIIj83uED57rSmW2OQtt+bdZWESHA1uRrtcLjubaohNsE/Hyt6m8jJeuf
	 sgBwKCrAdxZLKh+YZEc0NAh8YnO1Sgrbng4MMbggopowS7G62jvf3V0j1B6E9fLpbL
	 ZEN2wZX7jTy6EudH5cG+YFCd/daFtk46J0nOAflhBawSJhTpMLmTZ8RjXAzPd7I3w4
	 wC7pbyFp9z0rw==
From: Davidlohr Bueso <dave@stgolabs.net>
To: dave.jiang@intel.com
Cc: jic23@kernel.org,
	alison.schofield@intel.com,
	ming.li@zohomail.com,
	icheng@nvidia.com,
	benjamin.cheatham@amd.com,
	unsung0317@gmail.com,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH v2 02/10] cxl/pci: Preserve Mailbox Control bits when ringing the doorbell
Date: Wed,  2 Dec 2026 07:43:56 -0800
Message-Id: <20261202154404.4016305-3-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261202154404.4016305-1-dave@stgolabs.net>
References: <20261202154404.4016305-1-dave@stgolabs.net>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cxl_pci_setup_mailbox() sets Background Command Complete Interrupt
(bit 2) in the Mailbox Control register once, at probe. The doorbell
is bit 0 of that same register, and __cxl_pci_mbox_send_cmd() rings it
by writing CXLDEV_MBOX_CTRL_DOORBELL alone, zeroing everything else.
The interrupt enable is RW, and only RO while the doorbell is set, so
the first command sent after probe clears it again.

The driver then asks for no interrupt on background completion.
Nothing breaks outright, as completion is still found by polling: the
synchronous wait checks every poll_interval_ms, and the sanitize poller
backs off up to 15 minutes between checks.

Ring the doorbell with a read-modify-write, as the enable itself is
already set. This also stops writing zeroes to the remaining bits of
the register, which are not the driver's to change.

Fixes: ccadf1310fb0 ("cxl/mbox: Add background cmd handling machinery")
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 drivers/cxl/pci.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index 96c1e3381961..fd3db405a6d5 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -205,6 +205,7 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
 	struct device *dev = cxlds->dev;
 	u64 cmd_reg, status_reg;
 	size_t out_len;
+	u32 ctrl;
 	int rc;
 
 	lockdep_assert_held(&cxl_mbox->mbox_mutex);
@@ -262,7 +263,8 @@ static int __cxl_pci_mbox_send_cmd(struct cxl_mailbox *cxl_mbox,
 
 	/* #4 */
 	dev_dbg(dev, "Sending command: 0x%04x\n", mbox_cmd->opcode);
-	writel(CXLDEV_MBOX_CTRL_DOORBELL,
+	ctrl = readl(cxlds->regs.mbox + CXLDEV_MBOX_CTRL_OFFSET);
+	writel(ctrl | CXLDEV_MBOX_CTRL_DOORBELL,
 	       cxlds->regs.mbox + CXLDEV_MBOX_CTRL_OFFSET);
 
 	/* #5 */
-- 
2.39.5

