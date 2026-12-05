Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443380;
	b=vfu6ADYV25/K1cogyi0pvniV0gSD1V8m02RQJplExOOE3VPDnvRCrB7JPhn0QS/S2pJ/
	 OcOmsgu0+n9/lPgxNrOzdxkqyjW0QZBqY7dVD5AAUsMjsQOwhZQUtt3bQEMOUnj8bDoi/
	 w0unUhMmQ/aaGBWxxPIShjn3uvX7BXhmER8lj1EFQELwDyrwXR5mWWife/epOfs22hsPS
	 oiwZisVX5Kj5jXQanepql9LUeNrK9ZbOjSYgeF0yPEymcM+PlKVyUd6LyDENnRA1fsiXr
	 T0B18dMpyhcQcNnw4P7j6ZN+hW/0p4HpDK69h/XAM8IaN9vhvWhA8udvJkiFOO5iWAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443380;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=qFTmB/O4JfwieSj9C/UKv2kA/GpoeZSfq+Zofp5D62I=;
	b=VJw7D6loPa78L9YDJ99Re+60YlobFbRto15Ws1hb9QzvtvPZau3ggfpJyDX+CDGHyrhK
	 TWThTPFWXY920x/dOCHt2ZHWAJYFc+oqPFi0dIBop4m9RyUXbhx7Z0SD+D93xxAF34OAd
	 /a3lH8FvCGlBhuVf+wN5+a4rT0GCjV1tLH2n4jVjd7Oe4cwXK7GZoBOhSbchCIufA0UH/
	 4ENlG2x5NshQ+RH70dDSlLkfWL3V1ZStcfp0bbARieODMKvr2Dg+8iVBLQ8HT+5NyT/mD
	 p5+XoOntBNgJdj4NQOEuoTymK5uKAT07LYZrSmOFhvVePROdumLfo7sfXyXo+uYEgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=JBsIGQYB;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FFC606A6A3;
	Sat,  5 Dec 2026 04:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FFC606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=JBsIGQYB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=qFTmB/O4JfwieSj9C/UKv2kA/GpoeZSfq+Zofp5D62I=; b=JBsIGQ
	YBdQWeKysy5SDL09At2FE+Ei3nlPGjkqYYj4ZHmp1dMYeQh2qATOyzXUzqCr0ubjSPUHjHhL67A9d
	kIz1rtTtOByk1Sa/niyY84B9S1rRI3X2OZQSzMAwB4GWMtebogYKj1Cw9dJW1xsYjhuWKayiMg4nF
	ZKzpMHRhq+MJp3zuRsGJnDnGqyvJO8tmsRdoeMWPvB/SQ8fEATbW9UdzoCPGlEU2j+5vzx9Vd8iGC
	TQd8wOlGUAJ4UN13WJfGgo3gwO25pIQoL7hxQKHJ6HLgsqqkVHllqNRH4WAPOvEvcDVIjOLq8I4CS
	iKrJWaHf7ccz0055ZDEx53leJJ0w==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZgxC-00000002faD-1mOK;
	Sat, 05 Dec 2026 04:00:54 +0000
Message-ID: <07bc3e1d6f96fe119ca943fcf497af8e051190f4.camel@surriel.com>
Subject: Re: [PATCH v2 27/31] mm/ksm: don't convert a shared anon folio into
 a KSM folio
