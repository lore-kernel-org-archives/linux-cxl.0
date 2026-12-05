Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491765;
	b=JEOBgEtDLO20RfxxhFC5NhnhFcx2hkTkA0BW1NlbrT7VRiZlfA/cohY15QbvBL4KPo7w
	 f9Ja1yKwH5R8x1okga0QT6dLsjI7tSLLQxD9/S7luwxnF/MZ9B8BGx2a7B0njpMgfh40o
	 2I0qqP5AwXjsII9Q8hVZ53T5DTn0nGnOLezmDa9tKwpCPWF+L0wx0mYMj8x2F/JMAsxB/
	 o0xrwYKYWe7H4epYQUm5wM8n8UfsjfxxCBX1Vdk//jShSdr+Skl4Ve32zrz0suF6A45ZQ
	 5TX+lGE2PlrA3fruFFa3W8aWOrvs0AZPeXZCmfNINKMddNAwtqap76zmndewHV8z9yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491765;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=bJ/aswy2mS/SZDluA0crDGgcJ6KdraXkCKumXitYdfI=;
	b=0nGoACE42NVylN9IT3svJqdMOrGqK8FXsYSECK8SjZczdeWVgYIDm+yi9GNG0oXuZ4u8
	 pQJF+Dyw77W5uFOEdDdnuHMwQU9CALaAFucKz/JawMaw5Lh3n75+VzrUtO7yvB17b0ew3
	 jGq6no+S1Gdwx+wnomgQUEdMXjaxwAFAKV5BEg2QnQudPxtw7ivHAcSjhc4//Mb4jdNxd
	 PoncXaGqSNILLxuLGSfQhZ9t4xj13NR9CeRk/IXizcmWEQ+zJTXACjyRJcM26UB7HXCDq
	 6QT0EY79eUktdf3IuIyG2nCpkWQHXWXOYuQOJervHQWv7bgyveEisY/bjjxiqAKnH8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdOE3hcp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DCE606A31F;
	Sat,  5 Dec 2026 17:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdOE3hcp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 500281F00A10;
	Sat,  5 Dec 2026 17:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491764;
	bh=bJ/aswy2mS/SZDluA0crDGgcJ6KdraXkCKumXitYdfI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kdOE3hcpVGPMzanjKYxvK9hIips6x7OaR0sqYYqE4BBxVb7oAHuwzi6MGEnxPrZKw
	 v1r6RT1dxpc1M3exrzDFYQPB7KWM5JfcMwWT4qeed0R7QVIorvJ5IN9F1pT9xG4q++
	 buiwbh4GaDEmRgb/6ptIVf1xnuGFRTPowpCJO3V8ONvoxVXpxVkkoxyW3XwZqbKU0y
	 Td9da0xkhY7xi3HCUirT4jPcAG7jky/lvvsnIL+xGqtRxCQpiN6GKJLfhzfTMgJx4z
	 TsoBUqu2KjzPfwveOnBI/D52UHMFuq9MEh6HXMUaDidWv55FufoNwJJ5TGqIA7ScZg
	 gZ2fjSN2RePiw==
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
Message-Id: <179649174202.9187.11362610617548800231.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:29:02 +0100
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
branch: thp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[07/31] mm/khugepaged: check the VMA before walking page tables when collapsing
        https://git.kernel.org/mm/core/c/76cad9bd
[08/31] mm/khugepaged: flush file after unlocking folios in collapse_file()
        https://git.kernel.org/mm/core/c/ab22f6ff
[09/31] mm/khugepaged: check for uffd outside the i_pages lock
        https://git.kernel.org/mm/core/c/64dff956
[10/31] mm/khugepaged: don't wait for userfaultfd
        https://git.kernel.org/mm/core/c/5ee16c12
[11/31] mm/khugepaged: store new folio before adding it to LRU
        https://git.kernel.org/mm/core/c/5240bded
[12/31] mm/khugepaged: check PMD support with the folios locked
        https://git.kernel.org/mm/core/c/8b282f8c
[13/31] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
        https://git.kernel.org/mm/core/c/d1c3f727
[14/31] mm/huge_memory: split huge zero PMDs on unshare faults
        https://git.kernel.org/mm/core/c/a790f45c
[15/31] mm/huge_memory: don't map huge PFN entries if the arch restricts PFNs
        https://git.kernel.org/mm/core/c/3e4a8939

-- 
Cheers,

David

