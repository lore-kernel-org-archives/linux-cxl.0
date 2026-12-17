Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542244;
	b=stfITpAQBUewSHP48jR+5PG7k42bodf7ShMJAh54bv7Gn2jHMADkf5j4uAUusk+p8Ftq
	 Ct46RrC917jtDm0lTdlMF6c9yqfQECyBhmV/pet4eFSvacmbe4Dt7tr3Tbao5Ych4xJL3
	 VKA1969Kz54cjqFT/oeE2/cDeOP0udw+yTsPu54VTajEsbqbQu6r/bkmY0Sct3pnvbCo3
	 RScQ1mb1qGLXET9YuH9d/b0RXMKf8PZbVrEvvcgw/aN019Yq+LGFgblnsFuhws9Kh7TeA
	 n072pg7ECWTSKWbkv7PjBOZqEqnHCJZ8aYqFwbouKloQt4hDQXY9lUhlQ1hDroJUT4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AoiHMXFpE4LNGZF4rStD5oGfMtA3A3RNHYEemxyEC3o=;
	b=SzDK86dLye0k5i5YgNBS1mmUZ2Taz5JRPsZ/V/vaT5y1Fyy9UiiLLrh3NLklU5/aAclE
	 yg3S+uKB7C1ZDL0vwDKzabvCcbHsdbfQQxqfVVwKAFjPMF4Nksn1fsnkGRhqVxVoXBxHA
	 Ba0RHUe7Sh1IuQnEt+XARXUuUPF13hN6U3bEMQwglfHeKOnhcSls/Fb2f3rvF4UreiGdQ
	 7SHSjl6pqAGGuDTM4R54G9Upz11XpVdMQx4u7uo3Um+212KxGf/tq58gEKaCJAS6FusgE
	 MapXpYTaz/F8LwZzIW2LxFoXdZsu4MCBtzuyIGgQhQf2SCZ9Ol2w8SOCjfB99wUckNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HgTEH2kw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQGE0eJ5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFDB606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HgTEH2kw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQGE0eJ5
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJm9YQ417933
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AoiHMXFpE4LNGZF4rStD5oGfMtA3A3RNHYEemxyEC3o=; b=HgTEH2kwx36+gA7s
	2grolAhFmTTT2vr6ieTNQIPHlB9+c2LdM//RUVfTxB7qf/Uo86L4RF5JXRKxqbgc
	o3p8UweCjOD/sqFGeXVnng5FwJsZqbggFOrXRhQ5ZW/zfTUWPjRidPEgVf88tL7S
	2Pk5niZDYZB+a6HNhyQRqB2jCLWYGi2p7j8todSrDkZIY6BLv5m/uq4YnDed5H8c
	7OTNBmrqP4d/OHZdTSaE/nmN0BKlO8/UbAVF+jvXT4z/en/Ili6Gd4TOlZFMv5N6
	nyC12N8XnkCz4J7XfFWCcc99Egfiai6Qi/JH1mRcnZxliUm+glPXehVM3eZ/XGWZ
	QXDl4w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a8g2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:22 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d65ae19133so767940137.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 13:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797542242; x=1798147042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AoiHMXFpE4LNGZF4rStD5oGfMtA3A3RNHYEemxyEC3o=;
        b=kQGE0eJ59BD+IWxlHThl7Eq/E9lP2wsIGAkdFsjCadM7GtY+xzm1eNuuW8cQaw9tgP
         AaJZbL3iTrQR92WkjswcEOokBscFrvI607ByCR+dafcbNXwxnoQifiANigMspbmL+rPG
         4YFt3yFfAfbEgnQ8ucYCoX4bULRXTBLTRsG2IZbJBTlEEIte8JdKCkerIPfNvXbCf3LZ
         Wln5IEHF4qnTm8kiDr9yzT10dbMNmchybfiaEilho/545kJyb9H3FVTf5OAXEXW0GVCl
         agb48ycgt4MvVr7Zc3a9dRIj+UPgozQCI227c3IyTWTyH3PNCe7aNjLO7lhXeXqfs+dl
         +/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542242; x=1798147042;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AoiHMXFpE4LNGZF4rStD5oGfMtA3A3RNHYEemxyEC3o=;
        b=Qb/ZGBVQgInFPeZzFbAh40EwDaNfiRI18Usc3nIsnOAUTS1NkDszbrXeND+WwxIuAa
         AqHa59DNGlE0HtI677a2L8gk/IYH6GM866uKRbLAn/M5K+jT9sjnAydRZPvTTCL7pnYz
         wMfEDDwDhQyMK+QxZR2zPbNE0cCYT5yFiOlvdkV/m3JkardQMU0gLBW8ACAUJUpQKVDf
         u8bHPUlWQ7P/JB09UuZNmLdcql2hR7CZWjUMYVkMJIBQWhbQbi2nJ/UjJ2pxs3N3KTB4
         Mi/Ixxgx56WdxXA8enuILEPAIyMBYrz4ttDCPfOHme3+Gb60V8sg0PnFA2kmwP1viHg6
         i15A==
X-Gm-Message-State: AB4q+uGax3UwZYNFhudXGRotKWRGl/FdINFEGxW1RQftels7F9yVxZ29
	yhLNWYfHvhO6Q6Lgt/MkgxopkNXgOHKAB+cXH6rlc6XudoUYu3Ojtu+QToe45ZkzyKsGz286gln
	AMfXSQS250GaTim1sMofpUpE1a0AkeYjSEnHzXn880TLROpn00avEVHm+RVBZopI=
