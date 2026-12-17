Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513618;
	b=g3G0ycLkJmjaUK+b8a1gSz1YVxEGOfKY50EcqjL0k49i9nm/E16nNWhqsmVAbZe4iKSS
	 aBdbjVdf00tITuexXt3nF0a65AzRqp6CtTkhcSy1gPFu6KVWQgY5G+FyucbzEgVnC9yIJ
	 LhVYShL3VTms1gA0zr5nspMA9j++mid8EOVMhQGCjXTXvWM9wT8MRSxfEZwC8iH/JFfe4
	 SEyJUBXGRyfGYWwlmm+RYUbyCE5JGx6BDNL/EkOLcDCRenrM26g7FOUBdkTDSCXL0I94k
	 exkxSm15zEw4BrrOy+0+49pJp+1whw3njw8eByrLEdiMQeHijTxs10o9QbFGpvGRIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513618;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tqhZvrvtUKv14olFtynrlktrSNRoKmHGTnQSYBvwV2c=;
	b=4SPt2qIRf/c35euh2yAw/+hM5tMpD766BeTynFfgRqfAn9oVtGiAtaKzMnqGpZW49go3
	 zMCBdbNbvbZJyoctpcVrcZzmg13rsB6fmzO+BPF9oZ+aBuEL9Sv2iet7dk94JmTBVGz/t
	 XZeBeYuYhCHq4FnStNaI1Trl1LVbgB7q7mc/WLlV9ozx3UFimqlpvsyuSN6yrKXLZ9BUS
	 OC6EZlkPD7Uqb+wB2xHtPbO2/3am0ngb0gRbgYLIheDQjHMaFIZmOpXgP7cG56UfbXD+v
	 Dim7jEqsMeXbA+iL0Oa/f2aqgsz1i2uE8+gtomnSVjrKYXjxSHPTZpSdXtIlaebgenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxe2AGJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5FA606A31D;
	Thu, 17 Dec 2026 13:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxe2AGJh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2377B1F00936;
	Thu, 17 Dec 2026 13:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513618;
	bh=tqhZvrvtUKv14olFtynrlktrSNRoKmHGTnQSYBvwV2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pxe2AGJhgNxBB6TyEUlgx2J/HVUTnBZHJ3TzVrOgwDLVcWp47zNkEsQQd+HbJVv6Y
	 vA2+fExjXYaZi1FLAPPxpR6NnfQPYYboLisX4ShRqAOVJQkZqDM1l11xH22xdGshRU
	 axCZC2Pq2G72WgH1s0J9Nb74PRhrsqVui01m24s46adwTBtoHAz5MofY8WEQXAqn3/
	 4HVpGFV6WPbFHp0uzbM0JLCn988KxHgmP5WwYa9v2honlCCYuSfZEcpAdT2OKuuJTB
	 dUlmB9HhG0R/WFBpnmI+NhS6UcqAzSxgXw7cicFrF2THR6O9Er4vTgmkOmLC3iNut6
	 1/ZpeQiefFpHg==
Date: Thu, 17 Dec 2026 14:20:01 +0100
From: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
	Xiaokai Ran <ran.xiaokai@zte.com.cn>,
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>,
	Dave Jiang <dave.jiang@intel.com>,
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
	Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 23/28] mm/memory_hotplug: abort offlining when the system
 goes down
Message-ID: <ayPhgfA-L8239Hwr@localhost.localdomain>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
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
In-Reply-To: <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>

On Wed, Dec 16, 2026 at 09:03:23PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> offline_pages() runs under the device lock of the memory block, and can
> take an unbounded time trying to migrate pages, until a signal arrives.
> A concurrent reboot, power-off, halt or kexec can therefore hang waiting
> for that device lock in device_shutdown().
> 
> Offlining triggered by user space is usually not affected, as user space
> gets killed first, and virtio-mem is not affected either, as it
> fake-offlines all memory before offlining it. However, ACPI eject and
> pseries DLPAR hotplug events offline memory from kernel workers, which
> are not killed.
> 
> Let's fix it by just aborting offline_pages() when we detect a system
> shutdown.
> 
> This has low urgency, as we haven't hit it in practice yet. No need to
> CC stable.
> 
> Fixes: ecde0f3e7f9e ("mm, memory_hotplug: remove timeout from __offline_memory")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>

 

-- 
Oscar Salvador
SUSE Labs
