Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335315;
	b=VruEd87gCwK+Z1I2TGpQMQSB5iqSxwRpWmm3bxDiwr/DRVuk9FY1si8SXxSIBeaBLe3l
	 aTwH7JD7EMwCf38fugMjdXDHNfMNkXh4cMa7D4wdBCUzzQAHo+7WWEbav+UH8UGe3+WCf
	 GiKfO0uOA5WlITnql5K0Jf866oFGn2ozj7EApV+Yyb841jflmuhzamwumTf5/HNycVV2D
	 Cpi8sUvSF2JJQRtVNybD2JwXobePOuozCC1b4e/NWaRbsaL2PL8oeja7g8swMJl9zPP+u
	 hsqZqsW62PPCFFAG0HjbqYEUmEdW6GZk8+dzRJ5afE2IyFYLbaupySeab9BGoKgPjSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-QCInternal:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dwmdGkzWN+lcAUSzBYKtk7LLiswL3qQVmBXDIhqXVmg=;
	b=IJQP1iWs1iA11/jJveg0AGNNV2jWZ1akWm1J4POOpk11cTTEWPvKFQvy1TdD4RJQs72d
	 EZ6QvcbA+P7/DH+poaZ6k2BAGd/nixZVM5F+8+xe/cm5Kbc6k0ch5ldewfHYpDd6+EEvo
	 OCMYBQd+SvrARnxsmSCYBmOi9+Y8UUU5oQvGLtdohn7OYJJwMj7jJmLXMleiH7dcK6HAh
	 8mzx38KQT1wbWLdGw4pmzwVsBXaWwM971UttUy7MZ5CG7u9t4WHw+d4slap8iTJaUSKY1
	 xMMYX66HAZP0Du41E90CD7pu8IZR8MmaFPoyy/qXr+IsDEquEylBYnIZEdhXILXP2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUyGpSw2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF12606A333
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 22:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF12606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUyGpSw2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6Uk81683043;
	Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dwmdGkzWN+l
	cAUSzBYKtk7LLiswL3qQVmBXDIhqXVmg=; b=FUyGpSw2gyp0l9DP57fqlBsEkZs
	HDkYIeQ/sHlTnfNb2aYQTPo6LxeP0w+731QIzvd7Da/b1NIIxoeXIQV17pSrZNer
	RWYALhyHkQtnGy2Nr/ea7lZE/RSLXX8jUup92d9aFe1iADneQ787agvXHoeGK1J0
	SRJnfy4KGW77le5UnIWVg9ZNnOB9KcitP0Bvdn+ugz8pczdySGSCqIjrJoCmaXY0
	5k6498LitV7KxzRW1/owNKUXpyHc44GwBJxCgpR513zHNQcAbSxGU4gJ+r3ixKjC
	s8mZEDjF4q+2eVN7PZypOLMlQAYC/GyNHtAtOIau3nyn7LZHEwPJ+cKH8Hw==
Received: from nalasppmta03.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21r5qf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com [10.81.84.69])
	by NALASPPMTA03.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6B3M1NjG2174775
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 3 Dec 2026 22:01:24 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
	id D74D924FA5; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
        linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
        qemu-devel@nongnu.org
Subject: [QEMU PATCH 09/13] hw/cxl: Stop GET_LSA trying to return more than the max response size
Date: Thu,  3 Dec 2026 14:01:19 -0800
Message-ID: <20261203220123.3082009-10-jonathan.cameron@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX6g2b7lfgphSq
 ad9cKpT1RIT2ZcSnfpDQJobwIl0zQzjcoY9e5q2QnYhlu0tkV38r/2mU1X4DRT8GRPifi9msMU7
 CULh+HJBZmiIlI16LeuXHvli6vqt/CQ2OYeQ9Y3CNY6oyYEKYMGovrFVczAbDyyW3wNsQ8qG3bf
 QZIQ5JRQ4jWdYfokrWj6Xnsc25u06HdrfBjWbAdEmL+/MGwm+tHkcxwE+pWGt1zIgAwFFImIsGf
 eros8AB8QApom4X4tm8HaB06uYmUX/0GdPy33d1KnOoa3IDEVGB1gcRbJLPSmS5+N+sgTBVUy3O
 lUQ0sHJDsCx1vctrpkJ5Ol/FnVWTjFO/h03XuckFZPWcuggMkHw140KZ7fjam5AAN6q5JFYv3N+
 Tptd6gPI6naI2QJ9BpvPUdVzH4I/B5Qq66u9jndI1vLHMKzauJlw/KDHIcSh6cn71BK4hl3Q0OV
 COScwCiDPVpcEf4aOAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXwCBcftDSf1ut
 QMQ69+jZgCVv7DTUEUXsk2aThctnZBrUPq1nlzlCvvNZYsuPuZ3I2Ofp/nK1suX768lMvDHiZaa
 zgCYyBNDa9oq8A1lS+hUwcuHHmqSTcY=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=Zt9Hj6pL_bFGiPQa:21 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=NuPi4hOa14oFXJLxaSEA:9
X-Proofpoint-GUID: MU4ph_5uvDzSDptbi4V7IUb6QB6wRfby
X-Proofpoint-ORIG-GUID: MU4ph_5uvDzSDptbi4V7IUb6QB6wRfby
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

This command has a variable length response and was missing a check for
when more data was asked for than can sent in one go.  A well behaved OS
would know that limit and not issue a GET_LSA that didn't fit but we need
to defined against resulting buffer overrun if it did.

Fixes: 3ebe676a3463 ("hw/cxl/device: Implement get/set Label Storage Area (LSA)")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 9ec9d7e808..49e25ee1f0 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -2311,6 +2311,9 @@ static CXLRetCode cmd_ccls_get_lsa(const struct cxl_cmd *cmd,
         *len_out = 0;
         return CXL_MBOX_INVALID_INPUT;
     }
+    if (length > cci->response_payload_max) {
+        return CXL_MBOX_INVALID_INPUT;
+    }
 
     *len_out = cvc->get_lsa(ct3d, payload_out, length, offset);
     return CXL_MBOX_SUCCESS;
-- 
2.43.0

