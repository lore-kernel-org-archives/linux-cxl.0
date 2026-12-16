Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451832;
	b=Pp2Jg0rCDvrbnxfKPmIyM6ukpLBM2laSzY3/90y4LDItDfDu7Ue0jjH87JLkMf90vHnD
	 /ij0qBhlJT/o35BZ6b0CshSMXfzoY5sas+vKfYQzZebki7jJ0n70ywOs04yYjiCMDBp3F
	 /RKhtmRzQBtC3ZUu09hYWKvh3/22J52Qccm2dsEuzsmfMSWmM4YI4qHBm3AsbmS2uvwy3
	 LO6gXWOENdjxXp85j6FgxroXGWJ0s/73iNzp03JuuiqGSN4LJ6KCP5uegHDPRtinmA9QH
	 ngJgvYc6KYTKFbLBcjo/1MnQZzeJXhSqEa/xCe3QijPCp1nn0h8UoZjV2BGj2CGzxAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451832;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mSaES+05V4uDuj4GMdJlXEPiLKJ6Ok8FviwxQ/g5vNI=;
	b=zdSnU+L7dAMCyyCrnD+nGZ8xM/2cMirpX6+9+fSAgU+kfUlB6bpKP92Su9nXXDooBJXl
	 gtV1waZPSYARq506ma5XcnPBssC81yjxsqBVERSto3i8r4KyM+l315uyyRzfvWnG4oDGu
	 Avoz3IArz7loDmtRgk/pTnkPCTCjUPyytDxRUW7NTkVwQtwQPonHtccYLQgrE2e/hnQQM
	 fDbsleEXGC14nR2Zi/JGKErfLNp3VQlVV0Qu0O175rnI9CmWIlAX6GaohkPOS1+OkPfRt
	 1SZQr9MhJNF0ft8XgmEiCB3MNRuf2S/QMfgNTvvM7PfgJ/WPye8qHCMHpRlH+DnRfbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbwV7mDj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC7D606A6A5;
	Wed, 16 Dec 2026 20:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbwV7mDj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FF71F00936;
	Wed, 16 Dec 2026 20:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451832;
	bh=mSaES+05V4uDuj4GMdJlXEPiLKJ6Ok8FviwxQ/g5vNI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FbwV7mDjV7JTuVw60jz1G/N58uPQTNG/Kd4RfIDhd+AEiPpq13gtREy+aYKOF/6eU
	 UC9/4fJ4SJUcyZTrwAktG25Zt4U132jGKgajOwsa1Za5Ae2UOJiR+KRK397NtJIpuI
	 uboF/RntH9XYaxSOXAT24k7hsUMCgINQW4npcVY+ddwGWaR6kSvWFTL52kXhdgJJk0
	 3YfDZeqtN1WRdJJFMhUi5WvyGcawIJXOnXzaGgzn8na8Ha8eo4S3s5rEdm8gnuKeI4
	 YdTclIK2d7YDWr0GBukFQKnM5kmnrMgVq0gBMksZDXMjU36cr/txvIotpP9LJ3CT/n
	 BedqV6ooyvpPg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 16 Dec 2026 21:03:28 +0100
Subject: [PATCH 28/28] mm/backing-dev: remove debugfs files before shutting
 down wbs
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
Message-Id: <20261216-fixes_core_4-v1-28-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1678; i=david@kernel.org;
 h=from:subject:message-id; bh=3WIkgxBbEwUjMHzn4ylnjrD65BfcEgbnon35DAZN894=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3jW5xRSJ1rWm1L6rV5ctFtt7OSHVXOmMypxzGcmXz
 +nPNZ/eUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwES41zAyrGD72Vd9pOLsgsks
 exi9jJY8/N4bfajg6WHeLyvfXvsuzc/IMDu+i5Up1qB358d+84sbfcLvGubp1mz4lf/njRzX8Zu
 H+AE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

cgwb_debug_stats_show() drops the RCU read lock while iterating
bdi->wb_list, relying on a reference to keep the current wb on the list.

However, cgwb_bdi_unregister() removes all wbs from the list before
bdi_unregister() removes the debugfs files. Consequently, the next wb can
get freed while the reader dropped the RCU read lock, and the reader
continues with that freed wb: it modifies its reference count and reads
its stats, which can corrupt memory or crash.

Let's fix it by removing the debugfs files first, which waits for running
readers and blocks new ones.

This has low urgency, as it requires root reading the debugfs wb_stats
file with cgroup writeback while the bdi gets unregistered. Still CC
stable, as it is a use-after-free.

Fixes: 4b5bbc39d7a6 ("writeback: support retrieving per group debug writeback stats of bdi")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/backing-dev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b200..1a9c9b815fdc9 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -1159,11 +1159,13 @@ void bdi_unregister(struct backing_dev_info *bdi)
 {
 	/* make sure nobody finds us on the bdi_list anymore */
 	bdi_remove_from_list(bdi);
+	/* debugfs readers expect all wbs to stay on the wb_list */
+	if (bdi->dev)
+		bdi_debug_unregister(bdi);
 	wb_shutdown(&bdi->wb);
 	cgwb_bdi_unregister(bdi);
 
 	if (bdi->dev) {
-		bdi_debug_unregister(bdi);
 		device_unregister(bdi->dev);
 		bdi->dev = NULL;
 	}

-- 
2.56.1

