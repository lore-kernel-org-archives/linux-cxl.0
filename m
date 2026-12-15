Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334685;
	b=JAI+CJXoSvP7kSXMJ/nr0A7pvKrZAuG49Snp6ad/iCzcHefHErMukfvPMyd4JlzMEc81
	 o5W3jPamVjSPD7RKRCaN7M296gxS0Ibw7N/vi3bfsHWs0tLZ0BVNUP6h8MAkmAlm/A5JR
	 gYsIodMXQ2OV/n8Ja52nLucUbLSRDm4JUatAxSXgRFc3N0LeXda8RfHbBxdJsq4lOA38k
	 /bsMbyFTdFirgkuLcRAzk4oFfq9D1nAKTSDVZDQjAmcfU0/+px/Uea7GuhsHHl4dFGuEV
	 pzI1btKWlILUdTCfCKtBYT5Ui+X4z5EkOgTWTQLMSQdGvpYjh16HoEW6g6FiRRIgV2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334685;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=++VCXdWFxoBAp9f3hekT58Pn9Okw+y5o+UyGVwtKxss=;
	b=eDUS8N14GtcGkeEtMlKT/CKp1E9nx8v8Kmx74BB/g+V0TQ3yZFdfbR1e3GMjb3D4W5O0
	 4toccrGG831eQRu5LjhNcNzH2bnYtdekbkGWGbhh0mAG/scGaaGkHwnBcAEObAmxNTLI2
	 Rt//YlP2QUteQwVXrQAJZ4kyyjV0YCblpZqgxInsS5FPmShxyuwS/xTs2jcs/aP31QPPf
	 2mIRKjE2evLq4VqEAa8MNmLXQZXwoasVZKRxEafgF0zgzPv8Hl8aEyx9CRffr4b3EmI3c
	 cmRF0ugdfI2M6lcwzzyOs8Tu99BrPpdMpO3iwN/vNi8mjUpc21gr+1bJESFrbaTPZ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KyMcx/Aj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAZ4E5We;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA833606A32F
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 11:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA833606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KyMcx/Aj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAZ4E5We
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2Dv2433778
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 11:38:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=++VCXdWFxoB
	Ap9f3hekT58Pn9Okw+y5o+UyGVwtKxss=; b=KyMcx/AjB96GLQ2gavaeeaRYetR
	l01w7Kc48NPNJIyL6xl3TYNxDcTrxZl6GDxVtY5Z5knsCA0K2R0Zv1iDt5kq6AGI
	rVZSo0PnOxuleFdvMILmPbOio/p4qt1mFDAsPxK4sQzBTzbVwiMOsMV2gxXGCA4E
	oIQ9iNjuXxeQYlUtr0ozhpsN1svWvhgCIMHQ4GEyCFty480dZ1qKnpIrmHsLJEi/
	4qmTgXWnQ5sP65CPxfk9WMr/77RXllozDhxXOCU/psT8p+aij+iSo8H+xf19w2QC
	SaOLXN4WlgQvVBsXWB+/fwbnwyQZRYUcC9emgivFZ2wg8NlDF0DhChxBURQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e146d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 11:38:03 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso915596eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 03:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334683; x=1797939483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++VCXdWFxoBAp9f3hekT58Pn9Okw+y5o+UyGVwtKxss=;
        b=DAZ4E5WevZviMyEvtazzUU2HpnEzfFXfwHJNedSW3JGW+CuzaYVdyDEuVM++Fy9qUh
         B1VwCRzZKjMlOAc51te1k6fc3OeYf9r1o0ANn/FYDciwX5n7lA4s8Txkv5zIBEshAkbt
         a9JHzss406bThYr58UMRCcJO6AN6lx+a/aIL4HMTk+wYI2nSR0SiTO+lfRXs0ytmZ8Qw
         Kgc7R7kP/4bZ/VXtIQ7F6a7xilzOYlGPAqbO0ijTFa2HiT7/SXFxBB7keQEuVvys1Aq2
         lMcM4iLUXxIJe/w0yTJRkmj5ZVOehSCh+67+sUEqghBHUviGIZYYsOhXoeY3i62vHr3a
         5kiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334683; x=1797939483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=++VCXdWFxoBAp9f3hekT58Pn9Okw+y5o+UyGVwtKxss=;
        b=NHcKAKC84uzoDJLlnf7Bjqqn464LUdPhRAKcoDBJndN40HrOlc46CMc8YnJcw6M0Tx
         wP7m7LaM1FfYSB8GURlccuyXMBF7a+JXCM4hY6lRNQmH7sbOdwL0r/RESHN339iFK9nE
         x51u0D7m0R3O714nhmwpVGiHxJs1UUji7WNfa0ArSpJaLnAb/W23ih3MYdVfMlrLE1jd
         Mh8KnYUv9Qis9NFBHH1y3tzoftnP0zIUv56zGus1cAvaglNHpLXDp/0FjMmVP2ys6EbN
         HH717fR6tUDmkIj+XPDqI0LyWbAUNPKjVlbweOTj+5+gbUmQy5TK4uojHBNggeK+Zqu+
         k1sw==
