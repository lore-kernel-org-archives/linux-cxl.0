Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026982;
	b=Rv1xKXwnSlQ9tOgYwEFlWlbOGWO7ai3+kSIIIlYe+JJsj53Qg3QjVSpNJd1dwG1Bakxc
	 OIx9Bccbsz9RnoGC/qO7wf3EAyEM+B3/JJoUxuzUE7y2baXrHSn5o+Nyf0JGqEv4gFgRg
	 he1x+od4sd9BYXEhm23xGKUoew9sUiP8dVP8JvRjOgY8ivGQGl+wSd90himJSCjjttmyu
	 JjDh0GBtcpAQm0g2FLT0WNxm+zHirEcJd3LoMYOyqpCbD1eJ5lGFz1NpK1ZT1L3rbpc+J
	 eKoONpJIyV7GEnJ8qItEU2u3dTZWjH648VAn9mMAWbSn0uvoGKVMFBJhbh9ptK6wKAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026982;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wApa8h75ZYW9jfJqvvAG7YV6XAQ5tzCcsnYkFpj1Egc=;
	b=AhJ/igIZIs69A8RQZ9Gni/KYSFapU8pGNOQFpQvz8XJNqPZrm/EEaxbhdaLXHf2gTYop
	 IskoeMkwq0H4ssvr8Q8FH1EbdgmI/Oe5SCOD1mi6FVp9+VwIc4sjk0m8kQDPOdyTgNg9+
	 AAW5XhxF3GOtLEJVaJBFvKJz/0For+NHwV0EwLB0OqwjXCZyHmp4o794Pb6LgJyxTsu6d
	 L2VsWUkocmQ145Ua5GJ5C9z8YxyQgKA7qAm/tBpP3eBFVr8R3qZFQs0lx+BhvvvDUdSlv
	 BzgAIgnmTPljMm2lUgJkinznsYoU+wMKP2Rzlwru+D7hJR4uU15ENjTa2xMD4kvam9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aD5G77co;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB888606A31A;
	Fri, 11 Dec 2026 22:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aD5G77co
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051841F01562;
	Fri, 11 Dec 2026 22:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026982;
	bh=wApa8h75ZYW9jfJqvvAG7YV6XAQ5tzCcsnYkFpj1Egc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aD5G77coODSh8v4A/yI2nB+P/Bedgi+6F30u+V/OavuHcljvaQf6Mp3yj3KCAO7bn
	 l2fGnKMXUy6lE+cBBsD1CUmJJxD3CuZzfQ2rdbJhHeTMJBAl1Ve1GT9KxZcPiBekH7
	 pJchh7lPvXYsfE5Il7R/Q40sAPoWQkFHc21Dukbe+ODDOEBUbaBXMQP85daFfoUyAQ
	 EfPt0/+uPgVR3ZUsn2B6iEVsbA5wYov0L3t7/QqENRjUIa16H5NMnKmGA3heExboqP
	 2qF0fO3K/uTFF1ubN5MaJ+DsF/rTePd4GQPW6B10HSFKM/3HToEgxgcbEDJoxV4uuq
	 Blnmj5aS5kskw==
Date: Fri, 11 Dec 2026 22:09:40 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Mike Rapoport <rppt@kernel.org>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, Wu Fengguang <fengguang.wu@intel.com>, 
	Haicheng Li <haicheng.li@linux.intel.com>, Andi Kleen <andi.kleen@intel.com>, 
	Christoph Lameter <cl@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/page_alloc: handle zone pageset allocation failure
Message-ID: <axxz5WzUCQhhF2Hf@kernel.org>
References: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
 <20261211-pgalloc-ai-hotfixes-pt2-v1-2-37c5a6be380c@kernel.org>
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
In-Reply-To: <20261211-pgalloc-ai-hotfixes-pt2-v1-2-37c5a6be380c@kernel.org>

On Fri, Dec 11, 2026 at 06:42:03PM +0100, Vlastimil Babka (SUSE) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Onlining the first memory of a zone can dereference a NULL percpu
> pointer if the onlining task gets a fatal signal.
> 
> setup_zone_pageset() stores the results of its two alloc_percpu() calls
> in the zone and initializes both for each possible CPU without checking
> either. They can be NULL: pcpu_alloc_noprof() gives up when a fatal
> signal interrupts its wait for pcpu_alloc_mutex. And
> setup_zone_pageset() returns void, so online_pages() has no way to fail
> the online.
> 
> The fix used here is to fail the online if either allocation fails. The
> zone stays on the boot pagesets, so a later online tries again. At boot
> the failure is a panic.
> 
> Auto-onlining ignores the error, so the block stays offline.
> 
> Fixes: 1f522509c77a ("mem-hotplug: avoid multiple zones sharing same boot strapping boot_pageset")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
