Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.209.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330668;
	b=DE/wselZRkq2jXmK0P9NCCs4jOmDSc6NREImlVgJzuTVgIJkrmmFnA3kyyNf1vdRY4eP
	 XhcKz2GDSsZo2hZR6n6cjJJHgiiGmjomn+8k36AkB3SbGeHEarjMCVd4+iZNYRRbfQn57
	 9IeCIkf8s6OD3e6K7O3PlmWj/KgYRKlT/h6qU1P34a1Nv5GJ72ldyg6zGRiXNNqPdH1Fx
	 f/xBdnku8VRqqHYktGUjgnva9ZIZMH1cuXJ8PHoWpVkKm2JOr4SayhS4oi1t6Vag9z3D+
	 jBUCamDyVsyEIve9GBjs1KSSqxSAzi08jp1GCbUrca6lnXqmSBrtpatfAYBPVWCQQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330668;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Gusty-Unite:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IGWiTbDhl3FzVpW7V/bXeekCFR+3AIDfE5NLo8sio6k=;
	b=w6VV4y1iS3h7J5vxI2BmCtNELG/lq9x4cA3Km0G+QjTwbhLkQBpY5WGqLZCdT0hKbQHz
	 cUJDFeY4o1ioQEVtHsow7L/421Dwf5sMLRRhdrs0UTor7wMaTHK/XV2B6A2C6Wp8q3vFm
	 rGHDLMyzqxSZ2rbTokueL4PKhgYni89zQKBNatqZ20BAgN1Lu0Bl0bnsS/ak6PqKPHyyc
	 Nu0OMIODXGw+tC2Gt968yeB4+nmE2ClDvL0BuMZjH2GIc12784/YQSP4u2YbUnMt3M49Z
	 DMtgCb3/ybtEvJ9UrrKuHogPHYUDnh2gAm78bPze2cUQCQuTvq7pfOOA89RbcYJuwzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b="O/05A1mx";
	arc=none smtp.remote-ip=23.83.209.82
Received: from heron.birch.relay.mailchannels.net (heron.birch.relay.mailchannels.net [23.83.209.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEC7606A32C
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 20:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEC7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=O/05A1mx
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 86EA94E2A05;
	Thu, 03 Dec 2026 20:44:21 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com (trex-green-8.trex.outbound.svc.cluster.local [100.96.1.178])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 517744E3531;
	Thu, 03 Dec 2026 20:44:21 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Gusty-Unite: 0a2077c57c1df942_1796330661412_1848910531
X-MC-Loop-Signature: 1796330661412:3765750702
X-MC-Ingress-Time: 1796330661411
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.1.178 (trex/8.0.2);
	Thu, 03 Dec 2026 20:44:21 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jgRSN4n2Vz12c;
	Thu,  3 Dec 2026 12:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796330661;
	bh=IGWiTbDhl3FzVpW7V/bXeekCFR+3AIDfE5NLo8sio6k=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=O/05A1mxnXnQqz+XeacNy6eosPJ3YqvfzZjnAZyIoITliY8joOAblL8zaomZyVHvZ
	 7lOkvZKUpkloB6xqL9N2AoEd0jHAktp2SZnvGw72Ndf8ny/znnusTarfq2Ri5HBWVp
	 P9HLeQlbfQ3c876CYOdO72IJlduTzMqaIEnJtAJbULiKzgmZ1MBgGtBSMm/gybUdJL
	 Q9ffy0XPUUU9+H+uF5zRye+5IeoFQo7lMpmnG6jet/4g/8lF8sqG0wcAiIfwLDPCJx
	 N25iqyfpxJp5oe6GJXLIQFHSf/XJG433W5xjgomoYvVJmPkVwdVHgmRR8ocQw9cdHT
	 hy92VWjn2iSwg==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v2 3/4] hw/cxl: Set CEL[11:10] Valid for the FM DCD commands
Date: Thu,  3 Dec 2026 12:44:10 -0800
Message-Id: <20261203204411.4126019-4-dave@stgolabs.net>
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

Set DC Region Configuration, Initiate Dynamic Capacity Add and Initiate
Dynamic Capacity Release report a configuration change after a
Conventional and after a CXL Reset, bits 10 and 11 of their command
effects. Per CXL r4.0 Table 8-254 (CEL Entry Structure) those two bits
are only valid when bit 9, CEL[11:10] Valid, is set as well.

Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
Fixes: 42cbc937d4f6 ("hw/cxl: mailbox-utils: 0x5604 - FMAPI Initiate DC Add")
Fixes: fdd48ce20ce1 ("hw/cxl: mailbox-utils: 0x5605 - FMAPI Initiate DC Release")
Reviewed-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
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

