Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542251;
	b=c/Z4Tl+Ux8+bQ+b6AK6i9HLQwzlGt38Nve8OsTbSpTgi5Gwr0z4W/+t6LzRp3sjlWBFK
	 xo53PwKBpMWYHhrBHaGHoPLBCIUkixuFqQnz8aQnF5Qg4Yt+qrTDltKcUeypJqQllNyBy
	 y4eGEhVFPmbOoHqAB8aiyRjDzwUBC1JaassWk+/tJXxV0C5/F8TRyFs7iL1lQS4zN6KPr
	 um0SVBLADDrSmXIai7YCuf21PRpsfusJ6cv/OnHSp9Vj2OfVWCd5GGwrLlBtMoQSzcY2O
	 rkr9r9sde8MwXI1ydO40RfM5Ha+9glUKJWEN59oBX3qV0EDpPeLOeEu5/ZK9s6TNWjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lHjjT58FNv+9A1Lkcdj+9mqOUEGfcuwoLvJOWda+mvQ=;
	b=JaNgNshUw6jj4rkZT0AjmD/wxtaXKElnCzWeQGUaWgdYX8FaojqRqdrG7AO6eid3f48H
	 SSn91AOTVxLIo0SCeel7HFKNyLm0wBSHZ7AJ8Poy8ivXOLebfVYrfJNY1ZJsLRvP87G2y
	 1G5eGqBBoHOS1Y/KjtZcHXDcs9OmUkczHd7jCXFpcDQDL/xjJzv9SjcFybxvsMlDKS4G/
	 rXd934hRwLB23iOu5xNSEe15C4Fsulb212BcJ/Rfs5vQ10oA4X0DTMz99XgwqPPr48+VD
	 dRN837EcJpSGQH6T9HXNTLMU/vXW1s2zAOKk+fF/IQA2rKHmo0brdxsFEpKck1HZdpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BoUxcXZs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfpADHKR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0D7606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BoUxcXZs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfpADHKR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJo3I51047426
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lHjjT58FNv+9A1Lkcdj+9mqOUEGfcuwoLvJOWda+mvQ=; b=BoUxcXZsu5yUe/NY
	+YwR7df44+19mP/qtqakicc7Zz/3QzywRgd/ac+ifCntFeo5E6g2cM5WUMVZRve4
	N2ViyYJ81/ItKBVkhxMHFR6Aoxm+PAydJarRLfEl6RZP2Qm8u0KxWKAMeiPIWNvi
	J2w8nMBIXWV/+qjzZH3s5vYBUsIZjnMEtZ4s013S5jfQyX00+ivpoAt79nPBisoy
	IynuNRr01mvhvUO/vaRi99v/ijtxFwJ7oK9Q8mm1QEJKRZx4Cys1IjOjaY/WV2Ga
	6hqYNJLXQ+JDQ6qMMALWqMpcnyQnHiQm830CKzHIlu6jNPssuR4YomA36r2UyxYL
	LL1X9A==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp880eqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 21:17:29 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1c5e34c00so220769e0c.2
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 13:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797542249; x=1798147049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lHjjT58FNv+9A1Lkcdj+9mqOUEGfcuwoLvJOWda+mvQ=;
        b=AfpADHKREOKa89uSyqMcNY3JIgv5yB++SfXzBr2V3VDBylZxcdhjV+s+esiJgjLpYM
         EDdLVeeOV8o/I/JOyxF39ZQOrLPL4jF1H44e4lBQG8Ms1DngICezukpjRhvyUSO3ShCL
         4p4gCSF5BjBAM+pz2TCozuL5wAUCPbuGdkNGZr6970epsqKbPjSG1xH6Tm89hP1jfl9Q
         +CW4LIwK/4gZTUW+cxvRN7YsYXyjke9N5RrKHH0udBnbgcUSSo5PtIVKLCBpLm3rLc1u
         r07tYtvF7LGL5DNV63mjkiGZKDVpzLywmyVpBHqDAOJcq9mhz+QqpPoZaEC9XCgS1EMI
         uNeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542249; x=1798147049;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lHjjT58FNv+9A1Lkcdj+9mqOUEGfcuwoLvJOWda+mvQ=;
        b=L601XNH0mxhVKmrT0kg50oiAdW395l9KcYnlo522fc4rXaBpTr3nEGHhDbkSExpy4V
         TOWKPaN6ATjXukGE04CDt6NatMEmTL3p9YITuVLdnQTWzFRDXt8sU8eMINqXT6I5g2tv
         F6XG8ijixSc+c0kkPmyWnMAKbwhkhAys2zHVz70qKpcyLag4j2PCnEei50Fozxgk2d8s
         204z5AkLUm7hatXeAi8CPDbTrS+ebStU+Ix4bujqq0orCd3LswbcXu+v1P1KkJnZqdf/
         VSM7yir55o2i+jLk7smZdDTT2ecIHV6U2m8kxlSF6izQxCrRpvPilJuDRcxldzzDltlQ
         E/pA==
