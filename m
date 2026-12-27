Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383196;
	b=Ih9ZdBZFAHap2Z/IhXXzBqtzXf3+Ss6dFBdK+zAj3cQu55xs7XYIcTfuY728MO1HNURd
	 F5N6MxBMj1iAdixm9Dpp5cOTvHZfAADhv3Yha9pQOQxubm85FTRV+NRcC/tPLjV5Y4XBl
	 VE4mr38gqCiBQOnuW0C8gAWYkSFXPN33s1ScBNowoWkTHPgkdcBdUfstu+qakNYbGhq/q
	 RcrvL3VjJRzaZblFroBqegl7ZaVUtSQg64ZgswI3JdgT1QvaD6Oudb6ckbN4IP2kkJ3yF
	 BoszPKQBXDcpNvdnPGb29PRV5yaRPZYubIBda2dHUr32DPzm0XrOQbS7NFPONuT0pCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JDMVYOkJmeY2iryuWglm1PeNRYoRqHhLpAKZu1AGiS4=;
	b=WsB9OmC+hYYYc3xhBGhFH/PXNfiNeBTomq7k8sC2F086ONtJ+qTnWIC/jBQsLCnryIOq
	 GmU5H1rrHPTePlsEnwSFjT/v6QyO2Gv+u4+3NA32PpEcIwSqvZdf/Sq1QD5RXKWoixfCB
	 hwQOVRoXjrD8Yb8nyvLusBLtu14XnUBezRbx3V/D9sshjCncN5ec2M+RQqwSK06qQOLfP
	 V20NQGT3+huzkZCd4rX2uHad5C6hWd+ad+enLpKfBQzfKq+tLE1/3TWxlwh3pqNCtVv7K
	 KQns0RVGwVtM4zETlVFieoGsE0hdQ+lC6MqjbD2IGbn65ectvA4OrVfRGJ1+KgKPyug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrzsBhZK;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830A2606A32A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830A2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrzsBhZK
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-951589aea94so473630085a.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383195; x=1798987995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JDMVYOkJmeY2iryuWglm1PeNRYoRqHhLpAKZu1AGiS4=;
        b=RrzsBhZKow3s+/0wY25+Y/YwXHULPFhkf8g6MlkiipjedDwUsr8jGD7w6OVhvUyutB
         tNaZW5iKL79bEtWF7465bko9wD8gN73DzTn5UtUz6yDp63pRdMYpW/jZnvAw19ZMBIMV
         cJf417Gi55UpPYmYVytkSGptd/2CFUHfQnqIaVJe5uCBWZpfMSWUkcqnrp2j3cy4w2tA
         667J4RpatfZqV+3rQvmXhALe/Gxznkpyu1A9sYS8YeVhTCrmEVAU2DkXm/SDuqVc52Fv
         FBxLwnun98X+IKhc0DK74DOmFWAtYsDhidAB472FHLcpYjAWq7maTmsse1fsnaXp7Qag
         i7rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383195; x=1798987995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JDMVYOkJmeY2iryuWglm1PeNRYoRqHhLpAKZu1AGiS4=;
        b=eMwtaIt6q5QMNwHiW8+Xw4a63PoH1jxiAsFr92lHDZPwOfFUN/zmDr87rDGaKC1WGT
         FUEYZI+uqqXlqeHDhe9CNXA5+bCDivjY+XBCHM8LyPjzojLpPvqF7bPYGika4a+XK7Nt
         LL7KjAAyxvFHR8XIfN+mTzLEE7TP4SADjsrZm+RFJJelW7+tj/GhvsmuFFCq3lds9h1g
         WyJA+oOsm74kCxnE+A8sgjLAiKX4SdBCu33SQnEoRDyfl4LMQ2NH8nTrO9zeZyhJAfiX
         DVcSP1ivNTuecVaOupLAIugVuFTwRZY3DvzBdZcF3u2lNuB7VJUSFvYKGXP4XleGPWTZ
         O00Q==
X-Forwarded-Encrypted: i=1; AL+hErErdokSAkEJffKE37I2drXbk9H02Bx+d/YkHIOoQcoY1EeB82p6357nIMtISh7a8ghYWjt77KAtTTRx@vger.kernel.org
X-Gm-Message-State: AB4q+uGRrTdS2Mcds4PBD3nXDssbqG2O+FQ31sllYdq8ydn7rv86QSah
	bq6dZbGGD+jw8s7NoE4mKywUo+Eh261YpzdfaZh13ObayUpvu7CtEJxZ
