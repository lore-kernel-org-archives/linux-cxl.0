Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544979;
	b=XKFTOdlJRbDguOvqZIM7TNht0amTT1CHTGBavlQbNwlpRgqs9wkjxCREkv4iL1I6uuYq
	 4uAx++JantciMpbC9vUPNoZJbT8MLjZX3Gj7suJ6FvNi3qiIJE6eRVeBpC2W0UX1MdR/Y
	 0N3dz3GM7XvtcdcqmlQRhSmqg6SThcF6VILIbEKawvcAYxU/FEUMllgFv4L4Q+xARxn5T
	 Nybtuj5Qk+Oi9zEajMYMNXA0sPLbTMgiiXDBUl67oUBHING81EZqhvZ7/pHt7zwsqTWzC
	 F304J1Y5mG5rNbNAtqk1DpxfeihG/wKQdDdiy+OiPoPg6sEJ9ITFKck99G2sq8vUNHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544979;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aCv0WnnTPt7I89XHIX8JTOk3TgPJrAnOFPdIUvaxmGc=;
	b=4Sd5sSPlTFAnduGdd9LkNnvjspq0IbHtvogMsHTb5ijqcu1hz3CR8kKnrdEDW3JgACwC
	 HW8knzJbAdqMR9jH9X0NW/Ma/HHVCTbeIeyvoF1PaKSNEsJ/eQu22L9Cnc/miNVhwa2pF
	 1pu4ucA77wXFyol4zvxueR1kzpUupRYRGgbtQCI01abSiBBhQ4+ZNFLNJxsCEFgLcp4Yv
	 XPPHopX5Fgt6DAEZW0LcEvhXg0l3qbTCfRIb2gI1LNaPUkSf1z/BqUw0eyqGSPh7Q7h83
	 tQBMqcBiOzxqGVhrgwFFj3K1FIKbCVdeyVT40jB3FxJrH0YghAxk7jG7fM96mnXdXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zvVoqhMJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32CF606A31D;
	Thu, 17 Dec 2026 22:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zvVoqhMJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FC911F000DA;
	Thu, 17 Dec 2026 22:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797544979;
	bh=aCv0WnnTPt7I89XHIX8JTOk3TgPJrAnOFPdIUvaxmGc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=zvVoqhMJfSXlW287gg8yr/9DWGl1FLgsIYqL6g1zoK7DG4CVbQd3VEUA1/TTcp9d9
	 TyxmQMmSTfuOqyJPZcU6yC+HbkdqsLT0vkx5YFvDreKBNhtpF0Xg9oHCPtIW9tHlDq
	 deaMufFyTyHFjpxPteVcxR+aU1KONEs1VFHmAMGs=
Date: Thu, 17 Dec 2026 14:02:56 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Balbir Singh <balbirs@nvidia.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>, Joshua Hahn
 <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, Gregory Price
 <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, Alistair
 Popple <apopple@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin
 <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador
 <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, Andrey Ryabinin
 <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, Peter Xu
 <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, Chengming Zhou
 <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, Jason
 Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Saurabh
 Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, Naman
 Jain <namjain@linux.microsoft.com>, Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev
 Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang
 <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau
 <kas@kernel.org>, Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Jens Axboe
 <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, Mel
 Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, Kemeng Shi
 <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko
 <sashiko-bot@kernel.org>, stable@vger.kernel.org, Chris Mason
 <mason@kernel.org>
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
Message-Id: <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
In-Reply-To: <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
	<20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
	<62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:

> > Performance: no change beyond noise (within about 3%) in 24 of the 25
> > measurements.  GUP-fast over a packet ring, whose folios have no
> > mapping and so hit the check added by [11/28], took about 405 us per
> > 512 pages with the series against 190 or 370 us without (bimodal
> > without it, cause unknown).

This slowdown was bogus btw.  CPU frequency changes messed with the test.

> 
> Andrew,
> 
> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
> changes and other tests into a permanent fixture, do we need a new security test
> suite for mm or should we get a new updated skill?

Sorry, I'm just not understanding what you're proposing here :(
