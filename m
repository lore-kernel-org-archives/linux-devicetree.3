Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383122;
	b=Lf7/D6HiiHgir3cgj7LhJYZxur1zR9w8NixWoUzilT1Bq8/6e6fRVTp9Y/xwiyWV1UT3
	 tcsJyucvFOuqs16T04/V8JNqX12WNXWAEjcje67mcX7bxfI3i/Z5oBAI9QEBA9bJZbgJi
	 hzHHvkfsktX62plPXRDhV65307IZZcu+pNeULFfL4L6lShOoUf6M19/ZreTHWVLajhrTY
	 sgqrZCAXyAxdCj9LsEy8vxbyKTVHCYg/9ZpXYZqFQYR0VZcVzA3Uw/rAkPy+KzqB6jnTk
	 JUVOqT+/yC9cFqYfhkJM0z1s7SRFIuSfHBVQNwfTxbxaem9R0MwDKsWLXzPu2U4DneQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WkJLYtqTatro7YRDGfV3oKvbDAJOHlQYKGlce9snerM=;
	b=O12uswDefIFXe1m//N/PK3LwZ4DPiFss9Y4Zg8eIZAgXT3lZt1DxGr3zjnlXIAOSQ6Qv
	 CWpvRXyfo1J1OZ6cgrbkg6/5jh0S6s8a09zM05K6M6WJ4XMP+zRnpogyvfzmlRlOb4/oI
	 gxM9CgvgD/s7zuz2Lkn/mof/omL9GC/bZ5hny33eyoGQ7roPTx44GdAcigdOMLeD/BhZm
	 FdVkqpPiTip+mgiI17fOcdmMlDFUhkvenSwHd8w9hNHPGqKGoqwIFBd1/j/WIHw6OVDEU
	 dyhzq60kfvAfGfrXzjFMnUFyYlkL5KbZ3jKl6mL7+UgqEs7a1Gnag7kJb3PP2ysNO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zb+XT7aN;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526CF606A682
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526CF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zb+XT7aN
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-954596b8e8cso512890785a.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383121; x=1798987921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WkJLYtqTatro7YRDGfV3oKvbDAJOHlQYKGlce9snerM=;
        b=zb+XT7aNgwyvBs8AsVPu7gfTypg01OIvrjg3VXz3bzfpDpllvCSUzYf01uJSYiSzqK
         uF1C10Xf7E4g6X4SeOdwS4kgJftEnKprk+ugNwAkieXgNRxlLAoBpPbA6kquigScOGfd
         aYvTr/ODZGavia9Jk4+51LevKtUPU4h1ABoNvDhjdz1YjKgOFRRbaM7Y+koLhGmWGfLA
         F0P8C+kzESCVN/YUPnfUW5/8GtH0uzNEvKWZeYYTyx2t3zuZD1NcYv3wVQGDCDUusMrK
         vrdXGzCWjcva+2xSvWNFZksog+P3CZTifhwoSd0OUOzM9JqXDgKv7VhW1VbPqCIzRMth
         hrFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383121; x=1798987921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WkJLYtqTatro7YRDGfV3oKvbDAJOHlQYKGlce9snerM=;
        b=qM4aWrK1SEKnIQzd+rrapkTtIlIQIp7NAAVnANO3geFNdDwV4H0B+TERhxq3KuTgw6
         IWcx46BVdEYteXHeb+FogB7vqJi/zBjyLlumT24/sLGrQv+rBioKGuP/HSde4VsjjGJk
         OpIGlXi838NtCj/1UHvNo9je/kZJVmd5AFdBswcjv7ANQ8caQUGJ7uTtkvYwkix5f514
         rNWUpC1Oh13DdBLTB+INbt+xqavGgyXhxQof35qGftUVfbkMAvkHv1QjN3vH2Utke904
         /pWZjvkB1u4SP/Wi3cBkGg1fUR8QBr3h+blhp5C8M1pP4/FIxhs0BbwZyq6HGRMqsoNm
         SAVA==
