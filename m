Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419761;
	b=0NibngdVYp61sMaN2YyHmdguZljAcHEsiFp5ARKdvIhlzcfN12WQvQ0BaiVQr6B3PDed
	 XN8LtaRX6/u2L/ezwlow6Nu4d5gUPe32lHTYokOPHVwhYp7u29y0EZRQb6X1M+shOwWRV
	 XnmL8mB9eyGthQ20vOkYfgj8vbZIMy52WIJy4On9fWgijg9UbFdZzyoN3VnsX9mT7GYyv
	 r7GHoKK+I4OrqtI1alECGLMrpe329jZ2pxYkLnvF2foivsRsOGBEYf+Hr3SNCOnVhJvU2
	 oio1LBrSIYj270nmkaAXUMFUKDQXl6JHLQUWKULUu4ZUMuKC9kduvv23H/ssARzftRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
	b=1ne0GsJFX+Bf8gwJ3tuOQotsfoio/KgAlQHSfv9CAAy6ktEUip6efyMvZ7Aqxr92Mjts
	 HcDF9jb632uNZVbQryZjR6fYdyFG8+SLEhpzBZwCDBL9KUBsUga+dK7tI3YI1aiLLAzng
	 NU/8MjBpVr7VKPQXiEaCk2o8QBL2h1BAo8/i8ZfUPGXTHnBP3xZgsAXlWGMW9LzC0Wuh0
	 PuCP1mwNgg8o8qrkmpf8jsCc0JReMoFWBgYR5FMCB+/nyjpd47empLOmz/GrB8oFfXlMM
	 yLRC42M4090tO+OBcf224I2bkkJYkI5J8kJnhmtPSziHsUQ10J2pKPGSJFdivV2NjcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gW1Up6Lp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65786606A31D
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 11:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65786606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gW1Up6Lp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XJW32646131
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 11:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=; b=ekxjbUDG10sFMvG+
	s8oexUDe2dEwU3vZaa9/EmZXrD03V8e13/Sqk6nycxRLZWUMzasKIYjM7BRTQPbK
	Dgyv1eBCYHSy2bx/R1kNB8yXfpZxQPEK10C3C/tHxU9I1yffewC2Ns5MDAA0JVPr
	NVsy4TZMas9D5PHg5cQteEnhbeLVLAjMHp+Kd+3tje+jlfIfQ1twt9WzDDd9Qma/
	3mbuba2NBtAgACs6f0lF30VDPaidtEwITJJTOekYAMiGZlXQhUtYAu8+JT9+ZwsD
	R4LCo8vmWH43r6J8R4RDAXeCEjeF60MUFWDjl3NmseNKx2TaimoAXQrq/145eDrM
	hc7RjQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gjsw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 11:16:00 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55effa881b1so25658461cf.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 03:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419760; x=1798024560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=gW1Up6LpZtCOnjle25yMHz6chhORBexGWxBb0RBaK2/7kmmno1R2E29xbfX6dKjnHI
         4w+KSIET0lAPWf+L8ez73j9mKGBhaYGAZ2r4y+VCDdcNq+CCOOmQqVFa8Vstm9DhAsqn
         MixVeEcvgF6d6QWDp40oq/VP573V8Zo1vS83qBiPiClq5wqLMvzImV0cEMQ8IyrE2W4d
         ERSQWuVwsuJcoRcYDLV+GLsnLEXJpk7iNNCqHDUP9IpTPApJnDQB91YJ9T80oeX7UPLU
         IESpLVhsas5dgPjzgyMQa4ViPYqivZayfbsTMEKv1OHRT47cvlLLs8aDVLzdw5Iqnsjg
         2JBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419760; x=1798024560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=YAwjUv0R3dsZa9hPDaOHK63cKQgkGyZ2Pai0lcQ0ArwVqtMZnaWcDePGn7PZP854Wa
         1+ZBK03dDCY46ixX1mSmBB7FjUU3N0GS0PBcxy/a2yLQm23AamMvwbfb3aYRR6En9CRn
         MzVPs8ryyQFCzZP5AbzRQfRxxuQ4NE9Uxj9L2RmlN9xetlFNIlm8oPfu+Hxltih5fbuf
         GN/aaVDLJgTaVPfKRtbksmipAJ9tHi2rxQgj3Wsg4sKF4MGSnMfAU+iCfMD0p1FQUAb1
         BU/slLtqDFfl6JBDMxaWeI0fIZaLhgY7md1IZQRktHVr1+52B2eejFKaOC64MXH9lRHT
         C3IA==
X-Forwarded-Encrypted: i=1; AL+hErGGtNVMFHkCNAZF5mIQvzY9aaZdRY7vTBadFZAy0zxhRONRPOgi2qPDIa3mcrJhx29chMtrwxvRb4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uElUQIr92IKTXtga1mu2139TDMoCAaXQvGJUwWCVoO1cKkxEd3R
	2hB2S0PziFSnVzwQkgxXqttoGXa27OOL1ApmoFDW1hyOg57T0uP53rtgXumeHGVpljEyj+NQ6HT
	Optt5BHuC4OyZNNn1KoDYtZFcC0bgARZ1RSrom7NSo/r6NmjsaGmAjwCJcidCON4=
