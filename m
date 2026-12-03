Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.212.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331398;
	b=DIS4zJu40TftW+2TG25Xvi8HW29qTXjjeOhz8GF4ddQ/4nXcvKojyLPrwhTf6jF4rQgV
	 9RpoRKMutRtMz3eEVcdXADT57iEu0F+pnS0GoBlt69vFuyA/QiNjcqHcG9NOZM673UlHA
	 Sm7dgEViAHK64lKb+PM0ZU3cD/0tTFVFoW3CzQyTo/RH5+NtDrckj1+PpaLefN1IDpydj
	 pCmgqM7fmHBgutkI4N9py1cRGHZOMz15C+xQDHbvSYh2iGwfCnZ58dwInZ5PsHY5A6YzX
	 TNjr1xGbzPLhcS+caMjLWexghA7qR/KS35IiAm4es2gLhrJvVm4h8UaNXZB4au3Cl9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331398;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Drop-Sponge:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hnZ+WadFhsVbRlXZ4rmF/lx2Omp68zxqRcewFpPbDpA=;
	b=FxIeQhXpY9aLqEznV3KPw60lNENB7mG9K3rImvKUwXT/egPFfUpfabSEk3vAb0zUHjK1
	 4gGHzjKAShkSRt4onG1f/wihc0K+gFDCIH2DZQEsu31lb/SEI6afbKl4vYL4ttwqBJccm
	 ifkbtmO0OA2wEX+WsiVib1X9TXBxZKnbY66iXURxLqgsxcjFhwQDSrfziezS9Na53VZRw
	 OSqEegCkHY98QlXkj462cuJGXtnI/n0Cyu6od3NjEMjFgvRskr8MjUfDUWUEeMCJRiKxs
	 GEBDwNpk/6OWrKRsQ2viROaOyb5QYJdmLubVY/gDy7gFovVxGBkgHwRf2KId3qlf4cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=EumjyT0+;
	arc=none smtp.remote-ip=23.83.212.48
Received: from dog.elm.relay.mailchannels.net (dog.elm.relay.mailchannels.net [23.83.212.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE3D606A322
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 20:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=EumjyT0+
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 426E23802FA;
	Thu, 03 Dec 2026 20:44:24 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com (100-97-241-222.trex-nlb.outbound.svc.cluster.local [100.97.241.222])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id ED16A38300E;
	Thu, 03 Dec 2026 20:44:19 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Drop-Sponge: 564d1bd43764105b_1796330664188_3251865088
X-MC-Loop-Signature: 1796330664188:120947413
X-MC-Ingress-Time: 1796330664188
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.97.241.222 (trex/8.0.2);
	Thu, 03 Dec 2026 20:44:24 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jgRSM1PVLzKs;
	Thu,  3 Dec 2026 12:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796330659;
	bh=hnZ+WadFhsVbRlXZ4rmF/lx2Omp68zxqRcewFpPbDpA=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=EumjyT0+BK5yuXVlnD8wJOqti08e7k0To+FQnUYHOPmGG/XIxYmm42Jjc5tyVqr6W
	 xYV6ZwUqgqf6rmNYqhO7nD+4vwc8/t8PpBSIexaVG6Vr3BtoXnTJJ2nf2BN0K5WLuj
	 xv0+zsOvCPBInO67GLJllBT01+4uTGG0kqqe0ja3YOtUEi8Ps0oa7KaOI9rtbwUdjJ
	 0IZPAHffJj3fmk1HmdcKsmcxq4B8YibqkBjc/LWqyHZPwDA77tuwBscf0R03J+ga8E
	 z3gtV+PT6fc9E6FRIhMLJ1h2AqbOFJnivR/A/TIgU2JKFlRYbX1+AsENzOd69ozi8V
	 UAsa7kRefW2rQ==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v2 1/4] hw/cxl: Use runtime for bg cmd running semantics
Date: Thu,  3 Dec 2026 12:44:08 -0800
Message-Id: <20261203204411.4126019-2-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261203204411.4126019-1-dave@stgolabs.net>
References: <20261203204411.4126019-1-dave@stgolabs.net>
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

The current check incorrectly misses the 0% case, which semantically
can either be not running or one that just started. The runtime
is a better way to check for 0%, 100% or aborted.

This is also consistent with the Background Operation Status command,
which already goes by the runtime to report an operation in progress.

Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
Reviewed-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 hw/cxl/cxl-device-utils.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
index e150d7445762..add0ab615976 100644
--- a/hw/cxl/cxl-device-utils.c
+++ b/hw/cxl/cxl-device-utils.c
@@ -95,13 +95,10 @@ static uint64_t mailbox_reg_read(void *opaque, hwaddr offset, unsigned size)
         }
         if (offset == A_CXL_DEV_MAILBOX_STS) {
             uint64_t status_reg = cxl_dstate->mbox_reg_state64[offset / size];
-            int bgop;
 
             qemu_mutex_lock(&cci->bg.lock);
-            bgop = !(cci->bg.complete_pct == 100 || cci->bg.aborted);
-
             status_reg = FIELD_DP64(status_reg, CXL_DEV_MAILBOX_STS, BG_OP,
-                                    bgop);
+                                    !!cci->bg.runtime);
             cxl_dstate->mbox_reg_state64[offset / size] = status_reg;
             qemu_mutex_unlock(&cci->bg.lock);
         }
-- 
2.39.5

