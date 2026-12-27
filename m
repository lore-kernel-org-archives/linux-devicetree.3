Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383120;
	b=S2+Hav8tObUQ4arqA5PFkH0y6oM+ydlf0sVU6JaOY73/HOgh6cAoMj5SqjIcDXo1dpEN
	 vkd+wqS0lYSTwDN/YNqXSg13kP12A2iwiJuzvpmaxEkOHYxBnbGdVO2dMI4A9QXUmA1gw
	 rujigsZIFJeRITICieXQnjCfssdTGxVlIc9gr0QnW9SNUWd6mq67qUx3uMZUVPFPUxqxD
	 0xBIWDEkDPa+dtJTqB6UIUZttoiuPcX4TSoVLZTTxV6LH0ow2AM8CVx50/4oGjVRKSauE
	 /dJ9gw+125BKXDa2NtPonW5UGuILGFThMo8aLvtYNwCI5iIvoXRc07OaMxwkWThw/uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mnb9NQRApmg0sBsCryqzFW6hGJMJ5MEwvgASQRaiimQ=;
	b=mIkuKaqXtyR6GupTWjyCmOnz4TirVpVmecQ2NDdhFoJUoo3bpaP+MWoWAONjIgY9Ivem
	 +/Btti5lKyuVdNdHgQ5yMXDyorSNYYYueINoXI4TH+8xWKXBP8CDYWTfL1rjJBwgGEXsS
	 l3SZ9xFjeQZcD4yt+ir7sArnGjUHyiLQErHAlvV9dvvsjBkpq2c1a7mnETlD4HuEQodb2
	 VdnPj1T/dR5c7Zn/rbSO+g1dhuzDJafLdkUGW4pvfETQV5m5Dq5mSF3fLlkvHDnLxc2p2
	 zGf9KWJr58VkdPrga4l5vHzO/nhxgESAETrnrTI9n4xv3e+1xF3SVhkEGzb477fj+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFC3izyQ;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C235B606A338
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C235B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFC3izyQ
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921cf98f9e4so30854146d6.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383119; x=1798987919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnb9NQRApmg0sBsCryqzFW6hGJMJ5MEwvgASQRaiimQ=;
        b=UFC3izyQsGZ6vxM5q67UThe+ruoeyL6hQSAwXhA4QbabI6DyyUq6AkQA99gJYwoZLL
         D15+d6RTTDtaJJvuXUnXXn6iE1jTIDo37wuu+fHpqrrf7wqs8W/1DlGPxFdQ9e0ppa8D
         WoU1h8S0pn7B2L9NGtilRZhokKK7hEGBiQ2lMN6Z8tT4Sa6K5ZfugpOXEgkObJgTJEgQ
         nggHWjGfU7JbJjOnXaAD48gGJqYaxjJvhwviWEtbj9SPM8FUWyBBc1MmBNlxp0jUDpwO
         aapYxX+LOO6gf6lAPZjl2gmChyq5LVNYQCplnBuLDhBXA1qSBPQCVhWaJW/cvM63h6j+
         t+mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383119; x=1798987919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnb9NQRApmg0sBsCryqzFW6hGJMJ5MEwvgASQRaiimQ=;
        b=tP0f2/mHbRwHaCLoHfwp9PwexaeQvmYI3eLK9EvKo+QXSbElcsB1vzmVQsQfpkWLEY
         1OJgLDEfHG+gxs5poBiFri/FcsnMVydMlH43EcyYPO6ZO5Ni/qr4I/2If/djjBNPnvhN
         JZtDF+GW9om0f5TlR46rHNIaBMawpgSD7esZ3J6F++nGiww9FuRmA7aLBCmX5hDPmdbs
         hYvTZOIf9lVSMWzmkgZxQsiNlt2W0hY1jezmbHWmx4a9Wr5yMMs6amakk872UQtmFLDv
         HrF5BKl1Bpn9lUTEKs9uHYHUSBAelK2uSs49ScdCLiARLU0DY2rB21V+chBCsXTNxJ4M
         GzPg==
X-Gm-Message-State: AB4q+uGg/NaakfCHhSZ2E7uHzW843MvGrnlNqyAdBpzJiXPabT7SDto2
	iSbLig69KwRVx9Y95wH8BT96Tn99mIRafQM+/ntz70ieF05JpvBXG8T7
