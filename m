Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383119;
	b=U3W0Hp39mnkks5uqLhnumz6eRy7ADtO1Epel5QetkR6EES5guiiULuFqPgfR0bx0cxCR
	 pTjLZRh1xRembi1W4X7n0IQ2RbDCX+v5H/PIp9CvfxL1HrOX1JYWPXChkVRQZBCfLHgU4
	 8W5sXEIa7Gr3X00CCJJR1t7Jvj1fzXCwWPKwTyp5N2jLixF+sI+6OM85dZgBMccpW1vEM
	 +KdNkxJKbCggREoS/kSrf58l4e4pi9uKyuwbA/JurkOlZ+Vu5CwZv94vXKk9l/5vhpwKF
	 ZlB5OwhKcE572aY+DF57imqean1jd7wBnnmnKHTM475gyPg+ro8aGw0wZOCPyDWc41w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4vN8703GMSvi48Yby2tUR1e2Jxj7bCCBsArb2abJFJs=;
	b=P52hIKHkikfHWUB7wLuUg7ZQp5topxAISbXp0vARMjqRdPQfV2K39M7rTlQ5M1c7Ouxa
	 HRfFn/DOaVGk7N7OtBNYSnAZZ4oq6EC8JJ6q8seG5XYiouHU1VO/rnXZmU/Kzpb3EiT2T
	 PR4+/WjNtZzAZgZKuKT5frs0Ll6EyfzSuzoq5+WJaxC4iO7IE47bT3W5/VTYYbO9TUyl5
	 Oz0tJzf1wiiMupyxWWjf5Sn5K04S87tX543WxMnUTquOfkToUPq4mYPxpkXWvcZy7Bf+Y
	 OAW6YXq1nL9d5ZyU1xYSeFGpmHY9GY68+Tn0NvxaYU/LdonxvTdnKYSKffReCiodHyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uKCAdFq;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D380A606A323
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D380A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uKCAdFq
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-926556efd5eso51157296d6.2
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383118; x=1798987918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4vN8703GMSvi48Yby2tUR1e2Jxj7bCCBsArb2abJFJs=;
        b=0uKCAdFqO+q+ODZffjnlWJBVjSslvL9KgR61ccIJuDRxrSVXJ++aKqYDs9oTDgf1P8
         sPxFgAHm58hn5wuP63dqWEEZqWiAyduw2qHQdFPlOz7zWQDvMIlctHpvenC5Hd7X7FyE
         8Psywta/pEqjNvffU/BImpn5qgRBMHdjhhEVelxQ4uZoqzlnEX8xGEktlBBG0GTkjkmC
         fnj5bJ6S6gCJYm+tnq1TTYnxrf56l+OOGAJZV8k1QEfaZ85YBUo39AjKnlV0eg8KjQOw
         kEeZyEXEhlaWg7K+79lgEO3ctXZuU1yqWsDG9CFty0iZEoXoPQ7TVzyxd1rhddIVuuHu
         q3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383118; x=1798987918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vN8703GMSvi48Yby2tUR1e2Jxj7bCCBsArb2abJFJs=;
        b=SxNMKyPtVeV8Vz1wtZFExIE9FowFVNDCtQ2hxS//i1I68ohkRqdmyyBXcCvwzx0dHA
         E7FHxnzAg92fjWqMPxRgxPu+9FOXRiRymKa3HCj2tWzGP7jrK336B42G9DvS5h+DjMHE
         ygYjVLRRUqG53NbY+DdOF3Uw1Yn1FSMxFgFZnjxZPt1MehVo1B4BelUmS8+fGcLT09d3
         awHyzEezUhd0Cgq1h5eIdb4xIPz9N/7VATcSyEX7/SET3ak8yvt0ct3HGAh1oG1a7QDf
         w3BxvGQSdwH+6KGtmeMWWls6llA1EI/tk6vB7Y7cF9pfqMY0iklop1IobgrPAlQ81pvQ
         y5yA==
X-Gm-Message-State: AB4q+uHdlYcfiL5g39MHo5jsSFpUEGltPusBJ9mCC4e4olY9AcWrSZXX
	61MeiL+PGdv1gDPci5l0pT2a8S1mvJZvppIUgL7UQdyw0FuiKLhw0jlXwoXd+vQbSPTeCw==