X-Gm-Message-State: AB4q+uHHEj/lXKGpZqGbuY/hdAzrPuE+hRz+zt8tUStc04zOJwuTuIll
	jQezrll2JpK+9qTcSKwkBDnLwYXpRbXGOdmuqKzhw5IlFGv5oaiMxxVBBI1itnbgFfikyW/R05G
	4tD8jmmY6y3sSSzbxp/PPqUvORulUmF3wgcRPhTsxDPdbvm2TntqCgQWhgQ856jk=
X-Gm-Gg: AZFdTZfd5i89raGV2A94jRR6lWQijfnWK1+JqKUeyNf9I84YTzwdBo/JATTaQERHGjb
	mRVnsgjHPjdB7kkTKkPGglyVQJcmiQVC3P5wmg3OX9s4cbK/JO++Kxz1PWdlW1BzpfuWh7uM0B1
	qzLBuMFD0n4A8e8TfSIsfmcBJN488eDq8cj8ezZHpdXYYpkpsO2TbJORVWAl4slOIr6xxI3wYbc
	e4UCp2qwFTYjhsQ1nubxxT+b/p36tnE25+3mDuFJ8dx+TrWwLyP7qLgpiffT+ufEMNsVLZzkTC2
	eXC7vpRfUH2uBYV7HoAwrEzJvzh5YaOEW7nr86pBl2WiQMmWCYTwULVZLwn7JAWNPwvZibDXqeL
	maG9OGpvWB31imhFtDtEFtotZJ2me2er5cmfx4rZAP82QgguSiEMbZ22wf1D/dKWp0KcKiVsAnb
	Vc07EBJTCKX7Oju7uB2PDhuya+
X-Received: by 2002:a05:6122:4d1c:b0:5f0:52d8:1b69 with SMTP id 71dfb90a1353d-5f1bfbc744fmr1788692e0c.23.1797542249058;
        Thu, 17 Dec 2026 13:17:29 -0800 (PST)
X-Received: by 2002:a05:6122:4d1c:b0:5f0:52d8:1b69 with SMTP id 71dfb90a1353d-5f1bfbc744fmr1788673e0c.23.1797542248563;
        Thu, 17 Dec 2026 13:17:28 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm6399331f8f.56.2026.12.17.13.17.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 13:17:27 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org,
        Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-cxl@vger.kernel.org, Anisa Su <anisa.su@samsung.com>,
        Jonathan Cameron <jic23@kernel.org>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Junjie Cao <junjie.cao@linux.dev>,
        =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 2/3] hw/cxl: Protect PERST# assert state with its lock
Date: Thu, 17 Dec 2026 22:17:10 +0100
Message-ID: <20261217211711.70009-3-philmd@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Sdy2SO776A4afl2muiNlNUhR5VfUwT9c
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b245169 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=vrSpsw0W1PnyVgoIx9YA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX2Z2S+HG+RL/v
 D2wy78PbG0bja7becscPekAWWVqDriGsqcimtF+UfYDC6YsVBYmC6gEjg4u7rH7hB5Q03n3cC3R
 1xXuT4FZDrN047tyO9NLXy7sJLg4EWZ7OwjzSojSc+RsI+rsSZpCfVibMLXjXCxJSYFXn6Ab43m
 YPwf44mGqF/z/SovndqsH3ZKU6GDEGKXBBjMzViy7uzlh/UhliklYHWu7Fc+go4U9bHNtIHAb/O
 FXXWescemZ0ArjL/jDlCfhLVILR7VFV+S2oQ8st6QVaHIOMhECqkhmBovkfqxmdYD7Sxy4ZEB90
 SMvYvzCua4GW9uCHJ2oFScA0lRmF2vZaYsrXNJxwk2HNoWO9OqYIK0RrH0m8mtCnwKKXIj9Y4Oh
 Ry2gwwj1rFVibKH7nLdf2TxHi1e2+nIaynLUWfqar7Et/pIa4QCR1ZHCeVuQVcSvhNvTYWbCkSe
 L6RwWazTTY3U4cB+Qvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfXyK2DViT02jRt
 MCUPrnGpNBBLLz/+cwhK4uGK1vKh+ASol03EZsNLnN5I3sriJE1pKkdkESxBfgGmS66Tvnl2Z5i
 G86oiiZr6fvV5z0/XZI3z/17/GYMM1o=
