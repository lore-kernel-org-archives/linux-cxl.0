Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678314;
	b=B4/Pxw60TzFPOI1a6qcSP/J3j6hK9lE9E5AK3KmY5Yl0uiMyTtQYnkIIZxhvkU+bvN7F
	 OVtcnlIMCQ7r8/v3e1rZMdbXPCJzTPA31hW+Pi8oqcj1P7W6xwMTYUzweFAfZfCAdfRAr
	 tEn3Xd4HvSpdvGInoh3WiUl6zMqx5nV1LeX8g4oumH78agR3QjNVoOFzCJX1ZNrFPNG1Z
	 nxO2JoBCCMjz2jI8QsZLhvbCJ1GholNnr0atJmKprH1FBbN5TWMpOWAFXWJon4yqhu1uO
	 aDTE2Dbi2+6SzEi2qDEPfPhZsX8RQzXZ8aftyVpZRo+31PoEhfC7u56g+7rpMLC5k8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678314;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aypaXZxhnQBKQqN/fiMiHcb1Cq29UwfD0tTLTr+oSAY=;
	b=ghFiDTBhnmsdqXyIbldRF2ebvHdr9KYcbEowsnwYzsnYk79Vr9QkM5oPyBbkqiIymUkY
	 NDSD0QFA/jD38X9AlhVmZudq8eB4HajaIoO7KUfcTcRpZlbpIZou9vz2eTZrSXtK50mc0
	 cjDlsPLnfUwi+r1Nkiy2fRciZYDeGkNu/TX4ncIRYRvMpwjiX+MjbjKIh/xMj1o72H8HH
	 in8XBU0bgmQaktkV4OESfM/sR5kUfZwt2wMp7X5x7rIsCA8vzAst940PR32flvRsjLPKR
	 dPgdYuTQOsvloHE+DCfnIHQRNRBGgO+eRPDHu2oxao/Je2gc6fEE5T0czuqrOyJsLOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4PMburr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185C9606A31C;
	Mon,  7 Dec 2026 21:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4PMburr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5451F00A04;
	Mon,  7 Dec 2026 21:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678313;
	bh=aypaXZxhnQBKQqN/fiMiHcb1Cq29UwfD0tTLTr+oSAY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D4PMburrW0j6+i0cBvAQJqVbpA/xw4XWUizO5820KmyN2OzqGYoXOqNZGVbIqJr4T
	 jWqMOhVpjG9TyPY5K+w1nIkeQZE155y+M16yhtZmW8WK0tyVJ/wsWCvAXiE27dsDk5
	 hb9julkyGWbn5UyTczj3Yf6BdAIlbvoafcl4q0DGKpO/dWBjUH4fCccTrJR4XGczHM
	 fQMGzwYg57GVHKe5zRJ2S8v/oAVjFX3zFT8En5ZmStNDMbbMMTEyiQZ08DU5ZL5w8H
	 sPnQsqTl5xDPFxwMuLFzzUZtpwysLGCyUuR/XEKpyJed8eS9ySs6VldAUTN20is6uO
	 7B12piyZmGPZQ==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 3B17B198003A;
	Mon,  7 Dec 2026 16:18:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 16:18:28 -0500
X-ME-Sender: <xms:liIXax2Tqfti6CATtYMCHnMhYKWF4dYvu5db0nijzdGYjIGZObjiUw>
    <xme:liIXa-q53bbw5KJUJNBTCofl4d46_HPRdVNpjSTZc4gfuUPaGCNmopj76-YvQpjmn
    r9Dms4YRDcs7xhYdux7UCcn5CrslFmFBdl30uWCWjL6DOuwKfWq1tF0>
