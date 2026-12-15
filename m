Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334683;
	b=xCgH6QsrJci2/rui1A/NxmkzYbK9yifwJmjSPB2nyZX9fYfoObAZsVOrwQEATnvBQajQ
	 OHH9IbOnIkXd920quUfUZ0fl/VdSoM3Eesr7hETR1EVsIc6yCLeE5NlQXgWt17bWhBIED
	 rVypLYJCBQdDPr0OGUg109Y9pIA/0Rt7X9wSocQyLjausIirTjSYHmyex1KiTQCK7q4BX
	 8zwqpRFWW0OMjc07SWhTGiiegMUwvODj19p8T74SNdgcTvT3ekoflzR9pJ+sBIokQA3NY
	 A/iRqBoYPipIdUC7MJarnlMB/l/JWCwpQvZg4a0eNJWi7yoWQF++x8FqER66FfGnkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
	b=aonEJZGcJJwYgQqDfcUow8cDhh1/1fbK2tUlHa0pIvPLGR9xSaJjZGhdQ+k1YkQbgF40
	 Q214mJPTsIBNaPt/W75N9j1KkXYcLzUFk43dKm3ah6gCkaQjeXLK3CRkurxYi9YYSeZLa
	 AMGstwDmrP/e6n34/STFwaX1PcWmv+vI+JMy8JexF84w+/B1lZ+o4KylFZwD+cX3wAr1f
	 2ycCTomsLsnQPj/O2qyELiJXq//lh2ztPz0TGb84yvFGFpAHMv88+rqmGmZsoEQYhYc0A
	 HPgcNsIWK7uwPKPsRhf8zUHG032yV5OcSBBuI20kdOn2oHcJcZAh+0aj7ZHcMD5gwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LoeHuEOk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jUorVKej;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF55606A31F
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 11:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LoeHuEOk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jUorVKej
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAEAv71465253
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 11:38:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=eBwPQZLu8l89bV3UpUXexx
	mh/fbam1cDZ73c7IzkJ5M=; b=LoeHuEOkPMgoePs1KZ90kHMtSaIvcLy6eeNip5
	I7ts7B29iMF3EUwPbX7t1QaPMbewPVS7WEf6Edimv3/KW7XyXujYPWzjfmLR4ran
	NJJuTfmP++q854tTzSLDYZqUbAcQtsX1kj/N2dcPc72TqLSAxay7ldZ+JvfL9FUC
	ji9W3xyGnkDoC1O1ujzco3vX9tyE6KS3Z9PhOwCvPPAQeT08kmpnUSv69xWRGm7w
	w4pmg0XN66tiYyxH3Ofn8+aNK7F/D14LxV6FS9N40T7ZVcCNgYZP/F8E9HS63fb3
	IxOR8fT+XdbmEyniH13hZ42RPpxuNrSXlVEq0H1e9n+ZUMJw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41nx3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 11:38:01 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso1947655eec.1
        for <linux-cxl@vger.kernel.org>; Tue, 15 Dec 2026 03:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334681; x=1797939481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
        b=jUorVKejc0eKC2SIe+TC4zE/i+JXocFbJzcrkxwtm54m+Erm85zCtdXYDE7ztlbHXs
         vMvWYYweNwdTWH1F0FVOLCWWe3cWHje4OHCSumNu870GBuE2g/83T2InN6TLIBz0B46M
         /1hoKjN6wSxS1GYK9P/KzeOOOBVBQTCqR7mmJvSachPBxMvEL0vN0cbJoR4xu4uevFup
         Jz+Uqn4poYxvEtVw88UaRuRcrtzfFoZkhQbltI6OeTS8dMqorRadRMETJhmgyk3vRKgD
         aL7YvXp/z6fqGhYiz3a6NRAZvmqhrfHRao/gMHEnY/xFWAJUsTPy5hvTI59nkTrBZ7Wk
         jF7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334681; x=1797939481;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBwPQZLu8l89bV3UpUXexxmh/fbam1cDZ73c7IzkJ5M=;
        b=t8dUSFMked4kB/4Q3qiTMDn/Dy1Rd+PwIe+fqzjhyjYJpgufBZTacmvwMWEphIfg86
         q/ebI20uSuXQJGRghveRiq4qKENEDrVbSGsIzJFZiJkSMfn+0vO9mEPnwgGMMMU1zs6j
         ThtYK3xRPLW0yqsx/tKy4JMyFIKoeTYUHZ1DO3G8OakmK3aiMPoAu+36uZZRq7DF76ya
         QGZSnsVgzk9ZRZcE3zobERGmi29YJx2PsEF71lyKW5uf/Z9gTCodLuT76vtXb7SWfRqT
         zriCasIXIQSpcVjpoo49tSH6F3gyUy85lKIG1VsFBDn9Fa/+qm+oO0a5GQiX5r3e3cNW
         SvHQ==
