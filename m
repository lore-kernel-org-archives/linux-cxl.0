Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746545;
	b=0oJ+RSdEeVizDb30/Hl6gSOrK+q/N1guXcfEMlnTEkw3xJFVAn47DwtG3PtYv9JCCtfV
	 upX6Qy3WqrTfaooXniJXjzd7Ns0pwprqFNrYNg9kc038fCrud3YMLa8rn+RnU+eUr/fu3
	 Pr6sWIpYl5kRRUMYjFmhd2jl9cDZ90Ha8wytziI1dWXLWF0AAwSN2Yfvz7d+eIXLsiehX
	 3/dZD7Bd2QeLrasUoylS8aMaG+AOpEk8rLas78jG/YMjGhFy6t+tAkY6jFVfzSO1x10EX
	 sU2V18ZAvWLssKVSo0TAhr05QgbA9k4Nk2DBKvK2kApwCtw+vFTtsSHtZPaVc9jFZKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SU4yBuhaDGs3Dx2sWHsBhdqJ4LzOmNY/4x2pC2SmQDw=;
	b=j35XlunhRxiuGJmgchwkSNanNOA2PVopA+3PMUSWanBi1w1nFE+A7rnXYmzwoSZxfhya
	 jq7tm6pOV88n5LYZdUVQDNBbTML0iCNj4hFh708MnZ69wgagCdFQg5eQoUB2tB3n+71ME
	 fHiXwFagzFIHgIEEC2N732Hhzjg4uDJnChOlyvr1lpirV0w25MwuEFd/1IWlmJXCwy6if
	 5bT+JAkoM7bjyVHty5WxG6ljWZ2cIS+NztKlgV+HJBLRQsIu7DpmSN+Aj9Zqv6XfNk4Dm
	 QJATYAVIplIcctZZ5t16MqbmPh3B+qj5IUvPnbDPVdSMXut7JasVpvf56DbW31/kbXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qkc3eDNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151CE606A31F
	for <linux-cxl@vger.kernel.org>; Thu, 31 Dec 2026 19:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qkc3eDNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A13C1F000C4;
	Thu, 31 Dec 2026 19:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746544;
	bh=SU4yBuhaDGs3Dx2sWHsBhdqJ4LzOmNY/4x2pC2SmQDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qkc3eDNMnysU8uSzVJZKbHHxatS/fJXg/3yr78QoBegyNMB74A/5gUOwePfy/P5eM
	 NjrEHewUXvJ5ekGLIX+CRYof4w7ZgvSjBltZptFPjmrX8oFbt3Hqp4ev2wDOkm1s0V
	 G3dAmZgBVWyatYY1wqkEj0wiOrGTBvPx8NwIuwta163zCjq1TTxJ8F3JtgIbtYbANM
	 9APv1xQKWgLOZReW5Dn/y8Pn+XWxHIDkjdB/O86Wg+/2wkO1aFt/M7X1zhOukv0Xlu
	 O02VKV96a0/9G9mHud3NHfXbrH0EM0a8WkqSmu5P/hZi2bDJ/cBUM4Y18Oy4htGbPv
	 1+A1sFsvFZs0A==
Message-ID: <sashiko-outbox-294189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/39] mm/page_alloc: don't export
 __alloc_frozen_pages_noprof() to modules
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWlrZSBSYXBvcG9ydCAoTWljcm9zb2Z0KQ==?= <rppt@kernel.org>, "Alexander
 Potapenko" <glider@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Jan Kara" <jack@suse.cz>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Lorenzo Stoakes" <ljs@kernel.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Vlastimil
 Babka" <vbabka@kernel.org>
Cc: "Alistair Popple" <apopple@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Dmitry Vyukov" <dvyukov@google.com>, "Hao
 Li" <hao.li@linux.dev>, "John Hubbard" <jhubbard@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Marco Elver" <elver@google.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Muchun Song" <muchun.song@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Zi
 Yan" <ziy@nvidia.com>, "Christoph Hellwig" <hch@lst.de>, kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261230-mm-drop-unused-exports-v1-1-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
 <20261230-mm-drop-unused-exports-v1-1-2b0dde337b57@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 19:49:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/page_alloc: commit log wrongly states __alloc_pages_noprof()
  is exported
--

commit 3d829eae5de5d28d42d9a0c93be00003913ce655
Author: Mike Rapoport (Microsoft) <rppt@kernel.org>

mm/page_alloc: don't export __alloc_frozen_pages_noprof() to modules

This commit removes EXPORT_SYMBOL(__alloc_frozen_pages_noprof) from
mm/page_alloc.c.

> Modules use the exported __alloc_pages_noprof() wrapper.

[Severity: Low]
Is this accurate?  __alloc_pages_noprof() is not exported either and is
only declared in the internal mm/page_alloc.h header.  Modules instead
use public exported wrappers such as alloc_pages_node_noprof(),
alloc_pages_noprof(), and __folio_alloc_noprof().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mm-drop-un=
used-exports-v1-0-2b0dde337b57@kernel.org?part=3D1
