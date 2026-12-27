Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383121;
	b=di+E2QlydkHn6SDTtDGnfbp54bgaDkkvv2QvnTSwuUXv8l1osR2SXgQ6xfhqLlmZw040
	 Co8Lh/kI5s9pAKEsSPvtn7VujESn0+eAJ5p7HR6oTA4OJO4f/4tf0mYM760AQDXrDTled
	 X7nx9L+vFaw1+4fw2KilrgGaHH972O81s6EBMU0eplDEMpTMTgIU9M0OuxD8qnFlGEWhB
	 SCLhAbndPr/G+pPquGZZSaS9uJNc99UfEr5LcPsT6Egb0igBaCEg0zV/ReNqmVslUQ9J4
	 nmpNUGpsqHrPwWGZ3s3LBOMwtTOIkidVMeFynCPeDjxzaJjtIkjz+WGc6ivggZTWYBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IEw4dbgoCApwoPssvVICYMvsedowJftJhEk2Rv5wj2E=;
	b=xuwkjMPULQITm+nuNAYgdmdoZua78+CvwWzs90gxwK9zdP0nAkVmOwslmuQcnKV77VxX
	 zYY9hUoNNhK11OgUEMve8Kutp3fjPmrhKdpC4K05xUNdIK5zh3gP5eo/C+yWKA3KacQh2
	 WHlfvwczkao4nrUP8Mr6modfgY2+LZm4jgDVLaniMDIKeKFYxLFAQyTFlzCIiXDIa4vvK
	 xja+gDlouWxn9zz+2kplOUIbopUp0FAE8ZJwxXQXUCxmyYX1S8vk+rT17LEisJKb1PIEU
	 EzD3Fi2YGY+xcTSaSp9PyOj6BusOqJgxz4f+NvZOOqIb+EY3fELNY053D6wCVCr1o1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAzpRd2B;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0AD606A682
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0AD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WAzpRd2B
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-926505c05cbso36046066d6.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383120; x=1798987920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IEw4dbgoCApwoPssvVICYMvsedowJftJhEk2Rv5wj2E=;
        b=WAzpRd2Bewn/yUGtOSOXYUiTfN5z1O5FoQeVzGgtej2Kpi/JGbS10nVpGXi1PiirTX
         wPOJc2ERP31PzhP7bdMc9bFFU+IVzMjrgbKOQtIYnrb85q1jTI5nPwW+3b460Gt8LqRV
         tU37MLw6SOtGK1gpH6uxjHTYuza4gOMxmQklMXfhr0Yvka5V+lI9AQ2KHtajc5AEIJs3
         TLjkMHzyL00k7m5e8DfU/dYqyTD68byXcHAF0yPFwStUhGbPof8i5j1KpB1XVLB67jaE
         YUhm9KhrckqcUW62VF4WvepNU3jDMZ+R3OsdGwcDBFCBofq7XWLGWeJKFvI3vmQL6ulE
         Ci8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383120; x=1798987920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IEw4dbgoCApwoPssvVICYMvsedowJftJhEk2Rv5wj2E=;
        b=cD0PlqexxvLHCwJatacx/xRLlcLyo6J4vtHmLyBreAe2pGPbr3ek27nagFXvXBOQUB
         dWHGh9TrQ3tu2JGpDgdV5za2thRAxW0Ca64JhMML3+NVAwRxy3SjxozoXJEWYXrR20WC
         rXRT+XpdwIAAatOtGvyiSnYNozs1A2Z1SbGToo6PfAZT0Zhqjcmnx3mY/qcExkS2Op7N
         0hmcGWUoUPRQ3yfw/XsI6ufF+3J+cIAFJKNv91YGHIfWU5meL/XgJqD6NtbS0wLU5nkv
         /SMqVEuLtawu0AHH1qPCqlyQYcOeLSwPFIXUusZmOdIgVzpG6uEtwtqKhOpdcuS04Zte
         qIRA==
X-Gm-Message-State: AB4q+uGEsjC6xrimm7Od+P4mkQHly0ge2vr6PviGB/8tQ3gBsAO4JP3T
	DH+hnDlzcshq6WS9q9MB6ob9VYRRF7dS381eYavqm7uQV1QY25sZsQEW