X-Forwarded-Encrypted: i=1; AL+hErFBwMDlsn5dBewu30BFKLyefZT7pmqV2VcpcPg8JBf2MFjKXZIogBGPIsQ9qoSt0QQScYJA5e9Bsbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8NcmeCrbnPjLbqx59j7ACApoSZqSm2AHhOTmp0AY5rpLmojNt
	kGdLqHeX4K9SvRIQbzXBLBzawQKX83FRAm3xOJUz2IbXpH3UEe4pmgMEvudjZdgfXR4N3nOUXt/
	o4RJug8RvNRBiVuwDMJzCwgepeHSw1Rm9OisZ0JeztKQ1hfdQ5uzL4xXMm3G4l10=
X-Gm-Gg: AZFdTZdfA7x11K0Jz8iI9SjIpU1isSx8BQt0Ds4OEiNmfVQyDmPpokfxr10wn3YB89/
	8m9rSf+yThoy7xLuxwO3Ftg6ZzLi1GC+4ZzQXk/eddq197Wa5hb33Z+s0wzx9m8ECFbRd9Ep9Le
	dRWfaEdEOz5V57GETuorkQso2SzPtgZ4PhzvImJc2D947s2Sxn7kQsz7F4UJVcgwSIpOiZtiUn2
	EiRGF7ahSHkJyVZJ59hg8/KQJgSCUsvamvGLLDxTly/h3IclJpd0xMalFyEBQS6XTJKPIQW5yHO
	t83bB/YaoTsLdN9a/CspyfWzWfztVxZGFFsGPpW4SHOECFoaz+ZbRqE5/6bKAx4KUGxLL02hxRY
	Dtkr2ZPRucW/epzslsOwB7kwrSI5Jsylvk1wX2VXpBXsl2EkhOgtwHHypNeoLZfVoF1bE8xVP7f
	20ChgrFXOVq2XasMPr4tlKITWrpfoFDw==
X-Received: by 2002:a05:7300:f10a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389fc7ffc2emr11747061eec.5.1797334680577;
        Tue, 15 Dec 2026 03:38:00 -0800 (PST)
X-Received: by 2002:a05:7300:f10a:b0:386:ad3b:a48a with SMTP id 5a478bee46e88-389fc7ffc2emr11746932eec.5.1797334679858;
        Tue, 15 Dec 2026 03:37:59 -0800 (PST)
Received: from hu-c-gdjako-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm4654608eec.8.2026.12.15.03.37.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:37:59 -0800 (PST)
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
Subject: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within a node
Date: Tue, 15 Dec 2026 03:37:55 -0800
Message-Id: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b212699 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7c2DSRdwlPQIyOYFp0kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: Pqvky_XG9YWsMha6NRYK3ou0fVehWV4F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX4jLwBwwhBQ1f
 9r2bbEAye2zDQnGQAnZB0hmKpCkDA76Wgk/ZKkZ6T5J2RJjXR2Pa6dXA1MBdnVtlPKcPinQqZdo
 XubwwehhRgt4aOyvws89/WslE3KFO0CsBnj7HsuoUGQi018lP0lJuXxIAOwDI8ugzgN5h7bpUOU
 TLdO2g0SwulOILzCpK8vwOkCpmoMi27MG93sFUojrtJy4ma7Za151DlfXzGEo26n8GJ+5HCb1ov
 53G4rtUaJ2J3N/k0NoOICBDcNLBokCP2zhfPM7d5dxCxh1IYCLnWZuPss+YoUZTqrDmpQiYro/r
 j86s8W+pTgP7lD/eP6CBi9HmIud5N0xNWCFxTqlS194jwSQd75zOmqd2Cb7can2Zyu/L93POYIz
 pGn8Db1r8btyjjxFrkO/uI/FXHbJat0qO3IX5a4nKRGm3Y1jxRgL6oWRy0NZtG3Gn2ml8eGT9w0
 SDUcM+AqHBSsuQUv6gQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX4hZChgjOwyDR
 H9of/be3ohpxdDZfD1WrqMbYuaw5BsUNapVh0BLnsDbkvNmArEsHAgjogo9IMJdXBf+WYNsXAb4
 d6ejCADhNlJks9AwBaOnafKCNYk5tVQ=
