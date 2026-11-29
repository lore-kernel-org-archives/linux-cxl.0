Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946875;
	b=v98KUD1AKSu7iTXA435SZgO0kZxcXwRuQqsg+zxpVtKo7AORa0OqGQ48w0ImX2oq6EE9
	 Y8JUlQC/NFXm/TtK1puBS2gaRvbvLE6y58e2Z6xJXoyvFx7gE01M6NNKDlVFtR4AZ+KBo
	 SeMOrR87dQDnTmlXCG6bXXPTxuVjkDz3ZVQae1e0WRH+SltZ3HHg0eo1tyi0dV2yxkeAF
	 oD7WO1PV9H8d/qHE4mjhb/JAOOazb75INCL+JSadanvky2OUJE9hyvioAqbL1cFDXfZQH
	 x7exeEeSGIO5mS7FCVc0J84YKzjR3O56r1pgZpf1KXNXU524wjH5FJ0JLV2yx8W7nkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946875;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OXhOiBnowivr3XeVpnspLxYF8fdQ8gjGG2CiHXeq8qg=;
	b=VjO5FO8BouTpF4+8tYiFT+IwqTB8JxMJG1bfm5Fz4qSe+HnKwpGh7h+kB/zNMVLNGYgb
	 6KB8Ald2lvwdiBo4EFQneHLWqQK84rceUAnwIpPU8YJQZS3xzBL6q8UIIGOxXJgSsE22J
	 jeBc7nyowueo7AAtsCLH+Gtu6KPmHpA5xQJV/aorMl5xv+C+EXCUW0ZK+llPirh+ibAu5
	 J4mvva15JtFzBOjB5G9e/1Vo30ySO2tyHROBcgC/880zByhWYpyl8/rs+1x2VmnGYv7Rt
	 TDeJy2PUdIIqrdaYRgyW0Gl3ZdWS3RcFSZu7c7YmSapqBT1DmBE+iRKh4f9EBnvSDqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtBU94D6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521CA606A31C;
	Sun, 29 Nov 2026 10:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtBU94D6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E6B1F000C1;
	Sun, 29 Nov 2026 10:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946875;
	bh=OXhOiBnowivr3XeVpnspLxYF8fdQ8gjGG2CiHXeq8qg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gtBU94D6H8qcwLtrah77DZx2Xtjxy4vk009UWMxGwnRDMkS283J2DWWtcBDebsWPI
	 RDfiFdhT8X4g5CjNUGiEuaVNxpNyjHoq72witBHvERqJmjgfHAxTBPebGkK8ORcJwL
	 myscAvX+BKIfo9BW4InneA4KODD966jBhwZ/bjCDpNbCA6qbZUfd3T9QbWYTCDREtF
	 ljDzR4Hj82kjfWySpyX8xxq9UUMCRsmaDo8H/UF3nHPtLHex+h8Jrcf3XxRJUIIcDg
	 2NokArTj4uxOTFFT7NlruQnO78q+k7i6BAwNf1tF91ElI8ZuUIQau3QJQOAgX3y/lK
	 8ogP+cTTP01nw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:34 +0100
Subject: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole punch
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
Message-Id: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4798; i=david@kernel.org;
 h=from:subject:message-id; bh=kW6nRfaXqmGoknq1NzAMrN6k8zYTJH+Jwkh4q9hv5Lw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2o3bI8/emF6eqb+hiqvn1ZOGrts3+ue3Te/+sNuw
 4jt8n45HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzEbx7D/0S+/YJ/vuY4Pn/i
 z8uWrbXy/2qBlLZLytv0k7YeZ/k8052RYVLt3SeZsSsO/FF2vn3qwefni3P7j0b9WcPxq+zUyZu
 f9NkA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

While punching a shmem/tmpfs hole, regular page faults in the range wait
for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
repeatedly walk the file's VMAs to unmap these pages, while holding
i_rwsem.

Consequently, punching a hole can become very slow if userfaultfd keeps
filling the range, blocking other writers. Any user that can read the
file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.

Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
return -EAGAIN when faults in the range are blocked, so user space can
retry, instead of waiting in the uffd code.

Returning -EAGAIN simplifies the implementation. These ioctls already
return -EAGAIN, including before making any progress: for example,
UFFDIO_CONTINUE can encounter this when khugepaged removes a shmem page
table concurrently.

