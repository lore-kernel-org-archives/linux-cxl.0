Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493439;
	b=WhcMGuxpYrFe7wq87YM4tZA4R6pFSwS7u1fwgllI8hkAOi6Ue3lcmVs0h8VperHcIvv1
	 zI2L3Mm4+KuFXSxpFaAtSjZMmPYWrA8PLQDaTjdTufBz+7QMjcCUK8moXFeeWrM2jRZzs
	 faxiOifzeU4cgj0LZsR9YbIJBJRbb9lVyQ7Q8lYiquPIquXKzQqu+f2NOo/HI1m27/jlX
	 GZxyNLwguyN1c1RFxAXGDN5eV6gQZnW/X9fJEU+wjvESlYKMcuWsTHgrEV5kgFrz1Aoef
	 Nqhde1VYnG0goPDkU2UANJMeun+8Q1rzmu0SoRbz7RR1qn25h0kMCHfisXatTuLsdhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
	b=HNS+XaGkhLHIi7xshXsJkJDM6W2jcfjBREslQ7o+dTppNUhYK77bavOXZ2L5VZ0fwDh6
	 UpoMF/qb5zMY9QhCAEKspbjbWmpRia1P9CIzcCSr/tmaA/4cijTca0MtpgCCelXeQo3ux
	 5zNEWVQAqG2HBxiXqqupdLud+lOVNDFLRpG607gdpVoajuatcp2Hop9RkdD77uTXewLbi
	 my2EwM4yw9Gm6rkTmmP4be3PQPR1AA40/u0Wt0qXn6KNCio4pig0smtxaC7BfWwgEYggY
	 IsOjRteyNa0qAiAiL7JSkTTk/x8n61mBGAVzFIS2MswCqPUYXgpQpnf5qdD3ZDWtwGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fymwlKDZ;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF4D606A329
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 07:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF4D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fymwlKDZ
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56031b4d70eso4059191cf.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 23:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797493437; x=1798098237; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
        b=fymwlKDZs0EB6UqThTOWINGFeJr2w0Nl0my2TsoiUUlb5IET7nwIu6Z4rqPvn4QMFV
         zJAAyLP6a0OiczazoAeVvK8PE5GqsAoD9fS0ym3kka2nS0xI67If7KtX02Kv4nM22OXW
         og6EgJOUJU2IcnDn2xLMHilnqrw8fx5xFIqMK2Qc5N88e9lYlBxPfne2xA2TZ/3+4sif
         JpkCVyvxDLwPRqCL/H8V2AqIUZtJZyJUDpjr5WrKuZ4ewwyRN0xy6gvgLu4kyg0g0RuZ
         dEXikp7yLirfrMi776TkI723Qjlp7C7F7qOh6CQeLLPR8Xu+VwAJOdTNiEBsVmDZR05D
         qXdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493437; x=1798098237;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6BIpc5ppcs3sEkr28F9NDgVZvjbakQtqwULzDmvfECI=;
        b=VkSerrVivFUIik9XX5RXz35ePuFWF4X0UMCA/pK8AutqbZdwceLVEuO1gWWZcWayum
         FXnqIgbfltgLlxZmeK5LTGKI+HxzqghhrqBA//DWfCNLDDsk0N+rB18ddupN64gg9lSQ
         dZv7j6D2oEOJY3S5uWRK8ZZKXag4UY7uYG89+RtwtRc2dH8DTP0XnUfhd0kNqEkmUZ/U
         yXFi2ejAkN+mZKZxifIFzpevHRfENrjDwptpAlRu4MBsOLrbN6BGcrpUfebGFBMQ3AgR
         KKaV2J8ozkCJ847K7qCp0c695s6MpLKy64Q/vd3ovlMHJG/IKZuxUX3ir87rT7UAapnf
         hZQg==
X-Forwarded-Encrypted: i=1; AL+hErH7u0E9nmWrTbsOVhHiOjWngxqShgdii77RR3NKGhSIOOU8qpKjLLXzzLd+6FEmvCVHeYwI2BHThhY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoUq9yh2FhLs5Wc+5qiI5VtdY0o+XIJ9a/0aknUtccgMZeQxPe
	X+0s4KKjDJ6Y0KoYAACVhKyn94PmO10Afpj26YoAD0kKm8fCQWjoqrhzfz/JQIDgrpA=
X-Gm-Gg: AZFdTZf9ThMGVo8DMkW2ulQbO+UFl4J40Nq5S0mV5ldysY0GF5yp/rnI2Xc3y9Q1OjH
	8lYI1mp46WdbCN+q6owGjSuKaJlq76j2RRgU4V/huHc6VMPhXr+Xt3m0irBXOQxHu4n7Z7TKwH9
	exBacAhb/pwKKF41EP6YKq6swRWE6GBDjK6ywhuGVEwPV5xmpEKFL+aqswFSEpOtcqKDz36wuAV
	rKKMpF1GbyZcJi5i02+AQqGlQ5Xp+TmXMa3Mu0AQYLndID08oT7Mx7OapvB7r56pnMQ18yhj+/x
	lFKInfcT3FCto1dDA32t8qU7WYYL74WMbZK3CD0MtS8zvWKUseSPhwgLqLt0oi5vLUhaQ0mw8qk
	QW8ErfS3K/FF7o2g3Rqiaedbg43rclhakaTrHww+HBcDbmSQUWEtXQgZW126PS9pmURXcz8KPoN
	+/IKibHvBfTsGAuiN4ZtOu1gEmsGyu94JZdX88ve2jSk31upMgk6Hui8p5nwtNRBPhc2w0RgTbH
	O10uN+nKYkMmQal7YnTU313hefgW9UV8k9MveCdRIDbJJZvt5mtYt3aiTYbfhGGyTf9HbihXNbz
	wRtQE/z8O9LDujOpi3dK0jTsukWCtplxAkea7GTEhWbHt7Nm1aNwB6ykoqMyn4cgrdMhTeOE2NQ
	Zy6M607X049oPFj3YiOuUhUFSpKw=
