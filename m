Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492328;
	b=xYvFM2wyZZsAFiowQ9EQRXdgGUpCPu5ykeHzBtLKeUZI7GDCRijelyF0spYXKPp83lKp
	 LiDycpZqciwrdWm9uruEmTFBwHPpkEyICL3gh0hgcggcnPXt6qMwediR2SjDBnc712UxJ
	 hmApxTTzWsHbIH23DRwSuXsFnyzxRL8E+646sS4lBTwsh7gBy2+uwrH4NhtzBwdVyVG38
	 pZMKCGlEcFxbP1Um5OLafdgmI/LmUCQwGaclk+4wcpPFpJbjxD9vdK8j7UYWy17mJnlZE
	 8EIByCMTtd9wo/rGXp6buP5pdkXBCSdNhNq297RPfhtzx4aoM6woT0H4IWWqStfVSBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492328;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=77klo+0QRsYFWrnXNiZVgl4YW9KXe74cTg0417bMjUM=;
	b=nVan05CBe/oo6LpFzPCAL1FbSpa7NLcE3pRFL8od/85VrzpuOFxaIYZvk1Hpbv04vs4r
	 qudgEbABd8j2eKA5kHRqKwa4bWKXTpJ3f21N0vRafr+cl+CpPR0GcgJ5Oz7cS0C7PEfFf
	 yTbYfLtWF45hDFLv4BxAAJVZg0ODRya7MksQM9hWJ2dHoHToIDvdSKjYrV5X8WBLpFuxV
	 WNPlJOlt9KB41KYh2cI/At0jIYKSFv48+FwUsAtF5xKnrqYVTdJcCqj3dRp0HPhb97oGb
	 zL7oeb5BKukRu3Ty01y4eo0hrvNe7a6duzmkPEtjlGSN0mSDcuTHNstI4VKgwCE6ReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAfsxm1e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088FC606A31F;
	Sat,  5 Dec 2026 17:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAfsxm1e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2940D1F0092B;
	Sat,  5 Dec 2026 17:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492327;
	bh=77klo+0QRsYFWrnXNiZVgl4YW9KXe74cTg0417bMjUM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PAfsxm1eoIV5z76JJsCaFPYtVUlNaT1o2FIETyU62+DxjDIKbKC7hkDENMuzUNrA2
	 73GhLg4OasjgtpurxhQcdTPZr9PV4wfILATqvXzHjshy/NdVrgUApR1qeSNEhwlmnQ
	 hDLrBUAum1U7Ap2yuDufniSg1ld4Xq5r21aJMgWuwgeRJxJSuXDRwSh+TfOq1qjvaG
	 hvNxwb8iFFLlA6/mn/bBOCx66XCjNU4gtqj6ceuaJHXLjzeO/BqI878FSK+XqajXCl
	 OdXWsggImx6J+QQcECiqqaDm3Qk0Rws+T77nCIeY44Kk+Qs7AOfFv8+hqZZJp/NaZZ
	 5bcMa8Tg19jIQ==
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
Message-Id: <179649230587.16119.13751699961433975112.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:38:25 +0100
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
branch: ksm-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[25/31] mm/ksm: look up the folio again in cmp_and_merge_page()
        https://git.kernel.org/mm/core/c/cb916b8e
[26/31] mm/ksm: copy KSM folios at swap-in without VM_MERGEABLE
        https://git.kernel.org/mm/core/c/89cc2f6d
[27/31] mm/ksm: don't convert a shared anon folio into a KSM folio
        https://git.kernel.org/mm/core/c/27e6f22b
[28/31] mm/ksm: use a migration counter to detect KSM folio migration
        https://git.kernel.org/mm/core/c/95d2a964

-- 
Cheers,

David

