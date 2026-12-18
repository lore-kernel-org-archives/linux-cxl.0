Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629167;
	b=UTVut1XERhY3rWYaKLPmsYIuPUZ+fCmmaNYJDYhohg2CGtRYSpPZtD3gkwUB8eAweCnj
	 dk/7nqAwyR/DNv0BGvi68D34xBUD4KAUwV3I/zEzTb+wwfIgdhlYR5gdCAv8jL9eQCAkA
	 itGUKYuki0YW6GpdXs2KNlP1/OFyF4fVSWLdbliDpLs94ZP+nSLQybQJ2yjiuOBTAIQdz
	 ebHQkrAxZWzCaJBxTqPHiTFQjwzMlMGdpjE1nHEBKkEU/1xKQyhq0uujoqQxdMwe9izZo
	 urHfcW8lpfxDMs0io1r8fkT5HMO9LA5EsPQsfTQfc1s8YqdpfC2Dj+rbKQF7iMj3nyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MgB7luT0YXBWumn+KlOMNlqcUZr9HR40ZPUzuywFVfk=;
	b=SBMzY//Id5J7lzuZEZqz+ovy1oLdXeQRRiMaSB0bibk+V+Teg+8gddqd3MOuaLYigCwa
	 w4K55ib9D869SZ7yRVtLTMbsufsSDRzPoQ76cbrhOsmgnERSIpaEIDkj60kwNfapiWVde
	 e+AoReu25XLx1zKv/QMzxJMGeBOeCabaehppkk2p2MFYkPBH6iy3DR4d6kzgQPBFvZ2rI
	 W4QQDpU+eguw7ZswcZ6mgbtwEpTSUaRy33kZF2KoNhGbkptAuzvpVEicUQLffQO0L4Ql2
	 iD3rCFCEBvxHqA2XQzQt0tFjOuTn93DS9x7Z3PfsGI7eN99tQT586bHLt2D+TbAibig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odXXqByw;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3665B606A32D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 21:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3665B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odXXqByw
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f3f8e00920so5762085ad.1
        for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 13:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797629166; x=1798233966; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MgB7luT0YXBWumn+KlOMNlqcUZr9HR40ZPUzuywFVfk=;
        b=odXXqBywmJxBQufRcQpvBm4ckQ1D/vB1OnfLRrBrfTHWjuRmpMXIWb8mOIE+R2nPYn
         +c0VH7ZJbT+5izWAgf+oRBVv57x1SJIhcgr13gCbItlvUtyzyiKYMlkZ0GH4ORT3qMH9
         VWIlqLHScaELAJf/YhtMkVRv5vMk3UZ2oHuTNQDnZhP20DccK0HxxzaYsots7KBn5XfT
         WH4gj6ciJ47/fWOchVR0jMRGOW1nGgzsYXCJGkzU2Uo6279Iqvai0EbJyy4+tK/ongvu
         BR6NVFaczJ6yHDUfIRrcI3aDb/4sdl40OjDmovWjjL+QaoGMHN4DEJx0DFTWlu/7Qq9Y
         dbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629166; x=1798233966;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MgB7luT0YXBWumn+KlOMNlqcUZr9HR40ZPUzuywFVfk=;
        b=CmBuVAyhr22YP/lcuzkGZRC2YYUxXstxjFkoxmf6oHKyibQ16UmcMH/jkSFwDdg/0n
         uO9as6K489zD7J6zLBjFzsZ7azYYE6prOIBIVgrfsbThvafLG62tAyCADOW1sBqPonIz
         /ntGyXgnB32btgj/TOS1zEq8xMR5ffHiveHGELMEfKbbGTQOSCAVurGbmN4eh6JYpBl0
         OgR03eqcIaL7EJj92Oa8X+/bwHE6swzlUjh6ukFHqdyIcJ9S+uaAVtYV8hNRk7BnwCQN
         8/ND3yIVTeuPoC2ZkS4Y/8IjuzW0Erzbi1z8TF3lLyNRqFaRH7oSFw7YapWVKiBGmSzS
         ifYw==
X-Forwarded-Encrypted: i=1; AL+hErGfgG5EHjwm+V63hOxGgvGm7VNILaQA+YM0mJykATIiT5G43Mr7LBeUjZlXseZsZwmn/8IYH60ZsyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUFWpYkjrPeQXS4x/54j9Pkg0LGt82dq903MFXMVUqhXcp7Rty
	/a/BsxeXi18e/JiNW9QbASacPPrZDMZFrMva0z262e6MspClUQG7pZEt
