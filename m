Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491824;
	b=yXmIUrkhcj7OaztSwqyKg8dDevzP/icB/drHPEYH+OrPPq/aP/X6XjzIQZxz2PNvHz0H
	 7sWvYtzsGvBq+sTHl7Xg1tMMA/r0sGE8cfWErCT2blNJSd7MEq5KeAtGvECQEMnv94cfG
	 XMUEftrCnt8OS2sI9Mp4jbPXNKBRO/k+2RYT+kTZmzVYnRQxYlsu4SoXoKchNV3rMZN+C
	 iOx6pDEFEZ0s9eXp3r09o++GqL0jkQM5qxUHbdh1rBwzOhCv0og2MTTC+9pFxw1DvkgC9
	 ZqxKT5dgvVib7+Afs6eCCpDpQxX+MKSpjvAvwuA8wVbKem7+eUlaj6ux6lAkL8vVN0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491824;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=XKI7YVIm0fKzileXe8CYxdk/Y1a/LwMDpB2s7YQPA5w=;
	b=xix2w6qFRuI/x4ZyPefcH/VXPV10lCmENHzxXvTE7oTS45edZn6CRgqUhUDuukZLnKpB
	 DMhyJfM3PoS6CeNWWfYhaASQ39NztmBIejrND4ml+UCdvP+43k1hbBIkx4+FHixLYte6A
	 a/XdcFxcCZlk6ehwiqycZvUB3vlMnk/4rxklePH3FfWsmpTv1OEwZbYIg4LqD9HUPAR8d
	 pvb78/FQ3GAeIUr8wCV7posM2kiQwRvG4u03WcguhqWOTKU5eEnEJF48KUTHM9lSIA+I6
	 g7soTWJjhJmVF7WtsaQmEeHq0j0HNyC/SCwz8qCDA1LwelzzTMlDnbBChvokDB29hFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPc+HoFI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BA1606A32F;
	Sat,  5 Dec 2026 17:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPc+HoFI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE17A1F0092B;
	Sat,  5 Dec 2026 17:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491823;
	bh=XKI7YVIm0fKzileXe8CYxdk/Y1a/LwMDpB2s7YQPA5w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IPc+HoFI/bckpz8D+K8H5Vpv8vou3y3+nHPRFMVEdjivScWESOtjVlXu3HC4lAhUO
	 XlFUHRaZT8gbJpRPtr53YbUoR5T/mShd7sBFcD0PnQOtpvWA78zRuMFVJS8FEdektC
	 bME4yoYJzWYb2Bt0fpNL9NArfGi2kKm3k5lORTr/KwQzYfrs8zWqSen1oKpEC2HP99
	 IyFIpvsF/sylsqUJYH5N+OL4I/oAFwF7Gx+xUibiwgFm6HQJYnqdhG+FKMrO8boZlb
	 It6zZT8OIYce+2ttJdsPQOBYRWGhgaqA0QT+LkbFRxKLXpFLgQnj3HXFVYCiHy1Jzd
	 bQedXpvr0qv0g==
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
Message-Id: <179649179747.9863.1331480738838264926.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:29:57 +0100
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
branch: core-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[16/31] mm/memory: don't clear a PUD leaf as bad in a zap
        https://git.kernel.org/mm/core/c/e3a34863
[17/31] mm/memory: drop the swap device ref before do_wp_page()
        https://git.kernel.org/mm/core/c/4123607a
[18/31] mm: consistently check MMF_UNSTABLE when populating in CoW mappings
        https://git.kernel.org/mm/core/c/7770a483

-- 
Cheers,

David

