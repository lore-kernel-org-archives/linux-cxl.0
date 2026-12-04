Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407001;
	b=oetve216sUiLqJzI9DGNjEMUwY0h+u5PbtGVXvHoJoZI9xKb4S4te2N73Xre7VZELnkt
	 JAcVZrt00IPc8tzFrMcddowQaxCj96bBpYcl9wWIgBJl7rfsYzf1Wu0Owc6ePZmJF2Oi/
	 WWkJ/RmwSJNsLa4LyUu2lqepGygFdDwlUUl9T3RbS+jgGTXA1jtfFGmF1YVHjem8d1Mn4
	 3gjQlCMMtqCKLZYE5AqKzUipJSwRXs1DfySSGv0gYtUxbTJcqQh1i9eflpztUfksoGPBj
	 /HipCusIBOfEtt/ozikPKtLeYve0HAQ82xyFfrk5dEZcgbD1aPQxOUQt3oH7neLT0NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407001;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=4ShSUKhHn4Us/epsSFE7dt6ddP2SvaRZLhkJ1KiGe6A=;
	b=fvZQm78TWHKx3gVrVGeR79WMFoEetwnjYwQMz1aHEkvxn/AN1tXqbA0mU5iXDkIeMyDV
	 FuhPe2ZX1MOo0Uoo2C0SN0IhFPZiVkKtR84ivUmy1Um/qcx1SKYqYdk8mKpumcm+x+SAb
	 g55wyXkv+qOEpxhxMakC6ba5ZhNaBLBfK2MiSRH8kMTkhif+DdxRkPVNSvOqHGAJe99AD
	 yEDc60EZU0cgwlefFX1oLwgiPPiPoOZpL6Lcd6d3jjCjms3sX1Hvx96wqV8MSV6mtyPmH
	 ybkZ4vU+bOqn0wSSmqEtprMFFfkgSQfE3Ca+5KNp8V4a32fKOkKWz0M7mf7TU5RUhjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=joqAEybT;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EA8606A32C;
	Fri,  4 Dec 2026 17:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EA8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=joqAEybT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=4ShSUKhHn4Us/epsSFE7dt6ddP2SvaRZLhkJ1KiGe6A=; b=joqAEy
	bTfIceTkbE+SNtrNJzazA1acHk4yRCbWk5ZBQroJZe7vckr7lYgsddJ+pJ+ZJzFsktjczhiElIz4m
	oErzhBQ+O7mtZ37IBMgbBg0APIFrxrK0rn46967BPH4cr8ZFBEPS6ifZaUOqFxVMXAhv4SaK4JRjT
	d9uodX58ZsHexxXgUwDm/bSWLPrQOsNluWJrUUuH1ZVQTVKxsQullEHf7cjIEmTtEUi0WGM+sO1GQ
	0CyAuEST6glpKw5CEFM14bc0ooFtVA1em1dtTMXN1m11riqM1R14u6Y8lI8Kghzlk4ohZBkAXMlIz
	blu47nKrdEP5SlYJg6zhDaSi8mHg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xZXTr-00000002Vf8-0qvT;
	Fri, 04 Dec 2026 17:53:59 +0000
Message-ID: <b9d38af9de8c0e72c44024bde9934e6af9b81a40.camel@surriel.com>
Subject: Re: [PATCH v2 22/31] mm: taint device sections before setting
 subsections valid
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
Date: Fri, 04 Dec 2026 12:53:59 -0500
In-Reply-To: <20261204-fixes_core_3-v2-22-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
	 <20261204-fixes_core_3-v2-22-9aad65727632@kernel.org>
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
> Adding ZONE_DEVICE memory to an online section can make the new
> subsections valid before the section is tainted.
>=20
> Consequently, a concurrent pfn_to_online_page() can return an
> uninitialized device page, triggering a BUG with CONFIG_DEBUG_VM.
>=20
> Let's fix it by tainting the section in fill_subsection_map() before
> setting the validity bits. Pair the write barrier with
> test_bit_acquire()
> in pfn_to_online_page() by introducing a new
> pfn_section_valid_acquire().
>=20
> This has low urgency, as it requires racing with hotplug of
> ZONE_DEVICE
> memory, which is privileged.
>=20
> Fixes: 1f90a3477df3 ("mm: teach pfn_to_online_page() about
> ZONE_DEVICE section collisions")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>=20

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.
