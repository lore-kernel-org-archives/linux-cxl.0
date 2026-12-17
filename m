Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489214;
	b=5DR9SdnLo7PkSWsKJb/rUgpu1HMLar6PVPt2qlbT+MvuS9iaNigtmPnYNrqKbCMbywLT
	 +R/68maYWLvOjVWhv1M0wTW/3qEKtPSqtEVwaE3kYBPAK2WP+bt2DrMNy61kSsY4A41Oy
	 +Swh87MhKsGCQnWHOiEyW8gYs2r7/RPk6p18QbHmg2HQM23k/t+2ADNnBX+fScrGX1UiA
	 gFnDu/4Sid1yO68wVJGa5CUIRkOTzQ87YPu9EOuC8OwbIP/pnBuMhmeWP9yDpInEwskL5
	 B4TVY6LjHdWfLSzZbfYqpSwqmFVBWifmh0JmKI7QzslhP9IZ1ZmzVLpsxAr+8i+oexA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489214;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=hYPRkA8HLvbRkOAlUX/vqca7vhTMEs+r5YzNfiiLrX4=;
	b=waxcB/g3SXROMdve8MF3euAcUJG01XpRsran0Ax6I8h/aS+qRWFsbbDob388bO1hVLg0
	 XYxHdCMDvOn/eZlFhXUB1S7FSUlRmvDtuXQxdw9sQSJcOBAnmRDvbEAHctcZo0+2GKScK
	 KjqUVWT08vSpEyhyWfX/8uEI78frHh3WsiYdhTj3PdZXNB0VrYj8ZjBV63YuoD4qTtFiu
	 1+qA54kYLbgJPqAHw1Jho2gL5NClXvw0IolUeWREgKFyEGanP71ZV5MQuCRkn9awwZ+KM
	 ZwQbPpM8+/alqQbxY0N1PMLExW1/PsmSYUTXR6j8UMX7Bs3jWoj6oMxR8c3QRKNh6kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPHFJ3H+;
	arc=none smtp.remote-ip=91.218.175.38
Received: from mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F29606A320
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 06:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F29606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HPHFJ3H+
X-Envelope-To: linux-cxl@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hYPRkA8HLvbRkOAlUX/vqca7vhTMEs+r5YzNfiiLrX4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797489210; v=1; x=1798094010;
 b=HPHFJ3H+Qb7PcUjDDq1hJWD65jCeDmBFpFnkz0pfWcBE+p/mOrkLaXl7vY+F5IOPwgk8AypO
 ZQvzGHuw5dpNxziHfmTaIrFlM9a/ud3/ShM1uDgDnKml8UskMGkO7xU5A1ahV8RBOHRCeFxaTzm
 svt4d1gRO7ksEJLvK9e5Cg+Q=
X-Envelope-To: linux-cxl@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d4f48469634382fa;
	Thu, 17 Dec 2026 06:33:30 +0000
X-Mizu-Trace-ID: d4f48469634382fa
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/3] dax/bus: Fix dev_dax range leak when device_add fails
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
Date: Thu, 17 Dec 2026 14:33:16 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 nvdimm@lists.linux.dev,
 linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 linuxppc-dev@lists.ozlabs.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <52BF283D-AA5E-4AF0-BAB8-6D73F3BBDC39@linux.dev>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 13, 2026, at 23:07, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> When device_add fails, we never release the ranges which are allocated
> by alloc_dev_dax_range(). dev_dax_release() frees the id, the pgmap =
and
> dev_dax, but not the ranges.
>=20
> So let's explicitly call free_dev_dax_ranges() when device_add() =
fails.
>=20
> Fixes: 6268d7da4d19 ("device-dax: Fix range release")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

