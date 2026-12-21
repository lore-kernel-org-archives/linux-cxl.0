Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874799;
	b=IGUcOcyiXbE5j9p89BiqilnXTDl7UeQVhjdpEIWyEmFIPRFTytdfLE15JVbVBu7QHR5y
	 8/WmNsJ1J75WJVT+pFCsn/BROZvqlcDcIUKRUvvUeWGQGhSFm5iOSYsTMyOlvkHWxApuP
	 feY97PrLJyL06wao+RgeTiAHn4TAmYYCKuLuXqICMJ2SB7s/7Qf2B3q/Dsae0vHUuUnV+
	 62bbdKRdtEsY06qY2N46K3vaKySSLOS3r/bpZtEv2ePsI3RsIn1pKYhABRb+grwr8xhpN
	 yct3feoDA2rEER6AdldkmtYEhzuaNAJkHVsjBY0M9f242jfxu9zzzJaP/rDUtq3Ad7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wVkpaq6vs/sSUiR8fMPiT3d/TtlWQJoEIXsXW4tjERg=;
	b=EFVwXjorqI5Pqyl1vANTIF9ZGQQ2aOCR63kFMoOIkLOjOMQCtzFqjXnIm7pKQZRZxO+7
	 ESHtMwho0Xk5ukyP1jUChdxDl+uwqi5dM6J1UCpG8SQ4xQxUU8oztgRLwpPg+xL5v67Fg
	 2Pm5cpHWnhMe1iTKzsFhlQIUAUue6SS1q5lp9cLz5njBG3Ne+txq26lBtOD2+tuIxEMl6
	 fsqy+g/k2Xj8o4nzsnGNobkFB8zyQOUIuokRGujNHE46wnliWY7IASKxNh5V1id96850H
	 oo1/8UTMFwZ2C/nW0wC+5ChqsKP+Sqc0Mpq7gFArvOMfe4upEYPLfPi00AyIH5UwEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8BEIlo+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K/+QiLL+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E646C614B295
	for <linux-cxl@vger.kernel.org>; Mon, 21 Dec 2026 17:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E646C614B295
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8BEIlo+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K/+QiLL+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFR8Dw3778547
	for <linux-cxl@vger.kernel.org>; Mon, 21 Dec 2026 17:39:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wVkpaq6vs/sSUiR8fMPiT3d/TtlWQJoEIXsXW4tjERg=; b=g8BEIlo+tJaIZHpK
	sQ53v7syAAPp+MiXyWytSGGyY1VBP9vYj1V9X1nbgH90TsO8vxFrjSp6ecd8No7W
	AooSBKofzIAGGxMdphMuskR8Xt3Dd6RcRJk4iYRWuJ6QbLVKlNqA2NU7AMfMh57r
	N48X28qxeyubF81x5usZHKwl6RnnkMRLn1+v/txCLRTn0eEs/dbvzge5nJEWu5mw
	SiHW7HTmGEdHaH1tiACi5/E8zMmtNtODbCsJmBI19T29wrlAlKCmdMEpnTM/jo1f
	twPQQoyCqhQNdoD23xInM+YQbsgOlX736czKAxM4nR/cI0yswtcvBUG6GuWdR8nu
	9cNihg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s0nfu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Mon, 21 Dec 2026 17:39:58 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd000so9704193c88.0
        for <linux-cxl@vger.kernel.org>; Mon, 21 Dec 2026 09:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797874797; x=1798479597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wVkpaq6vs/sSUiR8fMPiT3d/TtlWQJoEIXsXW4tjERg=;
        b=K/+QiLL+OtTIH2ybFcAmb4Mge2flXOaS6ZY8g6IgznlN+Ucuf8/3Svd4CKsWSzIivN
         ZiZP0FoM0lSbg2T7xJ3KV72dZUNBxGLYAssfzlGVFMId4d3KeTLQJOB591ivoTMHelPJ
         LH/tf/IisgSLfwCHdzFpbkkXkQfjz8/a47b00BVEDBdiW1IrZZOMvx3ZxscM25bAs/M2
         n2SJAuY8ZRAXl2u1QDQ1zhmZiBkWRWI+5ja0A/nR8nkIgSBJnG+c+73pArrQoyQzceDT
         8E3M7EGwCgxxktlCVbJCD2XoU4qzJ7iwH8QbF2gYMbPxE35fpkP0AijSY2fm/hefCiK2
         aASg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874797; x=1798479597;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wVkpaq6vs/sSUiR8fMPiT3d/TtlWQJoEIXsXW4tjERg=;
        b=rqnRYHrBQKCiUw1xWz0ZW2WjMwRkKAPuHXaVJmqBlHv4J3dUlkeSzLjJLyYYw2r8gL
         0dW65tA1+2+QQ8xWg56w7+QzjKVmzd5KdV3yjMaVMs3LnQ7uHQTNqd1RgnkuLt+cI7kJ
         AGQC/2U3faKej3jW/100TeSbaKMOyl9CU5V8XwbC00Zdcx6UkiUmLfcNpN2M4f2vWqQ4
         vlRnIyHYGt9SmzvZN53AwdilZ8TUzihwuUY5OXCxwnmdiy7ES07d7OhzyaNkPccW6g3h
         jYM/ZZsTu22b1oAyisXMZ5qMsbcUMtR2hJufMmvVmriXTEZL7BRs4mw6FPffl2eGiPoD
         cvyg==
