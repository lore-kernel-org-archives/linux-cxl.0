Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686816;
	b=LnN5gy/m2KcV9arW4mCt4Rgtb8oxNTkhI6jk1QEmdvCv0kSsWIgZvWTyBT9pg3TohWjz
	 RRG2WvrUerX7ou5rZgC/xPi1fCH6MKBIrUUZurnZyaY5QFAa8mQgbMvb1jLPL7S91scpu
	 sxomRvQJ+tCzgI+s06MvzGxwU5fGY80Afe1JA9DWhK8hEE2xoGV40jSVUFV+2QhzEbIKL
	 YN7V4g2D0FLlp0GjnArD8rPTFSHaWQpffXumf6J7uYFpU/SLbtCG8BSQupbfJotRa2BQ2
	 CrthYI+OS4NZ1VG4dQ9Dah8lsAIGyyaBjsaQcNLS/37L+0S5YzDzN3Apis15ek/NBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686816;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=luCfRq8/wSwlyACMeNGdH1gjy9KraIi2MIPDKAwwUzA=;
	b=4NTB5n1sgeihV/YsHr8o+7XWRqdbNk2sG/xi7kyRwidX0+++crdnHJeJD82ZbZgPKFTb
	 70ie9xQ9bVbIS6z2x592FMyVJCZMxxhfTs9qgd8nsS0MQFMBvu07auc+QjoV5j59hx8fP
	 AbZgfpxvh5ZeZ4S8oVd4egJclAED97zpmzyOc/YyC4oLhxrZlnYq3qIP6qpsTiZwWYMT/
	 sc4YjHhSw5hMDoNOmLAJ5iMdU5UBNIQqDeGfdC67CcBr1yeCfPdYxkaiy0RlYzrBRnvs1
	 Rb7bdCwjoG+YiAMeAE0vnsJvuCZU0v5hbcn3SzJHJ7FytRnaVuleN8YI+jFBgLG8LyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdRlMuQd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87782606A335
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 23:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdRlMuQd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26F31F0093B;
	Mon,  7 Dec 2026 23:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686816;
	bh=luCfRq8/wSwlyACMeNGdH1gjy9KraIi2MIPDKAwwUzA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DdRlMuQdkgCK3SdVCuS6iofhgHBPy+/MIAB2So3lY58ohScR80mF1R1DU3tVjNPq0
	 1RL0c836TBtxk/kOvbOTtwWBDNa6wXzb4dmhq4y3z9MbFfELKGfZAleihSfaHx5Yef
	 C7aBJLaCraIdz1hQcFtyL6zK6AW+NnQIb8tQhMVYhBcqmtK3MY21MFwW52mxls80dS
	 TKHv7akdogDjVxrYYwfY5S3bz6/y1qS4aINsMuEwkdV4l0GWaZJqiozDJrjoF+oCxn
	 pgLmZoExy6hmPUCM+fPqx4M0QmEbUGb3N8nV4Ai6+J3ZqVCPYe1aNWsEaMcEVOOENK
	 JUML52vMsrTDA==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.ams.internal (Postfix) with ESMTP id D1FF2198004A;
	Mon,  7 Dec 2026 18:39:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 18:40:10 -0500
X-ME-Sender: <xms:zEMXa4CwKzVz2B9lHgxBZd5OWdiWpHUKt9wNIDCS6jmL1NY0Z7WqEQ>
    <xme:zEMXa1nl2WuSPRRoUgzVnGUDVnfJ2o_y7VNR6qFFdk9vz7VrULHcUCcAUnb6OAMvr
    TysnymZyIw-yoyVFMrfZ62lYCeR1TLn_0U6fAsAfUWLWvfI_vls5trUTA>
