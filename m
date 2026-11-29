Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946894;
	b=NC95r17Rhh5fT/jaCPhBMyaeqJHXTvaCoEeKxBnna0zaoVE2MK5s8X91MfjkEy8O4T6i
	 vHNEtlIUxcIpUdaI+eJWNeZARwZI8E0ldjH0stHDs5Glahs6ENgTS3OcVI9yZfLEiFiyW
	 vFjyuuNO3satcQaLcBcazEvYcht9qO6Sh8YaLxSf8KvvWVZGYNqP+/vA15RqOEPEIMPt8
	 8DnTE1+ZO27ETgLBONtJadvMKvEN7+rFbea8bAvB/5MZKwQpDp9mrmlCinUE4GJou6F/2
	 d1W/DvgymnqMLZDea4GA91SEtCk5LZosIv21CvWyTzOKlpXHI2Q3v2vNRkRaEiNGyMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946894;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=w78osjBxjO/MJxGNbEVhjjmtBmqyuAbpA5Q01c9jMBs=;
	b=pbhOnt4CRzOKW1v86EJLDB61rTAWjA4Buyv4CNweODZ2f9UIkD/8CwhesPABi8Qu0HnO
	 mTqisofFCSdPAYntyYK7PF2uxHnvuZrZVRQ4TLQEItR1kB+CdJ4e2+A034clcJgyzIzfQ
	 lFVqRe6B3OTy6OOpd9/YfHfdYmdNd1gL4B0A9YFYcNvH+Onavy+5HxAskBRMNk7WgdmSw
	 MOCx27iQTro47Zg7SHPtft00aOYuD36yB4bPka2JT5VcboJLzyPHwSxdVZwTWlvR755BS
	 3EsGn52Dgzv2QzgpSLwC3qiW52fQnXyq1sWiYMzu+Cc6cphtll5UY/fd/IJ4PZPKpKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6OODRnl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101EF606A32C;
	Sun, 29 Nov 2026 10:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6OODRnl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2891F00926;
	Sun, 29 Nov 2026 10:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946893;
	bh=w78osjBxjO/MJxGNbEVhjjmtBmqyuAbpA5Q01c9jMBs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=E6OODRnl5hGMYDzSs2/Aeo82XpuorBaJjqwnx2BNnX7xAC/gN850RN1yfkzTuUlfo
	 YmP2HPMQib/p5cTi/R2UFQzKN6qOUBXcX0z6ICtnt2t7B9DA9pepAzN9HvUh61D5fF
	 UfsnqZ2eByYU7IQT4f/FFz3H6QQ1uIZPgMQOgl1kA7TNWITwlCrTzC5eyMAn0Xjsyx
	 xG5SODeuzfSZAYZ1+gOi9Aq/lPyRPHOM7LaZVs3dXq1xHXQxH6vvBw3RGJcjz4Wvmo
	 k5wH+QJNN6RyUNtMfc3txdl/y5i4Sd5UeYYefm/B0ZG+lxH/e7nZtoKRBcSeI2t3tR
	 jDfKP5+aUO9ew==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:35 +0100
Subject: [PATCH 04/32] mm/shmem: fix commit limit bypass with very large
 shmem sizes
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
Message-Id: <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1899; i=david@kernel.org;
 h=from:subject:message-id; bh=4CRTYX5aqebyINZ+d8EqjPtyseW5oPC3V2MdXfkZoBM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2pPD2Db4r3hmJjxtMt7GgwM3iafeLFclnnmoZRVJ
 zct6vjc1lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBETn5g+GcgJ5LJE/V/e+2P
 M+cObdXX5cz/XfsqpsQ7Qa1E1ez8lIOMDP8FYv9N3K/sf7XSc1P6PtNnvQczZssoPpLM9Pt+v7X
 RmR8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

VM_ACCT() uses PAGE_ALIGN() on a loff_t, a signed type, which overflows
for sizes in the last page up to LLONG_MAX (MAX_LFS_FILESIZE on 64-bit).

With the default shmmax and shmall, userspace can trigger this through
shmget(IPC_PRIVATE, LLONG_MAX, IPC_CREAT).

Consequently, the resulting negative count makes __vm_enough_memory()
succeed and lowers vm_committed_as such that it will go negative. This
effectively disables the commit limit with vm.overcommit_memory = 2 for
as long as the shmem file exists.

Let's fix it by avoiding PAGE_ALIGN() and just using DIV_ROUND_UP_POW2(),
which cannot overflow. We now reject such problematic sizes with ENOMEM,
like any other size above the limit.

On 32-bit, VM_ACCT() can still return numbers that don't fit into
the long that __vm_enough_memory() consumes. However, only ftruncate()
to 8 TiB or more, through an fd obtained via /proc/$PID/map_files for a
shared anonymous mapping, can trigger that, which requires CAP_SYS_ADMIN
or CAP_CHECKPOINT_RESTORE. So we'll leave that alone for now.

This has low urgency, as it only affects systems with
vm.overcommit_memory = 2.

Fixes: 09cbfeaf1a5a ("mm, fs: get rid of PAGE_CACHE_* and page_cache_{get,release} macros")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index ce8f8b5f00ed7..0bdbbdcac4aee 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -88,7 +88,7 @@ static struct vfsmount *shm_mnt __ro_after_init;
 
 #include "internal.h"
 
-#define VM_ACCT(size)    (PAGE_ALIGN(size) >> PAGE_SHIFT)
+#define VM_ACCT(size)    DIV_ROUND_UP_POW2(size, PAGE_SIZE)
 
 /* Pretend that each entry is of this size in directory's i_size */
 #define BOGO_DIRENT_SIZE 20

-- 
2.56.1