X-Forwarded-Encrypted: i=1; AL+hErE4ESBoWOeexwBSkGX7XqBNgZQERfMrtvl/Ksu5ZEhMhfxv1k3mPYVTbDQ8hvGnSOeBXvk7JNf/eVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEU0imk2u1HIA+bKkRcsABebFXc4MVyf1HhJkrBSrdgJsIq0m/
	aCcfAXCi75Nlj1iJ/hXQ8Tn666lNwitJxDSESAWXjAkXghfAYLihDEF7+rD2GTPWARVd4k3kfeC
	OZc8fD7EPjyKoNiDjLwIEvv1HRO2PAlXyEozM2mJtqymTVqo043In4Mtm4COWBPI=
X-Gm-Gg: AZFdTZe2Bf1CyAEqfVvhrkYoG7oyDRVygo5/Xr3VEFxMGsky+XzpJrS2n20QUJh59kz
	yyv3iiSliE2FE6lcr+n3rHDdiGNd7LutrwpkkXd/0TXDi4PplIbGS7cy+e8JPSFyoGfxUHTCeSH
	W/Asj52Kfwkmsfn1aeFHXpO3vGjYJ5sPS54fXdHzmdRXi+gRPfzb9yFfAhe+N3mJCqBwIPrKW1Q
	i56pNIDjopp6nfV9GWB9ItAruy1DFuOrVHywEo4ZqGMZJPf46o/J2OzSjhZMPzcccn7Uj/szddR
	UlffhVnGA7/0Xdp38x473CIot7EP61PiVUIJX7ceeFtyN7WGvFhUIOvVGijeScZEBz+1QPCKiek
	PXEWYyTajE/60r6Q9cL+Y9eF7WoZHc5vh+y2wgm30s1BZKWJKjAFFShE21GVCDLy8+vwuTFeJiN
	CAUoBjMojN0WXTfURPsuxw4KAmO7zSVg==
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr2598495eec.29.1797334682765;
        Tue, 15 Dec 2026 03:38:02 -0800 (PST)
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr2598407eec.29.1797334682092;
        Tue, 15 Dec 2026 03:38:02 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.38.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:38:01 -0800 (PST)
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
To: sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
        jhubbard@nvidia.com, peterx@redhat.com, liam@infradead.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
        tatashin@kernel.org, pratyush@kernel.org, linmiaohe@huawei.com,
        nao.horiguchi@gmail.com, osalvador@suse.de, gourry@gourry.net,
        ziy@nvidia.com, joshua.hahnjy@gmail.com, rakie.kim@sk.com,
        ying.huang@linux.alibaba.com, matthew.brost@intel.com,
        byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org,
        surenb@google.com, brendan.jackman@linux.dev, harry@kernel.org,
        kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev,
        shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
        weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, georgi.djakov@oss.qualcomm.com,
        djakov@kernel.org
Subject: [RFC PATCH 1/2] mm/migrate: allow migration target allocation to be capped at a zone
Date: Tue, 15 Dec 2026 03:37:56 -0800
Message-Id: <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXx+N8OjEtC1rS
 ad9AS3ofdliUDdEuWHoa7OmFV3qWQ21x+xWhe8w7rkowcoqVFdpKNLrei4cwRGvf82ZYaTCxQgh
 m98qJtlyr+iHyASja6YdFJUS12AnuHA=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21269b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=vRBaaH-dIJbioxX5n_oA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: z8XASPg9wWgsIx0qqpI3RZ-7JdJlG5y3