X-ME-Received: <xmr:zEMXa8EKG_Hprj4JZW5Tf5QFlH8WBCQtvfwJbZ114c2mG1eW3W8Kxw36cKk>
X-ME-Proxy-Cause: dmFkZTENR5wh5he4GaJoKyluA0BBK89ZSKGBvxt+XdfpwGUMgFvCPCPiCSm9iTcrq6WXkq
    v5RJaqiU7NHV5ob3V71SeSwgbsoCPXj3rRjTgMuBkGbRpqUDLklW+0fyMvQ1OtmlIV53/F
    mV3S1fYARkpgyhl+DaM6DY8gqUbxhV3OjVJ5G/N9/T4JoPXnqhcVHd2RtPFc6/f1R0xx8r
    uPsIZg3xQJp8Q7rm/Q6BNQqu4j9+LBa4rGv+dSbYJsMphe+gdbzkXYXKJ4SEf8HF8WzyRV
    8gkb/3TndP/8Aw/GkgIc0ahM4BSwaEDHyWdK/U6bjUlEHgmrjSSC4jMHtQquuelR95D4BT
    b67+btwqxZfsc8GEy+hdSnbETHcyxkf9Z+SC8WksiJSg0PGePOY4R5lSiv4nFZrpast81B
    ZeWaZ0h4zSyD5BiznCHalnKF1WGWeP46HOuaBQhvkRZoqzTRCcJEaWg4cLdOHDojE71ZEF
    xCVpV1WyTSuBMydRJS5+IT06ZOh3XQ+Mz8Y4GF5tr3x9QhAJlOVCXNPH3CDkxTjqVAaohY
    GaCZ922dAeKbZPGXxQ9q0xQ14Gp2JDe6gLglxkjRjY+tX9z5KOBMbwQpulrxk9sOKOR4/c
    oprwRA12ZnvusmUby2qMzpiNPRKf+DEdbQkd4BjBiShT7VU1uQCfG5MCPAsw
X-ME-Proxy: <xmx:zEMXa2W6tVW0n0nKeD-5pvw9IBQ--dHUXWSDPfry-lOmNoJ5aCMjCA>
    <xmx:zEMXa_ztO1mz_mqPf4jDqwJ5WKzKWzKUiroMZqpEeniRHqbDeW7QPg>
    <xmx:zEMXa_2c6j7zcORdZYSlw1kgO_KIMzmJJMkvHztqO0waVRjSr2bOQg>
    <xmx:zEMXa4Y163w8gbJ_TVjFE7Rg95LmeiGXyjAREQg-focgJj3fAg_57A>
    <xmx:zEMXa2wqPpn5cgtoXS21gsLN54qxwQqNAJd1F-j3Sw6obLpcLBALWWfL>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:39:52 -0500 (EST)
Date: Mon, 7 Dec 2026 15:39:51 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 11/31] mm/khugepaged: store new folio before adding it
 to LRU
Message-ID: <axdDquzqBkk5SNnT@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-11-9aad65727632@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-11-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:50:02PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() adds the new folio to the LRU before adding it to the
> page cache. If SHM_LOCKed, the folio will be added to the unevictable
> LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
> evictable again, and can miss the new folio:
> 
>     collapse_file()                  SHM_UNLOCK
>     ===============                  ==========
>     folio_add_lru(new_folio)
>       /* unevictable */
>                                      shmem_unlock_mapping()
>                                        /* misses new_folio */
>     xas_store(&xas, new_folio)
> 
> Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
> shared memory segment, the new folio can get stranded on the unevictable
> LRU.
> 
> Let's improve it by adding the new folio to the LRU only after adding it
> to the page cache.
> 
> There is a more fundamental race that must be sorted out to fix this
> completely: check_move_unevictable_folios() skips folios that are not on
> the LRU without taking the lruvec lock, while lru_add() checks evictability
> before marking the folio as being on the LRU. That affects all folios that
> are added to the LRU, and requires a more generic fix.
> 
> This has low urgency, as it only strands a folio on the unevictable LRU.
> No need to CC stable.
> 
> Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description and comment ]
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