X-Gm-Gg: AZFdTZdtW0rOW6tVyPGN0GjAZC3VbnQVqai9SadCQPib7Og16uI3aHrkXyWDtOZQZWE
	Bw0jpWbeWhsNSy7sw4yin4QidfpTHargUXYfqVPDtKZpUmGaJoog6sVMZw0Y+796af2OloFp+qE
	uJMZ765gYDOwefYMqIhI8Uu/4lJ0hi4p3IeAAI1+uCOSza6P+4Zw6oK1UHxt1CRaZ3lCh45QFKW
	LEZhULlUyrcPHhLq3s9PO0WSsqePzqsPKS9ofRch/hVw48mu/zOR1vSS0CK2BscvEEqul9Set9E
	+3i2YNth/Y4Fyjzygf+NlqjRittKM5ecGtqJq5Lreai9mllBKUZaoMFmb/SfCkwGFPmkWNjLlFY
	jrPWDdXpd1D+m7PTjR65K8RMFLQx8clPMs0clVSp1NpNyC6SPotia+i1R7gSGRdO+FEhOsOiR3K
	IkL+RNlXpM6qb/vw==
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39539171cf.52.1797419759563;
        Wed, 16 Dec 2026 03:15:59 -0800 (PST)
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39538751cf.52.1797419758976;
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ecesm69789266b.78.2026.12.16.03.15.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Message-ID: <159fcd5c-df8f-469e-97f1-be8abaf26a3e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:15:55 +0200
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: SJ Park <sj@kernel.org>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org,
        david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, peterx@redhat.com,
        liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
        mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org,
        linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de,
        gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com,
        rakie.kim@sk.com, ying.huang@linux.alibaba.com,
        matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
        hannes@cmpxchg.org, surenb@google.com, brendan.jackman@linux.dev,
        harry@kernel.org, kasong@tencent.com, baohua@kernel.org,
        qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com,
        yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215151851.84985-1-sj@kernel.org>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215151851.84985-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2272f0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=lAoUk9JokLukCJM4c90A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: uQRYKYCgPLxb4e1kVpu-FlQbPZNm4SS6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX9y61J7dk6H+8
 1Wp8qxfU2MvWEWUc0S+JOG7I4VzAb788NV6nd5OsM90Zzz/H6uP9+V5ZDFoHR9RJEGhXxl1uBT2
 E6Ul3JHgQ0o5guYcyBwoA0ojDkP+CYs=
X-Proofpoint-ORIG-GUID: uQRYKYCgPLxb4e1kVpu-FlQbPZNm4SS6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX65ctiusZvUcy
 yLpeKMH/VX458yG1nyM2GpFk3UmSAYsC2tKZqlsbM4bIKD7tnn3uD4ijuHyBggAOZcnB7mZ/HWj
 MFZTwcXP2mmDM61sQBLyK0y/stD7BFI4ESfZaxbNB15b4xAxUBmLVWdXyIq4deO6XVc2FlAaB6C
 hxByQXYCsDA9YB8TD0kPTsSkih6fqBkSmNVTWb8K3qH3BIKwtzoLKhjXT+5PHsJVEbQ4Nksxpcg
 sMCwsLtaPNhf6wHAieC2+IDAIDrPATieAKOl0vYeLgr1HwhRBo3JsTTK/e0TXSS1VNvvC85eJPS
 CPyxLbUvCzuadAXg+OoASEruT0jLbwhCxCv7ytwakeYBMm7uoG2PB4dFwUgih4yKA4G04alyORM
 F2ozS2Y+GsMDqv+aNt80wcKwHpMeNUhw9Gz2yA4qMz/O1ify6pIcoH2Iaafg1OG1Mjs7GXO7U4y
 Af5v+P0iLNVUCceZPTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160044

Hello SJ,

On 12/15/2026 5:18 PM, SJ Park wrote:
> Hello Georgi,
> 
> On Tue, 15 Dec 2026 03:37:55 -0800 Georgi Djakov <georgi.djakov@oss.qualcomm.com> wrote:
> 
>> This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
>> specific zone of a node, so that occupancy can be rebalanced between
>> sibling zones of the same node under a user-defined policy.
>>
>>
>> Motivation
>>
>> On single-memory-node systems that use ZONE_MOVABLE for power management
>> (e.g. phones and other embedded devices that offline and online memory
>> blocks to save power), a hotremove+hotadd cycle leaves the zones of the
>> node badly balanced. Offlining migrates the movable pages down into
>> ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
>> movable zone comes back almost empty while ZONE_NORMAL stays full of the
>> displaced anonymous pages. Allocation requests that must come from
>> ZONE_NORMAL then run into reclaim even though there is plenty of free
>> memory one zone over.
> 
> Thank you for sharing this interesting motivation.
> 
>>
>> Nothing corrects this automatically - the page allocator fills zones in a
>> fixed order and kcompactd only compacts within a zone, never across zones.
>>
>> This RFC adds a generic "migrate into zone X" capability driven by DAMON
>> policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
>> capability as the existing node-to-node mechanism cannot express an
>> intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
>> of the same node).
> 
> I will let MIGRATION developers to comment about the migration side change.
> 
> DAMON side change looks good and reasonable to me.

Thank you for looking into this!

> 
> [...]
>> TODO:
> 
> It would be nice and helpful if you could share measurements of the benefits
> that you can get from this change.

Sure, i can do it.

> 
>> - Document target_zone (ABI + admin-guide), add sysfs selftest
> 
> Thank you for calling these out.  I wouldn't mark these as strict blockers.  It
> is fine to document ad add tests later, in my opinion.  Especially selftest
> could be added later.
> 
>> - The vaddr path not wired yet — only paddr migrate supports target_zone;
>>   vaddr weighted multi-dest path stays node-only
> 
> It is ok to have some DAMON features that not supported on specific operation
> set.  We don't ask all operation sets to support all the features.
> 
> Hence, if you have no plan to use this feature with vaddr, I wouldn't mind
> keeping it unsupported on vaddr.

Thanks for responding to all my questions!

BR,
Georgi
