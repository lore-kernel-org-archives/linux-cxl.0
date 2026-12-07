Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.218.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672542;
	b=AUkNFKuSr8nWCttIRTGoOR8o93lOxcXLSNJgw+wPpoSqHhZGz29RiGPOwJx/1RFKRK+Q
	 tctToXJjW5gzAnzBAqm5aki2yMM96I8qtshQ79dAN54GOLEtWnU153qY79FwmVfgNw6m/
	 jpqvLxl4OIbwOQGllVmgIQfmYA5srxIp6iIBRWYaH8/EM/K/kmKigEFF7vebtpBCGq19d
	 q9mkFE6oVi6tUfTQ4lf1KH+FCz+BX/NNZSShSIKyXoMpG2KtdiwfoR2o/Gjpf1eoIxy5D
	 uORYvZG4j/RcyZtAk0XHm0HbtCrQE4M72AK/WkLPxboxsA3pqzartofn9PrYFbQpHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672542;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Keen-Tank:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VW5GBiEA2NOF/PRFB1qVmkYcqubofWOynO2HSIQzNGg=;
	b=WI8Zlmm2oHjVj/wcykX6Ut6zijGdTr5odFoRDSi8dPnkI/MhAPORvPNmJxNF/bTs/0Qs
	 Bz7LLxTK6kNV6Hkpv23ECOsy7oXd2+x7q1uJ4hZ+2qs1Q3mPmsWbOoCMVvsrQecpdB5uw
	 jLbGAjEdjaR5k6seYAYG0xTtg+DcRhwyV7tMVNPvAnBka6JHLBJlbZeOM/OfMgz+5mtH9
	 kv0v/lynfoMTBiPEDe+TS2I8R18jiIO7Z7VWu+17IAiuT83IxW/NG+V7n6AoLFZ95mVrc
	 P/0GTyRVem67C/CSn1dFVjF9Cw9eNsPMpMiRXRO2BbSQKyUnP9XUZXWasiE869gTMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stgolabs.net;
	spf=fail smtp.mailfrom=stgolabs.net;
	dkim=pass header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=etGuT0am;
	arc=none smtp.remote-ip=23.83.218.248
Received: from tiger.tulip.relay.mailchannels.net (tiger.tulip.relay.mailchannels.net [23.83.218.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59148606A31D
	for <linux-cxl@vger.kernel.org>; Mon,  7 Dec 2026 19:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59148606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=stgolabs.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=etGuT0am
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 871594E3299;
	Mon, 07 Dec 2026 19:42:15 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com (trex-green-8.trex.outbound.svc.cluster.local [100.96.1.178])
	(Authenticated sender: dreamhost)
	by relay.mailchannels.net (Postfix) with ESMTPA id 08EBD4E2C1E;
	Mon, 07 Dec 2026 19:42:15 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Keen-Tank: 18afe66d030dcb09_1796672535284_1936552702
X-MC-Loop-Signature: 1796672535284:581866387
X-MC-Ingress-Time: 1796672535283
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.1.178 (trex/8.0.2);
	Mon, 07 Dec 2026 19:42:15 +0000
Received: from offworld (unknown [76.167.199.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dave@stgolabs.net)
	by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jjstt2Qk1z12b;
	Mon,  7 Dec 2026 11:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
	s=dreamhost; t=1796672534;
	bh=VW5GBiEA2NOF/PRFB1qVmkYcqubofWOynO2HSIQzNGg=;
	h=Date:From:To:Cc:Subject:Content-Type;
	b=etGuT0amQCawrt4P74yR/19DfUoZPYUaQlgnjsM08uVC2+DgALl1SRJw/PQLFjpHt
	 QceqDth6z30shIhUO3CNCK8+HXUnAI3wdV7suYBl9K4oqZsIIZOlvz2o41fhahBCog
	 sAw3JZzEMJt35iqrWWf2eWZdMdTZb5EQFB7mIAU+mU8l2RwAPBxjmnE1/qP1icNthh
	 6H91bIVX3aZ1SM3l+lP+UTJUkVl5rqD/bF3UhkS2u8J0ClI3Ijq8jX/EZ7gw5LlRxv
	 68Cyd0PJediRQxqd9MsM3BXpk44Zl9MPuT7AGxk9FS8rBF3w7hKpUhDc//aerplNEh
	 r8O7B5vqEIQHA==
Date: Mon, 7 Dec 2026 11:42:10 -0800
From: Davidlohr Bueso <dave@stgolabs.net>
To: Unsung Lee <unsung0317@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>,
	linux-cxl@vger.kernel.org
Subject: Re: [PATCH 2/2] cxl/memdev: Report a firmware upload timeout as such
Message-ID: <20261207194210.oa5fig6caqik4j7p@offworld>
References: <20261204125028.540278-1-unsung0317@gmail.com>
 <20261204125028.540278-3-unsung0317@gmail.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261204125028.540278-3-unsung0317@gmail.com>
User-Agent: NeoMutt/20220429

On Fri, 04 Dec 2026, Unsung Lee wrote:

>When Transfer FW or Activate FW times out, the device may still
>complete it, yet the upload reports read-write-error or hw-error.
>Report timeout instead.
>
>Signed-off-by: Unsung Lee <unsung0317@gmail.com>

Given 1/2 is a no, please update this changelog to just mention
Transfer FW, but otherwise:

Reviewed-by: Davidlohr Bueso <dave@stgolabs.net>

>---
> drivers/cxl/core/memdev.c | 6 ++++--
> 1 file changed, 4 insertions(+), 2 deletions(-)
>
>diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
>index 85edcced308d..c2b5452ae8dd 100644
>--- a/drivers/cxl/core/memdev.c
>+++ b/drivers/cxl/core/memdev.c
>@@ -1123,7 +1123,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
>
> 	rc = cxl_internal_send_cmd(cxl_mbox, &mbox_cmd);
> 	if (rc < 0) {
>-		rc = FW_UPLOAD_ERR_RW_ERROR;
>+		rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
>+					FW_UPLOAD_ERR_RW_ERROR;
> 		goto out_free;
> 	}
>
>@@ -1137,7 +1138,8 @@ static enum fw_upload_err cxl_fw_write(struct fw_upload *fwl, const u8 *data,
> 		if (rc < 0) {
> 			dev_err(&cxlmd->dev, "Error activating firmware: %d\n",
> 				rc);
>-			rc = FW_UPLOAD_ERR_HW_ERROR;
>+			rc = rc == -ETIMEDOUT ? FW_UPLOAD_ERR_TIMEOUT :
>+						FW_UPLOAD_ERR_HW_ERROR;
> 			goto out_free;
> 		}
> 	}
>-- 
>2.34.1
>
