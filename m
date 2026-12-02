Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218306;
	b=DHOadA2t9YSFHEAPVztbW9lliICWIkG2Vi1yG5Tek1cF8u/Z7lbnlkhL2ph5qU6SEwA1
	 R4WC+sPfbbeJAx439TX2F91HYU8CZSSsDC+ijewH6732gWZMRJwoTWE+tpfWQ1dvWWHvA
	 0DzJ+c0jkQoB6XkU8Y9Jeac+VBcpLEHnksKve1taWk4Gi6jilJDui/p/VLjF9JewP0dft
	 ZcQjir/xCwzgbjwINU6YNfjsinXrQE5bBCYqhTR7F/WOnrOQQfvWI3tGGJr5++fJR/yKd
	 H/CMuEBrL8RueC3YUYMcCSayVTfzrMDzVKTEfxopJZnD44CMbssqQ6URS/A+yvE3Rhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218306;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4d7tewAAe/LQjBb3eDa5F8IKd8qUwpQKpnYKSO6ZvbA=;
	b=LpeF9munt36EvwB4lRilp61m4+OW/SkZCw4SIoU3giShtmTa4lb22f0hpEO0HilD38DE
	 cTcgxewZ3jxI6Bypj599KtZKFAX2wPpv11YtZQSLoBpUG7ADwezLbH/dYskWFNQ9tZ5MJ
	 qzjdu8uH9hq2rCKxe/AOVjTLc1zRqr8LdkzSoV/xerdKKhtmbCmGvJLBQT5xhPLG6oKWZ
	 SXM2cd7ybPdZW5wn9t1R/HAd7vTHtVfEw0u9EEuCwgcAN0otznuWtxZZt+nA4krz2P8BM
	 rYPMfh0GVYZPUHvySoaoTnVrjEYphCCnumWtQuDCC+PX/aZ0D4wQsuSs+knNFUoGDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1J4VV6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4F3606A31A;
	Wed,  2 Dec 2026 13:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1J4VV6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A5C1F00919;
	Wed,  2 Dec 2026 13:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218305;
	bh=4d7tewAAe/LQjBb3eDa5F8IKd8qUwpQKpnYKSO6ZvbA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o1J4VV6OoOiYa4SNy/NKHG4rOX4jYznfRM2u9YRE9faTomvZUkjtYQnNisnrI2PBk
	 usGRe1OGdZoKIzt38BM6IwODLPG+ABmzYbtmTHC7Um5TusddtM18/dmMy64HPbUBbg
	 zcxLfp7iA5AjM/zNAPHZyp5a+Kd7jEw47MR9v0ZAD4fr6h7lw9SW+vXYFgC9XMlaiP
	 DNJ4UjBNDZI/7Mt7gkoUDg2wQj3U8BIqRcu6sgpZ66julcP4uovSp0hQjklFDUkadA
	 Cejm2z1NLPOpDRTULwfwe0OBnJ8CJnnUxZka8FpteabFXL4NhZcCAdYUqHqcu6pUru
	 Ff61F1IfCRalg==
Date: Wed, 2 Dec 2026 14:31:26 +0100
From: Christian Brauner <brauner@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>, 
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
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	SJ Park <sj@kernel.org>, stable@vger.kernel.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 06/32] mm/shmem: seal the size of SysV and shared anon
 files
Message-ID: <20261202-demotiviert-zugunsten-lehrstellen-2e48f254f079@brauner>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>

On Sun, Nov 29, 2026 at 11:06:37AM +0100, David Hildenbrand (Arm) wrote:
> Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

Acked-by: Christian Brauner <brauner@kernel.org>
