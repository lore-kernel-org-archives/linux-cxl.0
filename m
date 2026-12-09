Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804272;
	b=ixAmmtI2yLA5rF4qgzZV4NxiWD0cxIiEGGtLi9YHRHyjOv7ju3ohni12vb7k6O6uypEE
	 4qVnTzbkqz0auZy0rH10B3Ii16R7QoNj5Hm+DV9+UyJVqUg600WGKUmySGqS3wqhZOAyV
	 0VjvhNVfDJfz/YtK9u2x4NMyA5htXOr/8LXATITghCPkvUODIsLgU1tkVKqIFUqXSXLFq
	 douLYxdYs/tdf7WbRt1abcTRYPd5xKaguQRLTtnt6NhEqnBd5564vK5IVe00pHlDAY22L
	 VRmOYjxgIt+BcOJfJIfsoTFdoOrdxjbuJqx8MML9DHiCO6F0bc3+7XCsUpuIJiA/kow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
	b=F3sc8WMJ0W9btw5uTcKYyv36DqeKaKeAFN1f1OWMIn2S1Vm4ThEVHM6YFcKDSiN5RruZ
	 BjbRmE594/SeLKQbllPRLpEatbZXeW987fk6CqIhG1GtEGpR9Ae60asrOdnlDaN9P31nt
	 K3Wd0nkYT0fzHUJXhiAMk2ugAg162rjW0qgyPC4ALsaiI3WR8SalMBMWl6NsABpIngsCt
	 HcOZor4tqQwy7ufXHi+Q0TpnE14EUZ1e+cVUHmrSaBojpcGEucY1MjkdMzN5t7OYzHevh
	 YFntgRo4JxQCFIldw3XBaLk5DYMBrJY+F0ncvPyZ911N2JyUW9dpcUloOuY9yQPttUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSNZljHb;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61982606A31D
	for <linux-cxl@vger.kernel.org>; Wed,  9 Dec 2026 08:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61982606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSNZljHb
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so371791a91.0
        for <linux-cxl@vger.kernel.org>; Wed, 09 Dec 2026 00:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804272; x=1797409072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
        b=xSNZljHbIp6P1hFHj2xKQ6G7Euqvj7d0TZ2Tz4mCbN8xd3wx5Ocbc0UUdAsuq1wY3p
         fe4+F9hhp7Qse6WgQCYLJ0xPSbNRpANRH9ovyXD0iomxB9usGshiATEQzG0eQ5vVk6KN
         21kvNUOegEv07QL5y+aeR/+cbn2yj7BuS5bHh9eBxV1mxSCxCNwiaZ/NhHxs9EUNyvTj
         0PVVNZkUsAy4KVzK4j/QEEbtjxK3dAG9Ac38PuzvEZkMfZSAmaZhLktOm7sIAlMpY6iC
         FVwn2SKtSg+IriclDVJGk9VopWIIHqTnrlQg6y67cJbLz8fFz993hJ5gOcR5YFfzhOlY
         vqHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804272; x=1797409072;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wob9zTiMmuQu4cR55eGD0KHN0fR1OdkF7yy7gSrwYmY=;
        b=y/Q8Zfj326m7TQAn1u6+DNMosaxs/efq5hFpaMCd0x+OUdzA6F9HmCiUxUQngf7XJd
         NGrYT2mUyKLbzT2RS45cCDp+rN2rx6X8rY+m4tG8oNstsaImBZbvqOU8CYuWnc/15xm9
         BJ34sofpXOiUA/RUIuGgasuXvfQ+w1RXFJ36BSXHOQq4Esjv1sXUuB8x1SywZi0d2Jal
         vVUyHCL1icogRx2pJpuO4VRFm35paEGEvZ7SRqv28mpJV5HWISWFrmBJbNgB4Ctt1D2q
         vUiBQ6S8gWNanU+tutD3XRKbG/QCKCLrTrtNzl+4MpfdprX3/dfYgspvg6e9UZ2K5cu8
         tQ9w==
X-Forwarded-Encrypted: i=1; AL+hErE7Y9mId7YTWPlBfCblyN/C9Ow6g3+73zjJW5PyP3fGjiJ2edPusPIoxtHYZLqnkOtYnNLpnyoCS5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyysqZ2APtup/J8yoNoAkD4rRMXN6nEiN/WAlkfzAuZD5suliJ
	oGFg6J+cCJJ2rLoJZDQY/6U9jt6bgnHmK7iKNtbHnsMBu7rnuSTF5krP
X-Gm-Gg: AZFdTZdEGEwwrVhFir0r38oMxT0g3lmuL2KB+khQvqR5DbvF4MUXojVC/SsIYhmxieZ
	/9rJ9dTnfqet53kzzA01rrwYf+6ESQAOuR1m1os3I+V1rbI9pBBr32Y2mS1TTZ8V9Ex8pzJrLoD
	v/8tMWyniP2G5sVDYWpc6VoOLW1m0Juakz4DT3e07ameRv8iT0S+yemE1dd5paYnVp6Nolusqc0
	vyKjOXjwmeahWg/F+yFUM0mIUKQBYeLK9jlsxxIBR850OdzgUcPWM6z/xKb+CFXzkT8YJrFikPw
	Co0/oiHeRwX7DnzXU/bmHm6nilhSk9xb7B5ZBZYwfSqDZjRMaE8GFjFM1CTzDf6EmZqymGTC9Wa
	NIV8SoIjStGS0Yzuqkfq6RKqKYuy22/fuf38EN0zqIvF7MpvP+z1ho41e/aS+p/S7Br1VzHT2qW
	CjMYbpmoyzNiZG8adB8OxSJ7pkazOeHPxqACy+VkjLU0EnWfC5lFenaktFK71+9q2E7EskqnAVj
	dQk9xuonALyW7tdvc6W4+l/2x9FOWp1txauFqbZDAjA4PtnKV1Su5AErDx6L1tGOkpYWl5RbN9B
	FeLxdtNL58YVm2mO2+wzFIjJghW4Gs7Brs3rfI+0Tp3eMFCXAdV2i0nJaKO30Vo=
X-Received: by 2002:a17:90b:52d0:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b86f85719cmr2187833a91.61.1796804271710;
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([139.177.225.225])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846509d0sm1070095a91.14.2026.12.09.00.17.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: SJ Park <sj@kernel.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Wed,  9 Dec 2026 16:17:32 +0800
Message-ID: <20261209081732.5855-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
References: <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
Content-Type: text/plain; charset="us-ascii"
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

Hi SJ and Ravi,

On Tue, Dec 08, 2026 at 10:28:04PM -0800, SJ Park wrote:
> So I'd suggest you to continue prototyping and RFC implementations of the
> extensions for you, without waiting for milestone 2, as needed.

I'll follow the hardware sampling work and help test the CHMU path into
DAMON as the patches evolve.

Thanks to SJ for clarifying the plan, to Ravi for putting the CHMU
reference tree together, and to everyone working on this.

Lian