X-Proofpoint-GUID: z8XASPg9wWgsIx0qqpI3RZ-7JdJlG5y3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX+UwHt7xwwtt0
 YZhm7p5cHuHOn2NRx/ePYhkpLkSqBbX+yFT5Jf6pHpzVr5IBtmvsQlOuOYIwZYW5mWIOHTYUhWS
 yn1TjT02FXNLOF9D6+v61q0pu+cgvQboLa1/wHd1Th/dPPuLReAAissz6XGCXwok7LbsSo2NtVT
 UNzPuy6qWfduJv2Tqazx/knucSWEezAqDg/10V/rWbZitlcKx/C0FstUadYn7pM1Q6thyyTXgI/
 xXnSxV42lId7DVQqoSDRnKFXb+nneX1DYgv05/v9HqjZMv+hVzpL5MUipofNgfya239gDBmSByy
 SGjJo9kJjBIaSnpPR3/m9bVK07QFeSXpvDFSbD1D0RnOCvR9PXrh5FEKKd6Mr08gdhUfoL15pxK
 ofczYdMupWTB/F4ZUfdsAX5dhS6q0T9h72RxUJGvTNXGLbQWsg/322//QespbJOp9XTpagEXJXy
 teHj0MgBl4W/pwp+moA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046

Migration callers can already steer the destination node of a migration
via migration_target_control::nid, but not the destination zone: the zone
is derived solely from the gfp mask, which can only express the coarse
zone classes (DMA/DMA32/NORMAL/HIGHMEM/MOVABLE) and always prefers the
highest eligible zone. There is no way to say "migrate these folios, but
do not place the destinations above zone X of the target node".

This is needed for intra-node zone balancing, where pages must be moved
from an over-occupied zone into a specific sibling zone of the same node.
None of the existing node-granular mechanisms (demotion, DAMON node
migration, NUMA balancing) can express a zone target.

Add a zone_idx field to migration_target_control that specifies the
highest zone the destination folio may be allocated from. In
alloc_migration_target(), when a constraint is set, reselect the gfp zone
bits so that gfp_zone() yields the requested ceiling; the page allocator
then naturally falls back to lower zones if the ceiling zone cannot
satisfy the request. The field is a ceiling, not an exact target: there
is no zone floor in the allocator, so a full ceiling zone falls back
downward rather than failing.

