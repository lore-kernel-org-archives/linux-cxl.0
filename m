Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440571;
	b=HSd3mbJHUSmnPUlLYGFvozLhVsdfzPgp/pYxrO9RIHDBNrul0sbcwoJuziikkiFz903h
	 VqmlvXpOMDePkdNlw2Y/uqaYj3xnl1ge5CzDEAP5jgIseoOOAufDN1IYYLYjjG6Wz7YKO
	 UUIuv4k7b0QgRm+w7f3EiIlchtKcpJOwOBP0tO7ZTU9bvNpFlCaji10ESl75tANrEguVU
	 X8kXomxzQLWXIQR6Er+R979dwPKRckAURdupEgBOCjb05CytsG+ggF4jqTUAqcklHDJDy
	 RTrYwyn1kOlpUjD9v/UUgfsHWkxDmdOy0+WkiYF6u+LVP3REwxs+UxmJ09QIkQ+jScg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440571;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jlNyttdwZ9CQ9DydSKZJoUNAenTA7mAQoTe3sfFFCPI=;
	b=EgrY6KxpYpseOcQ8bovNTBp3A5tF2XcKYnd2+EVFfpaAWeRE7MMb7RMiYJoIfAT9TlAf
	 iwPp8Qppa8hnZDwAASOhz/Q+BoGCMq+MQw3iXkBf1J8svMr8XyacUGWq/QKQh/m6OV/nK
	 UHGJoWf2Ne/lwiBVnc/qQV+AZOoMHiMO+JBQ25OMg2V5u++OhEub1RsP77X/GkR+DzKGG
	 cXFa/l9ul2s8zcelCQ95poUEIA6e92dFhKwOBnXtVYLAbKRPAWhJmyLYhg4JcJKhUckaN
	 Dt+36L9nvRoNpL+ogLGw3fCKAzS+mAWNAPt6pW1d/7fu7inPsWldglvkDy1WKEtEA1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=c1362pbg;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E5E606A322;
	Sat,  5 Dec 2026 03:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=c1362pbg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=jlNyttdwZ9CQ9DydSKZJoUNAenTA7mAQoTe3sfFFCPI=; b=c1362p
	bg8Wr3wQvUg0aLwvYk2ZcbhlIMTF6Zgo4tQVuMBl1vaBRkcBLUX/YkwC17Ygqr02AJkfmxvzgE2aH
	/JadwGHVZfbkXVL4PuQJFm1uOkiJ38E+ZmGd+NgnqaQMnPM5n1XJ1ijTLBRq0gYQQgpbaoMa1/SrV
	iuWRCcOi1n3XeEVeoEPbi4WaX/5rqCcYuBbxSEYzeUusZe8AOF0qHwcIy2BvB/YkAX01A5dzkfOGh
	S4fqbI9cM0TMSfUBb5C5yQUAr2L91awtEf4qb/6oU+YQRC/wf6Q+0glvmmkL3Ti+Q3Ailu83fLJjs
	jBSR7FqBugk1eX4P4yJr/sccz5kQ==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZgEC-00000002f8e-2oPw;
	Sat, 05 Dec 2026 03:14:24 +0000
Message-ID: <d17cc18fdda59e8e2e661a16269c58051a7be61e.camel@surriel.com>
Subject: Re: [PATCH v2 25/31] mm/ksm: look up the folio again in
 cmp_and_merge_page()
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
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason
	 <mason@kernel.org>, stable@vger.kernel.org
Date: Fri, 04 Dec 2026 22:14:24 -0500
In-Reply-To: <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
	 <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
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
> From: Chris Mason <mason@kernel.org>
>=20
> try_to_merge_two_pages() gets a page (not a folio) passed and can end
> up splitting a large folio in try_to_merge_one_page().
>=20
> However, cmp_and_merge_page() does not look up the page's folio again
> after possibly splitting it, but compares the stale folio against
> tree_folio since commit a35d8872dae7 ("mm: remove
> PageTransCompound()").
>=20
> Consequently, we can end up locking a folio we hold no reference on
> and
> never unlocking it, but unlocking another folio that someone else
> might
> have locked instead.
>=20
> Let's fix it by looking up the folio after calling
> try_to_merge_two_pages().
>=20
> This has medium urgency, as ksmd can leave a folio locked.
>=20
> Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify comment and description ]
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>
--=20
All Rights Reversed.
