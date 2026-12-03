Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335313;
	b=k2sL4jPlJnFU2iERJv3Ea+HRcPi/pd492F+dhxrjI31MdooJFSOpUT2lP3vaN3dv9OaU
	 3GPapjTWZnQxwWC5AA6uu4bMl9g+waPs6OGmMaDltjPptMXs/Jg6bsbxLle2RGjWIOCd3
	 vMin27x4Cc45oHnWj0J140LBejagTtQCjnijHYnrX1A258e09VCOtFg/+Vy1TA3r/FkwR
	 jJ5KSM78gH2BI6yTfP3ej4ebSou5owVvrpx8HyRqIyqyOUlbG66PLHEMoC7O6ETFhNnDO
	 KGexDov53mXzn0kir4KUmvy5aSb5mjw0rbDh27hTtOczi3dN5LrrHTz80dOZBmcUtqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-QCInternal:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lWy2DEkIkbbVK2Z3FYf18z8tvEmp3PL5A5VYoW+/OEo=;
	b=qrtimi4q5sZQUjlzCERCoDmoBBoBeiXSG6uTI87bTWkDcV1prYcW5/ktXAMwhAGx07bG
	 j87NRMFf4irtBVndUVOQ0KuKx3DyLD040ybrlzPw0hLwa3321AkFNvkGTUvyv6wvLA7SS
	 8Kk+Tgl20+IpHBfZSDpNRPEkX8DfDzuHQAwApqJ0J+MUdZ+HJmGoGb84BmvVuIkyIumpX
	 2NUFhctpZ/0oXB43hUTLgTGLVlHHjfVjfQY/ESHE5teVrMohs0NyOaqPn50nrO+KgYSvP
	 DbQmlf4lTkalB/LRvsfGn9iBJnNEvQY9fJmjq+Tx4BLhjTsOkeGjp1kT7afYRmhqKwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LI1NmNMX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C696606A32D
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 22:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C696606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LI1NmNMX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6Gad605739;
	Thu, 3 Dec 2026 22:01:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=lWy2DEkIkbb
	VK2Z3FYf18z8tvEmp3PL5A5VYoW+/OEo=; b=LI1NmNMX1RQxxBY2sxOnItd0JA9
	CzYN6lBhTmA0OuzmDeR49FE6ryOzdGzTy9TdGWQpIDjPRTZ0Pm3douhe8IAPeH26
	CvwLPxCbLHOrf6yBLyZsP9F8HTWy2sGDoEmxbFLnm/0cGZFrxYyIrBqcE2TfoAnk
	sNUomLCnUw2iebGZPQOM7tT1Iiaafmi8nqc/xiaRNegzWAWji24oFi5j9GDz12xj
	/3DKLBVdGFz7MMjZzEH3V147wPwNw4C27Xgv1mmVF6Qv6AULbzQpAVzLalIccWQ+
	tcw2YfssmZS/bj/waac0//ybUDVSF6FR8Qk1lwgVNouKYx6Kk6j00yx0VhA==
Received: from nalasppmta02.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20g5rt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com [10.81.84.69])
	by NALASPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6B3M1NKZ4159215
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
	id C8F1824F7B; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
        linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
        qemu-devel@nongnu.org
Subject: [QEMU PATCH 06/13] hw/cxl: Implement missing clear all events support.
Date: Thu,  3 Dec 2026 14:01:16 -0800
Message-ID: <20261203220123.3082009-7-jonathan.cameron@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=luhEIVIpyAaMNM-pq3wA:9
X-Proofpoint-ORIG-GUID: S-vcH3IrDqHec37_gmJ0WgYzhRuOm-7n
X-Proofpoint-GUID: S-vcH3IrDqHec37_gmJ0WgYzhRuOm-7n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX9QhLHOtCffxO
 oQ15WiyHJrCZhIC7hYIbpKWcdlgP9f64jjpDHILOhdVjtGvBEN3ISNev2n3JhH7aZjTyP/D3DsV
 wyfz6yrPyw/B7qy5DMxq/U57O/AZTn8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX4uuW3ABhj7zL
 lOpNpd9xYn5Aua0DHbKBhwY8HaiNROV6eSLBmskaTPyVZxq0XWsbPApWtMHD1OnUSn3Ke/e3wyw
 uHpftwFkqlibtSnl8oCC4MMnqoaxUmprLEAfD1+CNTzeDdrRpPkNDMW5WqhyFDXr8UKKj7zVppq
 ulwdoIbPduErAsm+M6HRjYR6guiJW4YSI7irenI2I+O+TXyH4tmetHGl9y1SpaJfJ3DYX19IFwb
 kf6z3QVup9VNv76VuwHg7AfXpLgDSS4H7ugjRnr0fgypsHMFCRZ1Q0SRRVaiXmKtWd9fKVwq59i
 hKf84Is9Z0FI+pzKSWsWu4JA+E1K6px7zNhkTfqN6Veo0yF4EuhMWogUOQHqh1AVTM0ypodXvjQ
 86L9z3MLsV48O73GjulLptiZsh0JPo+4YRIivKJ8Oz/DZUy6qDU2S+sAeapbrq0VUSXooloSTeN
 s123EWz/Ou20U4SntZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

When clearing events either they are specified one by one or a flag is set
that indicates they should all be cleared.

That flag is not optional and until now QEMU just ignored it.
Add the rather trivial support for this.

Fixes: 22d7e3be0714 ("hw/cxl/events: Wire up get/clear event mailbox commands")
AI-used-for: Tests that found the gap
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-events.c         | 12 ++++++++++++
 include/hw/cxl/cxl_events.h |  1 +
 2 files changed, 13 insertions(+)

diff --git a/hw/cxl/cxl-events.c b/hw/cxl/cxl-events.c
index 9302d55321..1e1b230249 100644
--- a/hw/cxl/cxl-events.c
+++ b/hw/cxl/cxl-events.c
@@ -208,6 +208,18 @@ CXLRetCode cxl_event_clear_records(CXLDeviceState *cxlds,
     log = &cxlds->event_logs[log_type];
 
     QEMU_LOCK_GUARD(&log->lock);
+
+    if (pl->clear_flags & CXL_CLEAR_EVENT_FLAG_ALL) {
+        if (!log->overflow_err_count) {
+            return CXL_MBOX_INVALID_INPUT;
+        }
+        entry = cxl_event_get_head(log);
+        for (nr = 0; entry; nr++) {
+            cxl_event_delete_head(cxlds, log_type, log);
+            entry = cxl_event_get_head(log);
+        }
+        return CXL_MBOX_SUCCESS;
+    }
     /*
      * Must iterate the queue twice.
      * "The device shall verify the event record handles specified in the input
diff --git a/include/hw/cxl/cxl_events.h b/include/hw/cxl/cxl_events.h
index 89f6aad531..784b7423ae 100644
--- a/include/hw/cxl/cxl_events.h
+++ b/include/hw/cxl/cxl_events.h
@@ -81,6 +81,7 @@ typedef struct CXLGetEventPayload {
  * Clear Event Records input payload
  * CXL r3.1 section 8.2.9.2.3; Table 8-54
  */
+#define CXL_CLEAR_EVENT_FLAG_ALL BIT(0)
 typedef struct CXLClearEventPayload {
     uint8_t event_log;      /* CXLEventLogType */
     uint8_t clear_flags;
-- 
2.43.0

