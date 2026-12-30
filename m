Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643903;
	b=hPErMpt0usRSVLkD2hUI2XBX09aKfH33Mwp/M1ZlmeDI1enM6lVU30B6ASxg0NoV36Rb
	 QF/Pfx44tD4/nAoCdJVFB4LgDO9TYLNl3zkZaQf2OqfFarDM5iGiytXvOWUh3gUgIgATK
	 U9Qm1jmz/iP7JER4TcJguQ6ADF5WCKQC0dY2RAksWXO0ggR5NjbY8NeyS7NH15x4VkIDE
	 DLUuJnP2rGebdrzZGI5H9MgzbxAjR4MRGVuB5xZjv5XjjpfQKPF9+XKla6Ex7wx0tQHy0
	 M3MHaqDmiQCXOaCjubI6qH7+y2nzYnjsbd+b07/ed0yf1TtSSv9cBaJkG1WQnFWuYDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SbOC9PkozA/AnRZ1dR0PHAOmcMj24BCrVCRUlECvsTU=;
	b=mTg5HkC6E6hVjtUsPQxHMdAlq29GiQyB3vbgtPtBgZrDkMh9eEFP+/ELFPrNK+LjdLc0
	 MX1HMB0JZhVcBvlrJR2i5lBmGgSlN6q65uKtJ7fmRvK1utyYGxxw9qY8W1OMEB9NV1H/C
	 KDpwssaxgPr+tCQpn91GyJVVS7lVxvkQ8uS8s68eJ8A+C7bUyZs3g+nvBO30a3SzHvnQL
	 tK+IPXdedCXN0XHP9jLMDulbC4t4eWXrn6jFE8ba7lVsYUeaSL91jS52iHUooCwS/lQhZ
	 mIc9fSBK5mrvzSdjwafN2scOhAxX5lr7doXGWq51+itCG7dvw3fg5Q6KEi9CguTPpOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oycWjKir;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA37606A692
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 15:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA37606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oycWjKir
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9545d18b1bdso798351685a.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 07:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643901; x=1799248701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SbOC9PkozA/AnRZ1dR0PHAOmcMj24BCrVCRUlECvsTU=;
        b=oycWjKirQtmDVUOhhndWHHfJiaFCwb7URazb9hXzXxFb6a8VCj5kqXAfs2M8H/1FBu
         H7w8gMST7bKC30Vyft2QgsKHFkksgf74X1NTJih3tvggb4r9XOMggqOW2TP56Oq1RApK
         n5tlvvAJ1iMoBn0qnRX/emGlI6wvnmCnbwxK4tJ2u7rO1pIuiFMpyhoXphiQv1Z/KeK3
         VBvwYpj7hjSUE4cWd5QFCRKOoie5iQYxLrcDxn6mvGV/jvHtInbeZS8KXG0dJZa9KfxW
         a6Cpy6u+tchf+zNBoLeCmGiYAwxyXl0D+46FiSioN5DDqkQvuNmp73Fga82Iromac6Ew
         RK7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643901; x=1799248701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SbOC9PkozA/AnRZ1dR0PHAOmcMj24BCrVCRUlECvsTU=;
        b=sotT/j1g09oaKVB+vcquemfeYznrd1FjOeZyiWSHJRnXQ2WHlJYSsvVZYIg1Die8BF
         Z6vA4S9dvrGobTfl3y0vFtb2qcCGBZJNwUwxaJFgXKD5C2IE+E/UmJFguq2cwRP1MN6G
         C6251fnvFsJl/bKav4Ny45XV/ukFEAiISYw2MB3+/lQpzSuNZud/FApQUcXGNpn1/jEo
         uqG+yY1sLtRRZKZd4yph2+mYQSjyMUKjhs4j6eA0WV4MaEHbRqoS9ZuHEmrkjBRt43et
         DggRIJwflUt8LFBS9FdDweEG5KIRHDmTgcdTAxfljmmz7XNrlyieddhOT/OSqyqB/8k5
         ON6A==
X-Forwarded-Encrypted: i=1; AL+hErFw2iTvwq8yPxbTaViTo4jQDX2IOcjz1AUhN/M8C6AL5xnSwFBcMPDzcSQcYDctEMXnJzZElDvsvXgr@vger.kernel.org
X-Gm-Message-State: AB4q+uGyBWO1WaOGOuz/gGTWknN4e8cmpcdjzE0d+xpCw06dxyGsSHw2
	AN9Fs0uY0SPtg+s1O/54mclVqyNMhNcaErXuUkjNgqUI0MEbYzWksA1E
X-Gm-Gg: AZFdTZftei5T/Fcm9Mgi5z7uJZbs5STg7ySXt40e8r1Gh1uiETV6WOD+VdPU1p1iDQM
	u+vZ/eixvfiCuhERpeIUjkS8gKAy4Bf+aUC1kELTRj2s/AR4ls2CrkG87tDtaJtp86VeLSOq7bp
	JL2B6zUyU1baXK95xWpv1wEenc75gBlk2v5tAHWhwqmFiKNNNp9U+yczootxfnWw6z1CjlKkdmf
	l3TqQH2024PMZTq08tmqBEUFcQfsr8FewnBLtEYSOmTnHT2bzBPxS8PFWAEBJUmZv2o5mSxoax8
	78Z6eNgMAfNXeagr+FsB0syBJNgeDMe3+Qmfpb/8Xs0504ubnKDsiSnK6Ps00j+P037zQVJFRTu
	20EbI5AqqjAsZyexP/ekW7vbjs8bKeY5sOvBBeew+QN7jRWX0aV4ry05JJrB3PGQ/hgsLNpUXqb
	j9frrrOfGf5pe+ckyirv/1xKB08LTCSxOXGbd6GwDr6O5KAK26qjPE/vrWXsDpgnuCROr/VYkvH
	0XmoYuTKHWGqpFOzDGsWx9fRf/RttjGicrSv65HckdAw5yZhKh9As7pDK8aIa0/a37ppKLLkW2D
	YT202AfAgpw9VLQC8ivdayHgxZnfau+JML3g5INp0kAYjqO+F+rmwf5BAeDvfEhDow8FbATWIL8
	0iNbyYYGgk50UcMfkVj3urMvq0lM1PULNyqPfGiJCACIZE669j2k=