QEMU, for example, prevents concurrent RAM discards and page placement
during incoming postcopy entirely. Applications that allow concurrent
hole punching and do not handle -EAGAIN could be affected, although
existing races would already require proper -EAGAIN handling.

The existing uffd code already handles partial progress and wakes
resolved faults properly.

Share the range check with shmem_falloc_wait() and preserve -EAGAIN from
the filesystem in the UFFDIO_CONTINUE path.

This has medium urgency, as unprivileged users can make a hole punch,
and writers of the file, stall for minutes.

Fixes: 4c27fe4c4c84 ("userfaultfd: shmem: add shmem_mcopy_atomic_pte for userfaultfd support")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c       | 34 ++++++++++++++++++++++++++++++----
 mm/userfaultfd.c |  3 +++
 2 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index afe6c80b6f48c..ce8f8b5f00ed7 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2971,6 +2971,16 @@ static int synchronous_wake_function(wait_queue_entry_t *wait,
 	return ret;
 }
 
+/* Disallow placing folios while hole-punch or a pin scan is in progress. */
+static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
+{
+	struct shmem_falloc *falloc = inode->i_private;
+
+	lockdep_assert_held(&inode->i_lock);
+	return falloc && falloc->waitq &&
+	       pgoff >= falloc->start && pgoff < falloc->next;
+}
+
 /*
  * Trinity finds that probing a hole which tmpfs is punching can
  * prevent the hole-punch from ever completing: which in turn
@@ -2996,10 +3006,7 @@ static vm_fault_t shmem_falloc_wait(struct vm_fault *vmf, struct inode *inode)
 
 	spin_lock(&inode->i_lock);
 	shmem_falloc = inode->i_private;
-	if (shmem_falloc &&
-	    shmem_falloc->waitq &&
-	    vmf->pgoff >= shmem_falloc->start &&
-	    vmf->pgoff < shmem_falloc->next) {
+	if (__shmem_faults_blocked(inode, vmf->pgoff)) {
 		wait_queue_head_t *shmem_falloc_waitq;
 		DEFINE_WAIT_FUNC(shmem_fault_wait, synchronous_wake_function);
 
@@ -3490,6 +3497,19 @@ static struct folio *shmem_mfill_folio_alloc(struct vm_area_struct *vma,
 	return folio;
 }
 
+static bool shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
+{
+	bool blocked;
+
+	if (likely(!READ_ONCE(inode->i_private)))
+		return false;
+
+	spin_lock(&inode->i_lock);
+	blocked = __shmem_faults_blocked(inode, pgoff);
+	spin_unlock(&inode->i_lock);
+	return blocked;
+}
+
 static int shmem_mfill_filemap_add(struct folio *folio,
 				   struct vm_area_struct *vma,
 				   unsigned long addr)
@@ -3500,6 +3520,9 @@ static int shmem_mfill_filemap_add(struct folio *folio,
 	gfp_t gfp = mapping_gfp_mask(mapping);
 	int err;
 
+	if (shmem_faults_blocked(inode, pgoff))
+		return -EAGAIN;
+
 	__folio_set_locked(folio);
 	__folio_set_swapbacked(folio);
 
@@ -3539,6 +3562,9 @@ static struct folio *shmem_get_folio_noalloc(struct inode *inode, pgoff_t pgoff)
 	struct folio *folio;
 	int err;
 
+	if (shmem_faults_blocked(inode, pgoff))
+		return ERR_PTR(-EAGAIN);
+
 	err = shmem_get_folio(inode, pgoff, 0, &folio, SGP_NOALLOC);
 	if (err)
 		return ERR_PTR(err);
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 15ad69ec2fc01..8ee1c7eb10d59 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -683,6 +683,9 @@ static int mfill_atomic_pte_continue(struct mfill_state *state)
 	}
 
 	folio = ops->get_folio_noalloc(inode, pgoff);
+	/* Preserve retry requests from the filesystem. */
+	if (IS_ERR(folio) && PTR_ERR(folio) == -EAGAIN)
+		return -EAGAIN;
 	/* Our caller expects us to return -EFAULT if we failed to find folio */
 	if (IS_ERR_OR_NULL(folio))
 		return -EFAULT;

-- 
2.56.1