X-Gm-Gg: AZFdTZf8NF9rWN8puN9F7QsO32pnJWsnryjabGa/9APFajLIxgJSTpEXXmJfqjHWLmI
	qqhyAh1LMHFW06FDzmox4deCWo2ZPEMTffH6UzQZq2s+NTtGz2V5AnmAgz1oKuX5JPftgGbu8qo
	S930VRDKP+q1rsdO3eq8wAKCRTb/O0lpImkdgXeka19vTkFqqS75ydUnUTZfnJ2SKaEk0gii1Zi
	ibNFY9OauqJTlmIbZapptygceXHU3IzJ70VGqSPy9Uy4EqziLFi4vOmsseHSVI0o1cy/aFEAsvB
	O6UfLhziqVjDU6cq1BUD7nD6bDzsBCBd0iLfqAjdBfOqfb7NzbM7q4LApQn7l0HZJ2y16JKECkB
	XPB7jzozVmLZPvQIefBOjRQOc+YjSSouLuz74pRFxQoa0FWntkHSPAw3jmLm2dmGMxtm0384Gm0
	1GzQG5CSuNQGrcSu9nPn/FS1LlfnUDORBSfDYbWpOJ5Q47zWPwhNw2cIU2AU7S2qLCFRqb8tXmK
	1wvsPTBsZVkuJxeT4BiWwY7MJBaE/0fk1SI8xh1JY9zSuLHW0kcwIfrbYM4ZN59dzaI3wHi6DH6
	ZbO9X1YpCK+zAm6QPVmseLHS2/9ScNBWZ/NDeFyjxgaJXCqR0veXQ6Ib8WDVs1ztuFfzRKX+hS5
	Q8ITOnYgLCKRSyZC0CvFhoAaMWZZgm3LWtmU3Y/KeukPmybDP3us=
X-Received: by 2002:ad4:5dcb:0:b0:926:5ae5:6828 with SMTP id 6a1803df08f44-9265ae56987mr185291456d6.10.1798383120236;
        Sun, 27 Dec 2026 06:52:00 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.51.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:51:59 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 3/6] of: Fix refcount underflow in __of_detach_node_sysfs()
Date: Sun, 27 Dec 2026 09:51:52 -0500
Message-ID: <20261227145155.70808-4-zhangfeionline@gmail.com>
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

__of_attach_node_sysfs() takes a reference on the node for its
directory in sysfs, and __of_detach_node_sysfs() drops it. But
__of_attach_node_sysfs() returns without the reference when safe_name()
or kobject_add() fail, and __of_attach_node() ignores that.
__of_detach_node_sysfs() then drops a reference that was never taken,
and the node is freed under its owner:

  BUG: KASAN: slab-use-after-free in of_find_property+0x13c/0x160
  Read of size 8 at addr ffff0000cb626a58 by task python3/371
  Call trace:
   of_find_property+0x13c/0x160
   of_reconfig_get_state_change+0x60/0x298
   of_platform_notify+0x84/0x2fc
   notifier_call_chain+0x100/0x3a0
   blocking_notifier_call_chain+0x68/0x9c
   of_detach_node+0xc4/0x108

  Freed by task 371:
   kfree+0x1ec/0x580
   of_node_release+0x1cc/0x440
   kobject_put+0x140/0x240
   of_node_put+0x1c/0x2c
   __of_detach_node_sysfs+0x100/0x15c
   __of_detach_node+0x164/0x214
   of_detach_node+0xa8/0x108

This was seen on arm64 with failslab failing the allocation in
safe_name() when a node is attached with of_attach_node(), and
detaching the node afterwards.

Only drop the reference of a node that is in sysfs.

Fixes: 5b2c2f5a0ea3 ("of: overlay: add missing of_node_get() in __of_attach_node_sysfs")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index a7386ddd3..8ffa0c61a 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -170,7 +170,6 @@ void __of_detach_node_sysfs(struct device_node *np)
 		for_each_property_of_node(np, pp)
 			__of_sysfs_remove_bin_file(np, pp);
 		kobject_del(&np->kobj);
+		of_node_put(np);
 	}
-
-	of_node_put(np);
 }
-- 
2.47.3

