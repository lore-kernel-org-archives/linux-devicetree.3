Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643901;
	b=itxRS2l/lADkwK69WpvxO4poi415NhAWPSVlb6uyhVu1J0J8g+mcEbqeVFlukLI5NCaV
	 LHAh4D8P+rhYcaaIeJj4jFGDL2KO3iB1llcewUGk+PMZdLdArEYSChxxG9KsLDIwgGsxx
	 d7VpyJB+UJGtkoNnqK6VJ+SkPKpemUaflcovrHSH1T354O3RPfflGSjDgATliwBm5dcJ/
	 zA/boi16lZCG117+A+UU/Q7x2ImyKrJg2HL8oPXmvEuQS+3tv3kfB9MsIqjT5bJDhuLMT
	 GbEmYQ+THXGffz9T09SCdbQLwk43gj/PvZtDMXHwJ31YYxfX55UUaBu70iwI/rgQVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cIFdQMvOOadADhfGGRT4CXI1TL/vPnNpXvypP+doI4g=;
	b=kSCBspFgxyIYaSFEHGDcklXCg/BQUBwnD0uWYc8vNhVrSoyd9dgdF1zk8CY9rveER7bk
	 GQkjSBVqVxHZFHPvaXQ0ijLTBnuJUADw69wbMtzYyKaraYONw01LSUabeCKv4oY6bEHO3
	 oPgpOraqFyKXqaeX0E6xcJwMTVHAKkYlISCY4Xy8jpMYATUXJETlDwy6+qCRt0AVREXST
	 nvbDC8Cv6f6MLi6io2I4DMwCGTg2T+dqYrES2Fza81Wap0AChsEGr5CZvVUtTZVOOem/g
	 Y02uu5bKt/cG3dF4z/j1b0PE+HsXbh0ZGjxVPey/nui55rozHZzwEdRv7Fc1gjRWdIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJX0udZU;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85AA606A68D
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 15:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85AA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJX0udZU
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-930c0f9c1b1so983869785a.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 07:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643900; x=1799248700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIFdQMvOOadADhfGGRT4CXI1TL/vPnNpXvypP+doI4g=;
        b=lJX0udZUiswC4j/QElqR7D/BRmJJfkGUn23RDs+kdBkdCAMrAeDBjmhCQAuGTAAJX3
         TpsL6kOky2wyqeJncTa6EW6rW+3/33vWqrDajWU5bXFEEUuZk9WhK6CYqK22k1cisMPW
         NM8lvHbUt5Lt4C/trnOIKHymEDKgw5Fr2I3SxOGICai7aFft4Hj1qBCh8P5FDBX76il7
         +WE2TGnF8iHHXZxUpsAyso9Df4tsjZrObpuRtGYP2P9SXbYhw74Yke1ivt/8O01IWWPe
         sEG7xWlBqGXKzWsbdV1caSi7QtAQM9i7MSGVam9fPupOUHw+EZSpvcfTFLieiRjvzywn
         z5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643900; x=1799248700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cIFdQMvOOadADhfGGRT4CXI1TL/vPnNpXvypP+doI4g=;
        b=gF8FB1s2QiqFIUOg0c4Gmaa41xoA2Q4GpT8wsHXWF18GoQJNFhYBxNhhqvt5tMNKjp
         joIQw2GuePMfawuRfFqFdjsWalTNiHKkXspGhbEICNyr3hFFoSqkVP+x3TGz7G6qD+Su
         YiLnbTp7fwSqjC+gZVHJkbUOd96ifsFph8rJEyEtEwgbYe8L+xPS9FZUO2kh/gJiB0uC
         S+2ya/6TWcTVPc3UzfGLUDl32mTKgmre78xFOvRR7BOO4uKXeTKiG0TvQVG3gPf0U6U2
         ePyVnNcxtKII2oEtJZxjVj9GOdHZz/tF6Y2fofcPeJFW90zKAx56s37DHbfxyCUr+iHz
         mpgw==
X-Forwarded-Encrypted: i=1; AL+hErEE20f7ZLlrPTm5u8RdQFI7x66bVFH2735ge/G1t9fz4G1H25mRkOlRj8o/+h4SyIvF71RpNGa51ayt@vger.kernel.org
X-Gm-Message-State: AB4q+uGCKHLM0hD2gmU9HYt4/gUTg7ddbC0bJoTi1ainBWRm/1I2TNNx
	1kyXznnyY32ZaLarZngRF9MvKSZnr/UmLgEvqxy/fJcZyxt30lPTTNk5
