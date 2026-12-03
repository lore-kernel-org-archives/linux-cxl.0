Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335318;
	b=VgfDF84hkBqC+AYVniEDoT85UudJ/m1+Y6c8s1JrxNqXLfcsPGtXA3hPlkVyEX7aht3s
	 xhtNpd+HMmTslXzYnQ+C9fjtFV8RddqmXHZljiPSukTZVwhCPqKOqvn0q+o/bhdKe2ZqW
	 pPNuNLliPjuF4NDSZYjSmwKbhHbA/x+Y9kvcTTP7OUeALAbgdM7Hr+8k6qKvisfRFfNyf
	 kgqBIQF92wUtDvnp798KMvH8h8cRyvJvmOltBgKSS6+knajc1fJcYpmXsIT1jVvVud5ad
	 rpG0gHYcQceghxEMc1KaFAvBHofV+Y3arl3mTo7DcBB/dX/izZrcnLXZ/WM1FnxPmiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-QCInternal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l2BXS96+rJ2E7wQkbc2wqix+ZAIsNGDtThK8C2dr5iQ=;
	b=vvGK3kwsI71f2NvtaMacyJM2mtIsNQvtoAl84zgt8qa+QaEqO5/y1pl+IBczkoAkxSRr
	 207sXlbMbOCWqhQTXzP5AKW7KFPdgXx4MBsNC3m+HnUxabINwH5Oyz+ftdAjYGc7yzGfC
	 ZpovtXc+2b58Q8hMGJvZw20DdDjAsZdYrDQIqyUifSwEDKl7CZUzwenTrJPubQErQrEbI
	 kk4EIJFV3nRLYPuOVD1KBRYVKsDNJTnj1V27wS0inMVp8mfUHq2Caj8QD4sG92gPnN2j6
	 tmVU4W7uD4xMV/0QVTt5BPKLnacw0Z4vmMBxLM01zI7dc7VFpLkq4BGzLkmcXEJqZzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Aa6a/wxZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6EEE606A684
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 22:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6EEE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aa6a/wxZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6JCY1262684;
	Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=l2BXS96+rJ2
	E7wQkbc2wqix+ZAIsNGDtThK8C2dr5iQ=; b=Aa6a/wxZRf0rUkzPD25iJ3JvIUn
	269/8xQLGYtoo8qR1GmwRSlv8//sJVmTCnoLnyumMunYneW8grck0IR7hwPIqALx
	Sr4I5b5at8s9CaPpZ5XitKC9npy6RZcGabWby4ncNb973xGsegNQbpZXkvHo24aX
	47cPQkPv7qL6iHlR1YFhJo0uvMzWf+HaSVaK3tR/xrDlfXhaVsK9tlJdO5VY50DM
	0OGjS11flCdTojq8p7demJvB/efz/nrdILwWA+SbTd0sUwF+uLevt/Xxt9fzCYq2
	XWxSbkt3AnNRdEJNFOD1gCYGXCJQXj2UwsaezO/f7U0StfePHKRJrTu3SIA==
Received: from nalasppmta04.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg2285p3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com [10.81.84.69])
	by NALASPPMTA04.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6B3M1Nrp4050265
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
	id C3B4824E45; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
        linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
        qemu-devel@nongnu.org
Subject: [QEMU PATCH 05/13] hw/cxl: Fix wrong error code for out of order event clear.
Date: Thu,  3 Dec 2026 14:01:15 -0800
Message-ID: <20261203220123.3082009-6-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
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
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX/dcbzOSaLTDr
 EHEToy+ijBWFjvOPdEAOgNk8WZhBidmVhOaPxiuiKiKaZKWT7Y4ueYAbGeWQN8MIW7V8J3yOWcw
 EzgKBztV5FhJ6XYlCKRXVug/mDO1nNA=
X-Proofpoint-GUID: OWJ8uR5pTVmxWKAqN5h3zhSUvXzKVDW_
X-Proofpoint-ORIG-GUID: OWJ8uR5pTVmxWKAqN5h3zhSUvXzKVDW_
X-Authority-Analysis: v=2.4 cv=ROwmjIi+ c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=kNMklCSsGeWFALDI-EQA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX68XDP0JeN1mf
 WSXBwYYfPDNFDrhZJ2dQKOhRE9RPuQ1+EHVB2iENE3fpc1b05NnAj6oMTzeEWxKO7NeM9xxbmJ8
 LEJHwIN5HxmxVenE1ITRczBijNgU3I/3o8qtqec6kYCVpDGfePG+4mG3iIr9xpEIVpYDW1qDiCs
 XnesFE+vCAqZiSh8PZc+ee/4q7YJN/NQXNaI3Y525xecVYHjs12QJibB8I6kmxfJxZGEElY6hjF
 FFrr8i9iBgPsUaA/dBHwalS8Q1xE5NHRxk4VepOkyadDcQtv3m42e9g2VHRTXGWOqILQ+B0rzbh
 KDY6N+P638d81dsNmSoGBrBEPmucYgpPsu7UPBVtGYFb1MAdARXYzD1Dp+dZDadfwlPryURh2Ya
 Yc3nYcl9YFPV+Ed9ajeRjg9P04VVJ0SIV3p9lihTH60BkiklK1X7hyvERhpUqCrEtl1F7w6QEvi
 FXGyVy1WE5D65XGJoWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1011 priorityscore=1501 adultscore=0 suspectscore=0
 impostorscore=0 phishscore=0 spamscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

Minor issue of wrong error code returned.

Fixes: 22d7e3be0714 ("hw/cxl/events: Wire up get/clear event mailbox commands")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-events.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/cxl/cxl-events.c b/hw/cxl/cxl-events.c
index 5356dfb5b3..9302d55321 100644
--- a/hw/cxl/cxl-events.c
+++ b/hw/cxl/cxl-events.c
@@ -223,7 +223,7 @@ CXLRetCode cxl_event_clear_records(CXLDeviceState *cxlds,
 
         /* NOTE: Both handles are little endian. */
         if (handle == 0 || entry->data.hdr.handle != handle) {
-            return CXL_MBOX_INVALID_INPUT;
+            return CXL_MBOX_INVALID_HANDLE;
         }
         entry = cxl_event_get_next(entry);
     }
-- 
2.43.0