X-Gm-Gg: AZFdTZdHCVpE3vvT8jN0U9cRykDfLoaKXqlsCOyW725dJhQGOb+SNB85RR8F2Ok7Rfs
	8KYwPfCBHLCaNrVc/8ruYBftLhXfOuWOWjp63LoDWANmZUI+GOFe+J4y/YvSajGabj8mugnbRRe
	JZhYymZF9vukVa+FL2i5zGzAVYp59JZ/IKKnnT7xzz9mDdhVOXGXzVRD6M6pG2yAnEYcTmuboob
	518rLTx3rcG4My1az0PdiJzhEwFffNInGLHb1a9/PJ5eLsoGfwMTCQU+88OYM36muQPL1OucSIP
	h3MX3Dy/nDNiYUhqXjUhgGpavOXXFcwkUxCkViooAmRHT/iRjZ4F2rAjYWVmBmJBljdHpOy90y8
	RGfemaqPPXxP/IvWN5oYWPksgoJkWFPOkHN2E0U58v1BJ+UZakycRKFmwjWAzRlWPkifgrJ0f0J
	s3O5btAmfZOZJHo9622wP1rMqQ8sieEFi01S9RJbBYcScQBwwdwCWw9gD6gn5hPyAFcZN8s8t1l
	X0Srl/BPwdEodL4DSFv2o4lPx7Zyq0TnIISkV6GOf344f36JxpNl4YpxDIciTA89frBupYJYa/I
	AuGuEh34SK87Onr7vDsV1RY7BNu0BBXFd2f4xjT+GfrfC5pCPEDp57gr5FYGq4nt2y+TQn6ZDNB
	FEzy7kmMuC5o7IaDceTjlZE8jNQA7rIGIBal3rF+/HGSq1wfTAq4=
X-Received: by 2002:a05:6214:628c:b0:926:4709:48cf with SMTP id 6a1803df08f44-92647094ad9mr191961686d6.29.1798383118659;
        Sun, 27 Dec 2026 06:51:58 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.51.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:51:58 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 2/6] of: Fix NULL pointer dereference after a failed safe_name()
Date: Sun, 27 Dec 2026 09:51:51 -0500
Message-ID: <20261227145155.70808-3-zhangfeionline@gmail.com>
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

safe_name() returns NULL when it cannot allocate the name of the sysfs
file of a property. __of_add_property_sysfs() does not check that. The
file is not created then, but the property is added to the node and
keeps NULL as the name of its file. When the property is updated or
removed, or the node is detached, the NULL name is passed on to kernfs:

  WARNING: drivers/of/kobj.c:86 at __of_add_property_sysfs+0x214/0x2bc
  ...
  Unable to handle kernel paging request at virtual address dfff800000000000
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  ...
   kernfs_name_hash+0x24/0x128 (P)
   kernfs_find_ns+0xd4/0x3c0
   kernfs_remove_by_name_ns+0x58/0xe0
   sysfs_remove_bin_file+0x54/0x88
   __of_update_property_sysfs+0x58/0xb8
   __of_update_property+0x1c8/0x308
   of_update_property+0xb4/0x128

This was seen on v7.4 on arm64 with failslab failing the allocation in
safe_name() while a test module added a property, and the module
updating the property afterwards.

safe_name() itself has the same problem when the name is taken: if the
kasprintf() of the next name to try fails, the loop passes NULL to
sysfs_get_dirent().

Return -ENOMEM from __of_add_property_sysfs() when there is no name, do
not try to remove a file without a name, and leave the loop in
safe_name() when kasprintf() fails.

Fixes: 75b57ecf9d1d ("of: Make device nodes kobjects so they show up in sysfs")
Fixes: d9fc88072332 ("of: fix memory leak related to safe_name()")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 0eec394e0..a7386ddd3 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -52,6 +52,8 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 		if (name != orig_name)
 			kfree(name);
 		name = kasprintf(GFP_KERNEL, "%s#%i", orig_name, ++i);
+		if (!name)
+			return NULL;
 	}
 
 	if (name == orig_name) {
@@ -78,6 +80,8 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 
 	sysfs_bin_attr_init(&pp->attr);
 	pp->attr.attr.name = safe_name(&np->kobj, pp->name);
+	if (!pp->attr.attr.name)
+		return -ENOMEM;
 	pp->attr.attr.mode = secure ? 0400 : 0444;
 	pp->attr.size = secure ? 0 : pp->length;
 	pp->attr.read = of_node_property_read;
@@ -92,6 +96,10 @@ void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *p
 	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
+	/* safe_name() failed, there is no file */
+	if (!prop->attr.attr.name)
+		return;
+
 	sysfs_remove_bin_file(&np->kobj, &prop->attr);
 	kfree(prop->attr.attr.name);
 }
-- 
2.47.3

