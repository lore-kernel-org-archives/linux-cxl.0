Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053537;
	b=nbIACQ4uPDXrp1Z6iaIeOmr+Iye3jtVI48XogHunkw5xJWhH6PLm0Etpvy580Dq++iGV
	 EHa9M2uViibCShqUuMxqtkqGymeE85FftTwJJxijV8uPCERqviHJyLSQRM9/PDZV29gIZ
	 leZsb6cVfxDiPsGHaSzhjfrEXkgH4u0/tGVEuT48seN6n1lDB57jZ/Ho+3p5igDi+b4W+
	 yDWMNHWV1vhrEN3PjCEv/hY+6qoa4FDkfAgzwsa53aXluFAMpBtlWrtXofzlpviOYgxZp
	 yE14D1OygdAYqwAfiWOshMfwmrpdf+0cTal++TqV/MEpta6bPppKqrfHvQ6GtEZEdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053537;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Sponge-Little:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p4gOl/aQxJxwS79JTCNWm+dr6oES/h/RXv0IiMdUFmE=;
	b=mRX7OAfq7cE6cGTN2NV4cucRA/tsUUvWNLvvvcfqF5CQ3koml9L5VzORKqTN0IeeiLeF
	 4PkprIHXBQRgLJG1d6d0HZXfzh74rBB9UqNZVZqsB5bOx90RlNSoCmJKFg1IuC10UBGI1
	 BjcXI59iKEcN5MexgzcUL/8gykkbISBcHmHildGabfH+qmW6iWLoZCZ2Oe17m/rG5ClDr
	 u0uKunjh7qpPWTFgTK0gIH8lJi+6ve5iSlKijQ2sZ+VJaDr3ZIemgq3eGhO4Jc7mTB5Rs
	 /G45HsW8e8/rYCkAu1ctBTOnUolpHH73MDjeMD6gKXSxqXs+uWUJRQkBKCAoYVMScBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=fPPlhRZg;
	arc=none smtp.remote-ip=23.83.223.216
Received: from puffin.cherry.relay.mailchannels.net (puffin.cherry.relay.mailchannels.net [23.83.223.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5B9606A320
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 15:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=fPPlhRZg
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id F2F1A464137;
	Mon, 30 Nov 2026 15:45:29 +0000 (UTC)
Received: from pdx1-sub0-mail-a206.dreamhost.com (100-96-7-119.trex-nlb.outbound.svc.cluster.local [100.96.7.119])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id A8C8B464368;
	Mon, 30 Nov 2026 15:45:25 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Sponge-Little: 0537e1603d2fdb02_1796053529904_178432965
X-MC-Loop-Signature: 1796053529904:2029217290
X-MC-Ingress-Time: 1796053529903
Received: from pdx1-sub0-mail-a206.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.7.119 (trex/8.0.2);
	Mon, 30 Nov 2026 15:45:29 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a206.dreamhost.com (Postfix) with ESMTPSA id 4jdSys0cMHzJw;
	Mon, 30 Nov 2026 07:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796053525;
	bh=p4gOl/aQxJxwS79JTCNWm+dr6oES/h/RXv0IiMdUFmE=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=fPPlhRZgRhqOfszF6ix3ouWKqMQJI+anLeXMq7GL+9E0jXKv0+JwwXOOVg3sqHWvw
	 Pe27E0546fn2AARfHWz/ZAV3yaiLTm9rCO7E/PjyiC3q7e7OzNjW4gFXLVe6+4ZcFv
	 3rBszxke1GTHUaoeTpe1fT4qTdikqD6SccyikrkgmJPa7AYhUKA0Es3V9P3vM+GGDw
	 QwSwjxPqV9hVyYyY53gNBM3tuzGJrB3OSla03rN5FdWY6jvMzhmKQ8RwF3qCJQqN55
	 /DOxeT7P3of/qo27UrY0DhG0JTSs1PNOm6KRs/js7t026V7mnJaqeObE8trpF9V+yu
	 zGtRQO3ZvZS5w==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH 4/4] hw/cxl: Fix out of bounds read of the CEL in Get Log
Date: Mon, 30 Nov 2026 07:45:17 -0800
Message-Id: <20261130154517.3480390-5-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130154517.3480390-1-dave@stgolabs.net>
References: <20261130154517.3480390-1-dave@stgolabs.net>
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

Get Log treats the Offset of a Command Effects Log request as a number
of entries, not of bytes: it is added to a pointer to the four byte
entries. It is then checked, as bytes, against the size of the whole
cel_log array, when the log is only as large as the entries built for
the CCI, which is what Get Supported Logs reports.

So a read at any Offset but zero returns the wrong data, one beyond the
log succeeds when the spec asks for Invalid Input, and the guest can
read up to four times the size of the array, most of it past its end.

Use the Offset in bytes, and check it against the size of the log.

Fixes: 056172691bbf ("hw/cxl/device: Add log commands (8.2.9.4) + CEL")
Fixes: a3de73c2a835 ("hw/cxl: Avoid accesses beyond the end of cel_log.")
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