X-Gm-Gg: AZFdTZeaaqKJtewNNFdFfYJegt9Dla+BiPMUdQr9tKjWiufgM/UTaZ70knd0ViMc/rL
	W7mEMN+Q8AsrCwx54vMK/2ROrlJo4eYTNuJUNhJtWJO20V6bLYV6PVUf0DOP/PhtK0/pC27Nm6s
	Um9ebMHfwKn2uTxjUMBGTLlLGij26uGAm1JjYL8S7NtC8A6Bgu/o4JSY38GMyB8chGPBBuI1Ky4
	syANxqLyp9F/gpXgmU75S6n8FpHpBZGZ9mBZAOAXnJkhfk5IL2wbAs3BUfH8wYxVW1k4pVx9cwe
	lsLbimz9Tps8LWQ72wH+CQkQ62RftpovjOXDVw7mcRnutbfpWVHQJIk6XKq8xwtfsHdGQRVE3UL
	0psDAwOydGDnV1X5RKoA4t4UgKAOgIfbbbOw76cDZaJuj364PYzFhrcftMFVlfsjEjoyAqDSjg+
	HSWEM+zD+gLjtmFycpJdpfx9lBc2ppbH6OQm0MNwT3DmDfdpVqNUn9axWvOfsshuG+iq98pngYu
	+GjlFyzI+v0bsM6/Y3kETcCTUR+sa1OSX1BopYgr2J1YY2lMLSuxErB5SRe8udsyDmvq54i+SDI
	AnPAeWy9EBbsJ+nOl/Kxosf6cJBGxYO4nXkyp+n/HDuQZMB2ZWg9RGOEG9g71PpdHXYkG8gH756
	pLqGTKRzfWNkr+sRfxss8XUxOe/jx8E+XeYb6qyMGqa6GwY26368=
X-Received: by 2002:ad4:5ece:0:b0:924:9c9e:24d4 with SMTP id 6a1803df08f44-9249fe2f9b4mr303840066d6.21.1798383117878;
        Sun, 27 Dec 2026 06:51:57 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.51.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:51:57 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 1/6] of: Fix use after free in __of_update_property_sysfs()
Date: Sun, 27 Dec 2026 09:51:50 -0500
Message-ID: <20261227145155.70808-2-zhangfeionline@gmail.com>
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

__of_update_property_sysfs() removes the sysfs file of the old property
and adds one for the new property without checking that the node is
attached, unlike __of_add_property_sysfs() and
__of_remove_property_sysfs().

When the node was detached, __of_detach_node_sysfs() has removed the
files and freed their names, but the pointers to the names are still
set. Updating a property then passes a freed name to kernfs, which
prints it in a warning because the directory is gone, and the name is
freed a second time:

  BUG: KASAN: slab-use-after-free in string+0x370/0x3d0
  Read of size 1 at addr ffff0000c0d8f3e0 by task bash/361
  ...
   __warn_printk+0x244/0x338
   kernfs_remove_by_name_ns+0xd4/0xe0
   sysfs_remove_bin_file+0x54/0x88
   __of_update_property_sysfs+0x58/0xb8
   __of_update_property+0x1c8/0x308
   of_update_property+0xb4/0x128
  ...
  Freed by task 361:
  ...
   kfree+0x270/0x564
   __of_detach_node_sysfs+0xc4/0x13c
   __of_detach_node+0x164/0x214
   of_detach_node+0xa8/0x108

This was seen on v7.4 on arm64 with a test module that calls
of_detach_node() and then of_update_property() on a node. No in-tree
caller does that: the overlay and changeset code attach a node before
they change its properties.

Return early if the node is not attached, like the other two functions
do.

Fixes: 75b57ecf9d1d ("of: Make device nodes kobjects so they show up in sysfs")
Fixes: d9fc88072332 ("of: fix memory leak related to safe_name()")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 9f17305f1..0eec394e0 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -107,7 +107,7 @@ void __of_update_property_sysfs(struct device_node *np, struct property *newprop
 		const struct property *oldprop)
 {
 	/* At early boot, bail out and defer setup to of_init() */
-	if (!of_kset)
+	if (!of_kset || !of_node_is_attached(np))
 		return;
 
 	if (oldprop)
-- 
2.47.3

