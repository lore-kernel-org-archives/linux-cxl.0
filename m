Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801532;
	b=4JR25j/lMj16we9ncizZvNFUxUSzyOlHLocUqTF1IpchDZu++71bm8Z7DOrsjOuOoXK9
	 jl1wtTlQahlUGTKgEMKQHvqkE8bFkYvNwUundENRZYoaxD1e32mzSENPPo3IElChnK+Hm
	 U9/xALu0kGDoPgv7wTlzvUJAkK8CJcIbSmiCPra0c+LwMQG3uw1PKbCNdhkWo/BF5vRWI
	 wtczPz1Jr1AcbJeMukHsR894MIwu7yHLbodLh2ykIOgV7WnjyNTAhBk4e6VKNfmAljARj
	 EGt6QICeciKTWGQuLut8dXFZQUELncDl76l9/jBK+jOOqrzrLvm9wcnukqVcDal+3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801532;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mEIDO1KLI25RMGtkBfvEsqqkjfzfEDRKggCEWve0wRk=;
	b=SeZ3OyeGP+QhBB8DgFaW0I/nhiy3FNuV/bxqls/CukkrXJ5RYLlT5QfkZhvchrPLtCBH
	 BaPmWibkkoWo50qBfzfz+c9RYqleNkbheDTXGiW3logRhSKiTMmPVE14/BBUwpAWE+jhW
	 xoApM004jdo6ddzk3zfUoBBuTkfottw4tVzPIr/vGtRKjUN+67bxIf0n7DwOn05zVFkXz
	 7TftkwEj31ZlTKgC3FpB6AA5ZiR3LteAR4Wp6vklEGab2YnV95kZxVa4uuzgZAtlXwSMB
	 4s0YRCWaea4DvvyPwa66qokgglvtICRT9WIeJw72M09bvCSatMWZTslgyNx0qRt+iXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bj2L0oM2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AA2606A683;
	Fri,  1 Jan 2027 11:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bj2L0oM2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCE091F000CA;
	Fri,  1 Jan 2027 11:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798801532;
	bh=mEIDO1KLI25RMGtkBfvEsqqkjfzfEDRKggCEWve0wRk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Bj2L0oM29nAXPdMTOy9dc8DbJGQfda3NAecpDxzwu1E2vsLEG3cEBlvfZc03+iJj8
	 oRk+q8yikM5+IDWPTKRg+rwGcNeqEZsZDiEK7fhLHoBVAryDIyJl5A5nWEiDxJiVE9
	 16MLW7ZhGWrEe3D78qDg13FzCEtAUon+9gaojWqHLJL+qGmYDXfKXlRZzwVP3tuSMH
	 /D8VJAUIL2Sib/fjCcHu+20vr3WAAl89w+ZakxQgW31jXkgNuaLDvafqdOyMtk6Ezb
	 SEd6z6Kuk5CPRl2b2GsOHzkmawgYQ2uzaulP3z6Mxz/LwcQELvhGYQovqgl4dczky3
	 c5Y5WjF9l0eyQ==
Date: Fri, 1 Jan 2027 13:05:20 +0200
From: Mike Rapoport <rppt@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Alexander Potapenko <glider@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
	Hugh Dickins <hughd@google.com>, Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Alistair Popple <apopple@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>,
	John Hubbard <jhubbard@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Marco Elver <elver@google.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Muchun Song <muchun.song@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
	Christoph Hellwig <hch@lst.de>, kasan-dev@googlegroups.com,
	linux-cxl@vger.kernel.org, linux-mm@kvack.org, tj@kernel.org,
	mkoutny@suse.com
Subject: Re: [PATCH 29/39] mempool: don't export mempool_free_bulk() to
 modules
Message-ID: <azeIcL1wEkZbQ7wH@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
 <20261230-mm-drop-unused-exports-v1-29-2b0dde337b57@kernel.org>
 <sashiko-outbox-294217@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-294217@kernel.org>

On Thu, Dec 31, 2026 at 07:49:04PM +0000, sashiko-bot@kernel.org wrote:
>
> > diff --git a/mm/mempool.c b/mm/mempool.c
> > index 6c9f89c3f48ed..0709bb227a91f 100644
> > --- a/mm/mempool.c
> > +++ b/mm/mempool.c
> > @@ -702,7 +702,6 @@ unsigned int mempool_free_bulk(struct mempool *pool, void **elems,
> >  
> >  	return freed;
> >  }
> > -EXPORT_SYMBOL_GPL(mempool_free_bulk);
> 
> [Severity: Low]
> Should EXPORT_SYMBOL_GPL(mempool_alloc_bulk_noprof) be removed as well?

Yep.

-- 
Sincerely yours,
Mike.
