Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335316;
	b=0qkGMSuIGdZvNjLoUuXtpYFx7WyJGIODQ3hOKW/LQsrHi3PGBLDC/oaT7oT68dnMdxNz
	 znAZfSqcYVe/BdOCQ3/rE6jOkt9riG1aL1QCtC5Qt+dFj2rYgRCK83GbUCpW9Bl1+UyuP
	 K9G/EHgCQVxuXTQmYjCkFB5PGysl4dVoXtVmlk/NHIcvf/XntopRCFlaJSQhpSpSnLLbh
	 Vr1VRjY59EwE6p/nDseqXOT7b9YsuYkfwM38l7/lUb/9x9/kCYfxgg619HkkGbzSxh/uO
	 NMX9vzWm+1kBt0mAjrW1o2FSfsp7Tjr5M7bXfipQhr1utGAHfYD2FNo9mSMN4J326uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QCInternal:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CYzx1z+rj++Qsa3iye4d90Sf1erTB7Mqpz8Md6p5CNw=;
	b=AxGfQarSXCEcVFocUrNOecEQpEsank9fcL13J/Tnh4JhaNOXQLzc+RkqtpGtBAHZytcJ
	 Axd7X8GZXD8ePfMefmhuRZrYFAsQgypQZue6d3ms65SH5XAURAVwomxYdB9oInj9TDPpZ
	 xRxmqct4Oo0LWO4Dh0/EBMfHTLKbkRA5d032dYO+nMx43G4ufgsMlle+8ugrQkQhldtZZ
	 wHIebiwdJKAaarjwCNYZvVorm7ZEaXYmvHR0i1D6jofwxrPkq+tu6duT3zO/7sdnzajIn
	 UmwHFc+7C+F355ZE5ERBvyk/kyZvgSDpmtr1kAigTsECAUSCxCJHg1pY6ulImi8dLGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M10PMX+J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D45606A33F
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 22:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68D45606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M10PMX+J
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6Gx0356750;
	Thu, 3 Dec 2026 22:01:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CYzx1z+rj++Qsa3iye4d90Sf1erTB7Mqpz8
	Md6p5CNw=; b=M10PMX+Jgp2h96nnk/8/SOeyPbmAFzpcb4ZGvBJRB8sC01hLF+B
	RCCmBRm5/mTmym35a8W4oiwPOugTPCg+wm6vCO3jlR4xbi6ty11nmvZIH3n/8ubE
	l8EAu/TCHGGT5F5X1CNyfX95hlT2NQXIZ2Y4FDh3Qt/EJqEcQNEEm1ZzUYFP/Cmx
	tE/xQ+BQODfSiwoolf2eJ8IK/FgQoePYeTUXwZ3Alglc3LOQfVSFICPa+4j6yHQQ
	G4x/WYD/pFzfcLCu+NJ/E15yimGHxUpEF18MHmFBHSi9COfQGaWZroWwM2gHWrco
	F0d20Q5dKzc8zNucNWcbMIF6RTyVge/nyPA==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg200609-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 22:01:24 +0000 (GMT)
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-jcameron-lv.qualcomm.com [10.81.84.69])
	by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6B3M1Nlx4067503
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 3 Dec 2026 22:01:23 GMT
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4846927)
	id AC89A24D9B; Thu,  3 Dec 2026 14:01:23 -0800 (PST)
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
        linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
        qemu-devel@nongnu.org
Subject: [QEMU PATCH 00/13] hw/cxl: Misc mailbox related fixes.
Date: Thu,  3 Dec 2026 14:01:10 -0800
Message-ID: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX7p0gP1FIE9hY
 tpge4ke4p/WTj1en0ptWePMaduuIBwiOKfjApzERLR9weGMAWUtRCtD+WDRq+SfUKQVUFm06WZe
 wYdUb168PNGMGyG5vFsO8YYGP9aLNC040i3rdV2DG4pXkTw4BkQ8PCl3iL9VzhbDMEDt/RA7sM0
 KtpR1sjnlkZ/aw3zVHzAbsnfzPTI1cQVDkBoP4veYJmCscDWoCTeFQT52xIJSiv0WJmwLdAwotE
 x26W5Q93OjDiLZwY3u0F6T1UUmr/FmR4wkJJXwXdPXHLwGVohL1Lf6RsDSVkfYjCDU3WmYWf1Wg
 KUDnqP3FwNQ2UJ7ZaEly639WFVvz34LhzFkj+NgB00UTJNqU2+WDBe4C6U3uFOzWigaPMZYsBAt
 tyuUZ95cqT8RBU58fGQ4D85BDTnt1b0Xfmy0l3/S1KzujnFoCw/BzNe1KznKuebh+XFQ9nJEdSl
 71+8Kpj50c3IR86nfCg==
