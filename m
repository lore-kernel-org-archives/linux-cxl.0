Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542237;
	b=vf3Kbp89OiEgvW/8akTcXTKWhFehwt7gtC3cbC/AL0hgqNwgcdpwhS8mkzQXl3JCtCyQ
	 W9tK6oyxH/0KXDntiiMCC/Cae4O14FpTCRmOBe9MTkLm9AFH76twwbRME9kNZNvysU8eQ
	 /1NwG74Jbpwx7xY27Fqlr8LNITZGgebtNu9cd2guKkutgnWJmaccvsUFRpVU4frvTBHeI
	 dSABIC7tRghKlQNRqow18NPdWusMLvJqhfvfiTBqw1OiU1Tt+fuhzW1YtAAOweADi92x1
	 AIgFF1/KKgDCFmiCnZlBG/RPA6bx7L0TG6SrwvURSexAukwdP7mNxVb7ywqHg82F1Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VXWsye8EaRpU7pzHE9qLEbfq3uY/j+0teZyp6aHEeAI=;
	b=eL/4r9SaLWb1KCMp7k4Tm/qTZn1OVngOth6Cy3E4r2cn+ZIbm3AnCU1w3wg/jwngxRDz
	 QyyCm6uefoNz5f/GOzjDvl6JD3hwdMdpIa6lbDPzcWkDOy2URidDuncmplh19B9OppNcV
	 f7MkZFklgC87SmHvAXgGqtp5WAbqTJy28JNZiv90UzFmypvcJZTEaU6MCBMz+sAPYMjRJ
	 itt1C8YjbIBZRxGeotVni8Z4CVXTOhad+97MRG6ToiMrD545ZYvDPq7byF11AuB/5L+4o
	 SIsvIPFhD9TBNuMKqS09Vua1craJPsJaiTDYuZVcPTbecRTHWjjb0iXyr+kgT7zacFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV9IQMMU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmhlMKGR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956AB606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV9IQMMU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmhlMKGR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJalvO1236818
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=VXWsye8EaRpU7pzHE9qLEb
	fq3uY/j+0teZyp6aHEeAI=; b=IV9IQMMUltWtG+xADZh4zp3WykhaF6f/YvH2Rf
	jSC9OA5hjYd5GTXsVOi7iM19IghkRVnj0apkWrHr1uTf5vBrf7r6bCCusFZRvZPS
	9Z63o5UMX2L5Ekg7UFykPHdGmU0fsUkkcQQ9+s32b5WYHafuSOgeEPspysas2aVu
	yKSodQcR6zEOXe55qr1HHPY1RU6yUN/DOMwp2lxyrXsQHIIMx+GQsIQPPsy+SsSZ
	H1YvO1xEdvMyC5arTHN40Vve/wAkFnfPWIqjZPrHwq5PCUhHUAk4ujAZ3ywbN64O
	MJAH9phouFQAhi+7UoSQfu1x9XiqxMa3ZrVGJvjuKCsF6DUw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s2qap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:15 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03d2856b3so350522e0c.1
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 13:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797542235; x=1798147035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VXWsye8EaRpU7pzHE9qLEbfq3uY/j+0teZyp6aHEeAI=;
        b=bmhlMKGRJ+6O5/ThIT8OjuZnmIO39grt8AJ2A0ETwiHqR6A5bDO3/rNnQs1VTWTP95
         DnW9kQZl2g9hfzobKyzKT9nnFZcjTKSIgEu2CgIQpdTL05B+yYJ7ub1KvasIpTV3j2d+
         7rkelfKnuQpUQvQgZMbGpLc92z7kOu6dZnrpiEtvq0acurOuOcZ4HRIZZFvJWTs6fcYN
         Y0v13984RqbkSgVjE+Lp0qOk/VyP0uYjF5B0+Xl2G7rXuBAv6awDWjyqY8g0UYRMuGqj
         cegN0Ex1ZcegqXx5a1Xh2UF+EE5u6WvuFRm5Ww3P1D5rMKTRcInVGiBEbe9cAzL+307l
         JKfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542235; x=1798147035;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VXWsye8EaRpU7pzHE9qLEbfq3uY/j+0teZyp6aHEeAI=;
        b=HiVE/uXy55MbLXSTU/zHUbU5NBRHrTSoyBpasXPkeHzweGvAxciAT61x0k7JDyNZAU
         LNzLNZWFCKCei8XIjKAdIY537fI13KeZCDSkU4Q2QTyQcjYlVL7dVUU4HlVMHg8ZI/n1
         nb4+Nmb1SlVnl3OPPAdX65jxv7Kgvpembr38Sd2T0bKcquGUIUm7TmYhZY+yUajpCNtX
         VrgT5+E8vzMUziu/4loCakb7/SkVDi37kWMHqWs5/TPYF2cGJixseGSaLL4RqR8AAXiF
         pXVo9S/fLv6l5k4mBHGlOle9rB62btFLvzVTLlJik3sYCqVXjHykXas7wP89QdsUZ2mY
         q6fw==
X-Gm-Message-State: AB4q+uH6wYKkJz9/741Tg7jZlCOrC20DQqjNgt/jhk9/Ns4NJe9XmKyV
	mwkxgf3n+AycpVrjmIVYNScmPt5pyA3afBbHYe7SJx2/2w60aNmYr5twdyEsBdt3vBFBgyJqvWJ
	ZTS1EWNn/fZr1rnqgFTheckkjOlyDHP87fpIP2YpKxSvFo8YYx9ptgc9UpW3P8pA=
