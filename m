Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595148;
	b=uZNmKgs4aIQJmyooBLueIy1yA3LSY3Mc0LE9jFos+qfbVrHL8mgqdfOa5nf9ISrk9DHZ
	 OCdAF8qdwBfKJ67TrjXdqp0sbWkHG+iGf6bh3Zp1X4u9a/JHPHfaYn+Dr1oDMgitUVsXD
	 zPZRERf41TqGqD/6Xp4Fbtg7UuhsY2crXJgb2ucuPXK6myDIOgs/ClAW+GnCziFz2E7Wt
	 mcelz4lf2QU5ENCbGaWeY7z9RwPT/MIaLpyENsxARnO2gC9PSoMCrm5vE+3p+O/UlJ0jF
	 lZGXfPNm8sDkSCy2IYOPkhXeNZK/l0c4EZe5/4+03ZSRoH4tDpsxE7s03z9qweFDsKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595148;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kP0CQrDT1d4ykj4w+oO3PhcHiSLugy0bVPafZWVf4m8=;
	b=dMK6Pl2HIkt3AmlQ4mgtC4RrVdodtDeIrn2TGtK8Kc/UJWTmb2naTk81/gC1g0ZjFkcc
	 U5Eu/vpfKpBd4kdi15tzThZ6APX7w9qFnQ8wC5ZUYmtbl0hFNWcM8pee8bYjQQndsbPma
	 gz/wKpNKOJNd8k3CJz9goopu4uD5cSTHEvrr7Gfii73l/DtRW5jRIuYOwCBrEZhcDDq61
	 EKoce3SR9TNr/XTu3+Yr63wrgfIocUfXayIbx+E8zUzPdtGBfOgK48aI5jk+/afqG22I/
	 C4sohEftLTxGVT6RCgItBQt3gxm01pw5acnsNfcgm9NUt7I3WBIx8cfivKSLJ2i8LDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CH0lskrD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2F3606A32E;
	Fri, 18 Dec 2026 11:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CH0lskrD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED0301F000E8;
	Fri, 18 Dec 2026 11:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595147;
	bh=kP0CQrDT1d4ykj4w+oO3PhcHiSLugy0bVPafZWVf4m8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CH0lskrDQSgU3muYazuSl/ojOxeK3o17g2++s6h1tedfEKqrxYlq2UApiN/GaVf7U
	 rcWzSLZtAG/c416LIqidT+GoUQEIqgLYP6M9PIkFubnaOegf7E/nTrx26ZVwkmpIfT
	 LTj5TKxN/EXYVKroRPs4sQKhpLXQONbtlUIPjgw9REMUl0lhnOFIw+NriKke7d6Vti
	 LbwgoO0Bj4X5C9RNUFNzPD1p0ZxuNYsYnEpaXEq/jKGOgRGChDAX+mbQxlB6Z0gtzH
	 /OToJ2xuuA5dHJzi77PczadyG0mTBmLGCzGzUT0ix34MtCaM/OzCslYDH6VnOxbNRj
	 3iwvGCz+6x6eQ==
Date: Fri, 18 Dec 2026 11:58:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Balbir Singh <balbirs@nvidia.com>, 
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Wei Yang <richard.weiyang@gmail.com>
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
Message-ID: <ayUf8s2MurSd6C5E@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
 <sashiko-outbox-274695@kernel.org>
 <e952192e-ba21-4715-8dee-168a14e4423b@kernel.org>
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
In-Reply-To: <e952192e-ba21-4715-8dee-168a14e4423b@kernel.org>

On Thu, Dec 17, 2026 at 08:52:56AM +0100, David Hildenbrand (Arm) wrote:
> On 12/17/26 08:38, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] mm: unnecessary folio unlock-trylock in
> >   migrate_vma_collect_huge_pmd()
> > --
> >
> > commit 265b7eda9660bdf5ef14986ae1d2616c35813527
> > Author: David Hildenbrand (Arm) <david@kernel.org>
> >
> > mm/migrate_device: fix splitting the fault folio
> >
> > This commit fixes splitting the fault folio during device migration by
> > using migrate_vma_split_folio() in migrate_vma_collect_huge_pmd() and
> > temporarily dropping the extra reference in
> > migrate_vma_split_unmapped_folio().  It also factors out
> > fault_page_folio() for looking up the fault folio.
> >
> >> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> >> index c7c7752657298..4f2f9f5576005 100644
> >> --- a/mm/migrate_device.c
> >> +++ b/mm/migrate_device.c
> >
> > [ ... ]
> >
> >> @@ -222,14 +227,17 @@ static int migrate_vma_collect_huge_pmd(pmd_t *pmdp, unsigned long start,
> >>  	spin_unlock(ptl);
> >>  	if (!folio_test_large(folio))
> >>  		goto done;
> >> -	ret = split_folio(folio);
> >> -	if (fault_folio != folio)
> >> +	/*
> >> +	 * migrate_vma_split_folio() expects folios other than the fault folio
> >> +	 * to be referenced and unlocked.
> >> +	 */
> >> +	if (folio == fault_folio)
> >> +		folio_put(folio);
> >> +	else
> >>  		folio_unlock(folio);
> >> -	folio_put(folio);
> >> -	if (ret)
> >> +	if (migrate_vma_split_folio(folio, migrate->fault_page))
> >>  		return migrate_vma_collect_skip(start, end, walk);
> >> -	if (pmd_none(pmdp_get_lockless(pmdp)))
> >> -		return migrate_vma_collect_hole(start, end, -1, walk);
> >> +	return -EAGAIN;
> >
> > [Severity: Low]
> > Can unlocking folio here cause a spurious 2MB migration skip for
> > non-fault folios?
>
> Who cares? We don't care unless it's problem in practice. Migration is
> best-effort either way.

ALERT! ALERT! Migration skip! :P

--
Cheers, Lorenzo
