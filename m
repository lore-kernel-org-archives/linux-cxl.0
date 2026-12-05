Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475598;
	b=NA+EL6UM7T16Xtv7SticR1ver+2CZHoJWlqTZsOeM8xc26RHDl9JbUHEig2MNCNwQQNZ
	 yr8u7LKGqv4qLbd/n6in6P0pziI1K6zp9HDWj8/6c05jI2jJWeu2OJ5h8D46Q8/951TQ1
	 r1wevdMxDHQy5Tp4v4VZuLc3IxyV3b91gSow3JfeDVH6cPSd/ZXHThtsPmuM6jK21nKOa
	 z2UxQi5UxBFq8ttqS96wXmq46tELKljqfJvy+ba09f9WY6ZK6sQ8SdCE0uIr8EsBmZriE
	 lBt8oVeon1XxZ4sbEYehbkiajYj+ZwJ22Ghyn3PcMCnZgtpOOTKkFMY5gw/a0kIcVbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8AlOn0RioG2UdiIouwL4M5cU4jLA7zUliPrzrJad3O0=;
	b=fHFvmosBflUkwEGZeIBP0LIXlwgQPJXCVjLHmhd61ctS7TBdSP+9rKwNPF/YUd2Q7JwJ
	 behlLRJMQNOjY7xj3KwZkHG6hD+k0lZXRpytiw6N6uTmp595hwpdqLfaPjHMmeEdsAItb
	 oFIA+93BbsGuhvF+8/Mvx9pFbiXWHVnSGMKykwiqlR4IQeFcPL1FmtGVFz/Au6pXLyLfX
	 74v6SQf4io6viSj9t+Mkv55D3E+gyJjYHK+U+C0hD/aOSzvkRGVKoqbb+9f2GGmfvRh3t
	 LqS+uhYtYDUvng+IkDu3OnZC72KShftVewgLrUvgMvHqgvcnpzwt5zoKgUzzQXxbB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ9hCuPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68887606A322;
	Sat,  5 Dec 2026 12:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ9hCuPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ADCD1F00936;
	Sat,  5 Dec 2026 12:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475598;
	bh=8AlOn0RioG2UdiIouwL4M5cU4jLA7zUliPrzrJad3O0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WJ9hCuPMfG6QY+gP3f//1/A+4QWFBpnko2gXjpd3kCgR4atyxiUrtq9HaR4j6uNFi
	 K/3GWN4sT9+THDTEa6Tp4yQI+7RvdayoJxsRqGGNrUBiiBFKyHZKRxzFurvoEd7ZX1
	 GHe1TewqArggUC0jegZCm/mRT6CNsZQ3RA0f0rZ11B+N8x3gfhTyl2hMFQ1vNdB2Kl
	 my9Q9KXD6x40Z0tRW8RjeWfpUPLA594Jtm/BGv97YiLal4ZeRgp5lw0BS0ik6zuNoN
	 3VqhgCF3Oby0OO0u7pbgeCHOP3PxblJTSximRGFEm7ueqqE/y/H3hs9O4KmrFO+esG
	 tOrJWlSfZ7IXw==
Message-ID: <sashiko-outbox-251538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 25/31] mm/ksm: look up the folio again in
 cmp_and_merge_page()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>, "Peter
 Xu" <peterx@redhat.com>, "Michal Hocko" <mhocko@suse.com>, "Kiryl Shutsemau" <kas@kernel.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Davidlohr Bueso" <dave@stgolabs.net>, "Cyrill
 Gorcunov" <gorcunov@gmail.com>, "Zi Yan" <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Rik van
 Riel" <riel@surriel.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann
 Horn" <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>,
 =?utf-8?b?WmFjaCBPJ0tlZWZl?= <zokeefe@google.com>, "Song Liu" <song@kernel.org>, "David
 Stevens" <stevensd@chromium.org>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Alex
 Williamson" <alex@shazbot.org>, "Suren Baghdasaryan" <surenb@google.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Matthew Wilcox" <willy@infradead.org>, "Miaohe
 Lin" <linmiaohe@huawei.com>, "David Rientjes" <rientjes@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Jan Kara" <jack@suse.cz>, "Mel Gorman" <mgorman@suse.de>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "John Hubbard" <jhubbard@nvidia.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Dave
 Airlie" <airlied@redhat.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>, "Gregory
 Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Hagen Paul Pfeifer" <hagen@jauu.net>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Felix Kuehling" <Felix.Kuehling@amd.com>, "Alex
 Sierra" <alex.sierra@amd.com>, "Balbir Singh" <balbirs@nvidia.com>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Muchun Song" <muchun.song@linux.dev>, "Dan
 Williams" <djbw@kernel.org>, "Rakie Kim" <rakie.kim@sk.com>, "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Alexei Starovoitov" <ast@kernel.org>, "Xu
 Xin" <xu.xin@linux.dev>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Shivank
 Garg" <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev, "SJ
 Park" <sj@kernel.org>, "Chris Mason" <mason@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 12:59:55 +0000
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/ksm: commit message misidentifies split site in
  cmp_and_merge_page()
--

commit ed8f59006b0ed44569cb0213b72846e080677d95
Author: Chris Mason <mason@kernel.org>

mm/ksm: look up the folio again in cmp_and_merge_page()

This commit reloads folio with page_folio(page) after calling
try_to_merge_two_pages() in cmp_and_merge_page() to avoid comparing a
stale folio pointer against tree_folio.

> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
>
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").

[Severity: Low]
Is try_to_merge_two_pages() actually the split site that causes the stale
folio =3D=3D tree_folio match?

If page and tree_page belong to the same large folio, ksmd holds two
references on it, so split_huge_page(page) inside try_to_merge_two_pages()
fails with -EAGAIN in __folio_freeze_split_anon() and leaves it unsplit.

If they belong to different folios, splitting page's folio cannot make
tree_folio equal the stale folio, so split is false and folio is never
locked.

The split that makes folio stale before unstable_tree_search_insert()
happens in try_to_merge_with_zero_page(), where ksmd holds only one
reference.  When page 0 of the former large folio is later returned as
tree_page, tree_folio matches the stale folio.

Updating the commit message and comment, and reloading folio right after
try_to_merge_with_zero_page(), would match the actual split site.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-fixes_core=
_3-v2-0-9aad65727632@kernel.org?part=3D25