Signed-off-by: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
---
 mm/damon/ops-common.c |  1 +
 mm/gup.c              |  1 +
 mm/internal.h         |  3 +++
 mm/memfd_luo.c        |  1 +
 mm/memory-failure.c   |  1 +
 mm/memory_hotplug.c   |  1 +
 mm/mempolicy.c        |  1 +
 mm/migrate.c          | 33 ++++++++++++++++++++++++++++++---
 mm/page_alloc.c       |  1 +
 mm/vmscan.c           |  1 +
 10 files changed, 41 insertions(+), 3 deletions(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..2b5026ae38e8 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -429,6 +429,7 @@ static unsigned int __damon_migrate_folio_list(
 		.gfp_mask = (GFP_HIGHUSER_MOVABLE & ~__GFP_RECLAIM) |
 			__GFP_NOMEMALLOC | GFP_NOWAIT | __GFP_THISNODE,
 		.nid = target_nid,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	if (pgdat->node_id == target_nid || target_nid == NUMA_NO_NODE)
diff --git a/mm/gup.c b/mm/gup.c
index ace9e6832a39..3dc4bd7d8509 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2482,6 +2482,7 @@ migrate_longterm_unpinnable_folios(struct list_head *movable_folio_list,
 			.nid = NUMA_NO_NODE,
 			.gfp_mask = GFP_USER | __GFP_NOWARN,
 			.reason = MR_LONGTERM_PIN,
+			.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 		};
 
 		if (migrate_pages(movable_folio_list, alloc_migration_target,
diff --git a/mm/internal.h b/mm/internal.h
index 23e4788b22e8..29b1376c5abf 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1266,8 +1266,11 @@ struct migration_target_control {
 	nodemask_t *nmask;
 	gfp_t gfp_mask;
 	enum migrate_reason reason;
+	int zone_idx;
 };
 
+#define MTC_NO_ZONE_CONSTRAINT (-1)
+
 /*
  * mm/filemap.c
  */
diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..7e688bb4f260 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -141,6 +141,7 @@ static int memfd_luo_migrate_folio(struct folio *folio)
 		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
 		.gfp_mask = GFP_USER | __GFP_NOWARN,
 		.reason = MR_LONGTERM_PIN,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 	LIST_HEAD(source);
 	bool isolated;
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index 227148d116dd..0e4fef9fb8ac 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2893,6 +2893,7 @@ static int soft_offline_in_use_page(struct page *page)
 		.nid = NUMA_NO_NODE,
 		.gfp_mask = GFP_USER | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
 		.reason = MR_MEMORY_FAILURE,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	folio_lock(folio);
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index d5ed0f1350c3..a6f6c2a532fd 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1916,6 +1916,7 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 			.nmask = &nmask,
 			.gfp_mask = GFP_KERNEL | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
 			.reason = MR_MEMORY_HOTPLUG,
+			.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 		};
 		int ret;
 
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a247002148cd..846daf994038 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1373,6 +1373,7 @@ static long migrate_to_node(struct mm_struct *mm, int source, int dest,
 		.nid = dest,
 		.gfp_mask = GFP_HIGHUSER_MOVABLE | __GFP_THISNODE,
 		.reason = MR_SYSCALL,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	nodes_clear(nmask);
diff --git a/mm/migrate.c b/mm/migrate.c
index ba7732389a84..64f515bcc00c 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2336,9 +2336,35 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
 		gfp_mask |= GFP_TRANSHUGE;
 		order = folio_order(src);
 	}
-	zidx = folio_zonenum(src);
-	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
-		gfp_mask |= __GFP_HIGHMEM;
+
+	if (mtc->zone_idx != MTC_NO_ZONE_CONSTRAINT) {
+		/*
+		 * The caller requested a specific destination zone ceiling.
+		 * Reselect the gfp zone bits so that gfp_zone() yields that
+		 * zone; the allocator still falls back to lower zones if the
+		 * ceiling zone is full.
+		 */
+		gfp_mask &= ~GFP_ZONEMASK;
+		if (mtc->zone_idx >= ZONE_MOVABLE)
+			gfp_mask |= __GFP_HIGHMEM | __GFP_MOVABLE;
+#ifdef CONFIG_HIGHMEM
+		else if (mtc->zone_idx == ZONE_HIGHMEM)
+			gfp_mask |= __GFP_HIGHMEM;
+#endif
+#ifdef CONFIG_ZONE_DMA32
+		else if (mtc->zone_idx == ZONE_DMA32)
+			gfp_mask |= __GFP_DMA32;
+#endif
+#ifdef CONFIG_ZONE_DMA
+		else if (mtc->zone_idx == ZONE_DMA)
+			gfp_mask |= __GFP_DMA;
+#endif
+		/* else: ZONE_NORMAL ceiling, no zone bits needed */
+	} else {
+		zidx = folio_zonenum(src);
+		if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
+			gfp_mask |= __GFP_HIGHMEM;
+	}
 
 	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
 }
@@ -2362,6 +2388,7 @@ static int do_move_pages_to_node(struct list_head *pagelist, int node)
 		.nid = node,
 		.gfp_mask = GFP_HIGHUSER_MOVABLE | __GFP_THISNODE,
 		.reason = MR_SYSCALL,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	err = migrate_pages(pagelist, alloc_migration_target, NULL,
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index c8478bbd41b7..3637d415ebb8 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7259,6 +7259,7 @@ static int __alloc_contig_migrate_range(struct compact_control *cc,
 		.nid = zone_to_nid(cc->zone),
 		.gfp_mask = cc->gfp_mask,
 		.reason = MR_CONTIG_RANGE,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	lru_cache_disable();
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 173d61dec5cc..e4199510f0e5 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1256,6 +1256,7 @@ static unsigned int demote_folio_list(struct list_head *demote_folios,
 			__GFP_NOMEMALLOC | GFP_NOWAIT,
 		.nmask = &allowed_mask,
 		.reason = MR_DEMOTION,
+		.zone_idx = MTC_NO_ZONE_CONSTRAINT,
 	};
 
 	if (list_empty(demote_folios))