X-Gm-Gg: AZFdTZe+ulChnbRWmbt5RqFtOgQHz6o7ItLdtPagoEMHI61hQiSbz77IuGCxTOnaQTA
	nSoN8MPO22wdrFvn4a1myHyeQdO8KaYApQyB7uCk02W5MjjcSm3iuOd7nEVmKJMd9JIUJc5pmGN
	/wJCDLgoISA4LGNkfVaM15lqVkR56iqeUOWriQSweYstyyBEh6DBBYeJwVPzpLHCRmw9Vq+eiPO
	joizZcpmehDZVw0mnJicl+zDV2xygQnaPU0XVw58mFqW6K8++TG1vIo5rc9dQSh5mkwk1VKluHy
	kqvBdf/ZFgenfGmNMYSaJzesx+rdoNIXLDgAkeREZAjQDY2zzrqME1sdHJLQwGnxm2/AqkJNytQ
	XXojn0WKOBfHmWbcWYo3naza4T+cvKTC9Yc5TwK/5p/5N4KqniWbwsjfr6FeGQc1Qslve3W9Bt4
	d3egJ+cZEKt59gDQ1llPqGRnT6
X-Received: by 2002:a05:6102:5088:b0:7db:b79a:47e6 with SMTP id ada2fe7eead31-7dd7cfa1d81mr66671137.11.1797542241950;
        Thu, 17 Dec 2026 13:17:21 -0800 (PST)
X-Received: by 2002:a05:6102:5088:b0:7db:b79a:47e6 with SMTP id ada2fe7eead31-7dd7cfa1d81mr66657137.11.1797542241519;
        Thu, 17 Dec 2026 13:17:21 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm248835695e9.14.2026.12.17.13.17.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:17:20 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org,
        Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-cxl@vger.kernel.org, Anisa Su <anisa.su@samsung.com>,
        Jonathan Cameron <jic23@kernel.org>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Junjie Cao <junjie.cao@linux.dev>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
        qemu-stable@nongnu.org
Subject: [PATCH 1/3] hw/cxl: Report PERST# state in the Get Physical Port State link_state
Date: Thu, 17 Dec 2026 22:17:09 +0100
Message-ID: <20261217211711.70009-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217211711.70009-1-philmd@oss.qualcomm.com>
References: <20261217211711.70009-1-philmd@oss.qualcomm.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b245162 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=NMYMCGCTa98wAcrczdkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX+m6prPjhmTeA
 jCi9ZiORJGtyWSGGPcyj1Ktprmdd91EuWiIa7Bs9gdCFST9FhArqiuFzB8W8ZQNSNt346Z+zwIr
 /d8EMWh2yviiZu1CsWpkC+wYr/cwai8=
X-Proofpoint-GUID: AToHnLvpnu3iOv0YhcGGqlskk-Fo9eB1
X-Proofpoint-ORIG-GUID: AToHnLvpnu3iOv0YhcGGqlskk-Fo9eB1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX6gZZtNOy8b7C
 EbKMkfT5mmr4tWNGb54RkLCkAkZdO0iRSM5cqlOdxApxybdbeXGrYTYl8nFaCP8z9RFlIEjBido
 OBkizyDYgdGJN6NUPTfmCrFNObrEXplMMnvNKqKfAmJrmGXsBTCBixpfep5IE/1fDQCQlWmK+0R
 X9aHYbxif6lYqqIPBpLww+x9dfZ6dnBqKtj+I0jlstraEPXyEGnF81cZ2SRtlhpXzJ8pc2ueMyG
 FvtuRQ3TX4L/dOa4X/A1qrVCDoqjoHugjwsuwj7vPhojiQx/ZZfzcRfhku5jxDYDf8imp7Jyw15
 F+6XoQGMMhCurfGmJ0/H7Zk509Rljm/fYp+4+LY96Kbhd8hS9XADbG3KQQVAq0qocipSuUvIZ6b
 eMNve9I7Uo+VBHpMxKguzJiMcJeql6ADssPaUuVf1lbTJNJgO4LctpIJDCkMe0kEyQfksF0+Vq8
 6TRxaX+Cs624DtLYGsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170084

The link_state flag was set from the perst pointer alone.
The pointer is never NULL for a downstream or upstream port,
so the flag was always reported as PERST# asserted.
Use cxl_perst_asserted() under perst->lock, the same lock the
assert, deassert and cold-reset paths use. No other lock is
taken there, so there is no nesting with the reset path.

Cc: qemu-stable@nongnu.org
Fixes: 6e1410fdcf70 ("hw/cxl: Add Physical Port Control FMAPI Command")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/cxl/cxl-mailbox-utils.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index cbd6ebf9fea2..fe7fa332c003 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -703,7 +703,12 @@ static CXLRetCode cmd_get_physical_port_state(const struct cxl_cmd *cmd,
         /* TODO: Track down if we can get the rest of the info */
         port->ltssm_state = 0x7;
         port->first_lane_num = 0;
-        port->link_state = perst ? CXL_PORT_LINK_STATE_FLAG_PERST_ASSERTED : 0;
+        {
+            /* perst is always set for a DSP or USP; read its state locked */
+            QEMU_LOCK_GUARD(&perst->lock);
+            port->link_state = cxl_perst_asserted(perst) ?
+                               CXL_PORT_LINK_STATE_FLAG_PERST_ASSERTED : 0;
+        }
     }
 
     pl_size = sizeof(*out) + sizeof(*out->ports) * in->num_ports;
-- 
2.55.0

