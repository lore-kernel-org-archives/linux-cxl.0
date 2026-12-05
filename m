Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475595;
	b=tvHfL2PBgHxDk/Ylb2wb4yP+gE1MrArAXG2gs996YGe+sTo4WGh5x3QeQE4ixIogYvsN
	 U67MZv3hBjfXC6sRnW+3cSQAh34BLY/uyVtYu8x9YJCtALgv78xsxMeOoYT4KirWoFrYQ
	 COsKYm/HKdoPC5okWDpKSzXpq6n68SBakNYTgRA5JYkdhuU1dCuP2Ti2XNSzlyfwRO4Ij
	 uKzB20IoDulqd8lZjaU+Xv11z8ua402KiplrphzAyMNT+CTlUNGHWFMZcGbqcya531bLx
	 QNNKjKR2PT+eLaXTA1DHEwn53rBjiFk/QVdpvWPw9kRY5813Ws+fTfkWPBdLdQlXHqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475595;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ixSirrskRAoBqfYcCTm4t285j23mSZgo372i8ZPuPYA=;
	b=m/mmh3MSBfwkOVQ2K3ueya7EG7zcrhKMpl1z/yhuIqwqbntN101toVX8Ko5shHNZfSo/
	 N3OtFRvjWyVPLsQUf5j+vAL7JG/sOL3K1UYd7Srbbymt8P+vYkRfOkiGYhmsLnu2lkv9n
	 WNRtx7gAk/YKSo96CgDeUYjXFgZ3rLS2yrFw1FOom8bVc7Ls0eBcwfK+gtWnCYL7zXARs
	 jZJtEMPEnzkRF5ndD8luW0uZTG+6KqRlIlrqJjtS3fgpg06JhpSFyZu/Le46XxsNKFlYD
	 +3iVn+4hf5sDbmHLGl0TxUs8abH5hKclWHlxF9rA6DGHZsWqGwFMngWZ52n/G6V9fRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nsa3BvG7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3C5606A322;
	Sat,  5 Dec 2026 12:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nsa3BvG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201801F00936;
	Sat,  5 Dec 2026 12:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475594;
	bh=ixSirrskRAoBqfYcCTm4t285j23mSZgo372i8ZPuPYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nsa3BvG7Fve0Jx/i7Whbi2wr9RobmJJCAPdga+ROcnef6WPldcmfDx3d3oNAXjIyd
	 Pv5Lvnb1Dnv5C+6p7NIhJOeRuRTu0BMh8ATmZHUfwiAflVFdKXdhKQgnqESBTF1/9d
	 jwKT1wnHigJrysjcp/4vg6EH8tivxX+U21bz491ALisrkvWfNqRRDZBSwhIV+ZW8Yl
	 8GpE3zcGsfwl/J9WXQe0htBsV7mAU4nRoIEf4bUVTdjL6Mg1D2TuBGWn/i3ntnxBH/
	 J2U7Far0Uedx7r6d/hebCZQoggYyeX1lPICv1zoCe4aglGBGhqJ+rUULEyuxpgVcU1
	 3HEGyY0spgjuw==
