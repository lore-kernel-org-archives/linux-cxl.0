Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285355;
	b=FsEuzJ84GBLmQysdPBjO1UNfvz5gJxAmoNR+MfNA/vsrBf2aXEQI++xGt3ziTvT6NXSX
	 k+XVl35DehANQTS/6Cv3xLmct3Mw96HCM76LNkUbKGIRyuNW4NyIK03JYm4mxacMmOlOa
	 TFocVAlrMuBGUhBJo/9WGkw7p1Da3sq4lVWH8Rf4Fk6FTad/um+cuJzzuiuw5HdPniRbH
	 9tXiYec7IIlMaJBbYGNdwmVeJFaPIxNdQ1uKSq6M457SIR/sXk+2DQZO1QdHUUW3WX+C8
	 p5Ij7rzlbWXXN5a+dOZTH8KqZE9+HvZKn0ikpOMF1G8x2bwwuPAJIcO0bx7Z7xjmtzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5P5Lw55XCQ/Sr08xJ4A5iXrOsh4e69PWvuok+TALh0U=;
	b=Y9E2UhIsHL+2Qc5nzCgEhiF2rTFCrAZYECLKLQWmABmIKdEESn1m/s5Anc5CdejLCnMp
	 PeNArXl7n7VxVRiFRUHaH3NLGYY56aDEeSahOrjpBg7yX4PBoy6PS5Rn7xDXgFbmhCf36
	 QBkASlxxanXopy2oj0pvVZ8nfOFmOuec6ixT8GSL+SAJaiAgVmxq8NXuR21Mj+TkWBGXC
	 5yPaWYAc2sVDwAD5v/iqy1R0L5fJn7cmmMQs1b86Ux9u1bgJbAVUVqX4sWL8gFd+6uVEd
	 Ta4v9QKw/9T2NMABvU5AR10VCw/24Couuoh7XvRO6spzqvXGQ60i60YJW3V12BOunBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fiTbLN/V";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA128606A322
	for <linux-cxl@vger.kernel.org>; Thu,  3 Dec 2026 08:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA128606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiTbLN/V
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386b8f2f671so8680319eec.1
        for <linux-cxl@vger.kernel.org>; Thu, 03 Dec 2026 00:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796285354; x=1796890154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5P5Lw55XCQ/Sr08xJ4A5iXrOsh4e69PWvuok+TALh0U=;
        b=fiTbLN/VRME34YaOxP0bs5pEH/7ZXB8TO8+8eQOjueH0rnfJlJxAbmRk7xa43GweR6
         n8626pKZi+JG231HiRUMK8GymlKoaL2Nr3FMjyaaZpErwDMzL7JyDk0+Mm6g4qooJ2uC
         7ZEhC23EEyQKa8QSgVH7cbIKMyo2cUSVcFeczXGmUoNsXgqEieUjPL1oQqca6kiZc6J/
         JKA9IAuYUOB1kvRd93Q+y57Q3QiFxgdAKIKOqNz4Ej5uTeRjNUbhmSH7jPML5YlJunIT
         ZhLLBI6pV3/UXwHxOCvsRlwax5NyXuAseryT6JFBGs3s773TCx6NvzCgwhMAADWtwfEC
         4QIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285354; x=1796890154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5P5Lw55XCQ/Sr08xJ4A5iXrOsh4e69PWvuok+TALh0U=;
        b=h2VkMTPDMQVOSTSyQDHWaaOds1+8uZqu5AR8LE4aNEQG/hVGzNjZVppTkcIjLDh0k6
         m9l0O0WddYHZ6s935BHuSM6tkOqz5hWh2xij0BP/YgYvVhJjhf7kYDvGpONvLUo6YB7O
         vPsg2RTdo13oIxWkErp7D+fxHT0rhpwV/56Whl2ntwrcCSJub1AcF4MTMv6y6G7X65rP
         tDmT1vF7vBGkSMiT6DROMrJNQhOPcopY/cj9KuJznGEUdDQrwe+/8B5VmioGgapFs1de
         tcnMPZKmtypiLgHGWUmEf3gNCZ5zC1zU+eOKOx/BcBpNpZx4I2IYzzwcPx0FWGBeMT1K
         XWOQ==
X-Gm-Message-State: APuU4Z8hHlfsy3fl3qSnQYJgZhviW8dXiiQDzRlMY861JoqQrRTumR3m
	zbNNY32oZ0jtRIcPrhONlirN18eAneeSlkoHpKyyH/MVDDOGIr8K3fT6onw1PYMUjHI=
