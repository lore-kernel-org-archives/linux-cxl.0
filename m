Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903640;
	b=2to7FKBvtJKEdvu3f33KlQu0uw1wLcX6Mktbp8xoeQ5ly2IMwz+ugb2oLF2yLmlwux1i
	 EFK4dUdh8Qq2gGfWaiNCcDrnmHX5gv83LugB+gfDcroll21hSo80u/vzOyL3RXj2RnbbV
	 e9iAVwvelNoDcKq5TqJvAWYtBWZ5Uaw5IzSAoBpEqnyWoJmy3LvCptbzeEnJaVcmIxzEV
	 bxpbyFIAovDcSOAqK9vaCoL+lFkKVJcKxHc8qfqt0zsHvwSrf4OVPFTilAcWNUM0GS/xf
	 taKDp4FDkKNd4C5EP68JdS3CiQBvkRAmJUNWlqiPk24t4CFVPz1A3IPd6VmuUoEtWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903640;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ASa4hXwah2U3ve23NKu+clxJGNTha7WA/+QCGuxq+tw=;
	b=mDGSf3+idXl1T2qVV1KOJR76umDctYMCv53NN4GEK0Y1GkW2Hl/++Y5BwZCieihUuVCc
	 yUy7xBopusW08m7E74GKDF+jzJig4osyOsnaH+o83VjE9et62DN+oT85i1a8/h+u01Mjm
	 rQiKB2Ov5WOunKLkHpeaXbobnnnrKd9EVPAOYwHgmJlpDrw1bwGE4srtVuZ7vxRJgrpjA
	 LZxIX44DoPsIGgSFs91mND02DXKhPo21VKqL1ZaHpZs+Iyh1KxVUtR8oqoMD4DGjBj8D+
	 lb++ORa23hJAAuMK4hT0ZJ1o09x0aGEs38uAu1EYD7vjDvbStCBFjtDIVNDF3Zz8WqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZrER0oi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C3D606A31D;
	Thu, 10 Dec 2026 11:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZrER0oi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71E51F00936;
	Thu, 10 Dec 2026 11:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903640;
	bh=ASa4hXwah2U3ve23NKu+clxJGNTha7WA/+QCGuxq+tw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oZrER0oiut+fm0E50TOBULBbXiAb7K1D6InfPsZQdVTqDVoBKJdRf9avKiIx0Zwon
	 ZXr6BvpAQpSRRTlY0aKuw2SKgkxB/haF9/M51uvuie8gpdiwV1mGbVwBrB5EKKidSU
	 jQFkVTypATNYFayW697hfAHCKmkVkL1kO+Q+KPbSAfQQ5glf2g59b7Fo5mhSXkzWCm
	 ZcZdNfkiH409jb5FXth7qLoJssX3UbfOvE3ZdIKe8kXH0/7GufySj5/1CKnCBkMhzB
	 w8izrQmAujNDwqTlNwRx1ZJ+fTBxpwkQ3KSMQYWO2GpzDqgBleOWOCP9QDpq/dzz6L
	 H8Z8RsCrZEeXA==
Date: Thu, 10 Dec 2026 13:53:52 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Avi Kivity <avi@scylladb.com>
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
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
Message-ID: <axqS0Bl-G4h1fyn9@kernel.org>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org>
 <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>

On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> On Thu, Dec 10, 2026 at 1:44 PM Mike Rapoport <rppt@kernel.org> wrote:
> >
> > Hi Avi,
> >
> > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > KHO requires a bunch of memory to be migrateable. This conflicts with
> > > applications that preallocate and mlock the majority of system memory;
> > > they may start, but any reserve they leave for the kernel will be
> > > shared with this reserved movable memory, and OOM will not be far away.
> > >
> > > Since distributions are moving to default KHO to enabled, add a way
> > > to back off without resorting to a lengthy system restart.
> >
> > They really shouldn't.
> > Which distros do that?
> 
> Ubuntu 26.04.

It feels more like a launchpad bug to file.

-- 
Sincerely yours,
Mike.