X-Gm-Gg: AZFdTZf//hQ47qIrI3WBaM5A5ncDNSWd695eLk8BEKIZu1/QCfg+ATiP4wwsJTMctFs
	XRGXwjKhwsB7oMNEpnZv9gei18aTNK8c9Y1QEt2+QNXdzfdaXcm9CP7zp2JkoBSxbuRTvPJyrWt
	qz3iB4Lak/5TlweL/sIaqvaIVCbMW7CiZg3tohR+jtodxoi+pjGKoeqVq903E9bE7bcZk7b5l69
	AD1u89UKTkbJpADNXSRfVfiAvYdIE7pguBnkth4fAk8TVBYV7n9FnIvP9r+H/fBu0puZQqyWfVJ
	OpDtvtjjD9tLfjUB+M/2KvDbJY+VO7S79pgEx/k3sQsOOL1zhyCXD8CgoTmUzcP/gKq52ASrTi2
	Z/hs+YJZrxTxrZJ2aAlY2wg86p4b3N91I+SjJ2dGQGrHCUR8z8+3Gp/+p49vNE83YTUFeLj4GxN
	RbbzHtolmDPMHcEYxb+Q9YFdsacm0pRSgZRD5JqadlRqGiLZJ1SGHwjxNlhfayaTxbo+jUtLdK7
	nz1chH+MtWicIZCtgKXIWJpabXsKppJcbRG43/R5Ek9JNfdjp9ufGr0nd1eMC8P5whi4WgL+/s+
	oLBhcjN4sa8PyACKFYxJPwtaINKlgbWZA7oqs4lFvNp5d4AlSNAbgiVR/npWOIoPdW1IFQh5pfC
	rMd/ydybf3cskGp3ylWIxiDZUvMqgKQQ9kPz7+wR5ctpv/7R0fWA=
X-Received: by 2002:a05:620a:1a0a:b0:94a:e36a:1dd1 with SMTP id af79cd13be357-9562cca4cbamr3165126085a.61.1798383195437;
        Sun, 27 Dec 2026 06:53:15 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-962d9807ae0sm134881685a.7.2026.12.27.06.53.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:53:15 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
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
Subject: [PATCH 1/2] sysfs: add private binary files
Date: Sun, 27 Dec 2026 09:53:11 -0500
Message-ID: <20261227145312.71222-2-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145312.71222-1-zhangfeionline@gmail.com>
References: <20261227145312.71222-1-zhangfeionline@gmail.com>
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

Every binary file in sysfs needs a struct bin_attribute, 72 bytes on
64-bit, that lives as long as the file. That is wasteful for an object
that creates its files from data. The devicetree has one file per
property, 17351 of them for an SM8550 phone, and struct property
already holds the name, the length and the value.

Add binary files that are described by a private pointer of their owner
instead. sysfs_create_priv_bin_file() takes the name, mode and size of
the file and that pointer. Reads go to kobj_type.priv_bin_ops->read(),
which gets the pointer, and are bounded by the size of the file like
the reads of a bin_attribute; sysfs_kf_bin_read_count() has the code
for both. sysfs_remove_priv_bin_file() only removes a file that was
created with the same pointer, because the name may belong to something
else, for the devicetree to a child node.

The files are read-only and cannot be mapped, which is all that the
devicetree needs. Converting it saves 1488 KiB with the tree of that
phone.

A smaller struct bin_attribute was considered, but it would still
repeat for every file what the property knows. Creating the kernfs
nodes from drivers/of would go around sysfs, which nothing else does.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 fs/sysfs/file.c         | 112 +++++++++++++++++++++++++++++++++++++---
 include/linux/kobject.h |   1 +
 include/linux/sysfs.h   |  36 +++++++++++++
 3 files changed, 142 insertions(+), 7 deletions(-)

diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
index 02b98c109..6cc50b039 100644
--- a/fs/sysfs/file.c
+++ b/fs/sysfs/file.c
@@ -79,22 +79,30 @@ static int sysfs_kf_seq_show(struct seq_file *sf, void *v)
 	return 0;
 }
 
