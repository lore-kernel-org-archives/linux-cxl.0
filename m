Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689393;
	b=XK3uRwr/SbOUWjXWYUBRxFzYmxXjUeqnq2xtvRPB3KKcSKNgB7fIF66uNQyZH7s2jN29
	 OzgGU/EINnxo3noHnvLfsUwtWOH8s2FmGkWMG3tQtXoLuraAEEpzGLtAVJK7iNI2el8Ph
	 9l6sLHKpZ+fE/dLrDCS4kD6As17vxMrIHliYOXseeYlhZa/n7ky2Q0PRxSvBUFvwv1j6S
	 XPk8WE8SwZbND5AlTKqNQODKb+iwMXiEhhd+YuUF5aZCEXEdG9iPUxaUlNwDYP5FFTTf6
	 c+R0egOs4IZLWYWxGJR7aAspJhLAWjrh2sUbvB0rTSmv/+XuvfekDlWEtEbhMmQjdTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689393;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2SvrHwJz63h9CoPFnDy3jBuewA9Rc1hHWb/Xjy113bY=;
	b=EB5VEH/6lr1+udAy46wjDQct0gPwhOWMqltTs/GvM7cnvxgDvgYFDrdIsOBGBZuJJh+w
	 uXKkWZSn25NvD1ePfXMXBXPdpta/08MaXVLfkc8O0KV3jcdIsJvSFyuaNd39ei7/epRil
	 qm0NPF9x3hVBSun0U6tA1Dgb55KOyNdUsouvBD/pWIZN/uSia2SaIE+166xWsj7JDiiHq
	 od0Jvefr5dsHwSl06dnUIKx3rPblKZPVjGNomF5rqrws7Z0pzEWYCyamP3Ezof2C7H6BY
	 TC7G5tjIAcUkDOjazLD9Iudw/iVYA5nRoNSQLZk/bSvlh0YClqOopqo5rSBBZYu2mXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XdqXhWLv;
	arc=none smtp.remote-ip=95.215.58.63
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4DC606A332
	for <linux-cxl@vger.kernel.org>; Sat, 19 Dec 2026 14:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4DC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XdqXhWLv
X-Envelope-To: linux-cxl@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2SvrHwJz63h9CoPFnDy3jBuewA9Rc1hHWb/Xjy113bY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797689390; v=1; x=1798294190;
 b=XdqXhWLvc//0JLxNPGclNYB1pMm5gXoPNbmAAOkmlySXKbLtdVCgIqfkm9VLF5lXN44FHNSH
 nJR2+RxbcZwbcoXPzG5HKcVN6/zWQUa3ZPvL8hfNETHoM2kV8a7xT6Yb1RPAzw1otl7P/9psJxH
 FugJA6nqdIEN2hpEGst38itg=
X-Envelope-To: linux-cxl@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 34682c003040b4c2;
	Sat, 19 Dec 2026 14:09:49 +0000
X-Mizu-Trace-ID: 34682c003040b4c2
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	ying.huang@linux.alibaba.com,
	apopple@nvidia.com,
	akpm@linux-foundation.org,
	balbirs@nvidia.com,
	yang.yang29@zte.com.cn,
	xu.xin@linux.dev,
	ran.xiaokai@zte.com.cn,
	osalvador@suse.de,
	djbw@kernel.org,
	ryabinin.a.a@gmail.com,
	rppt@kernel.org,
	peterx@redhat.com,
	surenb@google.com,
	chengming.zhou@linux.dev,
	hughd@google.com,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	ssengar@linux.microsoft.com,
	wei.liu@kernel.org,
	namjain@linux.microsoft.com,
	mhklinux@outlook.com,
	romank@linux.microsoft.com,
	airlied@redhat.com,
	kraxel@redhat.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	anshuman.khandual@arm.com,
	vbabka@kernel.org,
	mhocko@suse.com,
	axboe@kernel.dk,
	dhowells@redhat.com,
	willy@infradead.org,
	jack@suse.cz,
	muchun.song@linux.dev,
	dave.jiang@intel.com,
	steven.price@arm.com,
	rakie.kim@sk.com,
	mgorman@suse.de,
	rientjes@google.com,
	aneesh.kumar@kernel.org,
	shikemeng@huaweicloud.com,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	vivek.kasireddy@intel.com,
	ljs@kernel.org,
	richard.weiyang@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that get replaced
Date: Sat, 19 Dec 2026 22:09:43 +0800
Message-ID: <20261219140943.44402-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Wed, Dec 16, 2026 at 09:03:05PM +0100, David Hildenbrand (Arm) wrote:
>migrate_vma_insert_page() can replace a PTE that maps the shared
>zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
>page counters.
>
>Let's fix it by calling ksm_might_unmap_zero_page(), like other code
>unmapping / replacing such PTEs does.
>
>It's a shame that migrate_device code duplicates core-mm code in broken
>ways ...
>
>This has very low urgency, as only statistics are affected. No need to
>CC stable.
>
>Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>---

KSM only maps zeropages at PTE level, so we don't need anything similar
in migrate_vma_insert_huge_pmd_page() ;)

Reviewed-by: Lance Yang <lance.yang@linux.dev>
