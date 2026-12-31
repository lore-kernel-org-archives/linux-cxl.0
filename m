Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746547;
	b=DoHlJLoVN9dIm/S0BXlkZ7rotQ2qSA4suqWbMZuhpb5uELZwQ3SmmBmOtBtZyQWGKA73
	 wAxp9YJ/QqkZqmEFfLk8Jbw9WdaEtieVCSQx755xLc+8pnGNtR5heayVZcbcTuyalzIt4
	 qt/X7rt997FCsxBzmsXW95nONArxLE3K9b6CRshTiyaI1HNYU9LPIantdICRLye6Gtyut
	 HMQuxdpCRucLGGNUW9JHc6L75HXcu++xLeU5YxVSdjeOn3ARIm3uu1e8/D5PHS/0XwbRN
	 7/fXBlloiEHnaSKBfKEL9fI4FrzZbKC5BuLAzWIGFwJi3IexOlu3tr6et5nzg+DIHbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zZEN4B/k5Z2e0VE72JqmekJkbchh2tArb/8USe1jZow=;
	b=yqsWrQE4u9zbPR7lVoKbLP4N2F/GCn/OpcKoQh1XT4M40P6JVcKD7ZsrUyP4KUTD5kUg
	 QL+3QxfnX2MPS3Nv7QUlNfaA8fq63vjDZ9uuCF0iJsPQkhmX0O+Fr+wSER/D/e+6bMpXK
	 d2GvCf7zMSD17CaRq6faLweWkSIFUK5GUe0zTufi+BU2vrWa17O/KFKx765aK8DAGhCBK
	 4stD+5uNgGJiyqsRCoxAWKROP3KMdN2WJpgH5Yf+1J+ibtG9M43QDs18Yn3ByPvGUe8dK
	 8j63Z6HFOYVumGrpgB9um/GLfwohaxh2C1Nb9V/fKLq/DDpZfueeuIvTYPnQgdCvTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUmuxCyd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA3D606A31F
	for <linux-cxl@vger.kernel.org>; Thu, 31 Dec 2026 19:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUmuxCyd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BECF1F000CA;
	Thu, 31 Dec 2026 19:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746546;
	bh=zZEN4B/k5Z2e0VE72JqmekJkbchh2tArb/8USe1jZow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VUmuxCydYtppH+XTmxeOYghorYVmfGbvn2IOs2+jqhlhRpjp0gy3J7/ETEdDEDlnA
	 nau1AHpKR8BugzkdGU/0Jd7wzBs/G4OS/BHpHx6n7JkhF9muf8r8Knx788hpxM+N7j
	 fyBrgGxvBVbnnHnQCJtFHoufrKR7KjCekL6p7pvTzXaHcV+TvZ7ApjDRsSgCBBmbjJ
	 bR4OrwUqi6yLKNjXSDEMADLSoSmBj16ahGgvwAgfzeHAtftnxd/z5FoS7x0Y3qUhVX
	 xOk1HKrN/9wYUXCEha5rSNZmOmC5XK2rVMx5WiePCJjdZqZWhoc3LeaZIHxBekz1nE
	 tAtPOdc31TNtg==
Message-ID: <sashiko-outbox-294217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 29/39] mempool: don't export mempool_free_bulk() to
 modules
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KQ==?= <rppt@kernel.org>, "Alexander
 Potapenko" <glider@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Jan Kara" <jack@suse.cz>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Lorenzo Stoakes" <ljs@kernel.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Vlastimil
 Babka" <vbabka@kernel.org>
Cc: "Alistair Popple" <apopple@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Dmitry Vyukov" <dvyukov@google.com>, "Hao
 Li" <hao.li@linux.dev>, "John Hubbard" <jhubbard@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Marco Elver" <elver@google.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Muchun Song" <muchun.song@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Zi
 Yan" <ziy@nvidia.com>, "Christoph Hellwig" <hch@lst.de>, kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261230-mm-drop-unused-exports-v1-29-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
 <20261230-mm-drop-unused-exports-v1-29-2b0dde337b57@kernel.org>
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
Date: Thu, 31 Dec 2026 19:49:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/mempool: asymmetric unexport leaves
  mempool_alloc_bulk_noprof() exported
--

commit 56969e27bad748219b05c963b643189cb1d8a557
Author: Mike Rapoport (Microsoft) <rppt@kernel.org>

mempool: don't export mempool_free_bulk() to modules

This commit removes EXPORT_SYMBOL_GPL(mempool_free_bulk) because no
in-tree module uses mempool_free_bulk().

> diff --git a/mm/mempool.c b/mm/mempool.c
> index 6c9f89c3f48ed..0709bb227a91f 100644
> --- a/mm/mempool.c
> +++ b/mm/mempool.c
> @@ -702,7 +702,6 @@ unsigned int mempool_free_bulk(struct mempool *pool, =
void **elems,
> =20
>  	return freed;
>  }
> -EXPORT_SYMBOL_GPL(mempool_free_bulk);

[Severity: Low]
Should EXPORT_SYMBOL_GPL(mempool_alloc_bulk_noprof) be removed as well?

Unexporting mempool_free_bulk() alone leaves an asymmetric module API
where mempool_alloc_bulk() remains exported without its matching free
helper.  Both functions are only called by built-in
block/blk-crypto-fallback.c, so neither has any in-tree module callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mm-drop-un=
used-exports-v1-0-2b0dde337b57@kernel.org?part=3D29
