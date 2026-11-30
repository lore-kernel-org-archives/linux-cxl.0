Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053531;
	b=QFMprtpX4GV5aRrq5+q7w2WVkaA0MhEw3f4ExL5QJHDIDTuEU7YcM3Iv62aSwHVTzef4
	 GIgWri0uNRUL20Wb/4oDlTa7L51wdQ52sytB8VTNy4Abyp6uDZX2Q9TLLLx506WLFc4M5
	 1PHwivL1qQkz4z1d0bhCEugcJJMIkS4jQIw41/wQsAImolz2eaw6qpL6+sthcQnNGYdlz
	 8WrXPzaiOpC+MdFt3JDcR7lwzjrcFUEkOdXUbEfd/zprF5Az2f0LVKvBEPdNHmFZnpm3B
	 Jk7ZTLnA0MftPT+Oyoq0kOVOswbmxLOZXflOzQpcNo83f90Xs0kS0hqXeH7KhIdtRPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053531;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Plucky-Thoughtful:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=di9pdEeb3q69uwtcYs5WHmeYV4n2meI73gZ1ng/Dqi0=;
	b=lCE1APd1cXZf2DPM0V55Cg77pROAKDS49XuY4iax09aLKzdw5dlcN2K2X1zSOLyFylZp
	 flLyeb4BgtUZbYWVRJ23Nj3m7Un1+UQs8djzeNtCcLAze5u84j51VbnE5H1l+PF6eR1F2
	 x4WwIXIB6pwnzTNf8kmMovdzdvRAc/YSAgkbMEZXKUl6qD7RR5qzmP1usowLJnrPiFy2m
	 PSdGWRHgaKbtYOtSN/bAqV7vcMoBuJDXpiPA5wHnuBjTjrtCSIYAf2BB+JO5ZOPwVypPS
	 Fyo409Hf5YSJBvLANeWAum0e6eJY2D6HETxhkk+OkGgJPmlnpzDLOMlSC5elkhjI9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=n5axRbRS;
	arc=none smtp.remote-ip=23.83.222.37
Received: from cockroach.ash.relay.mailchannels.net (cockroach.ash.relay.mailchannels.net [23.83.222.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24787606A335
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 15:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24787606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=n5axRbRS
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 7B94A446C0;
	Mon, 30 Nov 2026 15:45:23 +0000 (UTC)
Received: from pdx1-sub0-mail-a206.dreamhost.com (trex-green-3.trex.outbound.svc.cluster.local [100.96.8.134])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 22E974239A;
	Mon, 30 Nov 2026 15:45:23 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Plucky-Thoughtful: 7447fddc6025bc7b_1796053523310_1767427167
X-MC-Loop-Signature: 1796053523310:800851496
X-MC-Ingress-Time: 1796053523310
Received: from pdx1-sub0-mail-a206.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.8.134 (trex/8.0.2);
	Mon, 30 Nov 2026 15:45:23 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a206.dreamhost.com (Postfix) with ESMTPSA id 4jdSyp4Q96z2H;
	Mon, 30 Nov 2026 07:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796053523;
	bh=di9pdEeb3q69uwtcYs5WHmeYV4n2meI73gZ1ng/Dqi0=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=n5axRbRSUefQ+r+jnh0o2pMLMZozQydkPcXGLh8aT6Ihw7ZAqPUJXXk1IKrSc2COn
	 gw9wBVKm/0Bf3ZsvxsiCZbQIoo9GhvXMjz2wv8UhIszIoz72zcm+pYYm9E1Gag0TiQ
	 3CzXdrdnypm1xSAGPKVbXPARYAzQ0gbnfNc48TME6hBqP2rQMRaSS1+lUMq3ByFSkD
	 8QaR6tb2TXD6ndEAW8D/VPLUSV7NWt16eTgrRXfRhCs4EMdYIl+czc/njivqBVKaWn
	 hQCWUW+8o4ea2yyYjugwNpRCJ2DqHgpJL3cdBJ5H68cM1JhjXCesHLYp6xxsAZ4IFW
	 RJTYMEjD/3x/g==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH -qemu 0/4] hw/cxl: Mailbox fixes
Date: Mon, 30 Nov 2026 07:45:13 -0800
Message-Id: <20261130154517.3480390-1-dave@stgolabs.net>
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

Patch 4 fixes Get Log for the CEL, which takes the Offset as a number
of entries and checks it against the wrong size, so that it returns
the wrong data and can read beyond the array. Found while adding
support to Component State Dump Log (for further testing of bg cmds).

Applies on top of v11.2.0-rc2.

Thanks,
Davidlohr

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