X-Gm-Gg: AZFdTZc5UNpluvSRLyVMazRxEloJtPyuJ9mIcpnuMz4uINiYEwgOKCO07cZXOI6X3Ms
	dg8x7G3k1oPMolJjggtx37upx+7nCiX67/9i/4dG5TwWekqxaoIYeT5esIeIy2A9s3SL6fQAeFP
	4Lq3P+okhZo+UW9Ufmz97iuGLLKDws3nDlPq2odLVzWXMkvua8XRRPIZ5MT7F/ho1fkKZnbHM08
	J61uGzfiUpsV6OMSWqF5/O2Figat5VVseOy7J0FjuxOySEufN9mLT2/ey+Gw6uu0D8j74uPfWe6
	M0VsFh+piQ2JamINqiOGFQ0OfvIA7E8/lOWIK0ubMR+NFT0XdBl2NZ1v9SPpNgvgOwIKq2EeTxX
	WP7ul6m1ZtWA9cHV0Al8pF2L3XoXVqGZdiT4mHplBenWctZvgD4RkddO/4lfgGpnTE1PxwcSAhQ
	XEtBpzse6SaH7EI545Y2yeEsJmnbqmACQF9mgQ9W6oq10+bX4zIq4l3YFamlN9ZhgEsB+/ixwLo
	8OKa+k9QtnI9omvZzQ6DwYjUaF7XzfHkd3vBxwD5F2nimKpBe6tY/t+DwHIMAZYfbWAS1HE61rd
	GX5lfIhsuW2JF7krhcoha+ud96rem8tMKQ==
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr34231385eec.11.1796285353650;
        Thu, 03 Dec 2026 00:09:13 -0800 (PST)