X-Forwarded-Encrypted: i=1; AL+hErHACJtd5XqfbGz+bmSD9u81O+HmXG1mSWFhp+qEv7BYIaNbs4Erksr6GQgUqh8fX8B+qfeyHIPA8IY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB8vm3qNxJxkwwXUnphMc83hND0xB+ErVzkhj13i3LHwWeI4ur
	j7twwhkt4n8PwH1Gmf5Ym3/ow3MiyGO7ee+nL25BpzhL73+ZwFLty/hu7ezn3d3Zw8v6Q+k6m3M
	DvEKkA+YPg3XXpYmrgb0zZENyJduYHum6z90l6eWVIi5ynsz4a8e2tBbLZEDwLsw=
X-Gm-Gg: AZFdTZegWQqbSU7frlw/6cYDVUd+GnwUdZSUJVjcAd1FRwXckCSe6obEJEXzekQ/T5p
	G405xaS1IF3VcA3FTUFue6Ae3JTPg9mt90MpTqjL1mZJ1i2kGPh/0J7z4M2R+FJPVfX1DvKs6TH
	6RdqUlAGHaCIAbS90sRBcMdRhkLEYjX+RWEvksy9m7LiA8BkaStNHw0s+nIpAN6QUaAez7ZB3yT
	2fs63GyL/QdK8oSjYExpqeEqbv5tSD8m46oMNi8R8SPojWzDZ63HgneO7U/jB/0aBpmtTsupKV5
	z9FBPGakU6+DQmJKh9G5Q8rDfsBu0kIet5xXMo3Id97otKaz+vWbOEB3SbpGM4aS1ASymjQqYJF
	YsIN2XgaHp2+fnmRKcPWB4vZzclibs/zzAr2GVYJxbJcB3TUxzW5mrM0MYR0qLddmbCktdwNfY0
	mQ7qALb9O9tsk=
X-Received: by 2002:a05:7022:b156:10b0:1b7:89dd:56fb with SMTP id a92af1059eb24-1c14fd130d8mr7595813c88.26.1797874797265;
        Mon, 21 Dec 2026 09:39:57 -0800 (PST)
X-Received: by 2002:a05:7022:b156:10b0:1b7:89dd:56fb with SMTP id a92af1059eb24-1c14fd130d8mr7595780c88.26.1797874796693;
        Mon, 21 Dec 2026 09:39:56 -0800 (PST)
Received: from localhost ([84.67.163.104])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm30663933c88.11.2026.12.21.09.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:39:56 -0800 (PST)
Date: Mon, 21 Dec 2026 09:39:49 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Kevin Huang <kevinhuan@nvidia.com>
Cc: qemu-devel@nongnu.org, jic23@kernel.org, junjie.cao@linux.dev,
        anisa.su@samsung.com, linux-cxl@vger.kernel.org, farosas@suse.de,
        lvivier@redhat.com, pbonzini@redhat.com
Subject: Re: [PATCH 1/2] hw/cxl: Handle DWORD writes to the mailbox Command
 Register