-static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
-				 size_t count, loff_t pos)
+/* how much of @count can be read at @pos of a bin file with a size */
+static size_t sysfs_kf_bin_read_count(struct kernfs_open_file *of,
+				      size_t count, loff_t pos)
 {
-	const struct bin_attribute *battr = of->kn->priv;
-	struct kobject *kobj = sysfs_file_kobj(of->kn);
 	loff_t size = file_inode(of->file)->i_size;
 
-	if (!count)
-		return 0;
-
 	if (size) {
 		if (pos >= size)
 			return 0;
 		if (pos + count > size)
 			count = size - pos;
 	}
+	return count;
+}
+
+static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
+				 size_t count, loff_t pos)
+{
+	const struct bin_attribute *battr = of->kn->priv;
+	struct kobject *kobj = sysfs_file_kobj(of->kn);
+
+	count = sysfs_kf_bin_read_count(of, count, pos);
+	if (!count)
+		return 0;
 
 	if (!battr->read)
 		return -EIO;
@@ -102,6 +110,20 @@ static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
 	return battr->read(of->file, kobj, battr, buf, pos, count);
 }
 
+/* kernfs read callback for private bin sysfs files */
+static ssize_t sysfs_kf_priv_bin_read(struct kernfs_open_file *of, char *buf,
+				      size_t count, loff_t pos)
+{
+	struct kobject *kobj = sysfs_file_kobj(of->kn);
+
+	count = sysfs_kf_bin_read_count(of, count, pos);
+	if (!count)
+		return 0;
+
+	return kobj->ktype->priv_bin_ops->read(kobj, of->kn->priv, buf, pos,
+					       count);
+}
+
 /* kernfs read callback for regular sysfs files with pre-alloc */
 static ssize_t sysfs_kf_read(struct kernfs_open_file *of, char *buf,
 			     size_t count, loff_t pos)
@@ -289,6 +311,10 @@ static const struct kernfs_ops sysfs_bin_kfops_mmap = {
 	.llseek		= sysfs_kf_bin_llseek,
 };
 
+static const struct kernfs_ops sysfs_priv_bin_kfops_ro = {
+	.read		= sysfs_kf_priv_bin_read,
+};
+
 int sysfs_add_file_mode_ns(struct kernfs_node *parent,
 		const struct attribute *attr, umode_t mode, kuid_t uid,
 		kgid_t gid, const struct ns_common *ns)
@@ -629,6 +655,78 @@ void sysfs_remove_bin_file(struct kobject *kobj,
 }
 EXPORT_SYMBOL_GPL(sysfs_remove_bin_file);
 