X-Gm-Gg: AZFdTZeiTuS2Gqz1UVFhC7d2IvufucHhw3/DmXbszUX6jycavJTk8UtZUomuUt7eqDO
	8oZALIrTpgHJ4QgsHsUf1CAXxVKbbtTWfkj/WIH1t05FQLgkfg+Q8hFN3d/MgcwFONxH7dE0NBM
	7xTycP5v4wFj21grE3ycZlOIhmicY3SCFXjVjHcpVaaXvmI6XKUK2ulebIe76669AcLMuuk6G0v
	D3YZYWlWTE5kgVJzamCPqmZUsvhCGHGAUp+1AIwmm+ULIFWxfFxtkpQ6P2M0Asm4s7oQgMvY4+n
	b4y4U8XxxQW1xbvmmutFrU+A0K+u3v+XzhGTm3WjF4+RTieA2dp3ccIYx27vMtHz1RlvdO/9ZNw
	DaSKmwdBg3tMkhLoPvydJpf1ITears3hmBYyyp3h25YNaGy3j3mr1lD8Qya0ATsd9AK8/ayBWOK
	M0DW2D/NmjMms6f4l69LMgPY3/A3QdIFv3foWtTx4BY4ag9LHxxlssHfQuUOUuOSqenRupmd4fO
	nSIhL43/+Xl+4NKjxT/9w3cLJ1qxFWlnL5DrkJoxAWM7qtmI0Rh4vL+uVPpAuLUhP1PRMnV1cmp
	8B9ZOhRaNID7TfwRUpxFTzlchZb8ofNEA991bMpnwcBhwVPCYwTxQR5kASUJNdQQWnV8ZfWOtqk
	q3jMV
X-Received: by 2002:a17:902:ce8f:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f58089194fmr6818625ad.15.1797629166383;
        Fri, 18 Dec 2026 13:26:06 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm104804125ad.69.2026.12.18.13.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:26:06 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Sat, 19 Dec 2026 06:29:09 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 13/13] hw/cxl: Fixes for multipart set feature
Message-ID: <ayWlpT1MXGge1QjV@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-14-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-14-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:23PM -0800, Jonathan Cameron wrote:
> The flow for these commands when using multiple messages to send the
> full comamnd is initiate, continue x n, finish.
> 
s/comamnd/command
> There are two bugs around deviations from this ordering.
> - If initiate is called before either an abort or finish has cleaned
>   up the previous multipart message, then should return
>   CXL_MBOX_FEATURE_TRANSFER_IN_PROGRESS error code.
> - If an abort happens, then everything should be reset similarly to
>   what happens on finalize. That then needs to return success.
> 
> Make those two cases work as expected.
> 
> Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
> Fixes: d88f66741410 ("hw/cxl/cxl-mailbox-utils: Add device patrol scrub control feature")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  hw/cxl/cxl-mailbox-utils.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
> index 3187adc311..129f238587 100644
> --- a/hw/cxl/cxl-mailbox-utils.c
> +++ b/hw/cxl/cxl-mailbox-utils.c
> @@ -1768,7 +1768,19 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
>  
>      data_transfer_flag =
>                hdr->flags & CXL_SET_FEATURE_FLAG_DATA_TRANSFER_MASK;
> +    if (data_transfer_flag ==  CXL_SET_FEATURE_FLAG_ABORT_DATA_TRANSFER) {
Spec says "An attempt to call Set Feature with Action = Abort Data
Transfer for a Feature whose data has been fully transferred shall fail
with Invalid Input."

if (qemu_uuid_is_null(set_feat_info->uuid))
	return CL_MBOX_INVALID_INPUT;

> +        memset(&set_feat_info->uuid, 0, sizeof(QemuUUID));
> +        set_feat_info->data_transfer_flag = 0;
> +        set_feat_info->data_saved_across_reset = false;
> +        set_feat_info->data_offset = 0;
> +        set_feat_info->data_size = 0;
NNot necessary for correctness, since the next initiate will start from
offset 0 and overwrite, but the block that clears set_feat_info for FULL
and FINISH below also clear the data buf:

	if (qemu_uuid_is_equal(&hdr->uuid, &patrol_scrub_uuid)) {
            memset(&ct3d->patrol_scrub_wr_attrs, 0, set_feat_info->data_size);
        } ... same for the other features

Maybe factor the whole if/else-if chain into a helper and call from
here, so abort also explicitly clears the buf.

> +        return CXL_MBOX_SUCCESS;
> +    }
> +
>      if (data_transfer_flag == CXL_SET_FEATURE_FLAG_INITIATE_DATA_TRANSFER) {
> +        if (set_feat_info->data_size) {
Other parts of function uses !qemu_uuid_is_null() to determine if a transfer is
in progress. For consistency, better to check uuid

Thanks,
Anisa

> +            return CXL_MBOX_FEATURE_TRANSFER_IN_PROGRESS;
> +        }
>          set_feat_info->uuid = hdr->uuid;
>          set_feat_info->data_size = 0;
>      }
> @@ -1972,8 +1984,7 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
>      }
>  
>      if (data_transfer_flag == CXL_SET_FEATURE_FLAG_FULL_DATA_TRANSFER ||
> -        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_FINISH_DATA_TRANSFER ||
> -        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_ABORT_DATA_TRANSFER) {
> +        data_transfer_flag ==  CXL_SET_FEATURE_FLAG_FINISH_DATA_TRANSFER) {
>          memset(&set_feat_info->uuid, 0, sizeof(QemuUUID));
>          if (qemu_uuid_is_equal(&hdr->uuid, &patrol_scrub_uuid)) {
>              memset(&ct3d->patrol_scrub_wr_attrs, 0, set_feat_info->data_size);
> -- 
> 2.43.0
> 