Message-ID: <20261221093949.00004247@oss.qualcomm.com>
In-Reply-To: <20261210120940.89231-2-kevinhuan@nvidia.com>
References: <20261210120940.89231-1-kevinhuan@nvidia.com>
	<20261210120940.89231-2-kevinhuan@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX47Ns9GdIebm/
 S2YB5Z5EKWFngVI/d8raKxca7jEM6iYQ/cRaNc7+FStWBf8EXwoIWjotxeDjdCEhKNo2l2azN70
 Cek7iDBOcB2FXnLDPmadDEuHVmbh7OWzCvC9BMlU3d5StrkPJgigmWOuWnnHvNPfywmAe+Y+uWU
 qxsLzcpmboVQPK9U1i4ZG0qHuk2uEmr1d/E55obf0tV8jLh3BrAHoMfAvDfL1MwppPCtWdK+Vrv
 nXtu7hA5k+YT18tx6KzEOBwwmH1a6SusZmYSsFwD4dAjwazkkfMu2JO+BOZxu4BlnE8H4724Bjz
 HBnQuxu8aFXgk0zHfp0gPuqFXfk+7ZdttaS6jHSJK1GZOnSqaTbEuNPmJm0lfCG21SdzEiqHhOR
 f1BZgWnlGk43ZOz8fylkyVQBf1FYuPDTJyYKgpT0GzJlAgWaPeCu8cmb7K0IrRjNUtJTZ1pvC58
 jckGgWGrlnF/A6lANLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX/+MK4oVZKiMp
 VN0AahtifOY52frxYGsUV3a/78tKGONsrv9qneEvnKUfPcivAA7THvPNwzV4imDwj/E4FK0cIxF
 Sgz3F+6G0xFSfHmFKhEUTKcHcaDAitI=
X-Proofpoint-ORIG-GUID: 0x31aW8WIOszJG4QpWvvK1PLIUV_48u5
X-Proofpoint-GUID: 0x31aW8WIOszJG4QpWvvK1PLIUV_48u5
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b29646e cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=dUrjJ/DJsSuunfmKqw4J+A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=p0WdMEafAAAA:8 a=Ikd4Dj_1AAAA:8 a=IkvaASizWoTkptNUBl8A:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

On Thu, 10 Dec 2026 20:09:39 +0800
Kevin Huang <kevinhuan@nvidia.com> wrote:

> Per the CXL specification, the 64-bit Command Register accepts aligned
> 32-bit (DWORD) writes while the doorbell is clear. Currently,
> mailbox_mem_writel() ignores writes to both the lower and upper DWORD
> offsets, leaving the previous command staged. Consequently, if a guest
> stages Get Supported Logs and tries to replace it with Identify Memory
> Device via two DWORD writes, ringing the doorbell executes the
> previously staged Get Supported Logs command.
> 
> Update mailbox_reg_write() to handle both Command Register offsets,
> using deposit64() to modify the addressed DWORD while preserving the
> other half of the stored command.
> 
> Fixes: 464e14ac438e ("hw/cxl/device: Implement basic mailbox (8.2.8.4)")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5145
> AI-used-for: code
> Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>

Nice catch.

Why not fix it in maibox_mem_writel()?

The reg_state32 and reg_state64 arrays are in a union.
Ends up much simpler than the solution here as just means adding
a pair of address offsets as accepted places to write.

Jonathan


> ---
>  hw/cxl/cxl-device-utils.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
> index e150d74..88fbfa7 100644
> --- a/hw/cxl/cxl-device-utils.c
> +++ b/hw/cxl/cxl-device-utils.c
> @@ -174,7 +174,16 @@ static void mailbox_reg_write(void *opaque, hwaddr offset, uint64_t value,
>  
>      switch (size) {
>      case 4:
> -        mailbox_mem_writel(cxl_dstate->mbox_reg_state32, offset, value);
> +        if (offset == A_CXL_DEV_MAILBOX_CMD ||
> +            offset == A_CXL_DEV_MAILBOX_CMD + 4) {
> +            uint64_t *cmd =
> +                &cxl_dstate->mbox_reg_state64[R_CXL_DEV_MAILBOX_CMD];
> +
> +            *cmd = deposit64(*cmd, (offset - A_CXL_DEV_MAILBOX_CMD) * 8,
> +                             32, value);
> +        } else {
> +            mailbox_mem_writel(cxl_dstate->mbox_reg_state32, offset, value);
> +        }
>          break;
>      case 8:
>          mailbox_mem_writeq(cxl_dstate->mbox_reg_state64, offset, value);

