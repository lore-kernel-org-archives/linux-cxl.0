Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.218.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418088;
	b=Fa1VxT0LlHnQaQaFo9/kpXcvHRjXgDY2hjnfkUCtyJmsvesI3fumaGXetFar/E4h/ddx
	 ZT7hY2wY31pfaeyMgZCvVPgOWLyF3Q0ALENG4qaBADUCzhdvtpPbS5LYHZ9C/uYm8SIDP
	 qIlwXX8hK3985yNNa9x7RFA+ROBGJVKJK4gwSFOGkmheCeGSUFnBzYi4XHO0dbZcra3IQ
	 TCs1Jd/Abd3cmuKFL0hKRcphk78b7Ct87hUt6uv+ibqq+P8fmsSTZkEL8s94+cZkyQpuW
	 BPDaObXSFwTE+O8ot1IFdzY5kiQgnRTTIMh1mS7rYNVPd49kmxaR5dIH8vSwAUQx+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418088;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Lonely-Plucky:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=iCG5mer7VIZsuDHm9G/+2PIsgKN3bFXxQZhni86ew+M=;
	b=ovcAl/9dIc9KvcvqNDkJvaw/OqENb0dDMnFZjtDz5CcDwaaD5ieXXqb1A2D/LEW2Tg5R
	 FqsDTAmK60UIUvatdlAPmweYZpZDN4tzAxnLCraYgC960qrzNuGiKpowt/bsaQN/zNKQ2
	 WWFJ0VlDdGBAHm+5mQiPplrxPXE51HLW+0w8DiYJZOudxw5taZK1Fmli646myYzkaPvlP
	 7+NAw+4t/aeK+WgKJgTV+Rd41OQGUFZxBgSsFuIrSqFO4/uIZhSMxBY53t+dvYjlDBwTc
	 eHpLK+84YbgR9AEn9uft5EGV2ZGmAMzm1iM8Y+SBTVMZkF6kjVrqFrAtB7Regmq0xJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=MBXmMOsw;
	arc=none smtp.remote-ip=23.83.218.248
Received: from tiger.tulip.relay.mailchannels.net (tiger.tulip.relay.mailchannels.net [23.83.218.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D05606A322
	for <linux-cxl@vger.kernel.org>; Fri,  4 Dec 2026 21:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D05606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=MBXmMOsw
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id A8B6D642242;
	Fri, 04 Dec 2026 21:01:22 +0000 (UTC)
Received: from pdx1-sub0-mail-a245.dreamhost.com (trex-green-8.trex.outbound.svc.cluster.local [100.96.1.178])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 37A386421DD;
	Fri, 04 Dec 2026 21:01:18 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Lonely-Plucky: 7fd3d0651547f17e_1796418082468_2546517716
X-MC-Loop-Signature: 1796418082468:3466219394
X-MC-Ingress-Time: 1796418082467
Received: from pdx1-sub0-mail-a245.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.1.178 (trex/8.0.2);
	Fri, 04 Dec 2026 21:01:22 +0000
Received: from offworld (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a245.dreamhost.com (Postfix) with ESMTPSA id 4jh3nT4FT2z105D;
	Fri,  4 Dec 2026 13:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796418078;
	bh=iCG5mer7VIZsuDHm9G/+2PIsgKN3bFXxQZhni86ew+M=;
	h=Date:From:To:Cc:Subject:Content-Type;
	b=MBXmMOswbizQYAddPdRfw0lK58bgAHDnvGsu+Bg54LIDnpXBPFydrTmWI4IjDc8k6
	 5F5JoOVxrV2d1Q1gCFI8mM+bHOGeD3do7N/xlTLYA4Iq/JxvtMwxnvYAUabkf00GCT
	 hF5P5WpSD9mxR+GHOh2GkEDsvvT36Af8hWB81n6eovL4BB8tOR1tCUhyVb2HvGia44
	 voPdKgqMgRhhJa7LjKA/XfM8QnYUUbuQiJtBOnURoofLMPeeVRy1cAB1dHHREHeSAz
	 D1Szw9l1e6d0qzy3PkwxirIJSUXwMH/9Azu5DFdive6cYqzSQvpAujeFj3X/PJqprg
	 M1i3+YUP21NDg==
Date: Fri, 4 Dec 2026 13:01:14 -0800
From: Davidlohr Bueso <dave@stgolabs.net>
To: Unsung Lee <unsung0317@gmail.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Jonathan Cameron <jic23@kernel.org>,
	Alison Schofield <alison.schofield@intel.com>,
	Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>,
	Ben Cheatham <benjamin.cheatham@amd.com>, linux-cxl@vger.kernel.org
Subject: Re: [PATCH v2 00/10] cxl: Userspace background commands
Message-ID: <20261204210114.my65cht7pqbnc47n@offworld>
References: <20261202154404.4016305-1-dave@stgolabs.net>
 <20261204130805.544615-1-unsung0317@gmail.com>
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
In-Reply-To: <20261204130805.544615-1-unsung0317@gmail.com>
User-Agent: NeoMutt/20220429

On Fri, 04 Dec 2026, Unsung Lee wrote:

>On Wed, Dec 02, 2026 at 07:43:54AM -0800, Davidlohr Bueso wrote:
>> cxl: Userspace background commands
>
>Tested the series as posted on its base-commit 693c2e04e3f1, in QEMU
>11.2-rc2 with the six QEMU patches from cxl-bg-tests (b86dbdd), with
>KASAN, UBSAN, lockdep and DEBUG_OBJECTS enabled.
>
>- cxl-bg-tests t1-t5: all pass (169/10/70/87/19 checks), no splats.
>- The same tests on the base kernel fail only where the series adds a
>  feature or fixes a bug. Nothing that passes on the base fails with
>  the series.
>
>Not covered: real hardware, as I have none.
>
>On unmodified QEMU 11.2-rc2, from patch 8 on, firmware upload fails
>with read-write-error and sanitize returns EBUSY. QEMU reports the
>Background Operation bit set from boot, which your QEMU patch 0001
>fixes. That patch went to qemu-devel in June 2025 and Jonathan is
>carrying it in his tree, but it is not in QEMU master yet. Up to
>patch 7 it works there. I do not think the kernel is wrong here, but
>anyone testing with stock QEMU will hit it until 0001 lands upstream.

Right, so all the qemu fixes and add ons (populate log, specifically)
have been posted here:

https://lore.kernel.org/all/20261203204411.4126019-1-dave@stgolabs.net/

>
>Unrelated to this series, Activate FW is never polled for on the
>synchronous path; fix posted at:
>https://lore.kernel.org/linux-cxl/20261204125028.540278-1-unsung0317@gmail.com/
>
>The testing was automated with an AI coding assistant; I reviewed the
>results.

Yes, AI is quite good at finding and excersising corner cases.

>
>Tested-by: Unsung Lee <unsung0317@gmail.com>

Thank you for the testing!
