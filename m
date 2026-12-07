Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686692;
	b=2QeFTEbMmZ5GPEFMSi252ODIKoe2Dfr+Pvuc9mAMPPnYjmk1aNceLYcRs+VVaZ9/QFBy
	 bQ8uBMlOXMTys4eBfq84HPCUdlqYEvIdVJ5mquVg7HonyH1jgaBe93okI6+zeEkDylaFe
	 HPfTL8w+eRGCHbpnmoJolbYQvW2fMVUIIhH6hgNS42yVhKDY5/qHHKviTnn3JnepXw5GE
	 joYDM6/iv7J8wd+RqwyMKU0AR6lP+Pak0nWXOGsnH4VhfEkwSm/FXd8oQi3zRFXiVe60n
	 T7MyBwpce+dwNVgStecQVBQe0X7KYZ0xh5MToiZEP7X9Hm1gngOHMYXMZ8sLM1h+pRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686692;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Fd5YcPbuoFAk9OaP4GKo6bNnmKLRjZrDbyLR1TRgAi0=;
	b=XoZ+g6NmX1SROh6OS4JYm07z16LUMelKNg0AN6pOstUQa7iMo4Xme6hG7oZk9lNw5N0B
	 y+aO/xV08xmj7GqmEyIqSIIsY1SH0cfd+dmirYg/79K2BfFnbwrYGN0/xSJ5lIfFOBFgg
	 gP+xuncabPUnWpy8MR5ym5Hnum/AexS/RumdEFqBWiSnWBM7Q+gt+D0EebNFk6aBsJ3xp
	 vYrpLwwkXRq0vC4FwC3Hxd9ZScFNG/G2+td9vkP+qvfgefCBSDsLk1sD2HJsKtj6z5l/a
	 PM68JZW1Tk/OP6fZI3Jxvh7b2zNNt9yfaaEj3689nTuxwnpJy+dsNoEOENa2uro7emg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni9FPObP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9885606A31D;
	Mon,  7 Dec 2026 23:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni9FPObP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71F821F00A04;
	Mon,  7 Dec 2026 23:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686692;
	bh=Fd5YcPbuoFAk9OaP4GKo6bNnmKLRjZrDbyLR1TRgAi0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ni9FPObPHtueaUgnp+kVuWdmsn1V0xyVe6vYBumHsdiS7Yns0fk4VZoOiAjM76VgH
	 G7VV7E7RQm7D3VxfM94i0YG4vO2wGs3mOX5hEBNoePPxI7mkn6PAUhT8396uGtHlVE
	 7ndH5hmtqL9jWux4AQivHEfI+sa4xr19/l/T3O1j6SXj/B5Q2Zpqitgn+vr8mXUE8j
	 jdjJvUXdfrOk+h06qfV9E98KZaJsD42hCgWcDCsd4CevniNvhJQ2bJydkFGWm7eQND
	 FrkvznbgvXSRGeS4q/fb5G8WhEqlRbGhIWeLS9SnU1dgC1PoQ8BepElodZkuqoAa/o
	 yT97MS5S3ulSg==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.ams.internal (Postfix) with ESMTP id 5A537198004A;
	Mon,  7 Dec 2026 18:37:52 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 18:38:05 -0500
X-ME-Sender: <xms:T0MXa_ZDZdK9kBuIeoLIeqihoIQnlVRcG7ZX0fqOJiNLHZSd2fR45w>
    <xme:T0MXa0_8tvux0hYlHqhIX0oaZCweT6z-dOUMgqojz_4YszfOtzm8zsD_iMBufUnzl
    MAsrUAitG2pxhq1Nw9w2yuLA3pxAHFQlzmxmvSxsCmN70578xWx6i7R>
X-ME-Received: <xmr:T0MXa22QJUH7qwq3Iyu0NvmKMSVbAiR08badbS6ZJNdkqiLVrJP1iNzp5qU>
X-ME-Proxy-Cause: dmFkZTENR5wh5he4GaJoKyluA0BBK89ZSKGBvxt+XdfpwGUMgFvCPCPiCSm9iTcrq6WXkq
    v5RJaqiU7NHV5ob3V71SeSwgbsoCPXj3rRjTgMuBkGbRpqUDLklW+0fyMvQ1OtmlIV53/F
    mV3S1fYARkpgyhl+DaM6DY8gqUbxhV3OjVJ5G/N9/T4JoPXnqhcVHd2RtPFc6/f1R0xx8r
    uPsIZg3xQJp8Q7rm/Q6BNQqu4j9+LBa4rGv+dSbYJsMphe+gdbzkXYXKJ4SEf8HF8WzyRV
    8gkb/3TndP/8Aw/GkgIc0ahM4BSwaEDHyWdK/U6bjUlEHgmrjSSC4jMHtQquuelR95D4Lt
    M0TwjoitoJcv0oNkQWEoPPB6Yv2rAxopjDitte7lRjh6jl8uySlxIZDD3/GRmpufifRdCo
    UdRpWXv5ljmsIwiemDijB3GPLLmlok7YUHAFYmKEajX33BNCrQs0MJb6yZGyIU9Z+IS8mY
    VMtWC8M5/Qn7HICx3vBqGJzlDLg6PJ72xFCas1WBIcpb2PsRjI7ezV5bwwACEjMkPDISBQ
    20yEiv+oGRj+J3YCKe7VylBUCT6YLjj1QaGApQ1MvdI86RJaX/in5BIIhxRdQfFp2PCNcP
    F1pSs69vw4TfNzY2DdRAQ8+ooyCTqpFtTQmdGQP73wnWMbEQbiEQ3T3ohtUA
X-ME-Proxy: <xmx:T0MXa792PhSo-Ckl37afmQzLNx--94L66mJrJciybG1eaYXcxmXcFQ>
    <xmx:T0MXa9gLy-tkj0eqz1fx4Fv-9xn9spmtQnGa9C7IMYPwNLNDMoOIAA>
    <xmx:T0MXa8mI9tyIArz6X0IncISsr58XR6FhrtPzWcF3dHdtmQQTiSn7ZQ>
    <xmx:T0MXa9N5zMMRMV2cGcupzIN4pYv2K8GnbkhMC4UHKcYiAVPSyfXyMg>
    <xmx:T0MXa-L-yh5xNEwGCsbZ9e_e40g3lA9LgQ2rQvwIet_lNviUMpULONrb>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:37:48 -0500 (EST)
Date: Mon, 7 Dec 2026 15:37:47 -0800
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
Subject: Re: [PATCH v2 10/31] mm/khugepaged: don't wait for userfaultfd
Message-ID: <axdDLEyJ1-xAgukY@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-10-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-10-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:50:01PM +0100, David Hildenbrand (Arm) wrote:
> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse on a VMA
> registered for both MISSING and WP mode. The fault flags are
> FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
> TASK_UNINTERRUPTIBLE.
> 
> Consequently, khugepaged or the MADV_COLLAPSE caller can sleep forever,
> if user space never resolves the fault.
> 
> Let's fix it by rejecting anything non-present that is uffd related by
> checking pte_swp_uffd_any(), just like in collapse_scan_anon().
> 
> This has medium urgency, as unprivileged users can make khugepaged sleep
> forever.
> 
> Fixes: 2bad466cc9d9 ("mm/uffd: UFFD_FEATURE_WP_UNPOPULATED")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
