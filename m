Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388975;
	b=ENxPhFdPpcTi/6IdfwXfT96UuNYa/+oAbCM74sQZhAM3JadQ/5uf27W3WfJpmc/pnpED
	 4iPwyP3KRTjZdJqgXSxMA4J0j/m+FTGfvv9tFsRGg+yHfgHREB54Acq5BiIf287PjpxF2
	 4MFKxh80iMcUpouQdRzVK75xhFo6UgVtFqbD6JTi8ED9PKl3N0qz+QGo3b1Cv0rqCT3Sa
	 oq/PLa84OVDXWgnn5n53O8mcC9T3k84kxOnM3Oo2h2e+5Atm+hZnRB7dWAFagTSsGb88A
	 vt6nfqPZHjhK74EYOfU/5Gp5rCVKY+xoPCCbCXRgh9Gh/Pc9oHUxpcVfB0yVSHcCF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388975;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mb8Pb/nH/47vcEabNBl2L34p0jDEqWeM4C0gb2pxyww=;
	b=rUETBIMKPtHTYnmZ/bqcj4Tduz7WpRkVta5TrAybQJbV3s3huRDCWrkKRUB6Fcdjf7tx
	 oA9mJj9qnHbIAB0mBDtaE9+yqNYtmHalodI0iydUs6Wb1AcibHNae0QTFCRA+OkN4lvBf
	 2EXNEnyOSbgx+jFR49Ti+3A9k9+XC29jS2qQu4snvkv9slghgpfpwpilBi4gBkeWXAWlx
	 FsSTuiw1PnUK2Md1hZzRN7aRdhLH29nxfOBdOlMuBsbPVHaMR6R6xRZJoL/zzWCwWNfRH
	 5uPdz5qY/+1ZHN4xXzPtp5zbP7W0APymBGCO1f7PkzZosst3vM5MCJIY3rJ4sL4lQeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no5gkTsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D132B606A322;
	Fri,  4 Dec 2026 12:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=no5gkTsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE3B1F0093B;
	Fri,  4 Dec 2026 12:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388975;
	bh=mb8Pb/nH/47vcEabNBl2L34p0jDEqWeM4C0gb2pxyww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=no5gkTsDbyB2GdaSCgqHPP1hhsb815xpJwPyEbDWs+TcEseNmPP/m3AAH2kt4Lh4l
	 2QFjyQaDoDbLiHCyWEVizO9Yg8sjYspP7DOiMHTjTE8v98vwjhv2p5L1o5aSwB1CFh
	 QbfB3GY/HJST2UVX7lrm/ealsm3LQKN19rxDsHqQ1ASVVXHRl8tYn3xlWeePU0xK9W
	 r56TBF14iuHcFiPk6WtZWdCNh/OfkZz/ooYRafWP0I/Nx4LVPiwKTUdpVHtt8XQrH7
	 C79BY+CHXfhulHuJjfdUru9HnIw8N84DuM0lzuIxupZv9ZQfuRJO12h+upQWmUzjpK
	 7wA204FuKGzFQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:10 +0100
Subject: [PATCH v2 19/31] mm/gup: check for fatal signals in
 memfd_pin_folios()
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-19-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1420; i=david@kernel.org;
 h=from:subject:message-id; bh=yuQ8N96x6iDMJgmKT6yOioxSX3WJQnBUdNZuRn2GcR8=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjPITDl033lCeonspbI/grZ311XfitQyYyyyv2en1
 G1rNLOgo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgImwbGT4p/SrwOyYr2jQq+4/
 ju2tvndWHGV5sPwCm3GVVsIl1a2iRowMO13OB5u9te43D3tfaVFoX1K5YNaTS3FPSgy0nb9WH/H
 lBgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

memfd_pin_folios() retries on -EAGAIN until it can isolate all folios
that are not longterm pinnable, which can take an unbounded time.

Consequently, as it never checks for fatal signals, UDMABUF_CREATE, for
example, cannot be killed while it holds the inode lock of the memfd,
blocking a fallocate() of the file.

Let's fix it by checking for fatal signals before each attempt, like
__get_user_pages() does for __gup_longterm_locked().

This has medium urgency, as permanently failing isolation, as recently
seen with hugetlb, makes the task hang forever.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/gup.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index ec0bc99202169..a50463672f803 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3623,6 +3623,11 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	flags = memalloc_pin_save();
 	do {
 		nr_folios = 0;
+		if (fatal_signal_pending(current)) {
+			ret = -EINTR;
+			goto err;
+		}
+
 		start_idx = start >> pgshift;
 		end_idx = end >> pgshift;
 		if (is_file_hugepages(memfd)) {

-- 
2.56.1

