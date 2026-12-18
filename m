Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552011;
	b=i7bZIN8HLTk2/JXGzJK4eg/VfujwQPNmSCGH4zs85kiYaPN4qxgsAlEsAj238y395j44
	 OsHJhb6uAl1OZm+f5A9LgudpkhgvuvfkylFyF7U17aKHNJZR48/jN4Z9295DY1jaykmR4
	 to5FGwgUsUlKINoA4E6KSw0jxE7k5WmxrKXjLqknScgq8pDeZWMD17k34kFxMnai3UujP
	 hvXiYO7WPG5dOwmsJ5zKjlFgcdQwjqItg0TwbkkSL2M7gPTIFudD8IDnkWNjII8EB8Nfn
	 NqMokxw3u2HEPFK1AGQd2C9yR73MOQ5xuxC8Kq7d/mQd0nhtikwWCEkMtENnMDzME9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lJgqbCy++wcBl/JeXhbguu3sJo66bphIuuCO0aKm3DE=;
	b=wniKO1dylqTdvBVAAqYa8oHnwHfbjk1USaNK3AVVimRM0Qo0iVXNUorrkOysTsGeAK1a
	 wN7GtoFu6TgR8o/e8oU3YX9kQT10U1IP/4SvT/7Fz8ACoorJgDhlPi3f6HR+5Q79ZWUWb
	 sDi38igAI5ozemeoQ3tgsymkq0HwwAqiSDC9pUEMmBhjp/E283Nv4lRd88n84bFONwpLN
	 aR+K8sOwWv73NVCs90vbQZW1soKFRXqZF/Krsjc+2XTQaj+JQpqUAJJTYejrJfQvn2qUX
	 k4JbxOCm4rFtWxqji4U/y4r5++hy6VVHE3ixgvtWj3fld3QUwCA7b9g1YG/MwqtIFcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oyBM38Bi;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B30C606A31D
	for <linux-cxl@vger.kernel.org>; Fri, 18 Dec 2026 00:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B30C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oyBM38Bi
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b589050416so1865873c88.0
        for <linux-cxl@vger.kernel.org>; Thu, 17 Dec 2026 16:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797552010; x=1798156810; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJgqbCy++wcBl/JeXhbguu3sJo66bphIuuCO0aKm3DE=;
        b=oyBM38BiK/FNG65NdIbFL9npFmju5p9fQ7ynJBeIb5colZimKPQYKGnx3vITu2zZOS
         T0j1palE1/b1TcijXosj6CoKrwNpk0/4C0TNKubpkl6U3/+E+zsY35h0u2LGY+r/QQz5
         7oQOkqcSqmBeARjB6K1P0ZhAyh1xzZayYLMqr5db5Yk+OJqGxme2AOOTIGPt3zVz8+St
         5APKAhVabBPtEL2aTBseGR2uQEBPT+As9CYgvn/atlzocBJHwGPJMH3/ai92kdZO/YYD
         Fn1XDK/aBb69P8W8Kdmeh7KkX5WtGgCwiaVfgTnHrMYO8uurq2TJj47GTCNSZssaxO3K
         YICg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552010; x=1798156810;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJgqbCy++wcBl/JeXhbguu3sJo66bphIuuCO0aKm3DE=;
        b=psgNIVR+NB900qFF5yCMpFKooRVkLTKsZzouLxOrlDXaQti0hN55pOned76/cxpqBS
         KwVc/XCUkgA7w2C4rT1TmJFVxm5D1mtQWsS0yXVihRiIA9LRFk+m2woNPq2/Skegvf15
         bvhfv6/jWQ6St5alsWA8kOxwi3YaOuoLInljDUw+6qnTnW3eyHlDA3ORXQQxFL1rArEF
         AMXbAafa/JVM+1y7DLIpEUoMg/kZHfB3YPWrUkpFqd5O/H3Is9mNpJZyQx70mIroXj3k
         vAV7Hil6GCcUFLejszBDyGmfeA5xivv72zXUjJ9JjsSMDPUm7RK0cLN5Aj9JJNu+GelW
         /K5A==