X-Gm-Gg: AZFdTZd+YxwW7OMrRtU1t6J6W29F5F3HQ8hBgSH+Cm4dl5k5tWQYS28bihO/LICzzXZ
	/Oq4yr9mCU8Z66qcCXBMzxs+gAghN14ANEj6xN46I9HP0yCmryRZ8YYiUxT+mBHf0Ilc00+H1zM
	KdXPp+uqQkjkNl3++3rrFEW9gbmYNa0ipw+g2TxgsgypV5KNoHSE0g23tU5xN89YR0DkGZVW50h
	wI5aieZLm5LSWmNbvP9D//3BjHVjie4nrSDaOgqXynZRRVJ+rYX/+4gVFqc7Dzx5Nxh62/2VNeX
	B+KAXBmRe0tw+xCMRo/veus12EfrSlWg6hsUVo1YpP9wiLxwmGqiioi+wg6o9ensi7xM7o2dKFt
	PrJ9almImMk4/yCnvwYAXSlBH9+TEl0nWWiDE6KR9p1at3LmL5Ky7vjwZwWqYM0YnCRGt18i1WF
	+oM0lTIjUaK2o3NIdoN4SUA2ksCVhS7v5TRsNtuG8DR2C3izazp6MKPDntzlCP+LIv5QiGCOMFq
	/e8ynar7Z01B7dWl70zesWh5Kl0yAGcRpQtRRNIAv/dieaESeioRqIHHSPZPCvD2Y5dtZsNrMF0
	3iNT7fCpcjTi+TsZNFEqb87AgauTmKK+VgZnpvrcm8DkIBCGaKsQxzceUcuUhX/OiLiSa3MR1+N
	FMQ1vWONM4Gn1KMROipgIgAZBXhDStlEEhKKy7m9KyOWkuZ+6Q4cGvR5PZ0FvaxLHIq7G47Oa
X-Received: by 2002:a05:620a:c41:b0:94f:9842:1cfc with SMTP id af79cd13be357-95627d16173mr4837947485a.8.1798643899531;
        Wed, 30 Dec 2026 07:18:19 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:19 -0800 (PST)
From: "Pengfei Zhang (Xiaomi)" <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH v2 1/3] of: Do not rename the sysfs files of properties
Date: Wed, 30 Dec 2026 10:18:14 -0500
Message-ID: <20261230151816.77175-2-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230151816.77175-1-zhangfeionline@gmail.com>
References: <20261230151816.77175-1-zhangfeionline@gmail.com>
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

The sysfs file of a property gets the name that safe_name() returns:
the name of the property, or "name#1" and so on if the node has
something of that name in sysfs already. Every property keeps a copy of
that name for nothing but the removal of the file.

The files of a node are created before its child nodes are added to
sysfs, so if a property and a child node have the same name, it is the
child node that is renamed. A property is only renamed if it is added
to a node that has a child node of that name already, or if a node has
two properties of the same name.

Create the file with the name of the property, and do not create one
if the name is taken. That is reported with a warning, as the renaming
was. Such a property was "name#1" in /sys/firmware/devicetree and is
not there now; nothing changes for the kernel.

The name is looked up first because sysfs_create_bin_file() dumps the
stack if it is taken, and the WARN() for a failed creation would follow.
A devicetree with such a name should not do that, least of all with
panic_on_warn.

Of the 4369 devicetree sources in the tree, only those of the unittest
have a property with the name of a child node, to test the renaming of
the node.

With the devicetree of an SM8550 phone (3591 nodes, 17351 properties)
the copies of the names took about 280 KiB of kmalloc memory.

safe_name() stays for the nodes.

Suggested-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Pengfei Zhang (Xiaomi) <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 7042d2b9f..42a0356c9 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -67,6 +67,7 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 
 int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 {
+	struct kernfs_node *kn;
 	int rc;
 
 	/* Important: Don't leak passwords */
@@ -78,15 +79,26 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 	if (!of_kset || !of_node_is_attached(np))
 		return 0;
 
+	/* Without a name there is no file to remove */
+	pp->attr.attr.name = NULL;
+
+	kn = sysfs_get_dirent(np->kobj.sd, pp->name);
+	if (kn) {
+		sysfs_put(kn);
+		pr_warn("%pOF: no sysfs file for property %s, the name is taken\n",
+			np, pp->name);
+		return 0;
+	}
+
 	sysfs_bin_attr_init(&pp->attr);
-	pp->attr.attr.name = safe_name(&np->kobj, pp->name);
-	if (!pp->attr.attr.name)
-		return -ENOMEM;
+	pp->attr.attr.name = pp->name;
 	pp->attr.attr.mode = secure ? 0400 : 0444;
 	pp->attr.size = secure ? 0 : pp->length;
 	pp->attr.read = of_node_property_read;
 
 	rc = sysfs_create_bin_file(&np->kobj, &pp->attr);
+	if (rc)
+		pp->attr.attr.name = NULL;
 	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
 	return rc;
 }
@@ -96,12 +108,11 @@ void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *p
 	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
-	/* safe_name() failed, there is no file */
+	/* The name was taken or the file could not be created */
 	if (!prop->attr.attr.name)
 		return;
 
 	sysfs_remove_bin_file(&np->kobj, &prop->attr);
-	kfree(prop->attr.attr.name);
 }
 
 void __of_remove_property_sysfs(struct device_node *np, const struct property *prop)
-- 
2.47.3

