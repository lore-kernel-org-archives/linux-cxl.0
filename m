Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905120;
	b=Fp0JERoEmvTmnQpznAGy/dLQMqogG3V2FOJN/aGaqO0Moo7Ltd8Nm9Et9ZCJkuSrLx7A
	 /oOxBM6skkPvS2t3dNBhriib5e2lICCOR77usnxF76SCaJwA7wk3srg0dhuviVFVTOMzu
	 0E8IT4schsiv0eZbNXbSc0lPPpJJ1/YZ4yoII9+qqV5oUm7MLxEUy0nHyUKtcnlshUTmb
	 y6afBBAyZCLHQmrrMRJIV20udJxRhSxOI3xug5ruHah1Aofs7aJV3znbQl1OY3n6MfJXC
	 LhExsa0d1VJTYzYsXeD4LBbNXjyf9pS4oRlHaIH/5/a2ZMFLUO8WW7c/QLcTSE0dx/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905120;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WKg3d4ouNXoSG6CnmOo4XTdbXQ0xhnmnNsfK0/a8MWU=;
	b=Oj2nRV+UQZ87bFkyNdRutqHPEJT6ARcbINyveGPPK1RnxhCsF6FgrGjjW/0AM0Yd+1RM
	 /u8kreGFFfX/nkV/s2OBdgIPR2Aosyi2zxd8eh47FJjwPSKfDCR7awhydRuyBu5egxosR
	 QSUNrzXqsN8vbYbxoMLgbc7XVfAP4RvyrrFIq610nHeY5aFhZ8LEmYyH9g7COyAOtkYrP
	 qm5Cjdi+Ew1Uug7HDNBgAPfdckeXt5OZv381O6Sw83ui93Y86Ia8EdR+MFpc1puzQZKVJ
	 yRA3pSlwV1XqF4XzcsSPMb4enUWcXqGak6Ydw32vp72O72nJl67z7rvYx37Lrm1jAkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JhuQpcR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1238606A31A;
	Thu, 10 Dec 2026 12:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhuQpcR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7981F0092B;
	Thu, 10 Dec 2026 12:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905119;
	bh=WKg3d4ouNXoSG6CnmOo4XTdbXQ0xhnmnNsfK0/a8MWU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JhuQpcR/gmrAO74Pumo/Qg7la3P/qYTo8FuUfTGr6iTkDIBDtyE7MHGLB6W8NuaaQ
	 e65bVpHzVE4S8EgMtmvpVexpA81vSzaSH7acVwU/u+UOWU4tyME3nSHX0zjp1IEZZi
	 XiWgpzVPVJ7Bz+84c7p/OX5w/b1mGUFuP4NsytnrY8w7PIKumUwQQAT/k5uBwCLZEB
	 hfZfPClIJvkFo+yHZnDWsPWBYfbUJdscgJv9kPLLO4wh7Wjv1iWReRD04azpAShYlE
	 MJrlrnmiQDvWgUdbu7XvZKyZBLo69GellREaRKC4Q9Vr9geqDiov1vrY0Qgdkpg2fT
	 KOHHavU6XX5DA==
Date: Thu, 10 Dec 2026 14:18:28 +0200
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
Message-ID: <axqYlGgYaYvfDaqc@kernel.org>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org>
 <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org>
 <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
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
In-Reply-To: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>

On Thu, Dec 10, 2026 at 01:56:11PM +0200, Avi Kivity wrote:
> On Thu, Dec 10, 2026 at 1:54 PM Mike Rapoport <rppt@kernel.org> wrote:
> >
> > On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > > On Thu, Dec 10, 2026 at 1:44 PM Mike Rapoport <rppt@kernel.org> wrote:
> > > >
> > > > Hi Avi,
> > > >
> > > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > > KHO requires a bunch of memory to be migrateable. This conflicts with
> > > > > applications that preallocate and mlock the majority of system memory;
> > > > > they may start, but any reserve they leave for the kernel will be
> > > > > shared with this reserved movable memory, and OOM will not be far away.
> > > > >
> > > > > Since distributions are moving to default KHO to enabled, add a way
> > > > > to back off without resorting to a lengthy system restart.
> > > >
> > > > They really shouldn't.
> > > > Which distros do that?
> > >
> > > Ubuntu 26.04.
> >
> > It feels more like a launchpad bug to file.
> 
> Here I can get my patches rejected as too ugly. That's a much better
> experience than launchpad where I just get ignored.

I remember they actually resolved a few issues I opened there. Took them a
while though.

Like David said, we don't want to add kludges in core-mm solely for KHO, so
the best I can offer is kho=off on the command line :)

And the docs update:

https://lore.kernel.org/all/20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org

I'm going to merge Really Soon.

-- 
Sincerely yours,
Mike.
