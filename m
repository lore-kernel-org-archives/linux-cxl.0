Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493139;
	b=na7u36fzPpWzO0bfwn86cJ5vyMDFnvx9stLNm5n0OzFRdepLSFvunR2BpDHFoNLmjegu
	 66JMVCeDwkmTUZzaJ36eGNZDoYjHxcYSiU0/LIVPkb0yyQ44gbrd5Vm3o31WxlZL3spcN
	 BatERHZYj58SJH+hWfG4phNi/L+A6xAIQF8Q/nUuUT5aQzzLn6EeOKHvrief4jnigeRsB
	 TeAnfbhGbTf05gMl19et7ldaorVlZEsVBQJChmGFNVCbmlliyUhbX9J2Fcq1/t79hSSNM
	 rLkFKksjw34vYV1Ri01uVPfpEBmp9xna4JPgF229zHIssgIYsdn8vDb6nUKk4K16pPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kMD8m7ST1fKpN6TAGeq41anZrV8n5gOYzltfGKrkFQo=;
	b=3fVx5W0z+rWDI/YyvKk+qUqocJdtQ6T8h/UiyDWkBbdljCrRQ62d7xlJUh5MQEwSbmVU
	 17cmgwD/YnC0bR4KQIEivweJoW5DcB9bbTUC06IMF8J9vf8lkxjOL1ehcCaTYLjyqHWzc
	 rWwd47fD+5ALMUehMexjLeuz/m+U6a35Q0KYSvwrTMzEdH82nTWgaqnJutn2bxFemqLUO
	 P4/U+P4ZRQugnriDkoA0vsRg0xNQLGNGWlYApYuoS7wXVec5ZXC9pU0PAtW567IjQ2UKm
	 ShZbxt83ECYxkXbVpkTelGAKtNwpGQp6Ht4dQf9iFqKZTIkSBEoHlvwK/x4jFxVrkdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDIYhToQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3429D606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDIYhToQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45DF71F01564;
	Thu, 17 Dec 2026 07:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493138;
	bh=kMD8m7ST1fKpN6TAGeq41anZrV8n5gOYzltfGKrkFQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bDIYhToQnK08V0ZVLAeYMvZG7AhOmdY8biC0vCGc0C41eiJLcD0U/xushFWmtiawA
	 7zN5hCUP7KC3wwCyJMCshRHwJ5cHBQpxj8bLSRvHLCF5pe9IhJ7IWk4dzlyxaSQF0O
	 OkVnxuFv5dpYfYWo4+WzCOpirxVRHiHMfhn+aJyDC6kPLQMoVgpwT1r8PzFhPFXjdd
	 9pOT93hOh8E34W4/pXMKdyAVChzctxOlmWA1gzdPzgmiVZvtYoipTEs+/1cnaX5GyG
	 iBeJ5XJVhwK25xKkMyqfgTqmVLv1CHky+erIVu5yNFFw/MdMZFhXiyAgfc3m7jDlhv
	 pVIP05zJi6A5Q==
Message-ID: <sashiko-outbox-274701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/28] mm/ksm: don't merge a migrated KSM folio into
 another KSM folio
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
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-9-294d43c772ab@kernel.org>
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
Date: Thu, 17 Dec 2026 07:38:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/ksm: unreachable page_node branches in stable_tree_search()
  replace
--

commit 5518a448e4ce30a121850f94d6eb32325a92fca3
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/ksm: don't merge a migrated KSM folio into another KSM folio

This commit changes stable_tree_search() to always add the stable node of a
migrated KSM folio to the chain on a match, instead of falling through to
merge it when its mapcount is at most 1.

> diff --git a/mm/ksm.c b/mm/ksm.c
> index 251aa801483d2..58490a1a0e5e3 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -1975,18 +1975,13 @@ static struct folio *stable_tree_search(struct pa=
ge *page)
>  			new =3D &parent->rb_right;
>  		else {
>  			if (page_node) {
> -				VM_BUG_ON(page_node->head !=3D &migrate_nodes);
> +				VM_WARN_ON_ONCE(page_node->head !=3D &migrate_nodes);
>  				/*
> -				 * If the mapcount of our migrated KSM folio is
> -				 * at most 1, we can merge it with another
> -				 * KSM folio where we know that we have space
> -				 * for one more mapping without exceeding the
> -				 * ksm_max_page_sharing limit: see
> -				 * chain_prune(). This way, we can avoid adding
> -				 * this stable node to the chain.
> +				 * We cannot merge a migrated KSM folio into
> +				 * another KSM folio, so add its stable node to
> +				 * the chain.
>  				 */
> -				if (folio_mapcount(folio) > 1)
> -					goto chain_append;
> +				goto chain_append;
>  			}
>
>  			if (!is_page_sharing_candidate(stable_node_dup)) {

[Severity: Low]
Does unconditionally jumping to chain_append when page_node is non-NULL
leave dead code under the replace label in stable_tree_search()?

The only goto replace is later in the same else branch, so page_node is now
always NULL when replace is reached.  Both if (page_node) blocks under
replace are unreachable and can be dropped, simplifying replace to always
return NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D9
