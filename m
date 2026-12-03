Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330673;
	b=en6rcLOLykWnZNZjF3fwxZld3x7s60jvqSVZsb/aOtYN4TpVm3nhFGv67PBFN9aLEudU
	 YqFyQNGjvzBwCKOruIO+gTWEzNqecpbYhBh2I/ZSbZMQnG3QXegEAaQLyJ6pf+T4QyfvZ
	 wo1/0eHpYcZySsLARF5RTS4rQ21gnnh52Au6HrGxE6LoJPqsi625kLSdl71O474SFM4QJ
	 yxKr2JIYVTk4rre09m6GjxdPzlSzt37BilqZfcRXIl6/GY2Q8hudgCRXKSJp22jy47Z1+
	 zVRdvfwksMx3InrIH41F0aD8uxeiMH9HiX8tNgvDUglVJzSVK+PQyX4MNN+uQnW2aiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330673;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Tank-Skirt:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XqRmxR3lsHDgFuG7w+yf3Ll9hbLd0njGMZVDEW3SXF4=;
	b=Qd9kqHBPm3gVMg5TGlg89JYX/hAchlzi1yxOKukGoVCBqAFcNuxpu8CCF2/TBUlf+hMm
	 Cz8pMGLeIYonbHifHBnMaUuTg0CFYhcbEPH8q7SzZBoxdlqpPRE7yo+T7hP1FO6UqOjQV
	 ZYUdimkKSlPQQcJDbHSqcReUkGe90OvSIkzJgS++8017RJ1FegH2Iclqw9aa93BkOY9KT
	 z63GcCXMrewnOMvpUQX7QgIQsLjeaHjfiMl5rrTGicaajHqoyTST+B5nj5m5vVaSRc+Fz
	 tOM83pNYqfToRrWbKAXHT59umguoL/z+tG+pdAVt6+GiFS1/JOJTJzu9jvzfvuq804g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=VAekb9zW;
	arc=none smtp.remote-ip=23.83.223.216
Received: from puffin.cherry.relay.mailchannels.net (puffin.cherry.relay.mailchannels.net [23.83.223.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC004606A32C
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 20:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC004606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=VAekb9zW
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 4DF4A4E2190;
	Thu, 03 Dec 2026 20:44:26 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com (100-96-23-92.trex-nlb.outbound.svc.cluster.local [100.96.23.92])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id EEE5B4E3531;
	Thu, 03 Dec 2026 20:44:21 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Tank-Skirt: 20f5e61d7f0355c0_1796330666230_2315011028
X-MC-Loop-Signature: 1796330666230:3846566365
X-MC-Ingress-Time: 1796330666230
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.23.92 (trex/8.0.2);
	Thu, 03 Dec 2026 20:44:26 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jgRSP2Bqzz12h;
	Thu,  3 Dec 2026 12:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796330661;
	bh=XqRmxR3lsHDgFuG7w+yf3Ll9hbLd0njGMZVDEW3SXF4=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=VAekb9zWowF7GjTYb5YcmnZ7+yhpM6l0MTGuDrONXAscRkfBHuG5ahjZCl48jD7nA
	 bcoP5XRZkdUJqLW05Ik3vwyV3bpKY2YNnX1rsFjL0xYc3y3aFcXrSvx/RIckAZwcXy
	 Z5nzHd3DceNqjbOG1ESmEkB8IICdREH/tAjaaZiwQ79aWk5U/EhQB4JiWAJ4TlyXlu
	 Lrv7lF7yDgqPdWd//mOrip/jL98TxhAb2gfAO+4vaw2R1tWMxpkiGp0n7aI2HMVL35
	 SAmTcUfWn1Km7zSepBHAQFLfPiU86DTXfGG5yV6IzZt5STY4tcc0lEU0ynL8v5ou2Z
	 dYGiqL9RLjTcA==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v2 4/4] hw/cxl: Fix out of bounds read of the CEL in Get Log
Date: Thu,  3 Dec 2026 12:44:11 -0800
Message-Id: <20261203204411.4126019-5-dave@stgolabs.net>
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

Two issues in Get Log currently return the wrong entries and permit out
of bounds reads.

First, CXL r4.0 Section 8.2.10.5.2 requires returning Invalid Input "if
the Offset or Length fields attempt to access beyond the size of the
log as reported by Get Supported Logs". Currently, the check compares
offset + length against the whole cel_log array instead of the log
actually built for this CCI, which permits reads past the end of the
log.

Second, the log is copied incorrectly to the return payload. Offset is
a byte count, but gets added to cci->cel_log, a pointer to four byte
entries, without a cast to uint8_t *, resulting in the offset being
treated as a number of entries. This returns the wrong data for any
offset but zero, and the guest can read up to four times the size of
the cel_log array, most of it past its end.

Check the actual size of the log and calculate the offset in bytes.

Fixes: 056172691bbf ("hw/cxl/device: Add log commands (8.2.9.4) + CEL")
Fixes: a3de73c2a835 ("hw/cxl: Avoid accesses beyond the end of cel_log.")
Reviewed-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 hw/cxl/cxl-mailbox-utils.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 5d225ff4dd28..f2dfdb9ca4eb 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1206,18 +1206,19 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
      *   fields attempt to access beyond the size of the log as reported by Get
      *   Supported Log.
      *
-     * Only valid for there to be one entry per opcode, but the length + offset
-     * may still be greater than that if the inputs are not valid and so access
-     * beyond the end of cci->cel_log.
+     * The log is as large as the entries built for this CCI, which is what
+     * Get Supported Logs reports, not the cel_log array that holds them.
      */
-    if ((uint64_t)get_log->offset + get_log->length >= sizeof(cci->cel_log)) {
+    if ((uint64_t)get_log->offset + get_log->length >
+        sizeof(cci->cel_log[0]) * cci->cel_size) {
         return CXL_MBOX_INVALID_INPUT;
     }
 
     /* Store off everything to local variables so we can wipe out the payload */
     *len_out = get_log->length;
 
-    memmove(payload_out, cci->cel_log + get_log->offset, get_log->length);
+    memmove(payload_out, (uint8_t *)cci->cel_log + get_log->offset,
+            get_log->length);
 
     return CXL_MBOX_SUCCESS;
 }
-- 
2.39.5

