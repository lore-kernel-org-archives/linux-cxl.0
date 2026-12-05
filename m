Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491681;
	b=xFpSnydgmXH4ENKophLCFzYxIOL8SocW17Kx13Cqj2QokAoWfZDeNrzSKT5NOMnq/SYi
	 1ulyLEUnh5eGYkALYewxSb0C2KGmjy2dXTktBhtG+KOfuXLHGv7scL2S2p7mJeLkTVLe8
	 fM3znqmaBlWw94464GyumMrffsmabzhQjHDuW5mD4fO0Z3f1d5w32RFfBrjd7f5FwtVDM
	 P4ooxGLBkUyrNXDnAUebaEytyph+3UfYoXuAWjRA+ddWcvO6lSPBCTvRf+8CK0ft9pi8i
	 f3+7bfR6g+i4JaIawAPe+MIYab2Vb619ieE30v3alOmK5rj4vrxlVGat3tlygHr+3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491681;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Uyj8EacGDHZUlL4t99RmrV1Fy/9SDh9CXKwXWlbGRAk=;
	b=s7yZt5pYgA3SHtdZz66f3gJsHMxY8kcsRFQf3UDTVWxjcM/1dL/On+feQvDKFrHR+Bls
	 SgztMY9RhMbn1hNtc4WIwslL/4b/vEkQZtNMAthSrvVnSZINuSX7b5yJco5pzN5MCBXq5
	 KHOX4k5i/BQDchFu+oDA3gn1N9zc67yG4Mto3z/rnCe97M274kcPesuN6vGzanufyGIH+
	 8qI7Qg0CFr1qSFmusfLSvT8voanvGdNnz1QY06XFdQajGHZ+da+vlOHFVQcKc6Dim0wIW
	 ML/Wyx9ZMJVt98d12ib4Xs5u19sTMhYftpKru7pROePr8Z9m8O6bS9Woyldl2d73tcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocVKsihH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD257606A31F;
	Sat,  5 Dec 2026 17:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocVKsihH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BE651F0092B;
	Sat,  5 Dec 2026 17:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491681;
	bh=Uyj8EacGDHZUlL4t99RmrV1Fy/9SDh9CXKwXWlbGRAk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ocVKsihHKc7hUtUolFLM4u9MaaeKoorqgUPf2TthWexVqPyHJCfPiybaUb0GnBKjL
	 PHadF6QJCbhdpkN981/NLTX70lVrF5Yn6YSHDApvcGGBZpDJtu7W8ecYSRfCK6y817
	 2T2BZB2tqDq5UA8Qn4Wi6u40im55KQSG9fIFFMq56WVVbnH1K0GzV6GoSGCt9jnRGV
	 hQh0OTIv2+vYbcX+U9jjceJQ8oUE+hIrlXfAkgwIsbzFdw1nWzlu12MEUazme4VAwb
	 we1JN0VIrvOQfjhy/hut4mAMniFRqyzeCFJHykoaMhLFDGpitUKain4E2PkuU2K+rn
	 WBHZSDVedoUBA==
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
Message-Id: <179649165994.7065.11530957760194134706.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:27:39 +0100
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
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[01/31] mm/shmem: count only the swapped pages in the requested range
        https://git.kernel.org/mm/core/c/28046f43
[02/31] mm/shmem: don't skip parts of a split swap entry when punching holes
        https://git.kernel.org/mm/core/c/cd1c5034
[03/31] mm/shmem: reject userfaultfd fills during hole punch
        https://git.kernel.org/mm/core/c/72b51473
[04/31] mm/shmem: fix commit limit bypass with very large shmem sizes
        https://git.kernel.org/mm/core/c/820780de
[05/31] mm/shmem: don't pin inodes with eviction held off in the huge shrinker
        https://git.kernel.org/mm/core/c/21090d29
[06/31] mm/shmem: seal the size of SysV and shared anon files
        https://git.kernel.org/mm/core/c/ec05e6db

-- 
Cheers,

David

