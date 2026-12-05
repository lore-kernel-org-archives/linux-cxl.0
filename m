Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492064;
	b=mBFMnuDjN5OcWU8nIdg4DVBomkD8PCsG690DmC+oaMOfk+y2PnKKGmzs+I+LosVed8Qg
	 y3Ve1HMa1hliS6XOlwEWFdFq/lPIECRt93CZ/Tb5wBRdxlMahz3sYLH3h7fM6j2a471KC
	 aGJloLDMb+cvl96QKZn/Dal2jeptKLg4S81+reRZazByPiwAtvPlU00ssmsMvJpR+6yVh
	 iRJ9/xgmPvvJoynHYpSS3IX4SWqOLJS6tbQdNLF+yFez3Bu+QOdtVz0YaLN4Jr6JUD2Ks
	 gPuCDNQRitsxW4Nn9K3IIgaIB8KVz1lDE9zz76sfVHYaSbWrdniiNb0hv8LZkoygLnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492064;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MTIKlfDOC3KzBvC+Ex8PsTh0ybE7ntdTNqHtelVdVFM=;
	b=ribO99WyJAX6xbMdUFQuRqvK7AKqbBh10Cc0FxEWo2U00jTceUogA/GmPNE0/so2JyDk
	 ieDzVAyKaVjFtMSutnJx9/EOHzpIqskOQNzNUkJZ7cNvKmRZjCkRhPX4xahjkqgIGlQSz
	 l51R6+3wdInbkFT0S9tvsmIxnIvpX7y9J8Ofqrb0OB+gql9Uiibv1Q473bNpF6OasD+fV
	 wHfXZGA6bbxFO2mckrh4oPhBMSaNnkRe5aULTPQCLnq0BsWtelveotuqEqj1/MnEjlZea
	 OMRluHNo2TuBA6J1ZeDilAM26I7eNL8wWGkysHl+tIHANVcDrXe5lmX+OCgUf0mJIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlxOxzz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15C1606A31F;
	Sat,  5 Dec 2026 17:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlxOxzz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E0871F00936;
	Sat,  5 Dec 2026 17:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492064;
	bh=MTIKlfDOC3KzBvC+Ex8PsTh0ybE7ntdTNqHtelVdVFM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XlxOxzz0XzI7f1qz1/T1p4S6l2SCLnWSt/RDpRZx6t3a5y5K3IwIfan90IfEjed5G
	 4EAMkXoNj/T//YIxb3/vZptBzq3CprRvA7XeUls4kK6MCLUCB9cPIm3oRygvTJD+lX
	 vhPu0rvf6p/NEYjvygOAk+TyavuDUISG8aHfaEzKtjWurjlgDVs5p44uOLlaPTK6pW
	 YvwjNnRiqU/Da7N8Et7HbGm0M4DuL08oKwucDU5VDtdp8Cun4wxbgAgRUQ26gVndni
	 gtBmRTztlEGUNpwm47GAtciek6k3yw4bhvcUO67lHq35NLYEcEr9BR0ecLFHpQ+yji
	 8Hx9M9bFiaGSA==
From: David Hildenbrand <david@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
Subject: Re: (subset) [PATCH v2 00/31] mm: various (urgent?) fixes, part 3
Message-Id: <179649204189.12735.17402367660049032364.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:34:01 +0100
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
X-Mailer: b4 0.16.0

On Fri, 04 Dec 2026 13:49:51 +0100, David Hildenbrand (Arm) wrote:
> this is actually part 3. I didn't indicate part 2 properly, and it
> caused confusion for people monitoring these fixes :)
> 
> So, here is another set of fixes for core MM that I will pick up once
> reviewed. This time it's mostly shmem, khugepaged and some nasty, nasty
> KSM things.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: memhp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[22/31] mm: taint device sections before setting subsections valid
        https://git.kernel.org/mm/core/c/eb2e40ff

-- 
Cheers,

David

