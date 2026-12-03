Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335314;
	b=Ge/lVHM5oO4peZz7+jZUbo2bcRzw5/YqqgRJOOysJT9X2D/cTJi45avpW6uznkPyV1/H
	 1Ekzop56xNIu3Yn79E29aDDXUzUW+uff+NkQ+bLXETTue+1qXrZFagmdy8UTHZuX5RsZS
	 qiHzCdH4x6qFJXPvzJnGktZg10M/Lbn5f4p1Pb2j9qsVDsR1a3iVoxBmCSc5DbSm96BM/
	 PQvA9bjwF14P3xRia0lcKHyr4oW3eMFNskWAKRNrzUQd4txF5/PTDGwbGsRL9/wgxwCsx
	 N8X7+33WjSDtJAo8iapeyIZ3PBXNoRtr2HrcQ2ExD6kDUNWVaTHfZeDX35KQgbU6TMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-QCInternal:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=llLPqYypdNQrxmfTuDJRh+3Ms+6Of0Kj4JB5xiMrzNI=;
	b=gxlf4KGqf5PqIlshedcc8u8ClJo9JGFJwM2LS5PL+LespugZpHClMQwWTYq47P7XXIsv
	 f6haCuFkbPo34pVmIVdH9HnGNrasn/SKOOtk9dcSX4FiEXp6CjHCButYNW6I6aukEkHdV
	 6hYp1Tjb/bYYYf1rgfIetRJlkS3tz3AXswjdHwce7dUg98HCoKktb5HhiuVRbubMtFnCm
	 dx1Rz/KF8rHJq0xOzyTTXnYQraBAS88yCl+ywJMtL1QyMeq3v9tOdS9HO0zSum8XzUOkI
	 OnQ/NCikyOppEtzj2UT1XedcMSEiCKXyeEi9wOqHw79OzKRplAafBbtXTwxBNFB+40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h95GH91u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C62606A332
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 22:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C62606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h95GH91u
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6Hr73345918;
	Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=llLPqYypdNQ
	rxmfTuDJRh+3Ms+6Of0Kj4JB5xiMrzNI=; b=h95GH91uc4m5KDngXFYArkL/pYr
	uUdNdYPPU+ijbHa5IgPiy27zBiBb0DPe8z9Z/tH4TR8yzm96mahm0ZxIvcn4dr+g
	HGofudK4czL6jFjuxLjpN2DMsIDz3jkxgVad8Yi757ie2OVzpmNARXHRKmcJb4p4
	0Pq/sB7a46QiRWAOJi9YL4/HxbTYA0NfHARBPhw0rRvgTNUYY/XRWUWWrTOJnW5e
	mgot5T2Tt54bK37+hgjfkWlipjKat5qdGitueedWT+jOm54WxPXqGxi/EHf5bPB9
	O8+oQb3ysAnzzx4bSdj2VaZq4fXEN7t+e9z/jjJDev8ytzqnl594PK/CzUw==
Received: from nalasppmta01.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg2085u7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com [10.81.84.69])
	by NALASPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6B3M1NHt4029321
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
	id E175524D9B; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
        linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
        qemu-devel@nongnu.org
Subject: [QEMU PATCH 11/13] hw/cxl: For features check size that would be returned not what is requested.
Date: Thu,  3 Dec 2026 14:01:21 -0800
Message-ID: <20261203220123.3082009-12-jonathan.cameron@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=Jxd01IAsoKwg05NN:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=KzEJVWhw5SPygDU4PtMA:9
X-Proofpoint-ORIG-GUID: vX46lItoOXjX1AA2jR4Nkqw6dCakNT7e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXyatc82+GETF7
 z14U4YIBPDGp1QyiAgb6qpf3U1BkHJj7j5sUTa2McAtcY+50hkSFMldsEiYvzO8XzHKFDDdnOTP
 XRPHONEkigVQPYB4E6Lkm2Y4HVYDbfg=
X-Proofpoint-GUID: vX46lItoOXjX1AA2jR4Nkqw6dCakNT7e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX/ovmot009kDM
 hxrWKZUp527sAD994GzohyvFULk2WTL3AUHKzhvvzQ2WSF/sBD0Nat/ScyQZyoBQO7M5gsfIxnX
 KdG1QahBruvRHxM8B8F/0isRt0YbVN2Ba+ly9W5U7Q7v1EdBgI39FQWy3WMRbIL+kTD9w7Mxkgq
 vY2Ys02TFo6RcqcnsnxJ2A/TmhJE9qD93VvMpBLVxBf+doF1YRKzAHQkYfW0UmZ+wd35sBuQk7M
 UzrlT+BKCzrlLxUxsqZZvQumHC7bbF45dXYKuQWa9SJbpaZKui/XfRNcgNDLQf6/yIXlexV+KIV
 FzZyc2rdNahITY9vNRe+c6UGlWDs5Q2nRyeNBxmMeDGU8BZB2nj3ZA9XqTBJ0ZZBsShMveFtxM6
 P5e+8BpzjLssVwPL90/5OHqnlTcFmWLRR9MzLgzpplgY2NPPJcT63q0d5pBykxZ+PGDbejn9N2g
 vSZq2ULtyRukG3KQ5qQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

Subtle spec point that it is acceptable to issue a request that could not
be satisfied within the response size, as long as the actual smaller amount
of data to satisfy the request is available.  E.g. can request such that size
X is needed for x elements. But there are only y elements, so the device will
only return size Y which does fit.

End result is move the check to after the response size is known and only
fail if that does not fit in the buffer.

In practice Linux doesn't request more than will fit, but maybe other OS
does.

Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
AI-used-for: Test generation + spec references to understand the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 35 ++++++++++++++++++++++++++++++++---
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index d443ebb0da..b35113d8b1 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1609,9 +1609,6 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
     if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
         return CXL_MBOX_UNSUPPORTED;
     }
-    if (get_feature->offset + get_feature->count > cci->response_payload_max) {
-        return CXL_MBOX_INVALID_INPUT;
-    }
 
     if (qemu_uuid_is_equal(&get_feature->uuid, &patrol_scrub_uuid)) {
         if (get_feature->offset >= sizeof(CXLMemPatrolScrubReadAttrs)) {
@@ -1620,6 +1617,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemPatrolScrubReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->patrol_scrub_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1629,6 +1630,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         }
         bytes_to_copy = sizeof(CXLMemECSReadAttrs) - get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->ecs_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1639,6 +1644,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSoftPPRReadAttrs) -
                         get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->soft_ppr_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1649,6 +1658,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemHardPPRReadAttrs) -
                         get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->hard_ppr_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1660,6 +1673,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->cacheline_sparing_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1670,6 +1687,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->row_sparing_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1680,6 +1701,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->bank_sparing_attrs + get_feature->offset,
                bytes_to_copy);
@@ -1690,6 +1715,10 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
         bytes_to_copy = sizeof(CXLMemSparingReadAttrs) -
                                              get_feature->offset;
         bytes_to_copy = MIN(bytes_to_copy, get_feature->count);
+        if (get_feature->offset + bytes_to_copy > cci->response_payload_max) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+
         memcpy(payload_out,
                (uint8_t *)&ct3d->rank_sparing_attrs + get_feature->offset,
                bytes_to_copy);
-- 
2.43.0

