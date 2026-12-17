Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489316;
	b=Q6Fl1Fkrg9tWmEou7DABPSQ6gLf2/X06HRQb3kwvmofCY4UHpmZCt2B0STIhL76SJSsk
	 OhW1oEgU+3qOlGENuXIAcEAM7yGKigshH3VBi4wZM7Py2eL2xQUU3S5cWtLuOSxXP1pow
	 rdOd8FEJrgCihkwIhiFX2T4Av4BfJyYh2gRq1zYNtaPsKZ7aIwFVq/m3noPxNtRWeI46T
	 CTijgaa4t/ApaQgAcnSiGpODamNpdkGmE1Xt+QdYrYV8q5Axs0exx9KLqxw+e7Yy3sBXv
	 PAjqFL2AWoGeTlnRtNirOU7B1GYexdqKFxKhtyjogSxr8jk5X+gOtHnAU3pI1DESzbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489316;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
	b=EEzg0yHPUGhnxMzD88McQzjoLsNM5ZwHPidw4NVp9olzmT7p5ynC5yq0pZN/0T34fAyN
	 SIjHYTn5osDRWV7aj6hIFTRMJebLnmfO1lrPwDVvu9mPGNuH5cGPb5tidf8ICBbopOsDg
	 Gmpuwr22HwgQb3BBE1OZGdZsWjcpaA8VH5Nz3M5Y36HSVXh0W3QQRU8nSwk9ElI0n1KSg
	 RziOJ2n4IlXIFVztPwcrjIv40r8+s1wcMmsarMlyzusfzpdrtKqSPI4hR5kn+21DGUeNH
	 9bqH8S6N/lshIZMFFIh9iMWiT25jg4KTbzbNGmbWRaQO00zzu6T82qSgG5hHimUGL3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ddXKRF18;
	arc=none smtp.remote-ip=95.215.58.104
Received: from mta1.migadu.com (out-104.mta1.migadu.com [95.215.58.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F438606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 06:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F438606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ddXKRF18
X-Envelope-To: linux-cxl@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=u9nwdL4HxTo2QquakblGDJvqUCv5WPgnogdr6p9LAsM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797489313; v=1; x=1798094113;
 b=ddXKRF18o/6arP0PyW7xWqRVpOObJP0nySc98LQrl3+q4bc/EJJ3OPM08UM6gwYPyUdjMjJ+
 vlP2JwJ1yEbaEh4wsWGFilK2vA4OxDQyB1/5xtZp+BbIg2rOP5rn3TrJk3a6qK68LiNuz45/kYX
 Yx1Er5qv/g6OUlvM9TAr33Co=
X-Envelope-To: linux-cxl@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e951989d497cf85f;
	Thu, 17 Dec 2026 06:35:12 +0000
X-Mizu-Trace-ID: e951989d497cf85f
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
Subject: Re: [PATCH 2/3] dax/bus: fix device name leak in
 __devm_create_dev_dax() error paths
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
Date: Thu, 17 Dec 2026 14:34:58 +0800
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
Message-Id: <D3CEC3AF-C5D9-422A-9952-768D03817352@linux.dev>
References: <cover.1797170921.git.ritesh.list@gmail.com>
 <e1980fb12d61ed42c35d427384240da068e20f7c.1797170921.git.ritesh.list@gmail.com>
To: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 13, 2026, at 23:07, Ritesh Harjani (IBM) =
<ritesh.list@gmail.com> wrote:
>=20
> __devm_create_dev_dax() calls device_initialize() and dev_set_name()
> before it allocates the initial range, the pgmap copy and the =
dax_device.
> When one of those three steps fails, the err_range, err_pgmap and
> err_alloc_dax exits free the dev_dax with kfree(). The name that
> dev_set_name() allocated belongs to the embedded kobject and is only
> freed when the last reference is dropped with put_device(), so it is
> leaked.
>=20
> While at it, let's improve the error handling and route every failure =
to
> err_put, after the device_initialize() is called.
>=20
> Fixes: c2f3011ee697 ("device-dax: add an allocation interface for =
device-dax instances")
> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

