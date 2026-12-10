Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903089;
	b=ba9/yu2+pijKMrVkV5xiGloojekEt4HVhivEpU1Qg7L/SqpoBPqNawndgzDMhgMsk7sG
	 TDO81HFL0V/RLETWt2xTtWKIbEREPR8xsQyzEMepM1jb2zYkOHNvtN+BzIevrt6tQd+aG
	 MJP4xajhU4I1qwtJ3DOfPdr/quc9GT9OMne68eeFJ7TLHO6xC4yEpD+16M/QDcvKgGJwS
	 aOblD7zE5vf5JBby/yCV75vK8KvulSrZs3hWTt2GZXbYKOlQuGSUo8ji7w9te7ZWJaGLJ
	 1HZvAQUWMpqHfC6c2l5TlcUNQfFgwOLiLh6PLR8SSfnaVT74DfcoK2UckG3tJ2sEpzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YgbWc6gJY1IwgD78nPkpcYgnCD51CWHUKYUze8XiCqw=;
	b=WVGWNF7Mqn8RpBRggLzJkJCLJLflXn6gKoRWWNM6cBXBjFXvKhedzzkFDT/T7WIeegwB
	 W72FIh8YRTIctXo8HBOulaj+XHeuZqu/yB2hHAioT6KExKn8rZVkcEjUG5KBA2h1Nqa0E
	 RiTfdXm/ytOhFDalsB0Py2UwB8WBdWAA9ybpNXGeUgPchAPKtmZZfx/sLnJ+fLnePVGMv
	 +J9Uwy3eHR4z/Ib7oH7A82XKzOy635UOOWyeQUNSultZaK0olYP38FGpwBmeKC2g1fOxP
	 HS0aeD3FC9dq6HlXG9urdy6hegMQ/ZwkGwNnF7U88N8QTuf+4RxdVViE5yrhlFYavvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnEZNnmU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE95606A31A;
	Thu, 10 Dec 2026 11:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnEZNnmU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F501F00936;
	Thu, 10 Dec 2026 11:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903089;
	bh=YgbWc6gJY1IwgD78nPkpcYgnCD51CWHUKYUze8XiCqw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cnEZNnmUjfKHoY+270JYHTtO9TEyP7GCrB0pMeu+7ky6d/XOiSyO3taNKyEij9SbR
	 45Zs0G4P42qTalhf5NkQc9HBN8YsxYcnQWV90U87it13FWC2RgGY+4geFOb/l+mMre
	 8kvz5SMhgxwY8z03RR7R/7Ol+AOTljtWzTaq7qDLfL33nhlMD6J2IM6PArg5dn+DCG
	 bfNjHclctnJINQbjtYd9+M9NVg2wzaey1R+a71BuOLXGux50kSIWfG/zyZU+qCQhaV
	 4xqI9+ODxphbk4p7hiYtA0/yjBD/3AdPI9xd/422/HZaTyWfzMYBtc5oZCrG7Fp4Ll
	 JrTowoNPVyppA==
Date: Thu, 10 Dec 2026 13:44:38 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Avi Kivity <avi@lists.scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
Message-ID: <axqQpqETfz0db_qO@kernel.org>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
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
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>

Hi Avi,

On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> KHO requires a bunch of memory to be migrateable. This conflicts with
> applications that preallocate and mlock the majority of system memory;
> they may start, but any reserve they leave for the kernel will be
> shared with this reserved movable memory, and OOM will not be far away.
> 
> Since distributions are moving to default KHO to enabled, add a way
> to back off without resorting to a lengthy system restart.

They really shouldn't. 
Which distros do that?
 
> Best regards,
> -- 
> Avi Kivity <avi@scylladb.com>

-- 
Sincerely yours,
Mike.
