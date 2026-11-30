Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053531;
	b=mUmEQIA56BxRLlPEE4Rla3wx/AU5D9HCobKlpdDoFfc1v9JZjbAp9U4PsxnGLI2z+gFA
	 u+xshUWc7RfSwCX1rqpYN6Bdlybs0UjuWIOf9gZDX2SHyFTZxi2Zs6Jq02kgMGXhxr4bu
	 IDGBy3DmaDf/FeD2e7tkBGKGLzBXOFa8h5CaoMLdDXeP5YSUVptjw/gmgQz47DM4Scxjq
	 H3BQ0KcWTldlW+lrrbZoq7xH06ZtZHSWSPTxpyH1qtB1KT+otq4xeN51jbnxPEKyfrAX2
	 6gmHMH9gVQUVDBwn5NhcfagWclptTlTD674+Wc8/TIPOEDx8At+Ssqa9f5suhG4tpUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053531;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Dime-Occur:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EWdVLInMGPJuShb/7eFNzxDFLmZK2XV3uITrb3h9thE=;
	b=0jKcIZg2sS3ULsUHANaMDNlJcPNSOZpVoVmum57jL8bSPzznHhH1Lx6qk2TVhWYrWkbh
	 XoZmYAR3Yn2DSUbcatLJure4SnoCb7ZkBIqURY506yD/bRposFU2mjZEdJ5wsk3/RFe6a
	 yxEat05ostn4421E3e6F1Os4ypEiOOPQvpYeXtrSOolY9ja4bQirqU1yYAieXzrI7AQYj
	 O4k/ojm0nKdZqrTIsIOvC8+ibPwjQL3fsn7RDEXS7tJwATPvds6EhPrDr8i+AtvDRvgCa
	 tKrxRMt3P0PaHJ0rvkfKGu0PGYErtgm1ynywM5ZQai0wVQb/iKGjbvLKaAXcF7baYyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=UukJaYgp;
	arc=none smtp.remote-ip=23.83.222.70
Received: from glass.ash.relay.mailchannels.net (glass.ash.relay.mailchannels.net [23.83.222.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094C1606A332
	for <linux-cxl@vger.kernel.org>; Mon, 30 Nov 2026 15:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094C1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=UukJaYgp
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id D7D7F383DD0;
	Mon, 30 Nov 2026 15:45:23 +0000 (UTC)
Received: from pdx1-sub0-mail-a206.dreamhost.com (trex-green-2.trex.outbound.svc.cluster.local [100.96.4.166])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id A8E65383DC7;
	Mon, 30 Nov 2026 15:45:23 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Dime-Occur: 151dde8809d625dd_1796053523782_604152803
X-MC-Loop-Signature: 1796053523782:1176450409
X-MC-Ingress-Time: 1796053523781
Received: from pdx1-sub0-mail-a206.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.4.166 (trex/8.0.2);
	Mon, 30 Nov 2026 15:45:23 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a206.dreamhost.com (Postfix) with ESMTPSA id 4jdSyq16WqzNg;
	Mon, 30 Nov 2026 07:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796053523;
	bh=EWdVLInMGPJuShb/7eFNzxDFLmZK2XV3uITrb3h9thE=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=UukJaYgp2csE5bR4dZvVoyRvjOnkDaCZsmCb22UEr7Pin346YLqcajE8464szrISI
	 qOcWagVs5SLWvl45cuLPtNtOiKyL7odUl4BeHTxCcfxwKryhckkLu3TtFHJqLoCByX
	 xnPte+MskzPl8qYirWPIHmt4AA1HykaQgaDjSIzNLeTYdnW7vuN72b/nMMT2/AmI/8
	 n8X0/A9GqeRf2Vo7TJyCvuX7SB9YAqy2rfO877osdIi3M7dyB+s/eMR0oxkWmjkVNB
	 39zBD7buXv0ocN5razNa1DYIFfbP87SZE4XubWV+r1h+Hlea7QlZgQ7V4q91k1oJru
	 24XLYdiWcN4hA==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH 1/4] hw/cxl: Use runtime for bg cmd running semantics
Date: Mon, 30 Nov 2026 07:45:14 -0800
Message-Id: <20261130154517.3480390-2-dave@stgolabs.net>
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

The current check incorrectly misses the 0% case, which semantically
can either be not running or one that just started. The runtime
is a better way to check for 0%, 100% or aborted. This is currently
benign in the kernel equivalent without cancel support.

Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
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