X-Proofpoint-GUID: Sdy2SO776A4afl2muiNlNUhR5VfUwT9c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170084

bg_assertcb() updates issued_assert_perst and asrt_time
without perst->lock, while the Physical Port Control path
accesses them, and checks cxl_perst_asserted() before taking
the lock.

By code reading (not reproduced): two concurrent asserts can
both pass the check and start two threads; a thread can set
issued_assert_perst after a deassert cleared it;
and "while (perst->asrt_time--)" wraps asrt_time to UINT64_MAX
on exit.

Hold perst->lock around the state checks in assert, deassert
and cold-reset, and around each step of the thread. The thread
never takes the BQL, so no lock-order inversion.

Document that 'caller-must-hold' contract.

Fixes: 6e1410fdcf70 ("hw/cxl: Add Physical Port Control FMAPI Command")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/cxl/cxl_port.h  |  9 +++++++++
 hw/cxl/cxl-mailbox-utils.c | 24 ++++++++++++++++--------
 2 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/include/hw/cxl/cxl_port.h b/include/hw/cxl/cxl_port.h
index fb2e22a9f2ae..a2184760e3cb 100644
--- a/include/hw/cxl/cxl_port.h
+++ b/include/hw/cxl/cxl_port.h
@@ -65,6 +65,15 @@ typedef struct CXLPhyPortPerst {
 
 void cxl_init_physical_port_control(CXLPhyPortPerst *perst);
 
+/**
+ * cxl_perst_asserted() - Tell whether PERST# is asserted
+ * @perst: The port's PERST# state. Must be a valid, non-NULL pointer.
+ *
+ * The caller must hold @perst->lock, as the assert thread also updates
+ * the state.
+ *
+ * Returns: %true if PERST# is asserted or an assert is in progress.
+ */
 static inline bool cxl_perst_asserted(CXLPhyPortPerst *perst)
 {
     return perst->issued_assert_perst || perst->asrt_time < ASSERT_WAIT_TIME_MS;
diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index fe7fa332c003..2098af0c035b 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -722,20 +722,26 @@ static void *bg_assertcb(void *opaque)
     CXLPhyPortPerst *perst = opaque;
 
     /* holding reset phase for 100ms */
-    while (perst->asrt_time--) {
+    for (;;) {
+        {
+            QEMU_LOCK_GUARD(&perst->lock);
+            if (!perst->asrt_time) {
+                perst->issued_assert_perst = true;
+                return NULL;
+            }
+            perst->asrt_time--;
+        }
         usleep(1000);
     }
-    perst->issued_assert_perst = true;
-    return NULL;
 }
 
 static CXLRetCode cxl_deassert_perst(Object *obj, CXLPhyPortPerst *perst)
 {
+    QEMU_LOCK_GUARD(&perst->lock);
     if (!perst->issued_assert_perst) {
         return CXL_MBOX_INTERNAL_ERROR;
     }
 
-    QEMU_LOCK_GUARD(&perst->lock);
     resettable_release_reset(obj, RESET_TYPE_COLD);
     perst->issued_assert_perst = false;
     perst->asrt_time = ASSERT_WAIT_TIME_MS;
@@ -745,11 +751,11 @@ static CXLRetCode cxl_deassert_perst(Object *obj, CXLPhyPortPerst *perst)
 
 static CXLRetCode cxl_assert_perst(Object *obj, CXLPhyPortPerst *perst)
 {
+    QEMU_LOCK_GUARD(&perst->lock);
     if (cxl_perst_asserted(perst)) {
         return CXL_MBOX_INTERNAL_ERROR;
     }
 
-    QEMU_LOCK_GUARD(&perst->lock);
     resettable_assert_reset(obj, RESET_TYPE_COLD);
     qemu_thread_create(&perst->asrt_thread, "assert_thread", bg_assertcb,
                        perst, QEMU_THREAD_DETACHED);
@@ -814,9 +820,11 @@ static CXLRetCode cmd_physical_port_control(const struct cxl_cmd *cmd,
             return CXL_MBOX_INVALID_INPUT;
         }
 
-        if (perst->issued_assert_perst ||
-            perst->asrt_time < ASSERT_WAIT_TIME_MS) {
-            return CXL_MBOX_INTERNAL_ERROR;
+        {
+            QEMU_LOCK_GUARD(&perst->lock);
+            if (cxl_perst_asserted(perst)) {
+                return CXL_MBOX_INTERNAL_ERROR;
+            }
         }
         device_cold_reset(&dev->qdev);
         return CXL_MBOX_SUCCESS;
-- 
2.55.0

