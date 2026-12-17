Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466656;
	b=A/+fuUZTmdepkDFL8Dcf7fyhydmtdZVnoUuu5fHDBSNKGPtsoChsLj8JiSopHx02ApcE
	 x9zG/RB/dF6D6KEj0elUG2PAiQQxZ2y3xTK2/YKdARKvr8WL4FwecdhYHlLZQgC67r2Cx
	 TL2agMKX62lATgiTssrpdwJ4jwl6aUm9TNnPAKvJQteor3sQ5etAtWwTPIvM923GvSiq6
	 Kt8nlIqPpdKl5zIcDMe3VmmzetCJy/2EnFIv9LKux1tMMzWYyUbaXCczwI00j/TTqV8Tj
	 719NYa8bI75XicmygWG+HNkgKBe4PGOtitcJB4o6fUAa7sJ+NI5Qwz/B5AFEBNu0I3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BmTAk17elxuZ/xPr5ejUJuM3YJ89DqYC5JplI4mxSfE=;
	b=sMl5hQZkv/KI1E8MwMj/nntUIwjXQONzeMYH3RTUJJOVEwI4ZsClO78FkG2pZ5ikTDKM
	 E221jqEMnjkK0dEFjyiVv7nQwGU1/2R7c6HhXosmqemupPtwi224Z3eQBtIpyXIRcjINT
	 AB4StLQHeHKwu7Tf3CPXukzcjk80cr6coy0NyBMePEnK9V3qgY1iZeeaNJXHjGhSaVIDe
	 uB9JVDEE6VlkJK6NL9snf+cbQWvNPVO+WVLxlMzJNStGnpM/jAdTZK+lGylcCPY1k4dr5
	 BkBykjCMMSBbhEUGtT6k1Fw7mkk5wQNsW2OfmGnQetiUG1880bugt1HGU67tnrZIP2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGiro9QE;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D315F606A31D
	for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 00:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D315F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGiro9QE
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso225507eec.0
        for <linux-cxl@vger.kernel.org>; Wed, 16 Dec 2026 16:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466655; x=1798071455; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BmTAk17elxuZ/xPr5ejUJuM3YJ89DqYC5JplI4mxSfE=;
        b=QGiro9QEGFKhTLcdVYBm/nw+IYS4tJC98XEXDWYAgYliJUUrfXXITIE6rHDFPgAHSA
         s67VHIyqdqD1B9v2zQ2QJwM2WyM76eYCWPDLXvRCAdeDtgpcX5DuQgyh0JdjG8bi1EMk
         mt1Rp/nCzOk6GIj50m3TEYmBCCaOxnmoRC1I1IW9e6xBHWO79obsIZ8UeewFUaEArjRB
         zXGKgwCYfQbx/GxzX0lpYTo2cWt1kgUfeYaMVi4QAbsyTMAYthPzzWFkZMmZ0guuqgyM
         2yCyF6g7IzmEJxwb57NhCphVoHYGIfgBpwBcKAh8yGLYcYjyfj7Zju+ebUuglcwQWhdD
         YM7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466655; x=1798071455;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BmTAk17elxuZ/xPr5ejUJuM3YJ89DqYC5JplI4mxSfE=;
        b=C5prWulKf0oBU9O8gt3ekkPnHzYWz50hR09qVykzlQ7X3RKkPSOZiqK9ywQlxJ98F4
         9X5E51WXzvQughfgZwjP9LIO1HZjHx+qc+BOpHseCY5yprE1ahCKjt/TkYfWxiZd5+ZJ
         c9Ep4DRUoxaa8mOK4bT4TbI7Y4JlQnCY7xdlFchmq8MnTcRHGMW/GAzYP7al2wcNCN5L
         ftQkIyoyBIVnvmoUAefjuO7RKTSDK7RaPwSUSdCXF7+V2j1EGYOILO7SWR/QyWJfCQrj
         un7Z3Tj7Rzqi+h9M5eoOLjWwwiCu9XhuDabmxOkl1frYXQ3ixTpbEo4DnLuhrhIitlpC
         Di6w==
