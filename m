Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938293;
	b=tKgCALrc9E6UG/w/dzUXS1tf1e51Fxda0iCj1GlRc0G52KGDq0TG2KkJjLwfKaP6Yfux
	 RTZfB1kfbCmQqLlm6SCqWUirPv43zjPsjzLbx0ySPinbEe5u1bihOQTWrIifefEdyvSGu
	 Xbo8ApcC/t3tbD0ImaG8ISZ43XunWEd9ME9EA4DpRmZK/5N4rmz5YARX3A7al/1OUwe2Y
	 fTZS0ZPXAXfjj3ap+qRGgsycsq6jSYXiWMwBU1kdInQbrC6OUFS4kjQmr9G4cpDBpe6zI
	 vxXkTIFIUtjL1zu5gTiOOluergaNHHjiYf5urVHDclozrUeNCWQlB4W+hIPpZUILmdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938293;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5frenXk5ScRh9nizYiriStF6qu4cIaugV+0NA+8cVoQ=;
	b=ukG6eBswXyzjcrI+vgCS4M+W2e7Vr+ffrz4ZqCes/D+8cnX5UGBHVS8/0N7r/Nunx3Qs
	 lgKZvpMLbpd62Wj3QqBkq1ReqJ3nvCSSGXIY2Bf3NdD7BslZ9oLmBKQRFhyiU70Idby5q
	 LvFDgt004qEuWyzWSH/JGipZPfL0ywzDPPeyq6z14KgpPfYWFgJg5vClSp8/RJt5aJbo0
	 B8+zAl29UTLzN+08e5V6jS3DewGbaSdMQzFSb8QQh52AvUeX32yC4bvOUnTZckDQcou3g
	 m3RBtl7/Kg9Il23vdR4E+am3y/36YZcKycVSH8ELFMNCebKBiaRRM/S3nGzDuTsceqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NazeRfmM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B55606A31A;
	Thu, 10 Dec 2026 21:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NazeRfmM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A291F0092B;
	Thu, 10 Dec 2026 21:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938292;
	bh=5frenXk5ScRh9nizYiriStF6qu4cIaugV+0NA+8cVoQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NazeRfmMLHRg1l4OPJiPLJKbkm+t+xOT0eL3vhaO2SQTsY16fHR7cAzZn99I5kw3K
	 BSk5eHsFu7nT8nyjrbkLAzU+3Vv5gFuhcTVLNhBnUsPhMmqpRY/DWS2Nge3XHtm7zX
	 vObGsjt383Jdv5frkn3xypa2ST2iafVMGuIc6SGmResb/JirdaBpLHs1uk8OG2Vh3o
	 ikYGwbDqJx01lP+wRVLkiIYGJgluFpr8FpFt2BuuF9VkeUS3cjuyEBOrkqMbxJXSe4
	 rqVxQGy2djyDqROxRnpdkU/Dr46a4Fj0+KXgjSNOrbWGFJby3/nMm/RHU3CPD+zxgR
	 pzzAPRUPLPLQg==
Message-ID: <77c72cb4-dac7-4b3b-b346-cca1563ac94c@kernel.org>
Date: Thu, 10 Dec 2026 22:31:27 +0100
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: only set the refcount after fully preparing pages
Content-Language: en-US
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>,
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 21:20, David Hildenbrand (Arm) wrote:
> Hi,
> 
> the issue in #2 was reported by AI, but I concluded that we should do
> this properly and always initialize the (compound) page / folio before
> setting the refcount to 1 and allowing for speculative references.
> 
> Patches #3 and #4 are consistency cleanups, not fixes.
> 
> This should likely go through page_alloc.git.
> 
> I am not touching kho_init_folio(), which also sets the refcount before
> prep_compound_page() (but the refcount is likely already 1 from
> memblock), and callers that call page_rmappable_folio() after
> set_page_refcounted() (nothing relevant should care about that flag for
> now).
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Chris Mason (1):
>       mm/compaction: call set_page_refcounted() after preparing the new page
> 
> David Hildenbrand (Arm) (3):
>       mm: use release semantics in set_page_refcounted()
>       mm/page_alloc: call set_page_refcounted() after preparing the split pages
>       mm/memremap: call set_page_refcounted() after preparing the new page
> 
>  mm/compaction.c | 2 +-
>  mm/internal.h   | 9 ++++++---
>  mm/memremap.c   | 4 ++--
>  mm/page_alloc.c | 3 +--
>  4 files changed, 10 insertions(+), 8 deletions(-)

Applied to page_alloc/for-7.5/refcount-release and merged to for-next, thanks!

> ---
> base-commit: 19eb226df2a55785b9234d086fc69673fe31e671
> change-id: 20261208-set_page_refcounted-1d37f721510b
> 
> Best regards,
> --  
> David Hildenbrand (Arm) <david@kernel.org>
> 