X-ME-Received: <xmr:liIXa2yN4fP8p2xK0LX6Y_4OEI6tKLnMtCG1xjsJnxssfQr_RsGu1r6PeB0>
X-ME-Proxy-Cause: dmFkZTF00xgAEeSQij2oKVj18sqII+SFoIaZxI9b/MiHiKnPkPUjdzCnzXUsW7rm3Wpk6j
    uYKHGqx5FLjSyCxrUmH25SGpraBXJcLbQUVY1LBpOHBo6eaPUsThiqt1AgJovZzKr8DFRJ
    m4gJpRv7uiEZkgluX5lhDx1FKJ8xyiK8h3HohNKuIgMNAXtq4JrDYyFf9bq4BF2gW3qYrO
    zl5+HSFel87PVrU7H06tJkXumuiX0F6IZ5y1pPBFI0DOlJXaJRz8fW7QzpxkNGm2LSAVai
    Hrm+WHVB2na/qjCAdtxXCgzJv8+P9kejlgup74HJVOeaqozHCfLx4PJgSjMPIKwOE5MPf8
    VcDFSv7Ob+lwEgNO50GxSqWkymnpYrvfnPKgW4msC6ywKuw8doa9Y3Q1ZyRn5U+mBMvrya
    KBdtmCAPjjYIGQmQzQlhhNkB+HH5pqDWljkuElV+j4WH0mdqZSNnn34CMgWOcvEHRa4eoy
    T4oaEQYxBpYmpLS5YcZA444c3tGjgy33/RarGLUi+YDsoGjPKsKpkfLZRFwq/0Jw3c12iK
    fdY3MDKudrgFVxHfKBiSZhBTJLEL/J1UOu1uf8bb47gCmTVIqHfIjjkvrZPaSStBf1IVYe
    Y+RVukOLv45eQ5NUisWphHDroJ13bsPpmG/2ixvpXuBkUa8ukNrD9msb8Bdw
X-ME-Proxy: <xmx:liIXa1JJqnCdOtK8DALKHHfUYa1oyosBBOqd1_kD7z7m4-3byxNSCQ>
    <xmx:liIXa2_GZ75HzeYWf_lHNJYttHcGaSlJz8DpR23tnirRw3Okhr50Pg>
    <xmx:liIXaxSliU7j8KEZS-ai2YDmxGc2r8DdlTFp3ZdY2zkhfQ_5SgaQQA>
    <xmx:liIXa8Ln_mnBqveozute-Uh6arOEkdgnwd1A0uwCY74jwHAEHZdDJw>
    <xmx:liIXa6WHXMuyTqiinDMIE4CrNsNQQOji8u-6MeEcOT42w43u3AxGDTa4>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 16:18:10 -0500 (EST)
Date: Mon, 7 Dec 2026 13:18:09 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 03/31] mm/shmem: reject userfaultfd fills during hole
 punch
Message-ID: <axcgU_-Fxl0pmi6y@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-3-9aad65727632@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-3-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:49:54PM +0100, David Hildenbrand (Arm) wrote:
> While punching a shmem/tmpfs hole, regular page faults in the range wait
> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
> repeatedly walk the file's VMAs to unmap these pages, while holding
> i_rwsem.

The patch looks okay, but read faults have a very similar gap through
fault-around. ->map_pages() runs before ->fault(), so a read fault on a
page the hole punch has not reached yet maps it without going through
shmem_falloc_wait():

  do_read_fault()
    do_fault_around()
      filemap_map_pages()
        next_uptodate_folio()        /* uptodate and unlocked */
        filemap_map_folio_range()    /* VM_FAULT_NOPAGE for vmf->address */
    return                           /* ->fault() is never called */

  reader                             fallocate(PUNCH_HOLE)
  ======                             =====================
                                     i_private = &shmem_falloc
                                     unmap_mapping_range()
  load at index i
    filemap_map_pages()
      maps the window around i
                                     shmem_undo_range()
                                       truncate_cleanup_folio(i)
                                         unmap_mapping_folio()
                                           walks every VMA over i
  load ahead of the scan again
    ...                                ...

All it takes is read access and a MAP_PRIVATE mapping, same as with
UFFDIO_CONTINUE.

Do we want a custom ->map_pages() for shmem that serializes against
hole punch the same way? It could bail out when the fault-around window
overlaps the range being punched and let ->fault() wait in
shmem_falloc_wait().

Something like this (only build-tested):

diff --git a/mm/shmem.c b/mm/shmem.c
index 72f5dd2986a3..5717e0c2180a 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2983,13 +2983,28 @@ static int synchronous_wake_function(wait_queue_entry_t *wait,
 	return ret;
 }
 