X-Proofpoint-GUID: jPYGkMIrluIJfb5jnXBbSNvXrh4STzxU
X-Proofpoint-ORIG-GUID: jPYGkMIrluIJfb5jnXBbSNvXrh4STzxU
X-Authority-Analysis: v=2.4 cv=Ir+L47/g c=1 sm=1 tr=0 ts=6b11e6b4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=2_aU3vDXgy2kg4WU1esA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX9TSZiR3GP232
 Wigkw7WzGGjaYizgM3nwf73QIbNAY4NrJAP650Tqhe66BeZcAqgVDV8y8eZTWy5KfG4USbF+jRf
 dX/OcDygFMrcJSoTGroZwGWC5OcJmzg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 clxscore=1011 impostorscore=0
 adultscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087

There have been quite a lot of mailbox bugs reported recently in the QEMU
CXL emulation, Davidlohr's recent CEL fixes being a good example.
Given that I decided to burn some tokens and generate some qtests to poke
the corners and see what else shook loose. The qtest is 2k lines of not
particularly readable AI generated code, so with that in mind I don't plan
to upstream that for now. AI for these was all about finding bugs and
reviewing my fixes - most of which were very obvious once the bug was
known!

This is a mixed bag of missing size checks, some confusion over which
size matters and fixes for individual command state machines.
We didn't see these when testing with Linux, but some of them do provide
paths to buffer overruns or asserts, so things we definitely want to fix.
A few are just fixing return codes to match the spec. The only real impact
of those will be to help with people debugging driver code but they are
very low impact so I didn't separate them out. Possibly the only fix
it might makes sense to hold back for next cycle is the final one as
that fixes elements of the SET FEATURE interface Linux doens't currently
use. It is fairly simply though, so maybe better to just get it in.

One thing the LLM wrote a test for that I haven't yet fixed in this
area is incorrect handling of maintenance commands that cross from
volatile to persistent memory. That one is probably going to be
more complex to fix.

I have a similar qtest for the decoder programming that has shaken out a
bunch of corner cases with the pass through fast path, particularly around
consistency. Some of the fixes there are more complex and the fixes I have
today are partly AI generated, so I'll revisit those when time allows.

Jonathan


Jonathan Cameron (13):
  hw/cxl: Reject any commands with a len_in greater than payload_max.
  hw/cxl: Allow request for Get Supported Features starting at index ==
    size.
  hw/cxl: Reject undersized maintenance commands.
  hw/cxl: Check poison list command lengths + avoid pagination.
  hw/cxl: Fix wrong error code for out of order event clear.
  hw/cxl: Implement missing clear all events support.
  hw/cxl: Avoid wrap around detection firing on size 0 LSA access
  hw/cxl: Make media status check use correct state.
  hw/cxl: Stop GET_LSA trying to return more than the max response size
  hw/cxl: For features don't claim ability to report default value.
  hw/cxl: For features check size that would be returned not what is
    requested.
  hw/cxl: Fix return code for unsupported features selection value.
  hw/cxl: Fixes for multipart set feature

 hw/cxl/cxl-events.c         |  14 ++++-
 hw/cxl/cxl-mailbox-utils.c  | 112 +++++++++++++++++++++++++++---------
 hw/mem/cxl_type3.c          |   2 +-
 include/hw/cxl/cxl_device.h |   5 +-
 include/hw/cxl/cxl_events.h |   1 +
 5 files changed, 104 insertions(+), 30 deletions(-)

-- 
2.43.0