X-Forwarded-Encrypted: i=1; AL+hErFmkPf/TumIybE3WhtpwKDNveJkZ8u47oEZB2eRKEW67DCyS5VhAJQLJc9eYHtxJiUfbdmWqONbh/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1Hsl9qBMPaP1482ddHKZweVQVnNcG3NDtflgsS3iMWZUREacR
	Hz1XiUa3gj0Q/LMJsZ7vgcfsk+VGPXgtHPEhLQ2OAPEMn2s8CAXAuOIi
X-Gm-Gg: AZFdTZdIlER8DPywyKE/vE6JlN10Dj49laErzMiohdTYJik3auT655ogGxVu0+iyfVl
	W1M/P1nbjd6MJfGDDrePtEK4LdJo9YAVhoSBENeA7sWdpkBggjCZ6ponDmp6v7SeFaQB4aJW/+l
	6+9jtvL5wM/iKyWvoPVBiVBkpyifqCnloWfWADRXrFQg7NbduaaGi4W0jDjtdQF70ylXzkBdO8N
	ULEGv7t5cnfgzB6O0iFyWZ/7jHET754IowDLawYAqYyLb9MDZvaPvuNQ6nphne6iHSicv4bCzg+
	OfCV7aGwV8Q8LtCsTLRBiRtr3aAm5KCk0x7gK9lRFOy9UtF6K1YjOEXFU0vGzEkBz5GZWbGvvhh
	V2NgNNrdEjCzvwtWRLlOfPugks6qBiEOqbn4214Db7adl4u7qOuyygpbDMc5KChWTlR6t3Kv5bB
	UvXNl78FV6SekvVU9UjmNcEp9dpVtz7CFElCSTprauW4mjs5TRf1kAhHKkdRQCwOcTbp30kHs/8
	A7BEPv8oaFXDCQZioVAV038yFwNGeK9dqwXBYg2ZS3/SR4spt7Sg+LA4BqJwJDO8W+R+TY8MeBs
	nK4JkaYaUsiImz9z8bZgegJSEVBpm/5Vqp77CdP2o5UcRFr+AMfWkaWKz/v3Y1IdCx3RQjHD8hl
	GTJpI
X-Received: by 2002:a05:701a:6946:20b0:1b7:ef66:feca with SMTP id a92af1059eb24-1bc09e42396mr3057418c88.7.1797552009607;
        Thu, 17 Dec 2026 16:00:09 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm21517609c88.4.2026.12.17.16.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:00:09 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 18 Dec 2026 09:03:13 +0900
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, linux-cxl@vger.kernel.org,
	"Michael S . Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 05/13] hw/cxl: Fix wrong error code for out of order
 event clear.
Message-ID: <ayR4QUSA-iMJiNLG@cxlqual>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-6-jonathan.cameron@oss.qualcomm.com>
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
In-Reply-To: <20261203220123.3082009-6-jonathan.cameron@oss.qualcomm.com>

On Thu, Dec 03, 2026 at 02:01:15PM -0800, Jonathan Cameron wrote:
> Minor issue of wrong error code returned.
> 
> Fixes: 22d7e3be0714 ("hw/cxl/events: Wire up get/clear event mailbox commands")
> AI-used-for: Test that found the bug
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Reviewed-by: Anisa Su <anisa.su@samsung.com>

Found something else that might be worth fixing along with or in a
separate patch
> ---
>  hw/cxl/cxl-events.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/cxl/cxl-events.c b/hw/cxl/cxl-events.c
> index 5356dfb5b3..9302d55321 100644
> --- a/hw/cxl/cxl-events.c
> +++ b/hw/cxl/cxl-events.c
> @@ -223,7 +223,7 @@ CXLRetCode cxl_event_clear_records(CXLDeviceState *cxlds,
> 
In the for loop right above ur change:
    entry = cxl_event_get_head(log);
    for (nr = 0; entry && nr < pl->nr_recs; nr++) {

Do we need to return CXL_MBOX_INVALID_HANDLE if pl->nr_recs exceeds the
number of entries in the log? Currently the loop ends when we reach the
end of the log, clears it, then returns CXL_MBOX_SUCCESS even if extra handles
were passed in.

Thanks,
Anisa
>          /* NOTE: Both handles are little endian. */
>          if (handle == 0 || entry->data.hdr.handle != handle) {
> -            return CXL_MBOX_INVALID_INPUT;
> +            return CXL_MBOX_INVALID_HANDLE;
>          }
>          entry = cxl_event_get_next(entry);
>      }
> -- 
> 2.43.0
> 
