Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335316;
	b=4+lCtz/62yiF2ZDlLU82z+Kb6WyHXIE81Pl9j7JZ03aGFlfy7PM58j7H9yXyt0M26zFe
	 y0fQ0/7J7Nk1yLZ4XmiqyiNdbBOO2lXqo/J9Wrux8OVrqDmwf08pnN0l8NVcIaQbqdn2+
	 mMQgYeg2R+C4Zur5giOZRNfXRFIQI5InirCYu9poIWNAlX6O3UVYgNDFkyu8pCtwYbPWG
	 +ycM1dELDQtlqhtvYvOuCrgToErM60O65tfuIJAF+HET3NSV8uF6JrwUk/dvSiHXgYunu
	 p5ZHkhp3//DQyrblDJ9HYYdZfsy0hcZCGUki5Y2gHBH+oqAKeJKLVdqAriC5E74FVfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-QCInternal:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=veVv13T/cvLek2jpQUJutxMnyLn1b4dzvOB3JFAP/O0=;
	b=2BD/2vrRuXzIF0k9ydXrjWsKqJZvntK5avWpl8TMwn83ksEysqPKw8xtW4t86AHrelx0
	 1QonekVUKt5QEuxVeRsu9aHtTmsa3GeQKjPKGAEknc1YmB0qKTpx1t073Bgqu/YZISOLK
	 TeOR68ZMd7b5r2UrPwyqW+JJxSFBVmdtFb3q4gGKq4zpO6IgMfi0ULKgDrTMOn/JMZUTf
	 pbJhoAhAPoj+HGRprXONNHiqrfM9OTo7eJVwJ4n67J+HiXGP6wdGf78gLKi5dcxnJMjGM
	 8pZeLzoApcGMpIPAIwsBDVBwG49oq+u+r5qG4LIyBuyZN1IJjbzl/Tz9F2QKSTmAdYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oxfHoM1W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEBE606A32F
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 22:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oxfHoM1W
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6HIL1682735;
	Thu, 3 Dec 2026 22:01:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=veVv13T/cvL
	ek2jpQUJutxMnyLn1b4dzvOB3JFAP/O0=; b=oxfHoM1WyWZxTfvDniNP0Zkg9Br
	aE/NjMrpiJj9rxQmazDTJqRFhnTVsYj1OdqILRnAxTrsTH2Qd+2QW7sshGyM6udS
	QIY6jqdQoexacALam898SlMt07jqbIJ3g1dAqNYv9O/lnlJFQch3gWHsHYYgXzIS
	IrKN9RzJat4VATt8RHeVzgwrfVNltmX6sdeuwEHNQ0wWiyQan4bTpfLomxyXYrBF
	ZJrZAFsV1sYeYifhwNwFwGv5yE2TGtgquWqYN4KIXQ/4Bffn9132XwQ1uVtgaymS
	8rHpJUlh8o1asskYskXkT4tYqB24rxYfEO4zFSieYMRqG8WOvF99RpmusMQ==
Received: from nalasppmta02.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21r5qe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com [10.81.84.69])
	by NALASPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6B3M1N3U4159224
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
	id E747F24DC0; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
        linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
        qemu-devel@nongnu.org
Subject: [QEMU PATCH 12/13] hw/cxl: Fix return code for unsupported features selection value.
Date: Thu,  3 Dec 2026 14:01:22 -0800
Message-ID: <20261203220123.3082009-13-jonathan.cameron@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXwz5ghJKXmgQM
 yPL2ONKYl6RTRYIl6R+d07QXR4g0wuUojp0SxdOwzaS83VL7B7/HxVEgIdR/OiWwsjUY8Ev6ES4
 YWv0+tPwN8NWmx7Hfp5Lk+AHd9wJ76psWHthQOnuIPIC3AYYbcXwyX61n6BNkahhkWrRT+72DQ2
 Q5Zr+CM1sD/DTqax/Ov4xIjpvRp+pOMxt0CrQPuLqCbkq/C8IM0Sjk9Km1aU97sXcDW7BTWNOPx
 VLqwhgkOCVICVXS0/3/1weJ8drMeyvahYZ08Ma7/LwR/p0KiZ9Gay7Dlmr9qLgzlFre0Msgt6Gi
 oJPNmH/aVzhKlP3Y7ych18JGo17JKYD+m3HMPep8GNAPGB1NQYsoyexg7GOOmjBnlGvh+IXE51C
 K/9BwMgzEivDDYHKcnL7lw2y5rkdLofQCIyZ59DAB0fvyig0X1IRrekjuRgsQnKDxW2nE/MM04H
 LlV1mPkYEqRDEqjMfLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX63Z+MZlW0+Vo
 Q4t7UMCGJmuIsKx+irYJZ/JFWdqZB2JTf34ltGeoIsB/ZqDknvavrZBVMYv9LG0D4llOuHSBgZ2
 TD7fz8W0UiSo5r3QGWdDDfRNKdPLDY0=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=WkeeW2QXxNVHBNj1N1wA:9
X-Proofpoint-GUID: L54CGivq0eNh72rB1NORzV2qLAVtYS6i
X-Proofpoint-ORIG-GUID: L54CGivq0eNh72rB1NORzV2qLAVtYS6i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

Turns out there is a specific return code for this corner case. Only the
current value of the feature is supported by QEMU today. So for any other
value, return CXL_MBOX_UNSUPPORTED_FEATURE_SELECTION_VALUE.

Impact of this one is minor: wrong return code.

Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
AI-used-for: Test that found the bug
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index b35113d8b1..3187adc311 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1607,7 +1607,7 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
     }
 
     if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
-        return CXL_MBOX_UNSUPPORTED;
+        return CXL_MBOX_UNSUPPORTED_FEATURE_SELECTION_VALUE;
     }
 
     if (qemu_uuid_is_equal(&get_feature->uuid, &patrol_scrub_uuid)) {
-- 
2.43.0

