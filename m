Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335315;
	b=Y4eWy5JaZUHEyemhedMvMmoc0P41bO0Yy6Wj8NSlMFkr+UMxgK5ci84wONmpQZKKmCmN
	 A5nyaH6h83sqCbiyw73R46oUlJv9e+FP4VB9tG5il+9gCA4c63RnV8pdJO6hqoIcmnxTz
	 EvT8iWrbwZAUE8ERCjjQoVvUkJMmLSE3WdMWn19tmTM2CU4HmtyORa1wGo5e2BXRydIPE
	 jaqCEsQ4CR9hoDwlHUKWryap1lr29ajaCJZ/Empv+mygLwhecHGCPVPLQQs2mbZW7LUyi
	 SvWSmavzLt5pD09UJH8ISG/BFKnssI49dft6AcLcAfrusKR0M5v4/l12f5S+1Oa0Bqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-QCInternal:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FzzfxKjrhYiUj/HfIMVvpDO+7JaZhys65RbYhtRmgAM=;
	b=WojJafB6De4Yq+x/FgXk7syHBM/Z4r/1cc7lON2t31oPW+p1Xj+MoCm/zqA2+SiGrj7I
	 /LSplcYe+asEQvvJq8LoLnS2yJCTDXEQpRxfan2sleGJajz2jKdanI7gzGMWcUvQVNjK3
	 BlY67VipqY60PGINRwBzqTh8niCbxLELAZ41OHzZUC80r4CzgqZRIpfC5uiHwEt4j5H2o
	 JRB5mEdSm/XCnbdEfH49eLhpu7+aVmkxRqUAnm1eLFUNlsxUUb8Y6s0CcZDm37xGs74aI
	 WwwirpGbFHM+bAS80id2Nuxsqkiuo74oKT+bgutCO85CI8wpwx8rHeZJufYTedfIrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxUnrnXB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D29606A330
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 22:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D29606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxUnrnXB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6Ft03161630;
	Thu, 3 Dec 2026 22:01:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FzzfxKjrhYi
	Uj/HfIMVvpDO+7JaZhys65RbYhtRmgAM=; b=BxUnrnXBuoj5+cJ3gEfQgYOl6+Q
	RfeNc+ioTaBOBVFQ/LazounXYqzXYhONQY0K1syrj42T2pkhuAPNR8GOb5pL0mgf
	TDGHIe7RNtFsgrRKZpyM2JEZExEN5Sh30CX1lqDPxl9eMSWR+j0d47GRs+ricUh+
	1KpRT5/Lko407nL+Xe5Ad2tPYyOoV8VuvsE8VtF9I+PvnuNE8tV0n7RvzpNmyHQl
	c4+nkpU9z2N8vtNVBpIDinjfk0L5bScePkILbB4x0w0aHDVLecxCmT09B0EYAUV5
	KP++9nAM0+a2sj6Xh48aIg1qExJBcq8sT4Kvw/zWjAr+SHsaXjudZeRnz2w==
Received: from nalasppmta02.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21g5p8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com [10.81.84.69])
	by NALASPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6B3M1NZ64159219
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
	id DC42424DB7; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
        linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
        qemu-devel@nongnu.org
Subject: [QEMU PATCH 10/13] hw/cxl: For features don't claim ability to report default value.
Date: Thu,  3 Dec 2026 14:01:20 -0800
Message-ID: <20261203220123.3082009-11-jonathan.cameron@oss.qualcomm.com>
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
X-Proofpoint-GUID: T-bDCCHfavxnzHi7obBBFD0WIZjedQ2s
X-Proofpoint-ORIG-GUID: T-bDCCHfavxnzHi7obBBFD0WIZjedQ2s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXyg1xINFAzhA4
 l1LEX9tBgMmA2PlJ6tTxjoXZIeDGYFdxU9XAhfL0eDaQx/xYozE5Dqi+caBN0sOrTald1qsknEX
 wopJ05a9uAAT2SZRVCgk13lpr5M4ondOYskbMjDFoSQwUu5sBBbPoDW2kQN1js+c1iwDFeitQQM
 KtzMVpBx/6XlclZdQlJQ2CROcv4sdYoOXMLyyuyP/hy9/ePnKE82YMSYwOwMlXtQAyzPh9nIO1g
 KQzAe1VS8C9LZnXa3mVXRwbAF7jPim9kaKmCme/Kxp2J3ep6LbAI5jtzy7bHcuhQLI7A3bSZd4K
 NDddKauWYui2/j83XEtLS/aR27MTQnkoUHmw4fpqJuVGK8iyFqTq7S5R4ftfc2eLg9kBt2tQRxt
 IrSsxhLlEoDWO4uViP9auVBbd30HDMzt8r9kKjqXDizFVmuDVOcd26bzKHXxU1aeF7vd3kyxCbX
 jdmDMvSWkErT4W0vtCA==