X-Proofpoint-GUID: Pqvky_XG9YWsMha6NRYK3ou0fVehWV4F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046

This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
specific zone of a node, so that occupancy can be rebalanced between
sibling zones of the same node under a user-defined policy.


Motivation

On single-memory-node systems that use ZONE_MOVABLE for power management
(e.g. phones and other embedded devices that offline and online memory
blocks to save power), a hotremove+hotadd cycle leaves the zones of the
node badly balanced. Offlining migrates the movable pages down into
ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
movable zone comes back almost empty while ZONE_NORMAL stays full of the
displaced anonymous pages. Allocation requests that must come from
ZONE_NORMAL then run into reclaim even though there is plenty of free
memory one zone over.

Nothing corrects this automatically - the page allocator fills zones in a
fixed order and kcompactd only compacts within a zone, never across zones.

This RFC adds a generic "migrate into zone X" capability driven by DAMON
policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
capability as the existing node-to-node mechanism cannot express an
intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
of the same node).

Patch 1 adds migration_target_control::zone_idx, a ceiling on the
destination zone of a migration. alloc_migration_target() reselects the
gfp zone bits so gfp_zone() yields the requested zone; the allocator 
still falls back to lower zones if the ceiling zone is full.

Patch 2 adds a per-scheme target_zone for the migrate actions, plumbed
down to zone_idx. With it set, the operations layer no longer treats
same-node migration as a no-op: a folio is skipped only when it is
already on the target node AND in the target zone, and migrated
otherwise. This makes intra-node zone balancing an ordinary DAMOS scheme
(e.g. a paddr scheme over ZONE_NORMAL, action migrate_cold,
target_zone = ZONE_MOVABLE). Exposed via sysfs next to target_nid;
defaults to DAMOS_NO_TARGET_ZONE (-1).

TODO:
- Document target_zone (ABI + admin-guide), add sysfs selftest
- The vaddr path not wired yet — only paddr migrate supports target_zone;
  vaddr weighted multi-dest path stays node-only
- Figure out if "ceiling" the right exposed semantic, or should it be an
  exact target that fails rather than falls back
- Check if a NUMA_NO_NODE target_nid combined with a zone target (migrate
  within each page's own node to a given zone) is worth supporting
- NUMA_NO_NODE + zone target (migrate within each page's own node to a
  zone) is not supported yet
- hugetlb - the patch1 zone constraint doesn't apply to the hugetlb
  allocation branch, which is fine for the anon use case for now

Georgi Djakov (2):
  mm/migrate: allow migration target allocation to be capped at a zone
  mm/damon: support migrating to a specific zone with migrate_{hot,cold}

 include/linux/damon.h    | 11 +++++++++++
 mm/damon/core.c          |  2 ++
 mm/damon/ops-common.c    | 23 ++++++++++++++++-------
 mm/damon/ops-common.h    |  3 ++-
 mm/damon/paddr.c         | 14 +++++++++++---
 mm/damon/sysfs-schemes.c | 28 ++++++++++++++++++++++++++++
 mm/damon/vaddr.c         |  3 ++-
 mm/gup.c                 |  1 +
 mm/internal.h            |  3 +++
 mm/memfd_luo.c           |  1 +
 mm/memory-failure.c      |  1 +
 mm/memory_hotplug.c      |  1 +
 mm/mempolicy.c           |  1 +
 mm/migrate.c             | 33 ++++++++++++++++++++++++++++++---
 mm/page_alloc.c          |  1 +
 mm/vmscan.c              |  1 +
 16 files changed, 112 insertions(+), 15 deletions(-)

