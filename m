Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883998;
	b=wH+yT2W0CWELNZFOjY7rdXifLpc+BsBw3wVfHB5BPYfF1K3DpWvc7rB8R7WQ97/NJLf1
	 G3m2tPf0IX5c0j4iT6OypHD85q8AJ2xHSoGmcmR+c6V8RT1ty1asGzsvxfUcgu2bQeouH
	 mq9K9pG1gNt8GBB8V5NE7laxP492b4cdKhPBe9biuIjxNtnc4t34+GyediWlHN7RjPQxa
	 fo1632wzMp2rCzfsrINKyof43P/oAUWhe3Q+QurbNujZs6ZvjVCe57/nQ7d4i1zbSbTr9
	 1MfwSwnnfePUOMCqmsMgNE0IyGnzF4kAcZYYPRY2XZEEyPo6MEx56rn4tNHv61C1Apw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883998;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=anI0R1APHL9byUtava3ynUjqV4ggjlhERtlvECNd5ag=;
	b=BdMpRokQECgubvGLTwB9zq1w3jkdD2z7dGaSnR75MPAJ+MleoXcbmEL3nfQxaTEaUBs3
	 4BwxfjGn4gv46N+ybzjz5sMI/vxDk/G7D26FXLzFtyok/I55IKj3dMVhbDn1kk2qN+REa
	 EV3cnabHLCHYzmu3ua8XUopiMn7K7u3qVOMgAmnkI85mbz/AiVHhmsE2rhhVNMEOQESMK
	 deTAD0LF+ic8hBByEq0OUx/yo18HRI0UgOq561CS+PA2TNWIL7JkYIydAIcy3sALZVUET
	 h0PBpxCnIQExshOAehLJTvZr8AEnT1sWebVgx9Aq0dI2T1xj3S8nd8DaM6Jecy1YiQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="EqQ/af6B";
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B3D606A31D;
	Thu, 10 Dec 2026 06:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EqQ/af6B
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796883995; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=anI0R1APHL9byUtava3ynUjqV4ggjlhERtlvECNd5ag=;
	b=EqQ/af6Bm+dcJHoblaAZqZ0tqxvT9isAVEh5KzpE+g7zvj+fATBE3wiNSZJzuEgQViW0lSTTgG1bKeWhHCap4lsrvxdHZIbOB1F2WUNPU149D82hd9R/vT+2fXvOlq9XbBAnhTfznarBuUiIEJL0zQB9lClxNo09PS3VlfFkq7E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XGvim91_1796883992;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGvim91_1796883992 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:26:33 +0800
Message-ID: <8cdb29b8-c008-44cb-9403-a9c703d85914@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:26:32 +0800
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] mm: use release semantics in set_page_refcounted()
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, stable@vger.kernel.org
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261209-set_page_refcounted-v1-1-9608eebc4f7d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 4:20 AM, David Hildenbrand (Arm) wrote:
> When we hand out a refcounted page from the page allocator, we can get
> speculative references as soon as we set the refcount to 1
> ("unfrozen").
> 
> Users like GUP-fast expect the page to be fully initialized at that
> point. For example, they assume that a compound page is fully
> set up (especially _pincount initialized and can be modified).
> 
> However, set_page_refcounted() uses a plain atomic_set(). Consequently,
> on weakly-ordered architectures, we can get a speculative reference on
> a page before initialization finished; for example, GUP-fast can then
> corrupt the _pincount, or leak references on large folios.
> 
> Let's fix it by using page_ref_unfreeze(), which uses atomic_set_release(),
> just like we do when unfreezing frozen folios.
> 
> We'll now trigger the page_ref_unfreeze tracepoint instead of the
> page_ref_set tracepoint.
> 
> The release is free on x86 and costs a store-release instead of a plain
> store on arm64. Even when setting the refcount of many pages, for example,
> in alloc_contig_range(), this should not be relevant. If it ever is, we
> can optimize in set_pages_refcounted().
> 
> This has low urgency, as the race window is tiny. CC stable, as hitting
> it is rather unpleasant.
> 
> Before commit ee66e9c34fd3a ("mm/page_alloc: move set_page_refcounted()
> to callers of prep_new_page()"), the page allocator set the refcount even
> before prep_compound_page(), so kernels without that commit require a
> different fix.
> 
> Fixes: 47e29d32afba ("mm/gup: page->hpage_pinned_refcount: exact pin counts for huge pages")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