X-Forwarded-Encrypted: i=1; AL+hErEf3vTbLfJI7FmkorMpsxmymTYoAM4OfizTUeUXdm0e7PdtMtwYO4aI6lVwByrrwCbB5Dp2/G/o53g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV7WGoMoMpj6XC2MQNd7/7mKmxD7D4wzCdnkXJ2xbkz5HVSPUa
	kAnTyfttyb3LdsAahEbuTk8QgAVyHpqudnhOOqynC7GRF/6LmOaNOdIulvK1cQIN
X-Gm-Gg: AZFdTZc3a0I6ZP5bQZg9Yi7xS7gqQENuYwrGI4kvN4EuMKoCnMOzCrYWQ0NYJO2w9h5
	0PaFz9139NpVKpp1GDD8ag8FobHcJD5ZU1BwN3yAkKmtc/mm09JBiVKjtQU6nGXneajz9zU2A/6
	1GTTShrg1WfL0i6zAVOIz4Iq4pR7TfuiHKxGx1/5kQIW2iky497DoWdQPDLnqNUUmx7WaIPaDsk
	abBDCml1Or0th5cAWIDan//sUEmLjsyZedSY9BF7x7GHo7S3S4QQJuh7Zw2UJBJsX2xXLIEE5vM
	tCJ6J69/bEDoSWASQdQ0scHbm+yyNsYUAB9bWM5Jw1k2BCiKgyZgx04QMBnikA2/Z2izcfnQxqq
	vM3kMzx9yk0QTnnP3Fku5Pla+L9u3RLZ/xKPYtsGtFupiERFkTmDA0pbd5jcRAZfKOLfzuJV8Ro
	PZYF4RXi0D8AtQoz/DYHmPH4iqc6BG65Y+aOX0N/6wbkcDkciUKEiKgM/D+pq5xvvKhfEMB9bT0
	u2PkQMs0A+xmFNgAMxgvAG2dlwLMRZOqIU15Y1/JAj+DuGr+UndqHfA9DwJl51Dy9QSTdeWHXbV
	Ei2Jn9nTMaVZ23NwTsGeJtYWObRd83NW9xd/cpXjkHazQp/MYzCZLnYQXMkXvEFcU59dfEBWoTy
	IaiwP
X-Received: by 2002:a05:7300:72cd:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a543485c7mr6407233eec.30.1797466654771;
        Wed, 16 Dec 2026 16:17:34 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm17136626eec.22.2026.12.16.16.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:34 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Thu, 17 Dec 2026 09:20:40 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 01/13] hw/cxl: Reject any commands with a len_in
 greater than payload_max.
