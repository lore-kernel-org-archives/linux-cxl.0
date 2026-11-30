Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.209.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053531;
	b=GKTv2xAqOzCVGoCXO8AniTByqqLktrSGgl8XnHGr3owmkgPHzm7e0pBANCZhcLAFOAID
	 xwBKxYCFhn8uHBNSD6Wg6VzMjmxTljUwcQAbAE5OQU9yFAA4fsHwkNef2f35IzJ6kf4Dv
	 zUbYwOeUJBw8AOVhbaE+8GTzSgl3U1PK9CWndlg4Tl3gIN+L9pvFS02/EyreuCzUlxX5L
	 sXibjT6VcO79AXginQc3o6tzQgbOYtCYAt95zyEz/1JbqTp7DBGyspBnUTWeE+fMig9RX
	 13B/+L5HAtSA11eGTMyhnEV2UxDY5g+RWgmg4zZ80nZ05DIqFKFQqREDGIlgs4XRZ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053531;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Arch-Irritate:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OLC+cqsY8VoLIygH4gwGd04Qt08CU3CFFyJ/aU7ql90=;
	b=3nZP+8xv9H7SkoVeulHXAYWCMnYUGt0HOtAcVrwRKV2Yefm3nLFQ4ciLbvL9hSPqzFry
	 ub9IOgBmH3xPOThCdn9y3Vkmc6mJHojn6l9oKGoOSz3thmqTd3Nbul2tmoco7MXMAxSr6
	 A3pUGYJ0JNhk0YxabLkj5sN4E8P0vM6GKyThlpyjRfs7MNjwuKb8lob0v/o/s+Zsxy/0/
	 ctwgkki1nMqANMWPPFqGmi41hpru2d0e0D25nUlfQS4ZgiN2e14Cui7+1Xkl+wDccgzrC
	 jjZw7V4GrVL0IKZk7voNP/GkuEyainOEv6S0a7rbmf/ktJ24UtRxNIO2j12hy3UKHbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=DXcOd0fq;
	arc=none smtp.remote-ip=23.83.209.151
Received: from quail.birch.relay.mailchannels.net (quail.birch.relay.mailchannels.net [23.83.209.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F35B606A32C
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 15:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F35B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=DXcOd0fq
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 3D232941EC7;
	Mon, 30 Nov 2026 15:45:25 +0000 (UTC)
Received: from pdx1-sub0-mail-a206.dreamhost.com (100-96-7-119.trex-nlb.outbound.svc.cluster.local [100.96.7.119])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 112D2940B46;
	Mon, 30 Nov 2026 15:45:25 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Arch-Irritate: 53d0165812c43388_1796053525149_1439101667
X-MC-Loop-Signature: 1796053525149:1837939387
X-MC-Ingress-Time: 1796053525148
Received: from pdx1-sub0-mail-a206.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.7.119 (trex/8.0.2);
	Mon, 30 Nov 2026 15:45:25 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a206.dreamhost.com (Postfix) with ESMTPSA id 4jdSyr3lHSz2H;
	Mon, 30 Nov 2026 07:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796053524;
	bh=OLC+cqsY8VoLIygH4gwGd04Qt08CU3CFFyJ/aU7ql90=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=DXcOd0fqkBvsdV40MoQhvi8xWYYVteHQgLqi9mYAi9Ne6QUIPA6pYAQRtOVGD7IHm
	 cO5pUPyS4TK3kaAj+9EJedi2y3/wOuPC7RCF5YSfnkH9FfgTuZdfnvY7Wn6Rt3uQO3
	 AZRraYiO5QSNO62YFC29NicOFVFnDLFfVZg+hwuXn4uWwI1H8A7wN6Pf6HpazyaMgd
	 QTW6fb4mc/2vLS3SuBohskQ9MvsLiUj99p6kDl33om1gFc3MHQ/nezIjklhCT34Wvs
	 Q1zJEZ3p3UNM9JaUesX1MUWBzvpX6keDyDV8W90YRXNbGcWBjk7tGcptkU4WOS2zqC
	 VFxVFjej3r+KA==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH 3/4] hw/cxl: Set CEL[11:10] Valid for the FM DCD commands
Date: Mon, 30 Nov 2026 07:45:16 -0800
Message-Id: <20261130154517.3480390-4-dave@stgolabs.net>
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

Set DC Region Configuration, Initiate Dynamic Capacity Add and Initiate
Dynamic Capacity Release report a configuration change after a
Conventional and after a CXL Reset, bits 10 and 11 of their command
effects. Per CXL r4.0 Table 8-254 (CEL Entry Structure) those two bits
are only valid when bit 9, CEL[11:10] Valid, is set as well.

Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
Fixes: 42cbc937d4f6 ("hw/cxl: mailbox-utils: 0x5604 - FMAPI Initiate DC Add")
Fixes: fdd48ce20ce1 ("hw/cxl: mailbox-utils: 0x5605 - FMAPI Initiate DC Release")
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 hw/cxl/cxl-mailbox-utils.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index cbd6ebf9fea2..5d225ff4dd28 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -4571,6 +4571,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
     [FMAPI_DCD_MGMT][SET_DC_REGION_CONFIG] = { "SET_DC_REGION_CONFIG",
         cmd_fm_set_dc_region_config, 16,
         (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
+         CXL_MBOX_CEL_10_TO_11_VALID |
          CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
          CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
          CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
@@ -4580,6 +4581,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
     [FMAPI_DCD_MGMT][INITIATE_DC_ADD] = { "INIT_DC_ADD",
         cmd_fm_initiate_dc_add, ~0,
         (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
+        CXL_MBOX_CEL_10_TO_11_VALID |
         CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
         CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
         CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
@@ -4587,6 +4589,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
     [FMAPI_DCD_MGMT][INITIATE_DC_RELEASE] = { "INIT_DC_RELEASE",
         cmd_fm_initiate_dc_release, ~0,
         (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
+         CXL_MBOX_CEL_10_TO_11_VALID |
          CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
          CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
          CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
-- 
2.39.5

