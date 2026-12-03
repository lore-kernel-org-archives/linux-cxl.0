Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335316;
	b=alH0VWiEg9rHmNdpl3X5FWB8nzp+Z1qB10TMMhqxhA/gNs+ZuVzFc7RymUyHHCzMPmor
	 MGxvejK2VRoXl98xSszSYpUjaTIqnKPcPm4Ekklc9qahevVEbY50uvEpZF9IKXVps4DJO
	 wPc1MROV3SNwZ7tAE5yKjalutN4/42+tCQvD5LiGSgVC25DAUfLoWeRWrH02Gsx1vNWRs
	 RsNRtlGKBfovKX0qbOwg5AUHpgsOqGTcaZIG2xPshDPXQoepCYlxhftkmP9bdQUVoMB77
	 0p2H3cgFlj9nrUjSA2Db9yMDl3o5O3pqlV6F6GGW7L0LqhRk+7ExyuNuW3duOpHv2Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-QCInternal:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TzYmZXY/BlGzeSYcyeej6Vd8F0o9QqJG8cB+kWDCOmA=;
	b=hZiPN8cBHUBFuRuo4/QWY3DqCGDip/mTpPbTvfj7IdypJ/6vAyeDarYJ7UXJbqwtOJlO
	 /wkCvg7+/4a1UxBDBKLxy2uryVHo+0LMtIiofIQS36AfxdQftqjY/HlutpihvMb2xnVQI
	 Ya/2TNhdPcOM9RCk/h8EO8aC4rQt/SlFVQh8yPEt6mx/2hA4ZLIMK5KoAS8meWVN/Wp5k
	 jmzqCQ4euVPKbFkY/pj4B85r3NNFUlNUxc9twzKUEV15bqZnpPCRYLHrXNjk+ISjE8H2E
	 wMexTQodwyCArZAF3y9eFbpfY0mFvN+nnIrZWsKVrfgMuy/i9xm51XOfp/GOqWf9mMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NWXQO/HF";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEF8606A332
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 22:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEF8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWXQO/HF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6VAx450148;
	Thu, 3 Dec 2026 22:01:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=TzYmZXY/BlG
	zeSYcyeej6Vd8F0o9QqJG8cB+kWDCOmA=; b=NWXQO/HFY1BkGOY8wdDqZjdu7bw
	h/gnnrv1Bmzf+QoOltqB4V5xYxIhpYl59L1qqT2e9oRkFzvtqLTqlSyqMK0Cz/Ol
	ILafwsx/RQDwl/P4igZCTzfzgBvkmTl+JvWo4nMrLod16RoE6GXBs3gKz4QNwgM8
	d6a2Za7D90TeQrm1rlo4oO28xvnWj5gwM9VmO+mG3cOcsDnskYfHus6tLkNjgVTk
	SxagqJKNOU12/3wo93mCIsgFsfFWH/6znT4F1174dN5fSrBwtVKFNe4jAniJ9C9c
	TPzSIV2iwOJzp176mly1jnjrm2hFzCQAwVrpDtPEriOgX3BgpwXPFZEj0bg==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg22860q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com [10.81.84.69])
	by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6B3M1NeU4067512
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 3 Dec 2026 22:01:24 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
	id ED10424DB7; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
        linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
        qemu-devel@nongnu.org
Subject: [QEMU PATCH 13/13] hw/cxl: Fixes for multipart set feature
Date: Thu,  3 Dec 2026 14:01:23 -0800
Message-ID: <20261203220123.3082009-14-jonathan.cameron@oss.qualcomm.com>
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
X-Proofpoint-GUID: xO-YcsHpWhOo2fJXMJ22mAin30W56eD6
X-Authority-Analysis: v=2.4 cv=Rf4FmFtv c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=VoiLvOrikwrOPNCf7twA:9
X-Proofpoint-ORIG-GUID: xO-YcsHpWhOo2fJXMJ22mAin30W56eD6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX6Wa9fWDn9L3T
 aJxcxLDgjlk96MT8d8O8sYxAkAQT32LJwsqVeXDBNAoMgpum2sOoUkl/b3LWJRVjjbQYAn8wsCT
 +5KOorI5qgBLvRrE9C8VeRXr5LUqtOI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX9X2GRSMypYIL
 7u0M6PaxQ+tJX/e77LFyGbTl7vYMQpA+6upD8xlcJ2BdwiY9JWoRy68ELe4kKxGZvGV/PZJiFuD
 jC37F8yDbCt+Yn/R2wVkkGDS4/fv7jFs4edXK0+jIKlqPMYhaHSOegeWWITfmqYYkzhAzcDz32X
 01vOqbwmempeH6EGjGNuByoak3kmUXKcQ7INnGQaTNZFxWAObQTzB99fD+kvxsTASwWS257q5J3
 ktjIUj3RNkOQEhN6FCUARyfMctqb0VF4RpyUUGGEqC5XowEftrMJHNhyf9O+iT3cINOkyoI2u1s
 6DtAFFFe0gcrQI98UOizfMVAZFubOjdgPJlgppjsE2hnl1zIUSpLxiYhJaJRoCn3/Yv731/pms/
 dDC2p5tF+k/Zq1pTbUuxIMDe/uvIOm+mTkjdqwNO12U/P5YVFdTzfStmKvzi9Is4MKKhMflfwAu
 h0DubMLxPAxKR3P60RA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 impostorscore=0 spamscore=0 bulkscore=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

The flow for these commands when using multiple messages to send the
full comamnd is initiate, continue x n, finish.

There are two bugs around deviations from this ordering.
- If initiate is called before either an abort or finish has cleaned
  up the previous multipart message, then should return
  CXL_MBOX_FEATURE_TRANSFER_IN_PROGRESS error code.
- If an abort happens, then everything should be reset similarly to
  what happens on finalize. That then needs to return success.

Make those two cases work as expected.

Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
Fixes: d88f66741410 ("hw/cxl/cxl-mailbox-utils: Add device patrol scrub control feature")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 3187adc311..129f238587 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1768,7 +1768,19 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
 
     data_transfer_flag =
               hdr->flags & CXL_SET_FEATURE_FLAG_DATA_TRANSFER_MASK;
+    if (data_transfer_flag ==  CXL_SET_FEATURE_FLAG_ABORT_DATA_TRANSFER) {
+        memset(&set_feat_info->uuid, 0, sizeof(QemuUUID));
+        set_feat_info->data_transfer_flag = 0;
+        set_feat_info->data_saved_across_reset = false;
+        set_feat_info->data_offset = 0;
+        set_feat_info->data_size = 0;
+        return CXL_MBOX_SUCCESS;
+    }
+
     if (data_transfer_flag == CXL_SET_FEATURE_FLAG_INITIATE_DATA_TRANSFER) {
+        if (set_feat_info->data_size) {
+            return CXL_MBOX_FEATURE_TRANSFER_IN_PROGRESS;
+        }
         set_feat_info->uuid = hdr->uuid;
         set_feat_info->data_size = 0;
     }
@@ -1972,8 +1984,7 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
     }
 
     if (data_transfer_flag == CXL_SET_FEATURE_FLAG_FULL_DATA_TRANSFER ||
-        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_FINISH_DATA_TRANSFER ||
-        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_ABORT_DATA_TRANSFER) {
+        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_FINISH_DATA_TRANSFER) {
         memset(&set_feat_info->uuid, 0, sizeof(QemuUUID));
         if (qemu_uuid_is_equal(&hdr->uuid, &patrol_scrub_uuid)) {
             memset(&ct3d->patrol_scrub_wr_attrs, 0, set_feat_info->data_size);
-- 
2.43.0

