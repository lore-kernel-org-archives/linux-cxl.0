Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026197;
	b=Ig8UQkM1e39W1woePjlzgQhJfimX8MUkS13ZCkPD0sFP7rrB75Q2JBYizgcn625E1Hvv
	 wkzUMA6wP7xgG4qnGcAITTATItk1w7AAXBrqqx+H7XjPjp7w3bBE3GYHYwXB31xQatF8q
	 HkzQ1ycDK0kgs6R/r3Z8/CZrpkFMEn6g28KQYl5QC3UrXHA7SKi2o8r6AlhDB/amBTzjL
	 xjCrELGFufIrAI9R/399n74y3WmKuOChhud/ANAxLu2z74b7eBcFYh3q2X70eqzF1l2bb
	 1e/4epvqGSNV9vN61pdadaWYT0VeypP7sojPyjikQzwqxBOScA+/Q/B/V6s3ZrGBNnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tylwbc6RYM8MQkKs1LtUemHdTs6KakjzZJZnYz13NL0=;
	b=4Kmxzizyo+ihzFWERrv2MwBSDjcsdJuPjOatqtCWmu4rBFDMCBW60iUxQCw7ngmTW5qF
	 x6yc8I/AOZL/TD2auK9MrPF8UoOmTYepL9YxSRz0bM2ARdZ1zMJrwsgllEBgA1mVLpdp+
	 oI1ANeVeo/u4hIFDOPXV+fq0UgXMkLRv8x5l9Pbd+9N3M4bcSK+ZCWwVs232L/n/jH0Os
	 3zd9OOrtQUPNaY1sxr2rccg3iWMQk9cXDnDItxf8brF3tFUausK9/l6HmWxt20gSKNyje
	 bT7Yuw5h1gq2/nv15l2TQ+rsgRmLP1in8I8Ep1H7+Du+iWr6+ppBsckdMEjADwGtCRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjzPYHXX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E1F606A31A
	for <linux-cxl@vger.kernel.org>; Fri, 11 Dec 2026 21:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjzPYHXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEA251F01562;
	Fri, 11 Dec 2026 21:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026197;
	bh=tylwbc6RYM8MQkKs1LtUemHdTs6KakjzZJZnYz13NL0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NjzPYHXXiP2/lyOirKmReRo5qYoPQ5C8yKi5Pf/ORfu2NIZBbS9c8BQOcoF7HmhbT
	 lbMt+lofQVsYfzP1ZMDXx0m0mD3UCGY5GXCyVf4Uhz7QHDS0dzw4lwRX2Fbvd68FDV
	 d/KSVewdb291o1OTASjDND7R93GAkSM+CDIT5VJiXE52ZaUnfspJ5CULTtESik2YYg
	 bpBg8UDeYDt67meXiEenKYqqLg4dWs5qSvzZJ2Z7Di4lW1vRsLU9JiIZQBsYi4sLBK
	 7JAEus2epaKQ05PV0zgxbq24gg44gRsJ0y7eE+KhLfu6KztOBdHqBiVbRLS3ekeRK2
	 hNNx3qhHV5epQ==
Date: Fri, 11 Dec 2026 21:56:29 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Unsung Lee <unsung0317@gmail.com>
Cc: linux-cxl@vger.kernel.org, dave@stgolabs.net, dave.jiang@intel.com,
 alison.schofield@intel.com, vishal.l.verma@intel.com, djbw@kernel.org,
 iweiny@kernel.org, ming.li@zohomail.com, icheng@nvidia.com
Subject: Re: [PATCH v3] cxl/memdev: Report a firmware upload timeout as such
Message-ID: <20261211215629.1a98ed76@jic23-hlaptop>
In-Reply-To: <20261210123920.55430-1-unsung0317@gmail.com>
References: <20261210123920.55430-1-unsung0317@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 21:39:20 +0900
Unsung Lee <unsung0317@gmail.com> wrote:

> When Transfer FW times out, the device may still complete it, yet the
> upload reports read-write-error. Report timeout instead.
> 
> Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>
> Signed-off-by: Unsung Lee <unsung0317@gmail.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
