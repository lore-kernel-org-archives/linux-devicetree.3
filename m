Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643902;
	b=2viifma3Uj1gk/L5jSpE9fKRJRpYIWH6Zo0iuwtVHljk7qqxKEIQnbywWk3Mb7Pwl177
	 p/tTPmgNUVHXO55XvsJqwQEcU2VeChjZIP5CcCgROQFE0r63mVMMJ7UAbnxyGMjYDDgPw
	 N00XZ4zKGfvWVBMr+rNMEVUQ/ZANtAjRMsdESUpZ9QjfL7Dgcbg4Q6hnazCvKl0EyNiyL
	 SCHPpXwIQs+BsJ9fxjFbx/hui/LOVQ8/qBSBF9ywnXle+NScl+RkSmIF00zCp1r/pQL0a
	 ykdZBfwb+gdRvSSDSEhhUlbkfaPfN/P46KcZUUorriqHKXjEt28WYF/idrXyjgtN5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XCv7IAv913/zPXqLlpYwb89jXYN+nWfxfsLekAX7Xxk=;
	b=caH/TSEE1kXKHdXDNc75A0bYwNi7xkTvOdTlgsIOT/wYklO5XKAS7l1+y+HKptyEkzSE
	 4oeTMoAwqN0EHZY8KfRXcbR/PZBQBCQVs5aiZW6nVCjYJA5leecyVtl/yxBKzinnF8vNr
	 T0j9czoTAgWMioVwCP9zRjig456hmghdGkRyd1L51QD7aGdwKeIErj/W7AOCOI79C26M7
	 EhQs1kg41AP7Vcen1nwPpRCYNhb1GHw+iwjMQ4pRlFaG3e+pHO4nQj7Cs95m2J/Fx2nzb
	 CKHp8Df5xShurTAgCIW+VFtqcEWaxgAfcEqzutkA73FWyizy4+DyhNJIXLRKR+hupdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HdJi3+Qw;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E69C606A693
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 15:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E69C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HdJi3+Qw
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-952e98a9400so847526185a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 07:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643901; x=1799248701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XCv7IAv913/zPXqLlpYwb89jXYN+nWfxfsLekAX7Xxk=;
        b=HdJi3+Qw+PFBwToix2O+XKYgztsDX+sR136FFn6e+/RglqJRNqfRpqtibfA9qsKkmq
         TuFW5Y9VikDdFctH/tJ/2SnscnCA9z4WMF887AM7sL0YBcB1IiWdWR1xqmCETwGfVx0G
         RNRE5wXC2TD/JjWKKPmfrTUS62Xcdk5CQR/e5e2ONDqVhN1e6JPS769TuND6wlj1+zwy
         0+mRFFQHw4/lyn0T+oEON6y7P/GujciRPkpPjGrEEXD5s9uN4uvwcYzDnZxswtTNFUFt
         fEGjjEA0/3FESkrIIZNNFmpzmtGtJ+2ikRPzwiM847pV5Ti8LC2+jq//aszEy8+bL5CL
         JQkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643901; x=1799248701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XCv7IAv913/zPXqLlpYwb89jXYN+nWfxfsLekAX7Xxk=;
        b=PpoVWZwbqjom83uw9Y8ZdjiIzG+ogvVWjZdNUNHdo/OdfP1t7kBBwXxdk5Pe36uDYO
         jVjuVr7Wbj8RlcJIFDdinuO2lZ4CjJDxdSfFEj5m2fyvo+ngyGUQQCY+evz44M5s3IVT
         D2Iii6tLmu7OlrJLq1hwpl6TGP/ROxBbLoMW/V1U6c5hE0QqlbNcRbAGUZERqdKlb6Ki
         cKIq3rXNXJHthofClCA5o8h5a4uxhzxUOQTLHUzRKsalMeo4E+qMrwgLtdj68EdIQamn
         FGIQdFXBebck3jkwNLUdh5OU5KN1UvaEpD2COKRlA3o5wJiwcc2UmJMyl0Xt1Ut/EtDZ
         GC2Q==
X-Forwarded-Encrypted: i=1; AL+hErHUZiOihb3Jova/e1vy5llwOROqHIgtME0jtwOLqMK9u234MIae9lsnCUVOv06q4jyX8OPkXBrbGCjC@vger.kernel.org
X-Gm-Message-State: AB4q+uGdTTzSRw5f9gxWGLxbDSlEqL3hp4caHxDgPykTSej8ZjwFldTd
	Uz7Afc9/GM6yHIz78lAPD6BU+FWZSHi4de4MW+cxggWnfWCqIzNLPKtp
X-Gm-Gg: AZFdTZfznHKX1Ba1c4GYIgjpRWztlipbJl9cZ5Pk/FR6bSb/m809hzdiwnm5HP8I9V8
	GDozZQ4q35aO392FBh0x2XZURUxIX/P1fZLrVdm5Bhqz+TSNFBe8Rl7raUb3QCLnO8bgeMJ297u
	jgpo27hSGbB+1GLIf/3qr8Lcfyqq/4275wqeidteNyKTv75OAQ+BvBxZWeTGcvbOOQN0aLbgrsg
	LteLw9V2X0x/kAkqpzBg/urSbac33dTEp6r2xepB3Cs4NkPFFl4ku1b7XQ5KPCqs8YFXEncQTMR
	+bSON56TDZckvYi8k8MQotmEt8JlQBgjmOhoLiV22W9BqR5o97nLvA6c50hqnDtbN8URyJCnnw9
	wx1b63EANUemJOsy64zTm8Cgw+SZagmTkhyGMIaZEe2Ipgm7bXtGA3UZrhIUnwbtDBT9cGDVz2v
	vudRZFDoXlODcZ5+Aam2/oMjF6AmXz7QBmU1PdGk/PM1MCsYkcRffS/aKerjc7UtMH7ivbRi4JD
	pG/8rr2M3TeZ47lu8c44ECgDYBGe0bHI/ULmaq8MGg/0nTAOZaXdIAUAnpo1QB0Fno/FNLD9ouy
	ntsoxqHxwyuzWCU/ZoPDxtxVezLEz6yvm+N6ja7QC99TZ9rQRfcr/fG6Ro+qHPjoimkhqUwSela
	h+ljcPfWFXQYvjhxYPbBBFpbdwO9EouxRxXynmJ4dIcUJQiTmRYw=