X-Authority-Analysis: v=2.4 cv=ZbGIpcVA c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=XU9iZiiIV5p1JQ9Kv38A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX+bTW82sFzDqB
 9jRF5tuXFYQrXA9IHcic/rSnHDyiDBzNkphH/XMSR6ZYxYFSpyYiCUgHXn9vTe0s3QFNy84ROxP
 vOk3tjWhd9MarDU4iQrTXcxYInV0YXc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 clxscore=1011 suspectscore=0
 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

Each feature can return various information beyond simply current feature
value.  The emulation was claiming support for requesting default values
but it has never been implemented.  As a minimal fix stop claiming that
support.

Fixes: 5e5a86bab830 ("hw/cxl: Add support for Maintenance command and Post Package Repair (PPR)")
Fixes: da5cafdc4ddd ("hw/cxl: Add emulation for memory sparing control feature")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 49e25ee1f0..d443ebb0da 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1452,8 +1452,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
                 .feat_index = index,
                 .get_feat_size = sizeof(CXLMemSoftPPRReadAttrs),
                 .set_feat_size = sizeof(CXLMemSoftPPRWriteAttrs),
-                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
-                              CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
+                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
                 .get_feat_version = CXL_MEMDEV_SPPR_GET_FEATURE_VERSION,
                 .set_feat_version = CXL_MEMDEV_SPPR_SET_FEATURE_VERSION,
                 .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
@@ -1468,8 +1467,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
                 .feat_index = index,
                 .get_feat_size = sizeof(CXLMemHardPPRReadAttrs),
                 .set_feat_size = sizeof(CXLMemHardPPRWriteAttrs),
-                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
-                              CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
+                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
                 .get_feat_version = CXL_MEMDEV_HPPR_GET_FEATURE_VERSION,
                 .set_feat_version = CXL_MEMDEV_HPPR_SET_FEATURE_VERSION,
                 .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
@@ -1514,8 +1512,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
                 .feat_index = index,
                 .get_feat_size = sizeof(CXLMemSparingReadAttrs),
                 .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
-                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
-                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
+                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
                 .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
                 .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
                 .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
@@ -1530,8 +1527,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
                 .feat_index = index,
                 .get_feat_size = sizeof(CXLMemSparingReadAttrs),
                 .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
-                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
-                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
+                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
                 .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
                 .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
                 .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
@@ -1546,8 +1542,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
                 .feat_index = index,
                 .get_feat_size = sizeof(CXLMemSparingReadAttrs),
                 .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
-                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
-                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
+                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
                 .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
                 .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
                 .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
@@ -1562,8 +1557,7 @@ static CXLRetCode cmd_features_get_supported(const struct cxl_cmd *cmd,
                 .feat_index = index,
                 .get_feat_size = sizeof(CXLMemSparingReadAttrs),
                 .set_feat_size = sizeof(CXLMemSparingWriteAttrs),
-                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE |
-                            CXL_FEAT_ENTRY_ATTR_FLAG_SUPPORT_DEFAULT_SEL,
+                .attr_flags = CXL_FEAT_ENTRY_ATTR_FLAG_CHANGABLE,
                 .get_feat_version = CXL_MEMDEV_SPARING_GET_FEATURE_VERSION,
                 .set_feat_version = CXL_MEMDEV_SPARING_SET_FEATURE_VERSION,
                 .set_feat_effects = CXL_FEAT_ENTRY_SFE_IMMEDIATE_CONFIG_CHANGE |
-- 
2.43.0

