Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916284;
	b=SMlH3+fAecI9LOlM3yypvmhb7Z93VUmXN/lkO0Ub78yIUQgim32UMb48T5bO6tsuakU0
	 5d2D9bSboyu1JeeUpVc/tRxl2u9z+LuIQc+EmM0uHra3UHweOYopl+uJC/dbJRy7YOJO0
	 uiurCftjfZzLJGZZBdpobPoz9dJnmQgTZOhGbDHFVoQjNneF3uZrbxUoVs9AnF2xNV/FP
	 UkHPnAxey0T4cpEiBiyjRK+lN6rROmbeCLXDBmmuBRwaKopyhBneHFFZXzZcKEwG3zDCl
	 F8v2cvvEzlks/mnCGM9mKtXQ4W6kadTZe9fpo0+5clvBHcV+KdjscsKYxJ+uPBqqZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916284;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m4EdY9U8AOQcXHktDo7AfxDJKHS09s/Kf4AmAgmF81A=;
	b=5l1QDJBo+b8L2ESatn/ZTQD+TKru++76t63yRhp9Vdp3FJbMZAoIEMiJSR3uvc9YkN/L
	 z4Rr0xIvVql+Me+wS2VVM9k+T1O5Q+ae/FaTv1hdNml2FZNjyG3R+ACA9PaKo3NiJhiIY
	 BHTUBEJi5Md8lHfYgwsHahM0QcfWsIbg5eOAFbKbnKyg6npK4VOa/x6cDN7qsUUYasUiO
	 4qgnjeusHkDSDH822/UmB1+endJHUv//zI2p732pc04cz5KwVWjrUt++qtAUgmPDKubLK
	 lf7E8gTwUkXU5vTotWdgEkx+suJd7PfBHqKu2HJ1Um8+5mcjsrhplB5jFZqKUUzTxaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsepTwRY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0A3606A31A
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 05:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsepTwRY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE9AF1F000E4
	for <linux-cxl@vger.kernel.org>; Tue, 22 Dec 2026 05:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916284;
	bh=m4EdY9U8AOQcXHktDo7AfxDJKHS09s/Kf4AmAgmF81A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gsepTwRYE5UjxGU3aUmryzlVaAT8XOAPCnLCiw0g6xyiFsxBsMhU6CB2vVfz7Nmn7
	 tdmJyNd/OnWf8I7fAc084ssU2OhhpUKOCmTsYwL3e7KwRLhWlXYCkgt+WPqjXAv7da
	 wqN9HOJgPSdQjC4nvJEcygpURaIXyzWWS6ypEbgikDrTzd8F3pXh8LTvYsgF/HDlne
	 gWXC9Xq5EBe5klrWSbhWsSstKcvvGtrbpZS3zQEnQxdCF1BY1CwingpmZEq9oEvlp5
	 QdaHZ9nDU1+mk3e9lFQvB9VjDKIutMcH1Vh2hos4MrJEbszzC0lu7TZcpBXqPVd4+c
	 1ZopgUimMDrZA==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952e98a9400so37676685a.2
        for <linux-cxl@vger.kernel.org>; Mon, 21 Dec 2026 21:11:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEE9Pt4VrpzguQHQnzd87BhG5QsEx+nKvsZfFAzR15r4/oJEz9GTVP4HxFUvBXK/EMSIesh/D2g9zI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVicJn5591bXtbIZ0nCcwfu6F3tOgQeednT03NI5OPXabvE9+/
	ISIJcBaR9/LObij5c5y+zuyGdTlmNmXqbFJvxiv2I6IUJdL9FKBsYM3XsB8hI0/RuC6nSYMctZP
	EjLYeS1YKyHuNC2qZiks3IIIJRs3hQkg=
X-Received: by 2002:a05:620a:4091:b0:94c:8fef:6d5b with SMTP id
 af79cd13be357-9562b93e29cmr140910185a.36.1797916283336; Mon, 21 Dec 2026
 21:11:23 -0800 (PST)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org> <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 22 Dec 2026 13:11:12 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
X-Gm-Features: Aa3M54qEfkJR8pW0xMIr0eAWAOzPTLgJOIqiwsfRfxAHu1g9n85Kx8IvqxUDD-4
Message-ID: <CAGsJ_4ykLggjWf-+a1tjJG15DrTk2tVSS41n5+5YVCDpyo6TVA@mail.gmail.com>
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Naman Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>, 
	Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 4:07=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
>
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.

It would be nice to include the oops message here, if available.
Perhaps Gregory has one? Either way, it's not essential.

>
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
>
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
>
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Thanks for the fix!

Reviewed-by: Barry Song <baohua@kernel.org>
