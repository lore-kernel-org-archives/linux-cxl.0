Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616178;
	b=2XZAREOe6772xx11PobU2G+haCQHyUXPR4qX4oqvlnHvI6nLPvfJVNKFop8vA7ovaIkQ
	 AooUqtLeUADUx1GEKzVo+nBfkQQt4G5C+PxCB2xeAruf50ZDkZSfM9Z2W2VvOVaBne45m
	 4a8arwmjGq5MbeJXw718vkL/MGGMbByQucPoPQ29ru/rtxGpEY/8nOGxbG7XTlXAv3QAo
	 Lj/711lebA88tDRWKptzrYj+30jVQpetlyAekAb9vcg4faaI+pPWdu5rm92K1AEfGMZ1c
	 cMTv9FtNjTzd+Sfb3x4G923IAPQxyi18JY7inApOqLIIMaLXA+MPrQgnROahK/P//4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=BCQY0/USs2eLMdf/lHbDA0qzl/v/eLkJYlEpJ2wwbj0nSCPX1POoKmNoiwRrZ8rjijSe
	 29NfnQ29C0Um5L94xAyqVzuEcigOo94Tl0mf4U+tckZNkTayZSySVlDVq35/3F7AsVQEi
	 oxfEOAQN4LHv8wQlz/QQt9MKzoWiqhPnrtSVFXpePb8sltK1D2/XZnIqCJE6ZmuL2luMM
	 7mbEQt6uST7Vjet6vdyNX9XW6P37SdM3lmPZyi6iSicgXTsFCO8pXC3xhwqh1toM50WkF
	 knho6T59tXofqDAaZR+0b1OW0Y7MMA90YPkl+JO5hm4Ox449xzOxS8r/G1thui1Zlzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE3F606A32D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE3F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtv7Q115764
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaan5h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2602101eec.1
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=ZCTyX50nfsVRfuuzyqtFrtIIhUnAKy+ZrPsk24a9KCKUqB1bfrpSgzte7IjaSEO5eE
         ahlRkZ5rg8Q3MUlq7nDbtlr15gHf7rM9sZT458ucSenZBKPvH9c80gG+uUC38us6dUqS
         ThxPvwayhNzgiKHeHCCDm1TlENhjJFFJCOUyoSV6ZEF06e7lPXChE6PR4ItF+LbXGqGK
         sxvYZymef+HL1Vl3bIUgr/kYG7bxC7BSLLWK6nZDYddPYTHDf1X4lxfQkc8pJ0C1E/Cq
         a0oiXAHHq1jfpb6dD8RMUHyUXlEf+mP45PnTrKcCc8/t4tb5n8ldzoPiTtorGURee8C7
         IejA==
X-Forwarded-Encrypted: i=1; AL+hErG2lIOgHIwHOO5zfv1/GB6ddl139PT8X6jZlpVXqJRIP4V5trfjR9Df7E49Rju4Q/pjr56j+6Apo/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCj5E7UybHUB90M1n5Xg4KtVV/FpkoORK7qJ1+Yv1xnGZyP2pP
	FqjcNjXsa2oAUT3T/NTKr2gDh8QdcU+yvgPXJBe1k/fE9f+fn4/J1Csr+lY0+bPF11v+NJbmxGh
	i3Q6es0KjUXGoN2kOouE9rnAG/LY2SbyBiXdLv/VzyBtMZI8gp2ADwny3vT50z4c=
X-Gm-Gg: AZFdTZeUc6uoKUwOAuDn9O6b7bmN0fikXuNIeYd0SJpyHqzjc4sVJa+KHEYbATBId9R
	5hVBk58rtUUvEAj1Q1F2VBdi4BYCvkFvwLwwhJyy+6/c3ZA0/nfT51HKKUsfUNQb+OsVN8yu7F3
	N//iM08aWtCp+SuLRpWM87/KBNQXhyUa9Br+w4GjSW4uXe6cjTANWyICU8obaknqYNyEMPfdRW+
	PgCNRzbV3i/lJNMF7oheAA/q5SJ/pbE3IY8nOYrnbGL1i7E3WLZH0o5LnjUbzz+RE+p5mmLk0/k
	+WDIDksUaL4N3hFWJY+nTnEh3QjuyJkY2pk15olwOMLgIBx/GOD7nhCIcaNpoK1/mBFDGVwNwDn
	hjd5ayVb3Q3JbJVO2blpnfu1W7ry06WqId1JIqgaZOGglhPE8IfiPK5EvG515oC+OZbjYSR/yhk
	maxy7ogHp5/Pjg4s/hT1Z+tceYStNvv6dy7g==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010653eec.28.1797616175936;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXz83E+Q7ySwd7
 C6rKMmNgtHItWQExlXoQ8e5epPqmhhxEXRndpyQt1q/v26YtE2U3GYJhq+2KkeMkK7+M9CgYVGK
 XLKW9Buj3e6NX5N/mMA2zMwQUrSnTswejk4D0HS561oE7fQqpiN6mphKfVFhkO2Gja77N/UzNaV
 GdK8wwv9tZ/4Yc3yzqPj0Vo1MBj22f2g5ri5mR/ooShkLVAD3bvx7J2rqkWXDH4eBvkyjki7x8c
 snC/WXwIeft4hOnXL1XzSzADL5It7TtAtRFxkwoWaZ9+uuqN2Oce1MidVfwJMjTRi2gYIbOfQjc
 B+utJiJUoD6gtT6+OHB6dh0Tix8ziQ6BcD8UxH0yzFwPTNH2xlxOJmkX0o6Y0EBUr0tn5xP0fHJ
 TTMDug+adW5I7A3ZsRO+/0Jd/JH/jYVY61H6xWBtTKVfE75V4VGh6nT6/1uwTbGTGtXviMgVb6t
 V3+fIldIqNu27eMvwwA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b257231 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 1XENzqNia41_dkguUljoldvJy8hCuZ7_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX8h1ZN5GyOitE
 JRYGUt13YbyUs+8/qSsPE1tmsn42Fo+TDiJMwVRlvoEEFbz9M5yK4EOokUWRly+5mR5Wi+YL09P
 m7S86rcWJKFydGnCCbtUAlSVQz64vxg=
X-Proofpoint-GUID: 1XENzqNia41_dkguUljoldvJy8hCuZ7_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1011 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