X-Gm-Message-State: AB4q+uHPQC/FFEzbjCVJzQsj45xO++APFru5iosa+cjiO1l6HYYgpjMK
	hSqi7BAwsDafE2ZRMAyJ4SI5I0zVz3BodYSQD/eoGF8aAWOtcg44mYxM
X-Gm-Gg: AZFdTZdXiZ2LIO7FsufaMAz6ximzQTCQ1aUSLFbGk5lhbpHXLWdc0ZYROLmmVqOa3CO
	5I47jHSuKp9GldZWKlcMeIrOrtA3VdBKBtUldGqooG2zNl090T88Rpf/vmphARoaVf2Y/T/Cvva
	T9nuyCLki7mvkodE4BSj8Zl1YVXU6x2hSoYbFYCTP3FaqVmuF9ix3/MUtUtaKTCzLJBC/qjQDdz
	TjL0iwZvWr6CFb26krCLz+lLF2AwokRBU5q4Uv1z0uyaIvjdV7bsxFc3co4VmzvTq602aZPEvhe
	JaRuiQHhdR1ZRUNuqpbnKQ3FeHn94WEU9QN0zqsFLzSI6lgqeUKK2/wWvh6RUPq8iFK3utEMInj
	0kWBioXhDkzgISe0dTxwxnxiXKQN0bbjbBbu1JTK4APsWYJqVvZfn3y7Y/1RTId+vuED5+NsNjq
	TjsdqzDU14rRIoDqlzwaqDCEdjjRmJztA9kWlp2pjE3T5dOQwRXA3OwPQ7z0Vjqg8j72AfkRVzp
	nz/w8cBtLwbPJ3DsajX2MaVbBl08DjjFpYGSz+ZOmC3gqEKrrbUthuYybVocOtUNxmbDkDiwbHb
	5QnvK+DiylNZxaQ3TTSBc4Og5j3b2dkQdGsQXBJt73iSgdFMf4TMwVlV2TJEbK+VGbdmykL+aiL
	O9WLuDUf7tEpCrWmhssYjJhiawohZNtgjhc26br+VG0P2WCgFS9I=
X-Received: by 2002:a05:620a:3f97:b0:94c:97c2:6e50 with SMTP id af79cd13be357-956292647ffmr3076467585a.2.1798383121169;
        Sun, 27 Dec 2026 06:52:01 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.52.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:52:00 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 4/6] of: Fix NULL pointer dereference when the parent of a node is not in sysfs
Date: Sun, 27 Dec 2026 09:51:53 -0500
Message-ID: <20261227145155.70808-5-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

__of_attach_node() ignores a failure of __of_attach_node_sysfs(), so a
node can be in the tree without a directory in sysfs. When a child is
attached to such a node, safe_name() looks up the name of the child in
the directory of the parent, which is NULL:

  KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
  Call trace:
   kernfs_root+0x5c/0x19c (P)
   kernfs_find_and_get_ns+0x24/0x70
   safe_name+0x5c/0x11c
   __of_attach_node_sysfs+0xbc/0x204
   __of_attach_node+0x150/0x320
   of_attach_node+0xa8/0x108

This was seen on arm64 with failslab failing an allocation in
__of_attach_node_sysfs() when a node is attached with of_attach_node(),
and attaching a child to that node afterwards. An overlay attaches the
nodes that it adds in that order.

Do not add a node to sysfs when its parent is not there.

Fixes: 75b57ecf9d1d ("of: Make device nodes kobjects so they show up in sysfs")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 8ffa0c61a..7f97e28d0 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -133,6 +133,10 @@ int __of_attach_node_sysfs(struct device_node *np)
 	if (!IS_ENABLED(CONFIG_SYSFS) || !of_kset)
 		return 0;
 
+	/* The parent could not be added to sysfs */
+	if (np->parent && !of_node_is_attached(np->parent))
+		return -ENOENT;
+
 	np->kobj.kset = of_kset;
 	if (!np->parent) {
 		/* Nodes without parents are new top level trees */
-- 
2.47.3