+static bool sysfs_is_priv_bin_file(struct kernfs_node *kn)
+{
+	return kernfs_type(kn) == KERNFS_FILE &&
+	       kn->attr.ops == &sysfs_priv_bin_kfops_ro;
+}
+
+/**
+ * sysfs_create_priv_bin_file - create a private binary file for an object
+ * @kobj: object we are creating for
+ * @name: name of the file
+ * @mode: mode of the file, of which only the read bits are used
+ * @size: size of the file, 0 if it is not known; reads are not bounded then
+ * @priv: what &sysfs_priv_bin_ops.read gets to identify the file
+ *
+ * Return: 0 on success, a negative error code otherwise.
+ */
+int sysfs_create_priv_bin_file(struct kobject *kobj, const char *name,
+			       umode_t mode, size_t size, void *priv)
+{
+	static struct lock_class_key key;
+	struct kernfs_node *kn;
+	kuid_t uid;
+	kgid_t gid;
+
+	if (WARN_ON(!kobj || !kobj->sd || !kobj->ktype ||
+		    !kobj->ktype->priv_bin_ops))
+		return -EINVAL;
+
+	kobject_get_ownership(kobj, &uid, &gid);
+	kn = __kernfs_create_file(kobj->sd, name, mode & 0444, uid, gid, size,
+				  &sysfs_priv_bin_kfops_ro, priv, NULL, &key);
+	if (IS_ERR(kn)) {
+		if (PTR_ERR(kn) == -EEXIST)
+			sysfs_warn_dup(kobj->sd, name);
+		return PTR_ERR(kn);
+	}
+	return 0;
+}
+
+/**
+ * sysfs_remove_priv_bin_file - remove a private binary file of an object
+ * @kobj: object
+ * @name: name of the file
+ * @priv: what the file was created with
+ *
+ * Nothing is removed if @name is not the private binary file that was created
+ * with @priv. The caller must not create a file of that name at the same time.
+ *
+ * Return: 0 if the file was removed, -ENOENT if @kobj has nothing called
+ * @name, -EEXIST if @name is something else.
+ */
+int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
+			       const void *priv)
+{
+	struct kernfs_node *kn;
+	int ret = -EEXIST;
+
+	if (WARN_ON(!kobj || !kobj->sd))
+		return -EINVAL;
+
+	kn = kernfs_find_and_get(kobj->sd, name);
+	if (!kn)
+		return -ENOENT;
+
+	if (sysfs_is_priv_bin_file(kn) && kn->priv == priv) {
+		kernfs_remove(kn);
+		ret = 0;
+	}
+	kernfs_put(kn);
+	return ret;
+}
+
 static int internal_change_owner(struct kernfs_node *kn, kuid_t kuid,
 				 kgid_t kgid)
 {
diff --git a/include/linux/kobject.h b/include/linux/kobject.h
index 8a1332030..a0e0976fa 100644
--- a/include/linux/kobject.h
+++ b/include/linux/kobject.h
@@ -116,6 +116,7 @@ char *kobject_get_path(const struct kobject *kobj, gfp_t flag);
 struct kobj_type {
 	void (*release)(struct kobject *kobj) __must_init;
 	const struct sysfs_ops *sysfs_ops;
+	const struct sysfs_priv_bin_ops *priv_bin_ops;
 	const struct attribute_group **default_groups;
 	const struct kobj_ns_type_operations *(*child_ns_type)(const struct kobject *kobj);
 	const struct ns_common *(*namespace)(const struct kobject *kobj);
diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
index b20ef1c95..b18918cda 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -345,6 +345,22 @@ struct bin_attribute {
  */
 #define sysfs_bin_attr_init(bin_attr) sysfs_attr_init(&(bin_attr)->attr)
 
+/**
+ * struct sysfs_priv_bin_ops - operations of an object's private binary files
+ * @read: read from the file that was created with @priv; called like
+ *	  &bin_attribute.read, with the object in place of the attribute
+ *
+ * A private binary file is a read-only binary file that is described by a
+ * private pointer of its owner instead of a &struct bin_attribute. This is
+ * for objects with so many files that an attribute for each of them is a
+ * burden. All such files of an object are served by its
+ * &kobj_type.priv_bin_ops.
+ */
+struct sysfs_priv_bin_ops {
+	ssize_t (*read)(struct kobject *kobj, void *priv, char *buf,
+			loff_t off, size_t count);
+};
+
 /* macros to create static binary attributes easier */
 #define __BIN_ATTR(_name, _mode, _read, _write, _size) {		\
 	.attr = { .name = __stringify(_name), .mode = _mode },		\
@@ -438,6 +454,12 @@ int __must_check sysfs_create_bin_file(struct kobject *kobj,
 void sysfs_remove_bin_file(struct kobject *kobj,
 			   const struct bin_attribute *attr);
 
+int __must_check sysfs_create_priv_bin_file(struct kobject *kobj,
+					    const char *name, umode_t mode,
+					    size_t size, void *priv);
+int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
+			       const void *priv);
+
 int __must_check sysfs_create_link(struct kobject *kobj, struct kobject *target,
 				   const char *name);
 int __must_check sysfs_create_link_nowarn(struct kobject *kobj,
@@ -603,6 +625,20 @@ static inline void sysfs_remove_bin_file(struct kobject *kobj,
 {
 }
 
+static inline int sysfs_create_priv_bin_file(struct kobject *kobj,
+					     const char *name, umode_t mode,
+					     size_t size, void *priv)
+{
+	return 0;
+}
+
+static inline int sysfs_remove_priv_bin_file(struct kobject *kobj,
+					     const char *name,
+					     const void *priv)
+{
+	return 0;
+}
+
 static inline int sysfs_create_link(struct kobject *kobj,
 				    struct kobject *target, const char *name)
 {
-- 
2.47.3

