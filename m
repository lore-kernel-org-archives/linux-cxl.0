Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685820;
	b=PEWXmBF2ALKPz37ajwZBsVCNmUPA5WG6Dc3WSQnfGvWB/DvUXaTYtpup6KJTXwAqNmxP
	 H+SPcj6MsOrzDN8WndRmHbFZQ7QHG5cEGDWKnJUBcyE+w3qWl8rohyLNGkWXZ7tWIs+0i
	 RM5UbWeIYshDLB6PWVXBxyznTyXbD00uNJe1g0zA9ytZg7QpI+OcOcTcNsvrAC5mHUM+I
	 B3wXzY1M+MRFaCQdEB/uy1qSMhFAlhG8YaH1HQtgk+IXhXvQQPoBI8xkAOypa9Xn0IOD+
	 dt4OFs+vXp7mX+gSFHxRm8JPkU/G/wIttuGddnBnEu/SYqXF6/DVVYNJTQ6Hgx5Aaag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685820;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=INTPKoGx7O1GSZQ4aWWWiNriiRJueP5AFKkrQuKsja0=;
	b=hAXNwZ/1+sTXP/XMOWWIzERHnszaV6taaxd0PL4O0tdg4X9YmBuJ1X2marmwxq7Lzs0/
	 clJTgkjCO6Xc9Qa+VwSS/K+3gUfsLG4JTiFMeUTakVWER15yXjTOSMkjerREKRA2iAu9p
	 GIFScQ0ZLg6mWeb7pUyGteK5MEK4ahT1EW9IsxBaelQxzVK08v1lxfoHRRNfF4PMOYejx
	 8szCZ7RzOiU5JTaOq7jR+/qlH46vwGoexUfsOSQEWEuI5MNvdytOM1TrPb1lLDPrDdwFZ
	 9mpcnR/8NiLThczHVb/X2zjiX1sVtDQ7XS13kklD9EUWXBTLG/qhybjSPWCZDV0xhGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8XvoZAh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327BC606A334;
	Mon,  7 Dec 2026 23:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8XvoZAh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779BC1F00936;
	Mon,  7 Dec 2026 23:23:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685820;
	bh=INTPKoGx7O1GSZQ4aWWWiNriiRJueP5AFKkrQuKsja0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q8XvoZAhf6CCuLOyp3dLPaR+Vszrr4KBb7cCfSTqOjQZk8lm0KU0chvI+h+yjCa9V
	 6gQqomTmLp2+nXhxGRxsfdpJztsrWKeR2kahfzf8Sy4W2U13ZYOBq++gRC5M+fFtJX
	 0ef2+xOmxF6jO6RHD4+j27WptXE+7rztMPSY3nwgHxHaH2uvuiUUxj5uD/nxh4o40a
	 3QKLhRqCEMrquvwwqy8Dn7TTnPFWtTHnsv+YDqShXf7KbeRLVs1b6r5ByU2ApSP05D
	 911hdnPN04xgztxetZQT/RQmJvUE4mnTa3sn7yvujZSbiFvnzsaqXQq+KXVhhp0o4W
	 qG+p6VyuRhXyw==
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfauth.ams.internal (Postfix) with ESMTP id 2F69B198003A;
	Mon,  7 Dec 2026 18:23:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-08.internal (MEProxy); Mon, 07 Dec 2026 18:23:33 -0500
X-ME-Sender: <xms:5z8XaxQZnbmLaNjLGYJmVRZMn4j19NFahrVI-tO75EG6UPo5NN6kJA>
    <xme:5z8Xa8W5VwTFVilvzly7zLCFpG6BSz26755vFqvyU-TqVw5XvaVRzpHC9q3PVmHzc
    2_tqATtHIDI6vQu5pyjO7aJHXGr7hnm2XmSJgrVFEsqbmKzWAc_cQzM>
X-ME-Received: <xmr:5z8Xa-DjiXVCTn4Pjn_GGnDAA602PCCNLYMFnYK2h9xo3FCblsOORw7qxls>
X-ME-Proxy-Cause: dmFkZTEwyDDINFhHiGYLwON/oO7xGjQtvMO5RwjpZh/Qf9ETSJEW2LsWP2o5I9lBg/qymX
    qzuUjQ9hc8K+BXDNqvGT/DoT+xUB41j5MT42UyC8ixBhlW1OjmdB15xfvL4jcTuhYzQ6CQ
    5gucGuRLGzXUBMqvtwAOD1jjZx/zoBF3r+gGMGjIjIfI5FQPoqOkYmQqOQXGRqyyssN1SF
    k5old62QHh2X1c3p0KQYJSA80oiSE0YpwrOIeO5FMntxpoYNejaEwWoRVY64VQ2g9i79ck
    Ncl6h4xjepVYFKcfqy8GrMAnQsFT/BV8nCjSCsrvHDyMvQza3zr3WQIZajVRzKvAakUfCg
    O4P5dCdf9Lk6CFJhMqYEn9AEs0wH6CuOjtBGIz/nGkL2XHsWed+e1mTBTf3RWlV7xsNIrr
    6TobmfQnLwT5j7BNVQxTzMnOaW95fra9jbB9Vy5xz2s3RG3g4jagm00kq5dCwF6fhF73+c
    /r73IUVjZzYrSq46nH2y76+5MeXDeweZRRNbcVu6dkGUnK86yPf3MVNOj3BZ8jcpv64i+j
    PghzOgd53NMuOsayGuet6+g//DYWF5hvlfUL10pRIrUqqEp31l0HLDR4CWenyrQDnEYnBu
    E97h1ZCJFxPLlLU7+tVfdQXct7e2tw+1su/C5q2M7jyKvXsyrICnZve4yt9w
X-ME-Proxy: <xmx:5z8Xa_FOs7GT0OrhslDCS-djAwdcdcx46I695nr7ZtL-1oq1GqsCug>
    <xmx:5z8Xa2dLKhlbID7WtfKjKBPLWQqh5Zsc4feTO0E_9ESVOKKopS43Jw>
    <xmx:5z8XazGvtnhdfKM9_UYZ5KhdDbTUVM3EwCJRe8twZ4Mw88XpPE2azQ>
    <xmx:5z8Xa2KAyZqm8GBha3rgtUCbmuClF93UPEQd3sqKr0lBOxz2CnBdgw>
    <xmx:5z8Xa4sjOhfACOWcnJHSAilUDs6LKKsXy7lgm-j3OTwzBF8V4uxV2H8p>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:23:16 -0500 (EST)
Date: Mon, 7 Dec 2026 15:23:15 -0800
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
	stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 08/31] mm/khugepaged: flush file after unlocking
 folios in collapse_file()
Message-ID: <axc_0sALCYNmLMDh@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-8-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-8-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:49:59PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
