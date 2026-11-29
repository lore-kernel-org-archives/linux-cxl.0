Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795947177;
	b=dgQ2IOovRtLtt7VBocTLnVHPH1KubR9b5zTtrjCCecEF9YRV2q5RdURX0xNna7uLjJ5Z
	 pcDD0sIcMM6O7UlSDZrdze5qpCvo5HnUlI7x4XQxD+Hkteymwbl0NnvBdIqUk9qYbjmg4
	 QidRhOJXFwYNayE0aPNm6v+hLEzbh8NAZNKjPi3lVc05Qtl6KuYRAaoYACz8vumKDZEsb
	 GfgSiPR8yx4sNPIkst2QdbcXZ2GMJjHCl79mHq5kUtMEn75rwcRscq47hGqeaXT/gGwuh
	 VPhsoglnaFMMhmCkwHmSSiGLnpr03+EzgvVYNB3LeEQ95oWZ3aJ4JM6tBZgXzNN6hTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947177;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aadtOgrxt2eFu7Gz3d19rKKke4D1dE+gUQmCL+XP+7U=;
	b=MLXz4UfQPWkR5qHmSCiJWSrxMTCZ4dr7epDKF08ZADtr6toPYzQkBiwWEnrN/FR6ZtIV
	 tfk1fnNUdfeVSI1C3/WKpY9R46g/isnmaTx3lUr4YJv3hizXgr5nuYTyhmhX7+15vywJF
	 TK2zkXHCkPKlZUJrqtReAdhHIA4lYhoK/I+PrGndS0xVWeopmPNDF46JI1OG4RyQFAY6N
	 4lvwFuT2W4i9ROv+LBDs8CpPZDRTsUcIs+yncDln6AIx+WeYD0Am2SddHrc6tiR+5f3HF
	 +VY7s2IGjaY87K0BtvgQ0qCTjdxIBd3qSC1Gz0+Ldv3gXGgx1diL3dvyLlLmy5harlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXYJXtbp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021BC606A31C;
	Sun, 29 Nov 2026 10:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oXYJXtbp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178CE1F0089B;
	Sun, 29 Nov 2026 10:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947176;
	bh=aadtOgrxt2eFu7Gz3d19rKKke4D1dE+gUQmCL+XP+7U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oXYJXtbp1lYWo0Tt4eNHY91wYriNzp6R++O7X+CSvnFiaRBbFNYus5K2AEAA10T32
	 i0ugXw5G8q9/qp5wRypS1msMEZ4HAWzWvhif7pBDSkmOkfeMIx5XJOjSJITkxYeBVe
	 ohyCvVvp6Ds8cUxOicAz2DJUovXOrcK0g/S69fBnbNXl4loG9/nzi+ZS1xMQdALTOJ
	 sE+bPZAoFL1uD6seiWjmD579um8M4+35WhFQRyQdsbbZtrIVOwl04wFiqClBiYSiDA
	 LyABgQb5ce51YrV678KkwHz0qod8U4XhZIzpR7slexFcZ/RP8KEirzBuh4doCAVlWH
	 93EJl1AQogGsA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:50 +0100
Subject: [PATCH 19/32] mm/gup: check for fatal signals in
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
Message-Id: <20261129-fixes_core_3-v1-19-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1312; i=david@kernel.org;
 h=from:subject:message-id; bh=tgaCcWQKkyOYBMB4xQ1eBC3YeojWwmM77ORnOwGzNUY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+rWmgQnyPJUpay1i9QXffI15VC0tNqF2tpy++y1p
 6bKfM3sKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCKZOQx/ZcqWf+O9tk5pv3Hu
 rHnpuUefF+6X3D/96Zw1e6bbM0oeOMTI0Lmn8NKlY13a4mXyt1pz58tv5Nzwz0W4+efVg9PVmyb
 YcwIA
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

