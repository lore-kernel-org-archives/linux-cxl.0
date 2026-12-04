Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.212.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417822;
	b=d6zfT6SxwZAxWdgtwWclK/9QWHJTsIyboZC2/KBBPAYE3IjApNkng4JqTU1NDCQ7GdeL
	 mgqrximjpCRxH6gBW3hJzjGzkBVqid/T2xvo69DoTiQ5VIfhZHruN1A7os5XxDAdCkJ/e
	 Im+V66tolrmDE0otG0nA+W+63cVJe+mhwDYB/Epek0FCevClxEVMqo4OSgCnVANKBXEcb
	 u1wWVkfx5Mf+ZYYaBRMhauRgC/V/WSYO3luYelcKahTaqlkm9W4OmScDQVY1QZSTrM/1V
	 Em8J58RL6p6oIYv7a/XoNa9/JDSOuDl0YLXnDsIX+wHH//Cvj1JbrpSAJ7JAD1MvG3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417822;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Versed-Stop:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=16KaEqpuZ0uH5m8Njbc2VhkLtkd+f3OIPEQtlEeef5s=;
	b=H5roYfzmxmej+W48R3MPHbBgBWPQ1PFVrmxQUhVsKJUHQGEDjaaC/pXQva09Meo9T59J
	 yf1Zh8vt/+fI38hlyixP72JTPJM3vtBPIRU0SNka8C0nW6Z9NjeQebHoU466AAv4YXed5
	 GnUjUwm5gdMsHMD44sE4qrrw07Ia0/uASHEzL79ucMqmwH7Yy6r6YJsWry03L8wWzpC7+
	 2ocJWFucqd/DUQc48BnEh5a8sHm+Vze8ZJuh/lSzR1XVYnPBpwUfuvBQNx9qqqJoP4Jo0
	 6dt/o1riwQlXmSFS6lUiEyoBJbSHiXscD5wjCMvaz6VhszPcM5nQYlez/e6+kna2O3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=BTjjDVoD;
	arc=none smtp.remote-ip=23.83.212.17
Received: from bird.elm.relay.mailchannels.net (bird.elm.relay.mailchannels.net [23.83.212.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63169606A322
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 20:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63169606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=BTjjDVoD
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 040B24C2E15;
	Fri, 04 Dec 2026 20:56:55 +0000 (UTC)
Received: from pdx1-sub0-mail-a245.dreamhost.com (100-97-241-222.trex-nlb.outbound.svc.cluster.local [100.97.241.222])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 61D2A4C2D47;
	Fri, 04 Dec 2026 20:56:50 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Versed-Stop: 1773b0ff794faeba_1796417814637_4136124107
X-MC-Loop-Signature: 1796417814637:3647408806
X-MC-Ingress-Time: 1796417814637
Received: from pdx1-sub0-mail-a245.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.97.241.222 (trex/8.0.2);
	Fri, 04 Dec 2026 20:56:54 +0000
Received: from offworld (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a245.dreamhost.com (Postfix) with ESMTPSA id 4jh3hK4h37z105D;
	Fri,  4 Dec 2026 12:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796417810;
	bh=16KaEqpuZ0uH5m8Njbc2VhkLtkd+f3OIPEQtlEeef5s=;
	h=Date:From:To:Cc:Subject:Content-Type;
	b=BTjjDVoDHMrchNlNOcLMuDJUHY1nKw/0TT3gQu6MafYa6Hq/eHZVQBtLUtNz4HJXG
	 d702kvy6YXQ2LvO78wZ4wV/9jLwDB5GNtJ+zK5OFPKoru4p+kdESuc3jrgbZA7ohyn
	 TzFdJYPq4ZiTNxTIcoNIpK78IIDYtFQyvb5A2Xg2moAeBcofZWfhUTL7Xbm1bZCjrU
	 Xt97WVx7zHgi9qPCQiycn3yDy7pCxkUnRhEFuHP19Pj0HCInDt/Gcgg6giqfw5gZAA
	 6LrKC9TpHKRlKiwMn3zxu2tpGMP5O+8h1yUr7+U13IrqKYKzWx4VIKz2KfBalNbsu6
	 ZkQQu1DNbtoag==
Date: Fri, 4 Dec 2026 12:56:45 -0800
From: Davidlohr Bueso <dave@stgolabs.net>
To: Unsung Lee <unsung0317@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>,
	linux-cxl@vger.kernel.org
Subject: Re: [PATCH 0/2] cxl/memdev: Fix firmware upload with a background
 Activate FW
Message-ID: <20261204205645.xzbzx5eg5ngfx7sp@offworld>
References: <20261204125028.540278-1-unsung0317@gmail.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261204125028.540278-1-unsung0317@gmail.com>
User-Agent: NeoMutt/20220429

On Fri, 04 Dec 2026, Unsung Lee wrote:

>cxl_mem_activate_fw() sets no poll_count, so when a device runs
>Activate FW in the background the firmware upload fails at once with
>"timeout waiting for background (0 ms)". Patch 1 polls for it like
>Transfer FW (30 x 1 s). Patch 2 reports a wait that runs out as
>"timeout" rather than "hw-error", since the device may still finish.
>

No, today we don't support online activation, so unless told otherwise,
I would assume that the device does not incurr in a background cmd (2
seconds+) upon an activate fw for next reset, hence the lack of it in
the kernel today as well as qemu behavior assumes that as well.

>This does not depend on Davidlohr's "cxl: Userspace background
>commands" v2 [1], which keeps Activate FW synchronous; it also applies
>on top of it.

I've left out anything specific to Activate FW in that series as I
would want this to be correctly done in the spec instead of sprinkling
adhoc timeouts and/or adding more complexity, as I mentioned in your
previous thread where you add online activation.

Thanks,
Davidlohr