-static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
+static bool __shmem_faults_blocked(struct inode *inode, pgoff_t start,
+				   pgoff_t end)
 {
 	struct shmem_falloc *falloc = inode->i_private;
 
 	lockdep_assert_held(&inode->i_lock);
 	return falloc && falloc->waitq &&
-	       pgoff >= falloc->start && pgoff < falloc->next;
+	       end >= falloc->start && start < falloc->next;
+}
+
+static bool shmem_faults_blocked(struct inode *inode, pgoff_t start,
+				 pgoff_t end)
+{
+	bool blocked;
+
+	if (likely(!READ_ONCE(inode->i_private)))
+		return false;
+
+	spin_lock(&inode->i_lock);
+	blocked = __shmem_faults_blocked(inode, start, end);
+	spin_unlock(&inode->i_lock);
+	return blocked;
 }
 
 /*
@@ -3017,7 +3032,7 @@ static vm_fault_t shmem_falloc_wait(struct vm_fault *vmf, struct inode *inode)
 
 	spin_lock(&inode->i_lock);
 	shmem_falloc = inode->i_private;
-	if (__shmem_faults_blocked(inode, vmf->pgoff)) {
+	if (__shmem_faults_blocked(inode, vmf->pgoff, vmf->pgoff)) {
 		wait_queue_head_t *shmem_falloc_waitq;
 		DEFINE_WAIT_FUNC(shmem_fault_wait, synchronous_wake_function);
 
@@ -3077,6 +3092,18 @@ static vm_fault_t shmem_fault(struct vm_fault *vmf)
 	return ret;
 }
 
+static vm_fault_t shmem_map_pages(struct vm_fault *vmf, pgoff_t start_pgoff,
+				  pgoff_t end_pgoff)
+{
+	struct inode *inode = file_inode(vmf->vma->vm_file);
+
+	/* Leave the hole being punched to shmem_fault(), which waits */
+	if (shmem_faults_blocked(inode, start_pgoff, end_pgoff))
+		return 0;
+
+	return filemap_map_pages(vmf, start_pgoff, end_pgoff);
+}
+
 unsigned long shmem_get_unmapped_area(struct file *file,
 				      unsigned long uaddr, unsigned long len,
 				      unsigned long pgoff, unsigned long flags)
@@ -3508,19 +3535,6 @@ static struct folio *shmem_mfill_folio_alloc(struct vm_area_struct *vma,
 	return folio;
 }
 
-static bool shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
-{
-	bool blocked;
-
-	if (likely(!READ_ONCE(inode->i_private)))
-		return false;
-
-	spin_lock(&inode->i_lock);
-	blocked = __shmem_faults_blocked(inode, pgoff);
-	spin_unlock(&inode->i_lock);
-	return blocked;
-}
-
 static int shmem_mfill_filemap_add(struct folio *folio,
 				   struct vm_area_struct *vma,
 				   unsigned long addr)
@@ -3531,7 +3545,7 @@ static int shmem_mfill_filemap_add(struct folio *folio,
 	gfp_t gfp = mapping_gfp_mask(mapping);
 	int err;
 
-	if (shmem_faults_blocked(inode, pgoff))
+	if (shmem_faults_blocked(inode, pgoff, pgoff))
 		return -EAGAIN;
 
 	__folio_set_locked(folio);
@@ -3573,7 +3587,7 @@ static struct folio *shmem_get_folio_noalloc(struct inode *inode, pgoff_t pgoff)
 	struct folio *folio;
 	int err;
 
-	if (shmem_faults_blocked(inode, pgoff))
+	if (shmem_faults_blocked(inode, pgoff, pgoff))
 		return ERR_PTR(-EAGAIN);
 
 	err = shmem_get_folio(inode, pgoff, 0, &folio, SGP_NOALLOC);
@@ -5656,7 +5670,7 @@ static const struct super_operations shmem_ops = {
 
 static const struct vm_operations_struct shmem_vm_ops = {
 	.fault		= shmem_fault,
-	.map_pages	= filemap_map_pages,
+	.map_pages	= shmem_map_pages,
 #ifdef CONFIG_NUMA
 	.set_policy     = shmem_set_policy,
 	.get_policy     = shmem_get_policy,
@@ -5668,7 +5682,7 @@ static const struct vm_operations_struct shmem_vm_ops = {
 
 static const struct vm_operations_struct shmem_anon_vm_ops = {
 	.fault		= shmem_fault,
-	.map_pages	= filemap_map_pages,
+	.map_pages	= shmem_map_pages,
 #ifdef CONFIG_NUMA
 	.set_policy     = shmem_set_policy,
 	.get_policy     = shmem_get_policy,
-- 
  Kiryl Shutsemau / Kirill A. Shutemov
