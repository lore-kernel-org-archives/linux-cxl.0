Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415873;
	b=229yr9QZfh3UzNLHhqF6GSTjbO2YuJ/JmFSdxk8PnNyoCyzXkdjkgevrWllkQU5rJ65Q
	 Tpii2tTLOycLzhZBZvqIJxGgYlquOGQ+ElqbHd0PenGzAzgvpeNKaBk6nedLHeaw/8XgC
	 60JV0xiSxkQSWJ3BS3V1BCuLlGLSXF1MyW7aFGNExxjwjiT6Dn8r2siM8rTrSlAVLkHBM
	 8fydD1rkTFzzHb3q5qx03oyvVuaGAR3++DGKYu2JSaVCjw78XvG3zFNMqXBpz87d5f2K4
	 S4lHDtWk+h9AIUW9i3l1+0nKVfMx1hkYPJiXEbk56hbMn4DtJvDkj5wWg3G89b9ocQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
	b=23vHi4blQSTR0T4/uUdrzov3tmXkE1dm3p74uCxZ2uOnLglc4o/tNK+DeC++xhOsPtwG
	 chfKD1irHCMLTcdGOn+mOKgfElN3yK+Tx9Pwhfyf7iFBVS8Fr64wfcHtyNbnULfwrOhn/
	 gXSAgdKoTwyrFvGHxM5GBuvIF5LxVFhfURy/lrw4RQXZCbMNiTeSFW4WoYV82rj+hg0D4
	 ZBgAuRfwlos7Rl2ziyje0tv5/0zfEqlcuTFDR0xnEmTK6cPIRMbwjsi+6/ku8NEpMBCVO
	 yjEDNph4o7jDKXvEUy9XElw3iegnSyZK0i9ByOHg/NJzboGFjH0ZxsGgke71bBGD8xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J+Z6qMK5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516B6606A321
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 10:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 516B6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fp1qnakr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J+Z6qMK5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BAa6972937
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 10:11:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=; b=fp1qnakrrwTXx68+
	2y7fN77w+1tsY1BBN8MaWRmJSw3LREdLRWq5CoPd7CJ27Qj1UmSazW0HQPK2b9XO
	ioCvAEecIGRKQeJBpMgJswYg8LBUHPr8gAQ+AzfeMtMS7gEUd1DmZGS7p2C7Y7Sb
	xjwS3SCkQ7EbsKXMsrct1bfSHYb+0J+TPufszQTq+qtIHgYge/9SBFcQ0bZTQF1U
	0DRWT1sYlOJpKSYRHH15nmMGesTBBE0Ugq61eFCh1xvb6t+k0wB8eO8BspksIbRK
	d2AvdjEHv0yUlw9jvHDk7+E17kxvKOC9j7Vxlb47sXV1H1W1HMovYP7JSu2FoQQ0
	C+rVzw==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvk7xu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 10:11:12 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dfb7ca12so31098236d6.1
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 02:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415871; x=1798020671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=J+Z6qMK5iSsLA6vnUjrwCjZ+LKc3GRRYVqIaeGxFOrXdF7t8LZU1P+GJi2MrWl1+7j
         88I5WLaYGBZmt2h7MeP7HMG447fawZvBvBTCgHjcsJAyS9UtwXSJ4DfQVnN2QENgCOBp
         IeyqvnuDm1ezRrG8wjoXvCzyL8LcrJnULyylMsyh70B3MBQwjAxdcIVlEgvFE4C1F+Mm
         tLqsEtFejH8C3VfMhWGOu2cgc3QDQD7nz9Y8X1EBHbpc0RnYAhgiK+X7+evPZVc1IAbM
         BiWniLVg5JSbfP35lo5mhhY9ZBfec3IjATtF+Y5BG5GVj3ppEwFtE79OSIqZZjVZU/WI
         L1Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415871; x=1798020671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylkk4o6oqr1rmqBzpvHBCC/6HeeJymy2ORPW/9sDao8=;
        b=v5lQWroaFX8+SEYIC6J6EDj+wJ10yiOqcHebc0/CmX/bWa25hdREzjDQu6l8owoqqm
         aaNeIQHZJZKgi/Xo+TX/VgDx6pWTXL6tFxb3t26mPqEj9Y203uTEkCtbRU+Vo/K7QMRo
         GUgw6BMuHbmkjymfCN4DtITIjYWS0hzgY9bM2z5HHe4qeM0K1lKukhxkcxZBhETKFdnF
         2oUha1ra0nDLJzGGWbFMRPPyqXCxQ9LvVzektyLL7E5vWplJ9GO2BbD4nLJ2SWl+QOBV
         t1aMZShOs8yXXxI2lOjunrOdITZ/Ip0JxhdkEA/dU8yAWV+76OQF+mgF5JNVLrTLn8ty
         58SQ==