From: Rik van Riel <riel@surriel.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins	
 <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew
 Morton	 <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter
 Xu	 <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau	
 <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, Davidlohr
 Bueso	 <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan
 <ziy@nvidia.com>,  "Liam R. Howlett"	 <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts	 <ryan.roberts@arm.com>, Dev Jain
 <dev.jain@arm.com>, Barry Song	 <baohua@kernel.org>, Lance Yang
 <lance.yang@linux.dev>, Usama Arif	 <usama.arif@linux.dev>, Lorenzo Stoakes
 <ljs@kernel.org>, Vlastimil Babka	 <vbabka@kernel.org>, Harry Yoo
 <harry@kernel.org>, Jann Horn <jannh@google.com>,  Yang Shi
 <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu
 <song@kernel.org>,  David Stevens <stevensd@chromium.org>, Kefeng Wang
 <wangkefeng.wang@huawei.com>, Alex Williamson	 <alex@shazbot.org>, Suren
 Baghdasaryan <surenb@google.com>, Dave Jiang	 <dave.jiang@intel.com>,
 Matthew Wilcox <willy@infradead.org>, Miaohe Lin	 <linmiaohe@huawei.com>,
 David Rientjes <rientjes@google.com>, Shakeel Butt	
 <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman
 <mgorman@suse.de>,  Jason Gunthorpe	 <jgg@ziepe.ca>, John Hubbard
 <jhubbard@nvidia.com>, Gerd Hoffmann	 <kraxel@redhat.com>, Vivek Kasireddy
 <vivek.kasireddy@intel.com>, Dave Airlie	 <airlied@redhat.com>, Matthew
 Brost <matthew.brost@intel.com>, Joshua Hahn	 <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price	 <gourry@gourry.net>, Ying
 Huang <ying.huang@linux.alibaba.com>, Alistair Popple	
 <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley	
 <James.Bottomley@HansenPartnership.com>, Felix Kuehling
 <Felix.Kuehling@amd.com>,  Alex Sierra <alex.sierra@amd.com>, Balbir Singh
 <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,  Qi Zheng
 <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, Yuanchu
 Xie	 <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He	
 <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, Muchun Song	
 <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim	
 <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, Christoph Lameter
 <cl@gentwo.org>,  Roman Gushchin <roman.gushchin@linux.dev>, Sebastian
 Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams	
 <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Alexei
 Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, Chengming Zhou
 <chengming.zhou@linux.dev>,  Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org,  Chris Mason <mason@kernel.org>
Date: Fri, 04 Dec 2026 23:00:54 -0500
In-Reply-To: <20261204-fixes_core_3-v2-27-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
	 <20261204-fixes_core_3-v2-27-9aad65727632@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 13:50 +0100, David Hildenbrand (Arm) wrote:
> So far we were under the assumption that only VM_MERGEABLE VMAs may
> contain KSM folios, because we unmerge when clearing VM_MERGEABLE,
> and
> KSM only merges within VM_MERGEABLE VMAs. Various infrastructure
> (e.g.,
> rmap walks) relies on related properties: for example that a KSM
> folio
> is always mapped at rmap_item->address, also in child processes.
>=20
> We ignored one scenario: turning a COW-shared folio into a KSM folio
> in
> one process will make all processes mapping it suddenly see a KSM
> folio, even if VM_MERGEABLE is not set for them.
>=20
> Consequently, rmap walks can miss such folio mappings, resulting in
> the KSM folio no longer being reclaimable or migratable.
>=20
> Worse, if such a process calls mremap() while the kernel is migrating
> a
> KSM folio, mremap() moves the migration entry that try_to_migrate()
> installed, and remove_migration_ptes() will not find it at its new
> address. Once migration frees the source folio, the moved PTE still
> holds a migration entry that refers to the freed, and possibly
> already
> reused, folio: the next access through that PTE will hang, or worse.
>=20
> Further, if ksmd scans the child, rmap walks will not even find the
> parent's VMA: the child's rmap_item references the child's anon_vma,
> which the parent's VMA is not linked into.
>=20
> Let's fix it all by refusing to convert a folio into a KSM folio if
> it
> might be shared with another mm.


> Fixes: 80e148226028 ("ksm: share anon page without allocating")
> Fixes: 5beb49305251 ("mm: change anon_vma linking to fix multi-
> process server scalability issue")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Safe from simultaneous fork because dup_mm() takes
the mmap_lock for write, while ksmd takes the mmap_lock
for read.

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.