X-Received: by 2002:a05:620a:290e:b0:94a:d3a7:2f62 with SMTP id af79cd13be357-9562c0022camr4463136585a.83.1798643901439;
        Wed, 30 Dec 2026 07:18:21 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:21 -0800 (PST)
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
Subject: [PATCH v2 3/3] of: Drop the bin_attribute from struct property
Date: Wed, 30 Dec 2026 10:18:16 -0500
Message-ID: <20261230151816.77175-4-zhangfeionline@gmail.com>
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

Every struct property embeds a struct bin_attribute for its file in
/sys/firmware/devicetree, which repeats the name, the length and the
value of the property.

Use private binary files of sysfs and drop it. struct property goes
from 112 to 40 bytes on 64-bit with CONFIG_OF_DYNAMIC.

The pointer that identifies a file is the property. Nothing records
any more whether a property has a file: sysfs_remove_priv_bin_file()
leaves alone what was not created for the property, such as the child
node that had its name.

The file is gone, and all reads of it have returned, before
of_remove_property() or of_update_property() return, so the pointer is
not used after the caller frees the property, as pseries does.

Nothing changes for user space. On arm64, with the devicetree of an
SM8550 phone (3591 nodes, 17351 properties), 1216 KiB less are
reserved at boot for the unflattened tree.

Signed-off-by: Pengfei Zhang (Xiaomi) <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c  | 43 ++++++++++++++++++-------------------------
 include/linux/of.h |  3 ---
 2 files changed, 18 insertions(+), 28 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 42a0356c9..3dd8d95bf 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -26,19 +26,24 @@ static void of_node_release(struct kobject *kobj)
 }
 #endif /* CONFIG_OF_DYNAMIC */
 
+static ssize_t of_node_property_read(struct kobject *kobj, void *priv,
+				     char *buf, loff_t offset, size_t count)
+{
+	struct property *pp = priv;
+
+	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
+}
+
+static const struct sysfs_priv_bin_ops of_node_priv_bin_ops = {
+	.read = of_node_property_read,
+};
+
 const struct kobj_type of_node_ktype = {
 	.release = of_node_release,
+	.priv_bin_ops = &of_node_priv_bin_ops,
 };
 EXPORT_SYMBOL_IF_KUNIT(of_node_ktype);
 
-static ssize_t of_node_property_read(struct file *filp, struct kobject *kobj,
-				const struct bin_attribute *bin_attr, char *buf,
-				loff_t offset, size_t count)
-{
-	struct property *pp = container_of(bin_attr, struct property, attr);
-	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
-}
-
 /* always return newly allocated name, caller must free after use */
 static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 {
@@ -79,9 +84,6 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 	if (!of_kset || !of_node_is_attached(np))
 		return 0;
 
-	/* Without a name there is no file to remove */
-	pp->attr.attr.name = NULL;
-
 	kn = sysfs_get_dirent(np->kobj.sd, pp->name);
 	if (kn) {
 		sysfs_put(kn);
@@ -90,15 +92,9 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 		return 0;
 	}
 
-	sysfs_bin_attr_init(&pp->attr);
-	pp->attr.attr.name = pp->name;
-	pp->attr.attr.mode = secure ? 0400 : 0444;
-	pp->attr.size = secure ? 0 : pp->length;
-	pp->attr.read = of_node_property_read;
-
-	rc = sysfs_create_bin_file(&np->kobj, &pp->attr);
-	if (rc)
-		pp->attr.attr.name = NULL;
+	rc = sysfs_create_priv_bin_file(&np->kobj, pp->name,
+					secure ? 0400 : 0444,
+					secure ? 0 : pp->length, pp);
 	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
 	return rc;
 }
@@ -108,11 +104,8 @@ void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *p
 	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
-	/* The name was taken or the file could not be created */
-	if (!prop->attr.attr.name)
-		return;
-
-	sysfs_remove_bin_file(&np->kobj, &prop->attr);
+	/* Removes nothing if the name was taken when the property was added */
+	sysfs_remove_priv_bin_file(&np->kobj, prop->name, prop);
 }
 
 void __of_remove_property_sysfs(struct device_node *np, const struct property *prop)
diff --git a/include/linux/of.h b/include/linux/of.h
index 44d83133a..ae28613c8 100644
--- a/include/linux/of.h
+++ b/include/linux/of.h
@@ -36,9 +36,6 @@ struct property {
 #if defined(CONFIG_OF_PROMTREE)
 	unsigned int unique_id;
 #endif
-#if defined(CONFIG_OF_KOBJ)
-	struct bin_attribute attr;
-#endif
 };
 
 #if defined(CONFIG_SPARC)
-- 
2.47.3