Message-ID: <sashiko-outbox-251536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 23/31] mm/mempolicy: check access under
 exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>, "Peter
 Xu" <peterx@redhat.com>, "Michal Hocko" <mhocko@suse.com>, "Kiryl Shutsemau" <kas@kernel.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Davidlohr Bueso" <dave@stgolabs.net>, "Cyrill
 Gorcunov" <gorcunov@gmail.com>, "Zi Yan" <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Rik van
 Riel" <riel@surriel.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann
 Horn" <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>,
 =?utf-8?b?WmFjaCBPJ0tlZWZl?= <zokeefe@google.com>, "Song Liu" <song@kernel.org>, "David
 Stevens" <stevensd@chromium.org>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Alex
 Williamson" <alex@shazbot.org>, "Suren Baghdasaryan" <surenb@google.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Matthew Wilcox" <willy@infradead.org>, "Miaohe
 Lin" <linmiaohe@huawei.com>, "David Rientjes" <rientjes@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Jan Kara" <jack@suse.cz>, "Mel Gorman" <mgorman@suse.de>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "John Hubbard" <jhubbard@nvidia.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Dave
 Airlie" <airlied@redhat.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>, "Gregory
 Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Hagen Paul Pfeifer" <hagen@jauu.net>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Felix Kuehling" <Felix.Kuehling@amd.com>, "Alex
 Sierra" <alex.sierra@amd.com>, "Balbir Singh" <balbirs@nvidia.com>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Muchun Song" <muchun.song@linux.dev>, "Dan
 Williams" <djbw@kernel.org>, "Rakie Kim" <rakie.kim@sk.com>, "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams" <clrkwllms@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Alexei Starovoitov" <ast@kernel.org>, "Xu
 Xin" <xu.xin@linux.dev>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Shivank
 Garg" <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev, "SJ
 Park" <sj@kernel.org>, "Chris Mason" <mason@kernel.org>, "Oleg Nesterov" <oleg@redhat.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-fixes_core_3-v2-23-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-23-9aad65727632@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 12:59:51 +0000
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: deadlock with Landlock TSYNC in kernel_migrate_pages()
--

commit 9d12c1219637a5ef3eb648287c67efff3c7d9dff
Author: Chris Mason <mason@kernel.org>

mm/mempolicy: check access under exec_update_lock

This commit acquires task->signal->exec_update_lock for reading in
kernel_migrate_pages() across the access checks until get_task_mm()
completes, and drops the RCU read lock right after get_task_struct().

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 9e4e8ecd7e69a..8c1fe94a08971 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -1981,6 +1981,12 @@ static int kernel_migrate_pages(pid_t pid, unsigne=
d long maxnode,
>  		goto out;
>  	}
>  	get_task_struct(task);
> +	rcu_read_unlock();
> +
> +	/* Exclude execve() until we have grabbed the MM from this task. */
> +	err =3D down_read_killable(&task->signal->exec_update_lock);
> +	if (err)
> +		goto out_put;

[Severity: High]
Can taking task->signal->exec_update_lock unconditionally here deadlock with
Landlock thread synchronization when migrating the calling process or a
sibling thread?

When pid is 0 or refers to a sibling in the same thread group, task->signal
is current->signal.  A sibling calling landlock_restrict_self() with
LANDLOCK_RESTRICT_SELF_TSYNC holds exec_update_lock for writing while queui=
ng
TWA_SIGNAL task_work on every other thread and waiting for them to run it:

CPU0                                  CPU1
landlock_restrict_sibling_threads()
  down_write_trylock(
    &signal->exec_update_lock)
                                      kernel_migrate_pages(0, ...)
                                        down_read_killable(
                                          &signal->exec_update_lock)
  task_work_add(CPU1, ..., TWA_SIGNAL)
  wait_for_completion_interruptible(
    &shared_ctx.all_prepared)
    <-- waits for CPU1's task_work

TWA_SIGNAL only wakes TASK_INTERRUPTIBLE tasks in __set_notify_signal(), and
signal_pending_state() does not treat TIF_NOTIFY_SIGNAL as pending for
TASK_KILLABLE waits.  CPU1 stays blocked in down_read_killable() instead of
returning to run its task_work, while CPU0 holds exec_update_lock waiting.

An unprivileged multithreaded process can wedge both threads until killed.
Any third sibling already in restrict_one_thread()'s uninterruptible
wait_for_completion(&ctx->ready_to_commit) stays stuck in
TASK_UNINTERRUPTIBLE, tripping hung-task warnings or hung_task_panic.

Skipping exec_update_lock when same_thread_group(task, current) is true
(similar to how find_mm_struct() fast-paths !pid for move_pages()) avoids
this deadlock, since a sibling execve() reaps other threads in de_thread()
before exec_mmap().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-fixes_core=
_3-v2-0-9aad65727632@kernel.org?part=3D23
