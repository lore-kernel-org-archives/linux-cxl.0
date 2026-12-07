Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686462;
	b=egUAtQpvcrZBro+c4qAo8hqfaOAwlD/UZZAy5gOF713rT6GC1IoGPwGBKwmOoC9Q4TrH
	 2jf1skmOiOLqZ8sSqFS5fSYrFf36EROOihu1Oei28EKQX6xyWRkeEuV1ba1HLJDkehYjO
	 Ao3ws5ER426v7yrkQF7xq6Efxz4gdRm8G1dqFf0HD6VBfH90/92xIYCeisr7WtwoUJevH
	 QcEyjNE/Xrlg+gVOsG8XBRh/ANr3j6gPioclc2Pkv0LGCB0CWQJAoRQECzAeMayhQIMoF
	 ddqotsnLi1/aveMy2XBDZjK/GsJB4l6UDeaDXqmOplvKKdd8jCgU6eJOJ4nl67AIpPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686462;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BrPKX75OXGRGOJnRAHua/M14LGkD+PneG7FIPMLyfkY=;
	b=evnibWZN435BwgSrn2KVcK5UfuAudLLnZRnUWcyDnwoDoYECdh3lL6pZRi2HeInUFheK
	 LKsNCerqkv0/3sjZzLi8x1ACknp0xK3f98ZAyoly3y65AwKCY9rn1iodJfKnsgeFEXV87
	 WlR8v2cgCqjOa/NxQoq071LZGfsZ1dOwNPFr8LMgjyGKdF5eQO7kic/KsvqJcbcRtK8Cx
	 0E/7Pjyeee06G+EekKX01dJnbK8Ib+NEid72wbcWLxzxZ7e+P0a+R1TiI7HMQPRVbdGc/
	 mtQVDV9okwTA5vyTqf9Ae16dBjiMZm4lFbowgRgVQ5bBmmoNnhYkrQEjxIM4M4JWVlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf42bwUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E1D606A31D;
	Mon,  7 Dec 2026 23:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf42bwUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E0D1F00936;
	Mon,  7 Dec 2026 23:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686461;
	bh=BrPKX75OXGRGOJnRAHua/M14LGkD+PneG7FIPMLyfkY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jf42bwUMMjPDC400l7qYEGCvFQfYEyrfuxukM26109wEzNxvNlWhNJzibDojXrgSZ
	 nuWxx+VkWbnVCuJGLXSnapyQKTY+vkxH+LvDQwpy3X82t+ntEIYt2rloUpHjZDR+Gi
	 IXmy+rcxxbNUiGK0QwyJCgGb/KRzGSOiJ8FoRuWW0gp/+BLnmDVna7xnQKWQcXyEwg
	 1+PhJQSE352Yu8+sIOT86l/ezdOGcuBTxev+IEu3Ji2ptqfajgPKhUhQI1E4XN6OHe
	 17I6M8LlJY66oRgShBESST+1djn9rsQ/OqI6CtTwBbQ2C+S3ADpn56EZSZKi9gUnj+
	 xnM4DNJ5WHsmQ==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 0EAF8198004A;
	Mon,  7 Dec 2026 18:34:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 18:34:16 -0500
X-ME-Sender: <xms:akIXa8CbdpQBLoaDc5ctm7E9D456dgTcDsb4kimhrc_Gcge454Iwiw>
    <xme:akIXawHl6jyPD2rctyySJYJ625N9uYwohsJGFRbPP4sWjHq4gxM7p4s-vlEDHDx5p
    8iibBOWyCTwJkhaJ0z8Mamfr-WB9F13BwmK37vcqAneRYeh0yAna-lh>
X-ME-Received: <xmr:akIXa2w0W6hc0ovrG28iA7uT7TFLyWZf7jEqfycgZBhpboWxemrSPMwPj_I>
X-ME-Proxy-Cause: dmFkZTGpDXYqCg3DkO8DfuZjvbsFtT2fUFVwbLgYXqQVcRuNKWKhmnPKbIcZAsFm0eqcPa
    nKjcUHiaJQMsfaVqC/bMAEn9aqOh9QnTvdqAojfUOVezX0cSDg6aJRDeCD7njw4xQSCM74
    3sTZlZfXIC7Bv9slAtzIs6+ZiA1s+h5xdJ3coewwhRtOEuxMI/k6XWyioBep17Gr0iQnK6
    VhI4kBn4j51J/rPBuHwP+wZYpK5ngAKRIt6t6zJPApyG1gQVRZ5DJv8b/lgJ6Lf0vZqbsB
    sLXci7mDIpRWS4RnIvgomajdrHlm49l1TcTu2NABbsJz0XbLtmGTwWI6I2CMMtNkEREKjG
    wMPirlQYZyy7jZVbjFe+CtrTImmCp4/gEnZTo9DfUHXAWorMHWPYyJ45OcFT6vaJFBGY+P
    rkRyP6vymc2fngiOvvDArsEr/mth1AI+j2Hb1qHuD9TsotunjDn+cMKc6LeIty97tSjOv/
    I0Tgn2OztRO6KlosdoQbjbsferP7SVOb3/Vj4BoKGN1HIqh78lujboSULO2qf3OQQ9xO9N
    Fc9BtuMwF3XSF96UqBJlDlLYfRTldlt3aMyBSSH7fwEUehLbANpu2pKBIwE9KT2tYrFiI1
    BRxMbvBcpSq2jXqtdpvbTW1IG6tmXrg7hWc+21Am7DZv5+Jl/oc1lDsPvPew
X-ME-Proxy: <xmx:akIXa41iQAwJSgqXnpeYwpaCldAap_qIgDO00WtHBSrDv5XLi7oIow>
    <xmx:akIXa9PMqcIFc74b6H4e1BK4k74YDXZGOPfvi2M9dvvTgU5nf8QMGA>
    <xmx:akIXay3S1ylaoaB2WbWVkJHIwSpYYru14nlRHST8odAFoWdRKgOXuQ>
    <xmx:akIXa67No5PtHo-cyKE_ZHVDhXzd650svrO1JN4Q9mVoXDXwcAx53w>
    <xmx:akIXa-dUr1ekXZdgJvbj-IU4gxvurftqW64vNYQ8z-Yt_OWzuYjsYc90>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:33:58 -0500 (EST)
Date: Mon, 7 Dec 2026 15:33:57 -0800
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 09/31] mm/khugepaged: check for uffd outside the
 i_pages lock
Message-ID: <axdB265k2AcATuJy@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-9-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-9-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:50:00PM +0100, David Hildenbrand (Arm) wrote:
> collapse_file() walks the VMAs mapping a shmem range to check for UFFD
> missing registrations before filling holes. It does this with the
> i_pages lock held and interrupts disabled.
> 
> Consequently, a large number of mappings can cause excessive interrupt
> latency.
> 
> Let's fix it by moving the walk before taking the i_pages lock. Hold
> i_mmap_rwsem for read until the retry entries are stored, and take it for
> write when registering UFFD missing mode on a file-backed VMA. This
> prevents new missing-mode registrations between checking the VMAs and
> installing the retry entries.
> 
> Move hole counting and retry-entry insertion into
> collapse_file_mark_holes().
> 
> Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
> inclusive last index. Otherwise, a UFFD missing-mode registration
> immediately beyond the collapse range can incorrectly prevent collapse.
> 
> This has medium urgency, as unprivileged users can trigger it.
> 
> Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
