Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493160;
	b=4b244Eh9ah2RQUj+xOSkbMIol+slmt78c0bWguwsWqlNGhjyBJvuzlUIG8fDrEED79Z9
	 XdNPhE1G3G9PYs0YRwAwduJp55ap8Yp3/k1Bu1SIBqa9ST+fX/VUAei3LPbwKa7VViuyO
	 GA38+t717YvCtRPruXZapxBOdYF7CiYPJ7hhqcvhr5LxLBGz6tUyjPkSqtrgGbmxb1gHg
	 3m5glLBwNHhEK90uyQPsJlBdHMBW6QUdU7Je9BV3fZMJk/joc728uqaRDx8tqO/uv1LPA
	 VJwjPSAvG7OxRBf4r9MAEtxhlzJred2drZ57uAD76Z6QY4MlTB3ZbWYHkjxZiVaVhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JCxhyxCHhBHRdDcriR/F6Fd+nj9VyRBAaWd8qQUydYo=;
	b=LfWvopF2GEcJdJCg793CRdbE4trF4dmehxnaqNbGxpKWxH7aH43QwYkkltcHM5YAo8u/
	 K46g5c0LmOhZLbPyD748/r3nU9amqjSBFPYI1B0iX43uT+RSe3NJuomWPml0hPLeqGu4f
	 kRqWvuPsOaZBxlQwF3ybRuonUXW59KLZEiyowFgcBGHbpDO7OHj6Ckc5+XbdzVlafqBAc
	 Y2lqdUDvTrkNVe1FGNL+UtZ4S35iXR+Br52W7h8tJmQax53+3rqqCY3rZWqq69FeXlUtZ
	 OBJ6QLceCNlfltxJ/dYmU7GtUPbEZmxx2nyvjeuHlUB1weguKMJA94/JdChpBFT8HXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0TWM4rr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB812606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0TWM4rr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C4E61F01564;
	Thu, 17 Dec 2026 07:39:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493159;
	bh=JCxhyxCHhBHRdDcriR/F6Fd+nj9VyRBAaWd8qQUydYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0TWM4rrTmo7WJGLeqGefMhOGbmAxg8mBjBzj0HcQz7gipRyiRip8FJpv8eZcsRNe
	 +nTT4Z8kHKs9hljAhvVDVFvFJ15D5DcmqMMcqfwjGCpVqok5PLRyCtkbvqMvnkAFLz
	 WFyaAaOmBNbSd0D8fM2+cpeHPFSifqOASdKR9UXlwv/h8Js2wD70piAaJT9cbmmGNn
	 cel0ezv4q/g8P2pi/cTLlOhLxoq0munyIkDZ90wPOMasqmwDEDGrNafxMtzo9GOY1c
	 41J35UwuF9kgBAwUJxc36lnPiVpVFM8E9an3nqKex2QESF6WRxnB8nr+9U1hRLxPgW
	 Y5ajcEwKC2UDA==
Message-ID: <sashiko-outbox-274716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 24/28] mm/memory: compute vmf.pmd after checking the PUD
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>, "Chris
 Mason" <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:39:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: pmd_offset() can reuse stale PUD load in
  __handle_mm_fault()
--

commit 5d7531d1b7d17566129b2c88b0ee7669bca0307a
Author: Chris Mason <mason@kernel.org>

mm/memory: compute vmf.pmd after checking the PUD

This commit moves the vmf.pmd calculation in __handle_mm_fault() after the
pud_trans_unstable() check so that vmf.pmd is computed only after confirming
the PUD entry points to a PMD table.

> diff --git a/mm/memory.c b/mm/memory.c
> index 94d9ef5135690..917dfcd041132 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -6886,14 +6886,15 @@ static vm_fault_t __handle_mm_fault(struct vm_are=
a_struct *vma,
>  		}
>  	}
> =20
> -	vmf.pmd =3D pmd_alloc(mm, vmf.pud, address);
> -	if (!vmf.pmd)
> +	if (!pmd_alloc(mm, vmf.pud, address))
>  		return VM_FAULT_OOM;
> =20
>  	/* Huge pud page fault raced with pmd_alloc? */
>  	if (pud_trans_unstable(vmf.pud))
>  		goto retry_pud;
> =20
> +	vmf.pmd =3D pmd_offset(vmf.pud, address);

[Severity: Medium]
Can the compiler still reuse the stale *vmf.pud load from pmd_alloc() when
computing pmd_offset(vmf.pud, address)?

When *vmf.pud holds a huge PUD leaf, pmd_alloc() skips __pmd_alloc() and
reads *vmf.pud via plain non-volatile loads in pud_none() and pmd_offset().
If a concurrent MADV_DONTNEED and racing fault replace the leaf with a PMD
table, pud_trans_unstable() sees the new PMD table and returns 0.

However, on x86_64, powerpc64, and riscv64, pud_trans_unstable() reads
*vmf.pud via pudp_get() (READ_ONCE()), which is a volatile load without a
compiler memory barrier.  pmd_offset() then performs another plain
non-volatile load of *vmf.pud.

Because a volatile load does not prevent reusing an earlier non-volatile
load, the compiler can reuse the stale PUD leaf value from pmd_alloc().
That defeats this fix and causes handle_pte_fault() to treat the leaf
backing memory as a PMD table, leading to an oops or memory corruption.

Computing vmf.pmd from a single pudp_get(vmf.pud) snapshot using
pmd_offset_lockless(), or adding a barrier() before pmd_offset(), would
prevent the compiler from reusing the pre-check load.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D24