X-Forwarded-Encrypted: i=1; AL+hErH/AZ/d3i0VEGHgFKaGoo1KJ6wpGdcFdQ1c5e0Nj7nPqyCuHzCPQaW+ie4J5AcCx+glIvThA7+dSc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM+FKuPKdGMzGfyWrQTbquQQgDAR4Bx2RLn8P9bl34fRII3Jdh
	HdIVtXPdlVlt6Q0r72wPxxjw5MfnnCv7Om69z/VvFokP8NnkXrtUEXj3BqIfTRGoXDvOtp3F7iq
	OjyrCX9LBhHWb1HY9mlVewpUvwT6Q0eu881/4PNcQk75w0cgs/bUovtyiiqTjGxQ=
X-Gm-Gg: AZFdTZfmz5bj1d1CCD9neM5tAEabzXqvsoEhn6ZpoBdEB+rn3dgkOclSzHq3pjZWQiE
	ww7v+NhUsgXRXZTYmvlUvek4kRY5OAwYqJCbSd0JrMKr5p0TmmV2Rtpn22PfqwUnv8PnIZGQYMz
	dBbvZqB20Y/Fkm0ggUayHai6jfHzE6fuaBPyrFAHIuirtEiYzmRMYkVz+4FkG/jF8OeEJs/cRnU
	JWvvMU7LNeeIinU4vzUqoiahveHyLYnqh3sG8WcuQzLt8HB555CG29ANZHB4EYrft2jAlXm9fj0
	etWDZeJ+fFZn42mUAr6sydd7WoSkcmU+N5SGtkxL5MUtkqOsGK8rvSV7G6N8Ndb4U0Dfpskjrp7
	SrYupLvd8YshRBGN+hB5NrIOnrX55C+1Bey6g0ZRUkXHaFfIXa0PkIK5wA4DPoJ8IPFZVEen4nC
	vQqk9FhRFabR4ahg==
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20188521cf.21.1797415871464;
        Wed, 16 Dec 2026 02:11:11 -0800 (PST)
X-Received: by 2002:a05:622a:5ca:b0:55d:8486:8fba with SMTP id d75a77b69052e-5603ffc7e6fmr20187821cf.21.1797415870810;
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28459sm1635492a12.15.2026.12.16.02.11.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:10 -0800 (PST)
Message-ID: <0f9ff2a9-d812-418c-a494-348b497e309e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:11:06 +0200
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
To: Jin Jo <jinjooo0321@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
        linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca,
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
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <CAJBmuSge1pyBKs1xBDC6Fz-u6tacw=sPJG2fck6y69uGXhsgAQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX+/DLFNfVibA0
 0oTvMArzbUQ1bjj5Se730Yf7ADrIqwN1Wwhu1EbdB3hGRCTAlnTMLqBpiBXG13AfEqFJP6bekpg
 LHD0IlKLq48oaqLI+pgkaGfM0G0GLNc=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2263c0 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=qOQG-nqM748sf2GxuccA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: DZvx3eoqWgUg3D8ZfbGk8Hyp5qqwY5dM
X-Proofpoint-GUID: DZvx3eoqWgUg3D8ZfbGk8Hyp5qqwY5dM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX1HR+wENEceKj
 s9lzlXFABY2eLgPTk9tHgd36lW1tzGFLASUqvUbMq8h4mU3yXE1rKc7XizX35czELEAdSlAt6qh
 BO+sPzVGIoXV9ycwi+RoVe2pfM/qddcm7eeubSUyOGBMAa22gmV1xB3t9Z6HT8F9wg9mnN9Wmtj
 AU1cvH9Kj10gH170dKSfYfnprjWWDOnRkYRgmhTKGEYEeE28j7SxLLSEsc/A7yM/LQPgosTzfhJ
 O58i+YkcFBnP/BSfw3fRcsJJU2atqI5tixPhULaZzMaDqw8LhR1swAfGtnlfJBlRtNkZBMoiQXB
 hmih3z1l84E+pmgFaPdvglj7fAI7O2iEqqeRuzVoQzkWqiD51KVvuysZg7JqyXXGkNrNILIKuMf
 sdSHSMih7WFEBVs/ccoRk3sEKqQ+jpC8sdm0ac3d5QW5FRrkwh2mRHP6ipDMOp2JN4aYE06Gm+4
 efWtV8pOyXZGMmigWaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160040

Hi Jin,

On 12/15/2026 5:11 PM, Jin Jo wrote:
> Hi Georgi,
> 
>> Figure out if "ceiling" the right exposed semantic, or should it be an
>> exact target that fails rather than falls back
> 
> I think an exact target would be more appropriate for the
> ZONE_NORMAL -> ZONE_MOVABLE use case. If allocation falls back to
> ZONE_NORMAL and the migration succeeds, we incur the cost of copying
> the folio within the same zone. With an exact target, if allocation
> in ZONE_MOVABLE fails, the folio stays in place and no copy is needed.

Thanks! This is a good argument.

> Is there a DAMOS use case where falling back to a zone below
> target_zone would be useful?

Probably not. I will take your suggestion.

BR,
Georgi
