Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340807;
	b=YCMGE28cZb7LwCBR9maIyKgya43drjm30o3WQlSpXlROhMRy93v/7/GPQHcpmTGjrhWC
	 in3i/AFl6pUcGJXVuFbGGFOK3JxV5gZ6wPNLwqvVXP3fZRbIv3bS1kB0eQ30EawXse48z
	 Acko/RusZxqVVL4RZS8HPtABirBO0KvSg/WuZewqxgTgMSQps85y9scmRpvozw8uY6bDh
	 7fwVL3LXZz3cO9IcxI/6p76TNRl7Egg+lpe2tnZ2zC4i2GcPqJQSm5oAs+OSVLG9h+0PS
	 9++v3SH/5Oi2uXzGCbi+pjcd6wGutGoqF4kowAkNZCHGXsdroLgoeKPRtUJ6geWNAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340807;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Average-Scare:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hSpgsyp9Jfh9ae5z0ISpFzGpnyW7CLRCzg9bFVXFpfI=;
	b=4rE39UryWGZ8SPnpcPNY826Dzo/FqZ1vxb1RwO0gGkXKkS3065P3pTiFxif9TvEiDEAr
	 kpKxeDc/umJSl2x+CQqWnLOuqSnDWfJ+3ro6HtCCASM9pYBFD/fJSKK2W5v2K4JHFrTpI
	 P9gnN0jC91MH6A60I1oB02jdbBv5OvIRpE4Ra29K3/9TP6VzVmt7uSfTn2S4dKEA1sZwz
	 oKdZaaIT0C8PogJsCogWqKuQs7mMjdDVBzGQ2vjZfQ1JYVIT8e/2zVnPFDy40hRuApi44
	 5rD6NkQXBTGCkLDoXtini7fUjWTT32k53xKEdfSXZrb5iN4SdHu+GNSpG86M2HVYoiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=S+mSEX4Z;
	arc=none smtp.remote-ip=23.83.222.61
Received: from fly.ash.relay.mailchannels.net (fly.ash.relay.mailchannels.net [23.83.222.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445B4606A322
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 23:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=S+mSEX4Z
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id A556940365E;
	Thu, 03 Dec 2026 23:33:19 +0000 (UTC)
Received: from pdx1-sub0-mail-a245.dreamhost.com (100-96-9-252.trex-nlb.outbound.svc.cluster.local [100.96.9.252])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 5B73B401BE1;
	Thu, 03 Dec 2026 23:33:19 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Average-Scare: 52acd8a96923765c_1796340799506_3288368562
X-MC-Loop-Signature: 1796340799506:919870853
X-MC-Ingress-Time: 1796340799506
Received: from pdx1-sub0-mail-a245.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.9.252 (trex/8.0.2);
	Thu, 03 Dec 2026 23:33:19 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a245.dreamhost.com (Postfix) with ESMTPSA id 4jgWCL33Fmz1055;
	Thu,  3 Dec 2026 15:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796340798;
	bh=hSpgsyp9Jfh9ae5z0ISpFzGpnyW7CLRCzg9bFVXFpfI=;
	h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
	b=S+mSEX4ZUrKaWCFAhTG/NHW02lWG3wEOF6ncDOWc+Olk8tw5/TEeE02eWEUFzOut4
	 uiLDXvSreTwOpi9wGqYNa4j3eD+ICv6mJzHJgHNCfjgqrH2nOyte6fS7ROgMf7XAVW
	 qj8SE6J6prMsgFwG3NYNPXpDSzVfAYJSip48Eim1Ci6u1ThXa/cBz6CvbJ6PIreqaK
	 9WTFDkyrDxh5XyBis288stDmaIo/Z9+fRwmCr2TPxW+zL7Bl7XKEML7JmntRBePgRG
	 m1uhMMT0ZNz5BhnvW1xBi0ghoqGuhAtkiQc6ZcYazrTJ3bHcqMm4fXeiSXbWh0Hnh5
	 uvkI9yGByZhHQ==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev,
	anisa.su@samsung.com,
	qemu-devel@nongnu.org,
	linux-cxl@vger.kernel.org,
	dave@stgolabs.net
Subject: [PATCH -qemu 0/2] hw/cxl: Component State Dump Log
Date: Thu,  3 Dec 2026 15:32:52 -0800
Message-Id: <20261203233254.301767-1-dave@stgolabs.net>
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

This adds the Component State Dump Log (CXL r4.0 8.2.10.5.2.3),
mostly as a way of testing Populate Log in terms of background
command testing coverage.

Patch 1 adds the log along with Get Log Capabilities and Populate Log.

Patch 2 adds Clear Log, for the same log.

Tested with the kernel's background command series[1] and its tests[2].
Linux only lets userspace clear the Vendor Debug Log, so patch 2 was
tested with a hacked kernel that removes this restriction, just to
exercise the codepaths introduced here.

Applies on top of the mailbox fixes[3].

[1] https://lore.kernel.org/all/20261202154404.4016305-1-dave@stgolabs.net/
[2] https://github.com/davidlohr/cxl-bg-tests
[3] https://lore.kernel.org/all/20261130154517.3480390-1-dave@stgolabs.net/

Thanks,
Davidlohr

Davidlohr Bueso (2):
  hw/cxl: Add Populate Log and Get Log Capabilities
  hw/cxl: Add Clear Log

 hw/cxl/cxl-mailbox-utils.c  | 230 +++++++++++++++++++++++++++++++++++-
 include/hw/cxl/cxl_device.h |  23 ++++
 2 files changed, 247 insertions(+), 6 deletions(-)

-- 
2.39.5

