Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483060;
	b=CYR/bGSpj6mTBXsu6+lVKIn+FQF+hN6rQg4RrkcysntJ+go95RDb+mBFvmbD8Cpo6wfH
	 OgDh+1G2IkpZoJ0On6bbp1OSL40EnW6+zRr8/H23x04ug1w/vJRBVS7Yu9O0OmhE/tLXM
	 m9deAK4Jx3E3B2QRcm98zMtMoBtAdCoh4OlmjSVww42ztliltMG0vW8AEWoWIo0Cf/UWP
	 QK7FR1rR1V2damFIdnhHswt4FnIKOOtEUR20I/Zihl5426t9e4kkLuqWhItSfMrBegupR
	 PN5pcNwgMqfpZwYjYpsFqn3Ep+Ts6Rd+m9pbznZ3GIAk6Gxk1n1DhvwhTDvQrSRKOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
	b=2NYvvwLWdUv/g+MumURL9uY80siTxnRZbDAgxV2l3dKYrj4fGlANug2bg3BbOus/z1PB
	 opWXl24jTS2J5Y+t0u8sUL7K6EkJHJXvoprWqZABpws0QtVr2tp/Mps1QDBjY948+hppd
	 h0w9IPQfW4/G6s4dH5uOgVStUo/Lb+Tyyhl1AK5rDswNuwyu4UX0q7oHFSsjwXlPk7JBv
	 GT+E4XPTrnxahG/O3GliQMo4YyB+5YqiV0OsuwZc0TqcMW+6NNblutyM3E6xLEkVKQMGX
	 lGbKPV6pUw2kcBJGTbObPjHztpJhBiNt8Lja4xzJsP7W0Qt3zws39/KFK14/pM9e4JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VBlD7VUU;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8688C606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 04:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8688C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=VBlD7VUU
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921df7e7f36so3594496d6.3
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 20:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797483058; x=1798087858; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=VBlD7VUUpPAY7qC6wTMm/JoDD3JCxIanlQSl9lf/LBaXU3GnSQKpXoKgrWn0mxO6Po
         8eTEmRmRMonlWSiHPOGZaJAetS3WAKY13nHScTzGvQTNycCXAvudDW6N2npOm3g/E5va
         DuXnSCOAEOG0NgfoxaluiB+GDmIsp0ryPf12OvlJlNN9FadNPbbP4SQy6Tcg6EfwOnqi
         zFHxD/GhyT6MunfgPRALZGu9K7QCbCVzCH1dEWVuxdsIyw6D9B78HNym5iGVaSsYows2
         6Yci+Lqs0BB12MtcAQHYpy7qWDPFze0R0QRG3bsPpbxa8ZcbBkSkpmI1vIQUbKeOvjem
         YoSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483058; x=1798087858;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7KtDUvkazEU0+S3hGUb7RfJT8zRyWx4HAD8Z6Vgjrg=;
        b=LmvBwWoyiJeP6JNEUjOTlsJWAt6HvjKh/o/LogF6TGzG2qccivTurA2WEJW2dl7eNv
         n8Ck0lAy2UyLqiQhUcUIiRM71xD7dHb8jc9ofw5XRI2YKHBqZ97BT+HWKps+apG4TmYr
         7U7ABYWhpgT7QQ1Wo0uE9kY/42CAwLD6flSc+FlLX5rkKuo71gyoaCUpsudNRCUTB95A
         d7X97RzwiTiWj5unWr6PJ+z4HilZcRWQud/h0da6L7425NACHZ27a99at/BUaLa6MAyN
         Bstl2UHK80wRbU3XsXQKR2ADF2SYkHkaKPvrLJfkWi4Wrv5Jx1TNihnRI8DBuxejL+5m
         C6wA==
X-Forwarded-Encrypted: i=1; AL+hErES0ey8QDLtZLfZqRwAuEcvMnooOequoSZtg91IrZ0UshmK4nwuMmG4PN2cxd7FcWZtGYTexwCDfOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPYnzvZrm7DVq/K1uaEiKZ0opOs3aZItWjamslwgpbp/fgX6Xt
	lwbNjjH9CciDeBbDyMpZsHccn4hdulCzzLrLlhLUNfMNavoCi336TVD7+NmSOBEUyTg=
X-Gm-Gg: AZFdTZd55XK2hGNPbM0w+r9S5BNPGOGtoad/IHJRzY0JCYdy1IJC+E5Ng5J76qjAo6V
	7cg/XUy4fDPd4MRqJCUxY5lo5fVk6MyRm6Psu8mI0yH9WQZEyZNigi+/+jamxkbPbenW8gaIUJM
	PgGqXwbSuoLZrzDa5KXQLndF27meMNjVCyefOTABxAbUsnxMCWy4uEeYU+hKp78d3VeJPI0TrG3
	dJYFbGTTzFpyK+QpvUT265t2zznqKzlHy9E2YTZcNpvs/Ik9j5J2R5Axq+EwDc4VlKZ5jLXMP9N
	TJc3S/HvWeioAYQ4+IM41Id13JakY9IPgLIjFjMKNrqSN6gDxIsLoYs1cJX1+GjKjN28HwHBuG2
	PkUpcSF4FKJVSpZgdlCwxTRzBMNQsAAXSXZGkjMmmZPIhv3pm+BaxPjZveAmDmJ8cHSrjpKNAki
	um6XoA28z7NI1zHjx/DeBKnIJL1aykI6GEBKQTPa9CHriyWIzfK6KaDxJW3PSAkOMbqaT2n776s
	C+vs5p1KxUU4nq+BqCG9SlAlL4SOfJhk1OC/x7pGGrQUoBoIP7IZbderwBvBeohFr2wFkIYadGt
	Syjw/u38eA+Cj6wNZRIOofqL6IJn57jIeMpmYunKvsi5ZinWi5oDWmtheoiAlT4cgucugDgKunm
	VXJOKwNNhUHxt2A55oW8UqHKsAnY=
X-Received: by 2002:a05:6214:3017:b0:924:421b:f806 with SMTP id 6a1803df08f44-924533a8bffmr11938156d6.23.1797483058508;
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm35026316d6.38.2026.12.16.20.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:50:58 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 01/28] mm/migrate_device: don't block on folio locks
 when splitting
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-1-294d43c772ab@kernel.org>
Date: Wed, 16 Dec 2026 23:50:56 -0500
Message-Id: <179748305674.2329398.12665948015953312670.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> In migrate_vma_collect_pmd(), the fault handler still has the fault folio
> locked, while the function collects and locks more folios.
> 
> To avoid deadlocks, it only trylocks folios it collects, similar to
> other migration code that works in batches.
> 
> However, migrate_vma_split_folio() uses folio_lock() on any large
> folio other than the fault folio. Therefore, a device-private page-fault
> can deadlock with a migration that already collected a THP as a whole and
> now wants to split the fault folio:
> 
>   CPU0                              CPU1
>   do_swap_page()
>     folio_trylock(folio_B)
>                                     migrate_vma_collect_huge_pmd()
>                                       folio_trylock(folio_A)
>                                     migrate_vma_split_folio()
>                                       folio_lock(folio_B)
>     migrate_vma_split_folio()
>       folio_lock(folio_A)
>
...
> 
> Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

lgtm, did not both reproducing, but from prior tests with
test_hmm this seems very straight forward.

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