X-Gm-Gg: AZFdTZd8Zl3WeIk5v0/L88iCjAwvr0PrhpBgaAoDpgLg56IIgQQ56cj5xofh+ddifp5
	VXd8Pag2wwbR2unTNau30czcSOEDfIAMoXtaeFYFrtMM6wFH/LoUbqUUXcxzu4sZd+QSJkxDbhP
	HRcVrvh9RVWgFV6CdCSjs3cObNzFi31EWYLz4fbt9BTYPRBH8O9yqSfYs5+Bcmt/k2d34QBHJDk
	nszk6Kb7bdO8PPQYDBOgBvCxPKustnskwTyfoEcY0XujdhwMUsR7Np6r12gv8i8TOHIfrO94Vaj
	uQwE0VcYr6lwSv3wGbqq3j5JwSUlIuU7rA0bMDvvCYNvCQSX3YM8CDmNMTlBWtw5phwEGmncthc
	StNJhyU8uHed9bkRqSpx+2PwgUdtfdfMBYtmC0y4frTEcQ/9m4ClOh9PG/zvaMTp2IImKC1CpRC
	TEGOC0ZkpfXWMr9FzGiwzY+NkJ
X-Received: by 2002:a05:6122:d18:b0:5f0:4a0e:d285 with SMTP id 71dfb90a1353d-5f1bfb58761mr1826308e0c.14.1797542234666;
        Thu, 17 Dec 2026 13:17:14 -0800 (PST)
X-Received: by 2002:a05:6122:d18:b0:5f0:4a0e:d285 with SMTP id 71dfb90a1353d-5f1bfb58761mr1826257e0c.14.1797542234126;
        Thu, 17 Dec 2026 13:17:14 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm6952885f8f.5.2026.12.17.13.17.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:17:12 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org,
        Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-cxl@vger.kernel.org, Anisa Su <anisa.su@samsung.com>,
        Jonathan Cameron <jic23@kernel.org>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Junjie Cao <junjie.cao@linux.dev>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/3] hw/cxl: Fix PERST# handling and migrate switch port state
Date: Thu, 17 Dec 2026 22:17:08 +0100
Message-ID: <20261217211711.70009-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: l7fAbk8lqImTUt4MGTTrenBO46S7kmB0
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24515b cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=fLQlA88Hr3LIFeBuQlMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: l7fAbk8lqImTUt4MGTTrenBO46S7kmB0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX0HJu2brsWdfo
 7qAVD6WDWYI6MKHiZ+EY5PBKk9yYx9JVBIhDaW6ERNnntmiT2yJ8qKj8ecybTVPlGjo/9nfIqCY
 QsFyqdGC6DdIbXAIU8dWoK5eFcJii0FgWBpTxgJDL/AiwsDMm736obirajxVCV551ZyLgPIYwFk
 s1jxWdaLKdpjP8VsKO4FwHxslhaAJIbt6Ky8aNmBYZsM75ymy8794OZl2wAciQI1tqXNay4BrMX
 UQoa/n940FHDfqMszLgE+63v+GIExDxhpGjyecdgokBiYu5GPNJDIlskx7VtSsLw2DPHv96UbjP
 tOh06mbRoA8jEIlhjbaD6yclWH69k4M5l72hfL4xqoAXZlDqR2Dn1jBNHiaeRmvIDsBjM1HW206
 2eYcHJoGDzNBVqaxZDIG9ncEPfgkSZaJ/cata3gtdHH2wcSvCi/GA2UnW0QrMCfQ7iGG1c3B6uQ
 FFnaBDbLSHMo+6WacUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX4elYLL7Zqq1w
 1HuqK/lZPyCxLcR7GGzll9deW6dMZejABAqmyp+rY/ZnGnjALlC6zLokFICsfSknNVN02lwOxej
 P65Tas/3b9iQMmsnYPSFG2T0woqTDfM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1011 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170084

Fix PERST# handling in the CXL FMAPI Physical Port Control path
and add the missing migration state for the CXL switch ports.

Get Physical Port State always reported PERST# asserted,
because link_state tested the (never NULL) perst pointer
instead of its state (patch #1).

The assert thread and the mailbox path accessed
issued_assert_perst and asrt_time without perst->lock.
Found while reading code for patch #1, not reproduced.

CXL switch upstream and downstream ports had no vmsd, so not
migrated. Add one modelled on xio3130 and gen_pcie_root_port,
plus the HDM/BI component registers.

Philippe Mathieu-Daudé (3):
  hw/cxl: Report PERST# state in the Get Physical Port State link_state
  hw/cxl: Protect PERST# assert state with its lock
  hw/pci-bridge/cxl: Add a vmsd to the switch upstream and downstream
    ports

 include/hw/cxl/cxl_port.h      |  9 +++++++++
 hw/cxl/cxl-mailbox-utils.c     | 31 ++++++++++++++++++++++---------
 hw/pci-bridge/cxl_downstream.c | 25 +++++++++++++++++++++++++
 hw/pci-bridge/cxl_upstream.c   | 22 ++++++++++++++++++++++
 4 files changed, 78 insertions(+), 9 deletions(-)

-- 
2.55.0