X-Received: by 2002:a05:620a:17a4:b0:94c:98ae:141b with SMTP id af79cd13be357-9562b36677fmr4712598685a.16.1798643900548;
        Wed, 30 Dec 2026 07:18:20 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:20 -0800 (PST)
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
Subject: [PATCH v2 2/3] sysfs: add private binary files
Date: Wed, 30 Dec 2026 10:18:15 -0500
Message-ID: <20261230151816.77175-3-zhangfeionline@gmail.com>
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
else, for the devicetree to a child node. The lockdep class of the
files is in the priv_bin_ops, so that every user has its own.

The files are read-only and cannot be mapped, which is all that the
devicetree needs. Converting it saves 1216 KiB with the tree of that
phone.

A smaller struct bin_attribute was considered, but it would still
repeat for every file what the property knows. Creating the kernfs
nodes from drivers/of would go around sysfs, which nothing else does.

Signed-off-by: Pengfei Zhang (Xiaomi) <zhangfeionline@gmail.com>
---
 fs/sysfs/file.c         | 107 +++++++++++++++++++++++++++++++++++++---
 include/linux/kobject.h |   1 +
 include/linux/sysfs.h   |  38 ++++++++++++++
 3 files changed, 139 insertions(+), 7 deletions(-)

diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
index 02b98c109..adcc00970 100644
--- a/fs/sysfs/file.c
+++ b/fs/sysfs/file.c
@@ -79,22 +79,30 @@ static int sysfs_kf_seq_show(struct seq_file *sf, void *v)
 	return 0;
 }
 
-static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
-				 size_t count, loff_t pos)
+/* limit @count to what is left at @pos, if the size of the bin file is known */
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
@@ -629,6 +655,73 @@ void sysfs_remove_bin_file(struct kobject *kobj,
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
+	struct lock_class_key *key;
+	struct kernfs_node *kn;
+	kuid_t uid;
+	kgid_t gid;
+
+	if (WARN_ON(!kobj || !kobj->sd || !kobj->ktype ||
+		    !kobj->ktype->priv_bin_ops))
+		return -EINVAL;
+
+	key = (struct lock_class_key *)&kobj->ktype->priv_bin_ops->key;
+	kobject_get_ownership(kobj, &uid, &gid);
+	kn = __kernfs_create_file(kobj->sd, name, mode & 0444, uid, gid, size,
+				  &sysfs_priv_bin_kfops_ro, priv, NULL, key);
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
+ * with @priv, so this can be called for a file that could not be created.
+ * The caller must not create a file of that name at the same time.
+ */
+void sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
+				const void *priv)
+{
+	struct kernfs_node *kn;
+
+	if (WARN_ON(!kobj || !kobj->sd))
+		return;
+
+	kn = kernfs_find_and_get(kobj->sd, name);
+	if (!kn)
+		return;
+
+	if (sysfs_is_priv_bin_file(kn) && kn->priv == priv)
+		kernfs_remove(kn);
+	kernfs_put(kn);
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
index b20ef1c95..cd5e8063f 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -345,6 +345,25 @@ struct bin_attribute {
  */
 #define sysfs_bin_attr_init(bin_attr) sysfs_attr_init(&(bin_attr)->attr)
 
+/**
+ * struct sysfs_priv_bin_ops - operations of an object's private binary files
+ * @read: read from the file that was created with @priv; called like
+ *	  &bin_attribute.read, without the file and with @priv in place of
+ *	  the attribute
+ * @key: lockdep class of the files, so that it is not shared between users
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
+	struct lock_class_key key;
+};
+
 /* macros to create static binary attributes easier */
 #define __BIN_ATTR(_name, _mode, _read, _write, _size) {		\
 	.attr = { .name = __stringify(_name), .mode = _mode },		\
@@ -438,6 +457,12 @@ int __must_check sysfs_create_bin_file(struct kobject *kobj,
 void sysfs_remove_bin_file(struct kobject *kobj,
 			   const struct bin_attribute *attr);
 
+int __must_check sysfs_create_priv_bin_file(struct kobject *kobj,
+					    const char *name, umode_t mode,
+					    size_t size, void *priv);
+void sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
+				const void *priv);
+
 int __must_check sysfs_create_link(struct kobject *kobj, struct kobject *target,
 				   const char *name);
 int __must_check sysfs_create_link_nowarn(struct kobject *kobj,
@@ -603,6 +628,19 @@ static inline void sysfs_remove_bin_file(struct kobject *kobj,
 {
 }
 
+static inline int sysfs_create_priv_bin_file(struct kobject *kobj,
+					     const char *name, umode_t mode,
+					     size_t size, void *priv)
+{
+	return 0;
+}
+
+static inline void sysfs_remove_priv_bin_file(struct kobject *kobj,
+					      const char *name,
+					      const void *priv)
+{
+}
+
 static inline int sysfs_create_link(struct kobject *kobj,
 				    struct kobject *target, const char *name)
 {
-- 
2.47.3