Message-ID: <ayMq2LbuiBQO_tPS@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-2-jonathan.cameron@oss.qualcomm.com>
X-Mailing-List: linux-cxl@vger.kernel.org
List-Id: <linux-cxl.vger.kernel.org>
List-Post: <mailto:linux-cxl@vger.kernel.org>
List-Help: <mailto:linux-cxl+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cxl+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cxl+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cxl+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203220123.3082009-2-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:11PM -0800, Jonathan Cameron wrote:
> Oversized variable length commands are not validated elsewhere so put a top
> level limit in place. For the mailbox accessed via OoB interfaces the host
> may request a smaller size for traffic being sent to it. Until now the two
> values have been identical but this is incorrect as that request should
> not affect traffic from host to device. If the host wants that to be
> smaller it can just send less!  Fix that by introducing a size that
> applies only in the response direction.  For normal inband mailboxes
> the two values will always be equal.
> 
> Fixes: 464e14ac438e ("hw/cxl/device: Implement basic mailbox (8.2.8.4)")
> Fixes: 1000158f0318 ("hw/cxl: Support get/set mctp response payload size")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c  | 19 ++++++++++++++-----
>  include/hw/cxl/cxl_device.h |  1 +
>  2 files changed, 15 insertions(+), 5 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index f2dfdb9ca4..1bc3c6757a 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -457,7 +457,7 @@ static CXLRetCode cmd_get_response_msg_limit(const struct cxl_cmd *cmd,
>      } QEMU_PACKED *get_rsp_msg_limit = (void *)payload_out;
>      QEMU_BUILD_BUG_ON(sizeof(*get_rsp_msg_limit) != 1);
>  
> -    get_rsp_msg_limit->rsp_limit = (uint8_t)log2(cci->payload_max);
> +    get_rsp_msg_limit->rsp_limit = (uint8_t)log2(cci->response_payload_max);
>  
>      *len_out = sizeof(*get_rsp_msg_limit);
>      return CXL_MBOX_SUCCESS;
> @@ -471,6 +471,7 @@ static CXLRetCode cmd_set_response_msg_limit(const struct cxl_cmd *cmd,
>                                               size_t *len_out,
>                                               CXLCCI *cci)
>  {
> +    size_t new_size;
>      struct {
>          uint8_t rsp_limit;
>      } QEMU_PACKED *in = (void *)payload_in;
> @@ -484,7 +485,11 @@ static CXLRetCode cmd_set_response_msg_limit(const struct cxl_cmd *cmd,
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> -    cci->payload_max = 1 << in->rsp_limit;
> +    new_size = 1 << in->rsp_limit;
> +    if (new_size > cci->payload_max) {
> +        return CXL_MBOX_INVALID_INPUT;
> +    }
> +    cci->response_payload_max = 1 << in->rsp_limit;
>      out->rsp_limit = in->rsp_limit;
>  
>      *len_out = sizeof(*out);
> @@ -607,7 +612,7 @@ static CXLRetCode cmd_get_physical_port_state(const struct cxl_cmd *cmd,
>          return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
>      }
>      /* Check if what was requested can fit */
> -    if (sizeof(*out) + sizeof(*out->ports) * in->num_ports > cci->payload_max) {
> +    if (sizeof(*out) + sizeof(*out->ports) * in->num_ports > cci->response_payload_max) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> @@ -1192,7 +1197,7 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
>  
>      get_log = (void *)payload_in;
>  
> -    if (get_log->length > cci->payload_max) {
> +    if (get_log->length > cci->response_payload_max) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> @@ -1610,7 +1615,7 @@ static CXLRetCode cmd_features_get_feature(const struct cxl_cmd *cmd,
>      if (get_feature->selection != CXL_GET_FEATURE_SEL_CURRENT_VALUE) {
>          return CXL_MBOX_UNSUPPORTED;
>      }
> -    if (get_feature->offset + get_feature->count > cci->payload_max) {
> +    if (get_feature->offset + get_feature->count > cci->response_payload_max) {
>          return CXL_MBOX_INVALID_INPUT;
>      }
>  
> @@ -4626,6 +4631,9 @@ int cxl_process_cci_message(CXLCCI *cci, uint8_t set, uint8_t cmd,
>      if (len_in != cxl_cmd->in && cxl_cmd->in != ~0) {
>          return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
>      }
> +    if (len_in > cci->payload_max) {
> +        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
> +    }
>  
The caller, mailbox_reg_write() copies the payload before we get here:

	pl_in_copy = g_memdup2(pl, len_in);

Move the check there?

- Anisa
>      /* Only one bg command at a time */
>      if ((cxl_cmd->effect & CXL_MBOX_BACKGROUND_OPERATION) &&
> @@ -4785,6 +4793,7 @@ void cxl_init_physical_port_control(CXLPhyPortPerst *perst)
>  void cxl_init_cci(CXLCCI *cci, size_t payload_max)
>  {
>      cci->payload_max = payload_max;
> +    cci->response_payload_max = payload_max;
>      cxl_rebuild_cel(cci);
>  
>      cci->bg.complete_pct = 0;
> diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
> index 608d05165a..d961f06993 100644
> --- a/include/hw/cxl/cxl_device.h
> +++ b/include/hw/cxl/cxl_device.h
> @@ -208,6 +208,7 @@ typedef struct CXLCCI {
>      } fw;
>  
>      size_t payload_max;
> +    size_t response_payload_max;
>      /* Pointer to device hosting the CCI */
>      DeviceState *d;
>      /* Pointer to the device hosting the protocol conversion */
> -- 
> 2.43.0
> 