Received: from Yee-680G4.lan ([152.175.65.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm125549056eec.28.2026.12.03.00.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:09:13 -0800 (PST)
From: YeeLi <seven.yi.lee@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	yeeli <seven.yi.lee@gmail.com>
Subject: [ndctl PATCH v2] cxl/filter: reject trailing characters in identifiers
Date: Thu,  3 Dec 2026 16:08:56 +0800
Message-Id: <20261203080856.214351-1-seven.yi.lee@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <av9cAB4OckjjCQF_@aschofie-mobl2.lan>
References: <av9cAB4OckjjCQF_@aschofie-mobl2.lan>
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

From: yeeli <seven.yi.lee@gmail.com>

The CXL filter helpers parse identifiers with sscanf("%d") and
prefixed variants such as "mem%d".  These conversions stop at the
first non-digit, so "0abc" and "mem0abc" match object 0.

The same issue affects PCI host identifiers: "0000:0d:00.0" is
parsed as ID 0 before the host comparison, so it selects mem0 in
addition to mem1.  The same extra match can affect disable-memdev
when it is given a host identifier.  A port BDF can similarly match
root0 and pull in its descendants in ancestry mode.

Make spaces and commas both list separators before tightening the
match.  With "mem0, mem1", which_sep() previously chose space,
leaving "mem0," and "mem1"; the old numeric conversion accepted the
trailing comma.  Add cxl_list_sep() in cxl/filter.h and use it in
cxl/filter.c and cxl/region.c, so mixed lists keep selecting both
devices.

Then require the whole token to be consumed by adding a trailing %c
and checking that the conversion returns only the expected fields.
The intended host-name match is unchanged.

After the fix, cxl disable-memdev mem0abc reports "no memdev
matches mem0abc" and leaves mem0 alone; the exit status remains 0.

Tested on a system with mem0/mem1, region0/region1, port1/port2 and
endpoint3/endpoint4:

  - filters covered: memdev (0/1, mem0/mem1, host), bus (0/root0),
    port (1/2, port1/port2), endpoint (3/4, endpoint3/4),
    decoder (0.0, 3.0/4.0), region (0/1, region0/region1);
  - comma-only, space-only and comma-plus-space lists select both
    objects for memdev, port, endpoint, decoder and region;
  - "0abc", "mem0abc", "region0abc", "0x0" and "0.0" select
    nothing;
  - decoder "0.0" still matches decoder0.0, "decoder0.0abc" does
    not; "0abc" already failed to match;
  - "0000:0d:00.0" selects mem1 only, not mem0 by ID 0;
    "0000:0f:00.0" selects mem0 only.

AI disclosure: the analysis, reproducer and initial fix were produced
with an AI coding assistant (DeepSeek V4.1 Flash, OpenCode).  The
submitter reviewed and verified the change and added the sign-off.

Signed-off-by: yeeli <seven.yi.lee@gmail.com>
---

Changes in v2:
- Preserve mixed comma/space list separators with cxl_list_sep() in
  cxl/filter.h, used by both cxl/filter.c and cxl/region.c; the
  generic util which_sep() is left unchanged.
- Update the commit log with the positional disable-memdev syntax,
  host identifier impact and the expanded test matrix.
- Add a before/after comparison against the pre-fix binary:

    selector                  before        after
    0abc                      mem0          none
    mem0abc                   mem0          none
    0000:0d:00.0              mem0, mem1    mem1
    "mem0, mem1"              mem0, mem1    mem0, mem1
    decoder3.0abc             decoder3.0    none
    "decoder3.0, decoder4.0"  both          both

  The mixed region, port and endpoint lists selected both objects
  before and after.

The mixed-list verification uses cxl list.  Without the separator
change, the stricter parser would leave "mem0," unmatched; because
"mem1" still matched, disable-memdev would silently operate on mem1
only.  With both separators handled, both memdevs are selected.

Trailing-character checks per filter: memdev 0abc/mem0abc, bus
0abc/root0abc, port 1abc/port1abc, endpoint 3abc/endpoint3abc,
decoder decoder0.0abc, region region0abc.
 cxl/filter.c | 75 +++++++++++++++++++++++++---------------------------
 cxl/filter.h |  5 ++++
 cxl/region.c | 10 +++----
 3 files changed, 46 insertions(+), 44 deletions(-)

diff --git a/cxl/filter.c b/cxl/filter.c
index 5d634d3..31932ea 100644
--- a/cxl/filter.c
+++ b/cxl/filter.c
@@ -12,15 +12,6 @@
 #include "filter.h"
 #include "json.h"
 
-static const char *which_sep(const char *filter)
-{
-	if (strchr(filter, ' '))
-		return " ";
-	if (strchr(filter, ','))
-		return ",";
-	return " ";
-}
-
 bool cxl_filter_has(const char *__filter, const char *needle)
 {
 	char *filter, *save;
@@ -36,8 +27,8 @@ bool cxl_filter_has(const char *__filter, const char *needle)
 	if (!filter)
 		return false;
 
-	for (arg = strtok_r(filter, which_sep(__filter), &save); arg;
-	     arg = strtok_r(NULL, which_sep(__filter), &save))
+	for (arg = strtok_r(filter, cxl_list_sep(), &save); arg;
+	     arg = strtok_r(NULL, cxl_list_sep(), &save))
 		if (strstr(arg, needle))
 			break;
 
@@ -53,6 +44,7 @@ struct cxl_endpoint *util_cxl_endpoint_filter(struct cxl_endpoint *endpoint,
 	char *ident, *save;
 	const char *arg;
 	int endpoint_id;
+	char c;
 
 	if (!__ident)
 		return endpoint;
@@ -61,13 +53,13 @@ struct cxl_endpoint *util_cxl_endpoint_filter(struct cxl_endpoint *endpoint,
 	if (!ident)
 		return NULL;
 
-	for (arg = strtok_r(ident, which_sep(__ident), &save); arg;
-	     arg = strtok_r(NULL, which_sep(__ident), &save)) {
+	for (arg = strtok_r(ident, cxl_list_sep(), &save); arg;
+	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
 		if (strcmp(arg, "all") == 0)
 			break;
 
-		if ((sscanf(arg, "%d", &endpoint_id) == 1 ||
-		     sscanf(arg, "endpoint%d", &endpoint_id) == 1) &&
+		if ((sscanf(arg, "%d%c", &endpoint_id, &c) == 1 ||
+		     sscanf(arg, "endpoint%d%c", &endpoint_id, &c) == 1) &&
 		    cxl_endpoint_get_id(endpoint) == endpoint_id)
 			break;
 
@@ -90,6 +82,7 @@ static struct cxl_port *__util_cxl_port_filter(struct cxl_port *port,
 	char *ident, *save;
 	const char *arg;
 	int port_id;
+	char c;
 
 	if (!__ident)
 		return port;
@@ -98,8 +91,8 @@ static struct cxl_port *__util_cxl_port_filter(struct cxl_port *port,
 	if (!ident)
 		return NULL;
 
-	for (arg = strtok_r(ident, which_sep(__ident), &save); arg;
-	     arg = strtok_r(NULL, which_sep(__ident), &save)) {
+	for (arg = strtok_r(ident, cxl_list_sep(), &save); arg;
+	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
 		if (strcmp(arg, "all") == 0)
 			break;
 
@@ -112,8 +105,8 @@ static struct cxl_port *__util_cxl_port_filter(struct cxl_port *port,
 		if (strcmp(arg, "endpoint") == 0 && cxl_port_is_endpoint(port))
 			break;
 
-		if ((sscanf(arg, "%d", &port_id) == 1 ||
-		     sscanf(arg, "port%d", &port_id) == 1) &&
+		if ((sscanf(arg, "%d%c", &port_id, &c) == 1 ||
+		     sscanf(arg, "port%d%c", &port_id, &c) == 1) &&
 		    cxl_port_get_id(port) == port_id)
 			break;
 
@@ -185,8 +178,8 @@ struct cxl_dport *util_cxl_dport_filter(struct cxl_dport *dport,
 	if (!ident)
 		return NULL;
 
-	for (arg = strtok_r(ident, which_sep(__ident), &save); arg;
-	     arg = strtok_r(NULL, which_sep(__ident), &save)) {
+	for (arg = strtok_r(ident, cxl_list_sep(), &save); arg;
+	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
 		if (strcmp(arg, cxl_dport_get_devname(dport)) == 0)
 			break;
 	}
@@ -213,6 +206,7 @@ struct cxl_bus *util_cxl_bus_filter(struct cxl_bus *bus, const char *__ident)
 	char *ident, *save;
 	const char *arg;
 	int bus_id;
+	char c;
 
 	if (!__ident)
 		return bus;
@@ -221,13 +215,13 @@ struct cxl_bus *util_cxl_bus_filter(struct cxl_bus *bus, const char *__ident)
 	if (!ident)
 		return NULL;
 
-	for (arg = strtok_r(ident, which_sep(__ident), &save); arg;
-	     arg = strtok_r(NULL, which_sep(__ident), &save)) {
+	for (arg = strtok_r(ident, cxl_list_sep(), &save); arg;
+	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
 		if (strcmp(arg, "all") == 0)
 			break;
 
-		if ((sscanf(arg, "%d", &bus_id) == 1 ||
-		     sscanf(arg, "root%d", &bus_id) == 1) &&
+		if ((sscanf(arg, "%d%c", &bus_id, &c) == 1 ||
+		     sscanf(arg, "root%d%c", &bus_id, &c) == 1) &&
 		    cxl_bus_get_id(bus) == bus_id)
 			break;
 
@@ -312,8 +306,8 @@ util_cxl_memdev_serial_filter(struct cxl_memdev *memdev, const char *__serials)
 	if (!serials)
 		return NULL;
 
-	for (arg = strtok_r(serials, which_sep(__serials), &save); arg;
-	     arg = strtok_r(NULL, which_sep(__serials), &save)) {
+	for (arg = strtok_r(serials, cxl_list_sep(), &save); arg;
+	     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
 		serial = strtoull(arg, &end, 0);
 		if (!arg[0] || end[0] != 0)
 			continue;
@@ -334,6 +328,7 @@ struct cxl_memdev *util_cxl_memdev_filter(struct cxl_memdev *memdev,
 	char *ident, *save;
 	const char *name;
 	int memdev_id;
+	char c;
 
 	if (!__ident)
 		return util_cxl_memdev_serial_filter(memdev, serials);
@@ -342,13 +337,13 @@ struct cxl_memdev *util_cxl_memdev_filter(struct cxl_memdev *memdev,
 	if (!ident)
 		return NULL;
 
-	for (name = strtok_r(ident, which_sep(__ident), &save); name;
-	     name = strtok_r(NULL, which_sep(__ident), &save)) {
+	for (name = strtok_r(ident, cxl_list_sep(), &save); name;
+	     name = strtok_r(NULL, cxl_list_sep(), &save)) {
 		if (strcmp(name, "all") == 0)
 			break;
 
-		if ((sscanf(name, "%d", &memdev_id) == 1 ||
-		     sscanf(name, "mem%d", &memdev_id) == 1) &&
+		if ((sscanf(name, "%d%c", &memdev_id, &c) == 1 ||
+		     sscanf(name, "mem%d%c", &memdev_id, &c) == 1) &&
 		    cxl_memdev_get_id(memdev) == memdev_id)
 			break;
 
@@ -432,6 +427,7 @@ struct cxl_decoder *util_cxl_decoder_filter(struct cxl_decoder *decoder,
 	int pid, did;
 	char *ident, *save;
 	const char *name;
+	char c;
 
 	if (!__ident)
 		return decoder;
@@ -440,8 +436,8 @@ struct cxl_decoder *util_cxl_decoder_filter(struct cxl_decoder *decoder,
 	if (!ident)
 		return NULL;
 
-	for (name = strtok_r(ident, which_sep(__ident), &save); name;
-	     name = strtok_r(NULL, which_sep(__ident), &save)) {
+	for (name = strtok_r(ident, cxl_list_sep(), &save); name;
+	     name = strtok_r(NULL, cxl_list_sep(), &save)) {
 		if (strcmp(name, "all") == 0)
 			break;
 
@@ -452,8 +448,8 @@ struct cxl_decoder *util_cxl_decoder_filter(struct cxl_decoder *decoder,
 		if (strcmp(name, "endpoint") == 0 && cxl_port_is_endpoint(port))
 			break;
 
-		if ((sscanf(name, "%d.%d", &pid, &did) == 2 ||
-		     sscanf(name, "decoder%d.%d", &pid, &did) == 2) &&
+		if ((sscanf(name, "%d.%d%c", &pid, &did, &c) == 2 ||
+		     sscanf(name, "decoder%d.%d%c", &pid, &did, &c) == 2) &&
 		    cxl_port_get_id(port) == pid &&
 		    cxl_decoder_get_id(decoder) == did)
 			break;
@@ -668,6 +664,7 @@ struct cxl_region *util_cxl_region_filter(struct cxl_region *region,
 	char *ident, *save;
 	const char *name;
 	int id;
+	char c;
 
 	if (!__ident)
 		return region;
@@ -676,13 +673,13 @@ struct cxl_region *util_cxl_region_filter(struct cxl_region *region,
 	if (!ident)
 		return NULL;
 
-	for (name = strtok_r(ident, which_sep(__ident), &save); name;
-	     name = strtok_r(NULL, which_sep(__ident), &save)) {
+	for (name = strtok_r(ident, cxl_list_sep(), &save); name;
+	     name = strtok_r(NULL, cxl_list_sep(), &save)) {
 		if (strcmp(name, "all") == 0)
 			break;
 
-		if ((sscanf(name, "%d", &id) == 1 ||
-		     sscanf(name, "region%d", &id) == 1) &&
+		if ((sscanf(name, "%d%c", &id, &c) == 1 ||
+		     sscanf(name, "region%d%c", &id, &c) == 1) &&
 		    cxl_region_get_id(region) == id)
 			break;
 
diff --git a/cxl/filter.h b/cxl/filter.h
index 70463c4..54cd6b6 100644
--- a/cxl/filter.h
+++ b/cxl/filter.h
@@ -7,6 +7,11 @@
 #include <util/log.h>
 #include <util/json.h>
 
+static inline const char *cxl_list_sep(void)
+{
+	return " ,";
+}
+
 struct cxl_filter_params {
 	const char *memdev_filter;
 	const char *serial_filter;
diff --git a/cxl/region.c b/cxl/region.c
index 85d4d9b..03d996f 100644
--- a/cxl/region.c
+++ b/cxl/region.c
@@ -140,8 +140,8 @@ static const char *to_csv(int *count, const char **strings)
 		if (!list)
 			return NULL;
 
-		for (arg = strtok_r(list, which_sep(list), &save); arg;
-		     arg = strtok_r(NULL, which_sep(list), &save)) {
+		for (arg = strtok_r(list, cxl_list_sep(), &save); arg;
+		     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
 			len += strlen(arg);
 			new_count++;
 		}
@@ -161,8 +161,8 @@ static const char *to_csv(int *count, const char **strings)
 			return NULL;
 		}
 
-		for (arg = strtok_r(list, which_sep(list), &save); arg;
-		     arg = strtok_r(NULL, which_sep(list), &save)) {
+		for (arg = strtok_r(list, cxl_list_sep(), &save); arg;
+		     arg = strtok_r(NULL, cxl_list_sep(), &save)) {
 			cursor += snprintf(csv + cursor, len - cursor, "%s%s",
 					   arg, i + 1 < new_count ? "," : "");
 			if (cursor >= len) {
@@ -184,7 +184,7 @@ static struct sort_context {
 static int memdev_filter_pos(struct json_object *jobj, const char *_csv)
 {
 	struct cxl_memdev *memdev = json_object_get_userdata(jobj);
-	const char *sep = which_sep(_csv);
+	const char *sep = cxl_list_sep();
 	char *csv, *save;
 	const char *arg;
 	int pos;
-- 
2.34.1

