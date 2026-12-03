Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.218.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330666;
	b=gqDOeTF4BZYLXcOvLQVtX79NG7SvwGc1xNLXFdg+u+4y/o8vHcI6EkW8/qy/r0QQ6a/N
	 B6Hhhzc5OfEhXg2+sbJ9EoUhwL8e8M1GXwXU+NIHk+jN0ZFDzxOUrNah/R9eyAlSCcLc4
	 TCmRRoab+rA2HOWS7U6GSQQ3d/oRu9DT71h4TZ8WJtGisaJASXn1nFkKmmtHOJCL259u5
	 iEo6bE+DbS5DMUeUUAZYihTwtoxRUNM2+r5B+wpiqqbBMpOcCY+a4ekjp5wOdOttnUEj2
	 7DpWL1OLAS88dpxdx3lmiN3UjN0afY9kQS/5AsGhN66Cv9zGBX/h8lMgBW/FkohENFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330666;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Illegal-Cellar:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vOBWcZYEYawXuVlAT681/lUiWB8wpsqSo79Vlva50EY=;
	b=c2yBeF1ciCPa6OynNbk9/grLcAY8G7UZzNintphKxhYWT4c3rLd8TfCwFp2/v1Pubd5m
	 lP2bYq99WP99yycpBMPrtHaydUwVUW3QXPXWkvuh1+n5rM3BrZTHFVAht/xAzquI3XXxz
	 ZrlbrYHd/4ORI6ozwtiiHYffA+xV/VNnfFDsNAx+vlrYHfGBLfjjR+HUiMB7OFdm486hS
	 SmkRekPUQKQHkj/Gscaz+c0bYKdLHBAiW3GKZp7wWyUJbACVeMICfJGMT2v1Yfet+acXm
	 2fVBv7jC4TTuMFp15DwZyVuskTqd5i+BIDJ9DbH3Zu+zqCDAtkbTlX1Oqj3MIvwlKCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=Z8UOFKz9;
	arc=none smtp.remote-ip=23.83.218.252
Received: from rusty.tulip.relay.mailchannels.net (rusty.tulip.relay.mailchannels.net [23.83.218.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90952606A32C
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 20:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90952606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=Z8UOFKz9
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id BC8063E32BC;
	Thu, 03 Dec 2026 20:44:19 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com (100-96-5-150.trex-nlb.outbound.svc.cluster.local [100.96.5.150])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 38E323E347D;
	Thu, 03 Dec 2026 20:44:19 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Illegal-Cellar: 33cc11cb128fa802_1796330659580_2855317514
X-MC-Loop-Signature: 1796330659580:2179330607
X-MC-Ingress-Time: 1796330659580
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.5.150 (trex/8.0.2);
	Thu, 03 Dec 2026 20:44:19 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jgRSL498kz12b;
	Thu,  3 Dec 2026 12:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796330659;
	bh=vOBWcZYEYawXuVlAT681/lUiWB8wpsqSo79Vlva50EY=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=Z8UOFKz9dcv6K8aBn/YCgNxx4BEd7X+sE1FbJdrS8NgW008iVoEuMBAKNVun1H34q
	 Ct7rGkdrBt2M0p6J8PCl84P+Ayrtm7K6InY3bah7hYFgaOS2J2DmmdUhmD08NjZFGN
	 RAqMyODQLPWTTACRVaXVAEBsbCqz8Kv1OqG6+GQiR0/u7TPc083isnpDYdRJgCbbvo
	 e3Lszhf5P7u2kwp+0wZ1RRYqnInDPez7ADEhm07XJbahX/NICdbU/hwLofKtQz4de/
	 ciIa2dfQTb9dsp5HFa7cLPJbc52uBeG63NzjPk0IUKk6MqW0plFANseSfHeHh22orP
	 zKFwiM5irCgfA==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH v2 -qemu 0/4] hw/cxl: Mailbox fixes
Date: Thu,  3 Dec 2026 12:44:07 -0800
Message-Id: <20261203204411.4126019-1-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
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

Hello,

Changes from v1 (https://lore.kernel.org/all/20261130154517.3480390-1-dave@stgolabs.net/):
  - Rewrote the changelog of patch 4 to tell the two issues apart (Anisa).
  - Mention in patch 1 that Background Operation Status uses runtime too (Anisa).
  - Picked up tags.

A few fixes for the CXL mailbox emulation, found while testing the
kernel's handling of background commands. Patch 3 depends on patch 2,
the others are independent.

Patch 1 fixes the Background Operation bit of the Mailbox Status
register, which reads as set from reset until the first background
command completes.

Patch 2 fixes the positions of the CEL command effect bits from bit 7
onwards, which are off by one.

Patch 3 sets CEL[11:10] Valid for the FM DCD commands, which report a
configuration change after a Conventional and a CXL Reset without it.

Patch 4 fixes Get Log for the CEL. Found while adding support to
Component State Dump Log (for further testing of bg cmds).

Thanks!

Davidlohr Bueso (4):
  hw/cxl: Use runtime for bg cmd running semantics
  hw/cxl: Fix CEL command effect bit positions
  hw/cxl: Set CEL[11:10] Valid for the FM DCD commands
  hw/cxl: Fix out of bounds read of the CEL in Get Log

 hw/cxl/cxl-device-utils.c    |  5 +----
 hw/cxl/cxl-mailbox-utils.c   | 14 +++++++++-----
 include/hw/cxl/cxl_mailbox.h | 11 +++++------
 3 files changed, 15 insertions(+), 15 deletions(-)

-- 
2.39.5