X-Received: by 2002:a05:622a:7e09:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-56050aad391mr10350591cf.27.1797493437321;
        Wed, 16 Dec 2026 23:43:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm39016331cf.7.2026.12.16.23.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:43:56 -0800 (PST)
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
Subject: Re: [PATCH 20/28] mm/shmem: don't read zeros for a hole filled by
 a racing write
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>
In-Reply-To: <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-20-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 02:43:55 -0500
Message-Id: <179749343573.2329398.12160304307245022865.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> When shmem_file_read_iter() finds a hole, it zero-fills the buffer up to
> i_size. It runs without i_rwsem; therefore, it re-reads i_size after
> looking up the folio. If the file was truncated concurrently, it will
> not return zeros beyond EOF.
> 
> However, a concurrent write can fill the hole and grow the file after
> the folio lookup. Consequently, we return zeros up to the new i_size,
> within the hole's page, instead of the data that was just written,
> although these bytes were never zero: they were either beyond EOF or
> contained the new data.
> 
> For example, if a file was grown using ftruncate(), a reader racing
> with a write that crosses the old end of the file can end up with zeros
> instead of the written data.
> 
> Let's fix it by limiting the zeros for a hole to the i_size we read
> before the lookup, using shmem_reread_isize() like splice does.
> 
> This has low urgency, as it requires racing with a write that both
> fills a hole and grows the file. No need to CC stable.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/shmem.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

to make it easy - auto-generated by my testing harness

the comments are slop but the code is straight forward.
It just deconstructs shmem_reread_isize() into the two relevant spots

this passes all the reproducers (patch 19, patch 20, and the race i
mentioned in my last email)

-- >8 --

diff --git a/mm/shmem.c b/mm/shmem.c
index 8b0bd5ae8804..f6c1c18f5bdb 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -3728,18 +3728,6 @@ shmem_write_end(const struct kiocb *iocb, struct address_space *mapping,
 	return copied;
 }
 
-static loff_t shmem_reread_isize(struct inode *inode, struct folio *folio,
-		loff_t isize)
-{
-	if (folio)
-		return i_size_read(inode);
-	/*
-	 * Without a folio, a write might have filled the hole and grown the
-	 * file since the lookup: don't return zeros beyond the old i_size.
-	 */
-	return min(isize, i_size_read(inode));
-}
-
 static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct file *file = iocb->ki_filp;
@@ -3769,6 +3757,15 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			break;
 		}
 		if (folio) {
+			/*
+			 * Re-evaluate i_size after shmem_get_folio(), since
+			 * reads (unlike writes) are called without i_rwsem
+			 * protection against truncate. Do this while folio is
+			 * still locked so a concurrent truncate + extending
+			 * write cannot detach this folio and grow i_size past
+			 * its valid data.
+			 */
+			i_size = i_size_read(inode);
 			folio_unlock(folio);
 
 			page = folio_file_page(folio, index);
@@ -3781,13 +3778,15 @@ static ssize_t shmem_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 			if (folio_test_large(folio) &&
 			    folio_test_has_hwpoisoned(folio))
 				fallback_page_copy = true;
+		} else {
+			/*
+			 * Without a folio, a write might have filled the hole
+			 * and grown the file since the lookup: don't return
+			 * zeros beyond the old i_size.
+			 */
+			i_size = min(i_size, i_size_read(inode));
 		}
 
-		/*
-		 * We must evaluate after, since reads (unlike writes)
-		 * are called without i_rwsem protection against truncate
-		 */
-		i_size = shmem_reread_isize(inode, folio, i_size);
 		if (unlikely(iocb->ki_pos >= i_size)) {
 			if (folio)
 				folio_put(folio);
@@ -3955,6 +3954,13 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 			break;
 		}
 		if (folio) {
+			/*
+			 * i_size must be checked after we know the folio is
+			 * Uptodate, and while it is still locked so a
+			 * concurrent truncate + extending write cannot detach
+			 * this folio and grow i_size past its valid data.
+			 */
+			isize = i_size_read(inode);
 			folio_unlock(folio);
 
 			page = folio_file_page(folio, index);
@@ -3966,17 +3972,15 @@ static ssize_t shmem_file_splice_read(struct file *in, loff_t *ppos,
 			if (folio_test_large(folio) &&
 			    folio_test_has_hwpoisoned(folio))
 				fallback_page_splice = true;
+		} else {
+			/*
+			 * Without a folio, a write might have filled the hole
+			 * and grown the file since the lookup: don't return
+			 * zeros beyond the old i_size.
+			 */
+			isize = min(isize, i_size_read(inode));
 		}
 
-		/*
-		 * i_size must be checked after we know the pages are Uptodate.
-		 *
-		 * Checking i_size after the check allows us to calculate
-		 * the correct value for "nr", which means the zero-filled
-		 * part of the page is not copied back to userspace (unless
-		 * another truncate extends the file - this is desired though).
-		 */
-		isize = shmem_reread_isize(inode, folio, isize);
 		if (unlikely(*ppos >= isize))
 			break;
 		/*

-- 
Gregory Price (Meta) <gourry@gourry.net>
