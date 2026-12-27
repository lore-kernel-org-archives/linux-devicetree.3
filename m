Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383276;
	b=n1A3amafNj/vDP43SxgQ4dmBl7DtWbT9xbTIJ+/MStZ632y+tvw8EG6BuFVME8R2HgSi
	 MarXeug1AnKJjBNhP4JflG6gf7rlLbi+oqZxXgRlepuyJictWCW+16k8FTDxN6QzNFQgP
	 X9+yDuMtSTGmw1vQpl9k7HW/mwPo98eCXNmlbhPJj02bNb54hHnVwRP1blsRXlt72vfCp
	 MJGB6qm2Siuyw4WQksf+p9GB3rUym8oYHd16bOhyIKfFHYkVVKHcknevogi2ncHA46eiF
	 QjtK8w7czaocHNmUXLA/8Sa+SgAHhmTs7bzTTjgLf7oXOh5U8occiAR5jUx9vto6MeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JtI4LGV7IzvR7WsScZqFrmAWkOMmvHFHmq+cK5NT9uw=;
	b=H1VCtH1J7ne/RP/ZeiiTrfeppiMLB86IrFkycAiyDclQEftT69YqwGmxNCYnToTM4GvU
	 MH8Wxq0exhi6d4Q4g0gm4ED8FgmpppxcLsyiGwdi7Z/dzRWctHdTlpSH9OZh4ouR3c+IE
	 XYBF1dARlQGPYOE6dE7h0jNS+keVl2SP6JHyxJ2AXcs3DKqGZXr9SCZwJ6tx2Nijua3Vt
	 Qf5EINhoTN4ZbzPIQ7yO9XP7wR6pFGlrpY58e3PXDjFZJD5wVN1Ok7nHlVk0ZPXiw7DhS
	 EdbwoyhigbKxOdJFwPQUjKDfurD6dbk4vqllGKwEU/7EjWnKWg700Hik1xOJh5bn7eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMwE749+;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A54606A697
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46A54606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMwE749+
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-95460a4e78cso570572885a.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383275; x=1798988075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JtI4LGV7IzvR7WsScZqFrmAWkOMmvHFHmq+cK5NT9uw=;
        b=gMwE749+vBcntZy3yMNyDF90c7xJo6t/hiqnGd5GDT0xi/aJvC8Sl48mhs2pnuLBm1
         dRd/0ZGEICBcUtFN9lSIxkV3iF0ZjPUKZYhrwtHjhggWbwVHsp1DbTA6zbZ8m8wCv/lB
         2hH7mgJEo3D55eO17jVYt/ViTvNx7L++fR47Kq8Uvnj7c1taOLhXoFNyHwAkx3QGaWJx
         KJ0yN+DcsaE0JxdCb1ZOpGb2hrsAaH0UX2ed2zW/x09NeFm5t46P9DhoTW0gsyZE0Rlb
         CE9nVpe8fhWVQpql1+DzYIn/k4g9Pq2ox/QFvzYuKZLLSsCMrqI1NXrOiu8zKhWUqOfa
         nsCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383275; x=1798988075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JtI4LGV7IzvR7WsScZqFrmAWkOMmvHFHmq+cK5NT9uw=;
        b=K0xP6cEUaICqKl8ceXEPin2u2Bdztl1v+hXDFDIRIY3koPbxkKbJnfpUjstEWXM9kW
         IrDRCaaNR5t/nf0Kip9SkWRhgIbe2XjStjhnN13ox1VE7hlMQ0LTmYOoK/BsIMPaBJgk
         EtItwKnLe358orARD0uGMJ3iNDrbGs5xsJNdqDpn9Zvdd0RcSLc1FEkpkNzBa8OBhBtk
         BACSxWcJFa+kMFOXUlLtafhQIgKw/7kzWBenWREJgFIacinb9DETmDgMLMFMT29QSkKj
         2pO4xZ+or5iCFmqKzWpe1SHgCoNAFawLBQXh0+3jHvqGUIWOhJrEEAkghKZOepVwY80/
         fEug==
X-Forwarded-Encrypted: i=1; AL+hErEIZ6p1l6Sl++EyT2S58PQ9juGAsJ2w/komtga97WcISuwGwRjQGsTXug3CYC4kvLIy5p++R7c36rQA@vger.kernel.org
X-Gm-Message-State: AB4q+uGDc2eCvNqN4MNl2eV8JhWG1pNOhW+uA9d207t8ayw56d2ptVPu
	6sv4ackQ1qvjz8VbwttAMuyIeaeRvZRg0CSgL8ZBu4Xsn0/b4NoYcyJS
X-Gm-Gg: AZFdTZfezWc/G2UNYLAuHWek0fZUSxTgjG3WE573BSBN9/eqma34VPNCNermlzZ5n1x
	D9bPmyXCIcF8nSrRTvJaiaJM00HuvdXR8yjXXm/Y+0QkyBGYxpLw/Y/0mlx08TtHG07j3WDeVN7
	d3qfUBDeNVHH0VOSedMuVYhf7c7ZaXEN9WCAsJv7tVrZuKheoIf38vOxOPh9bIiyvc3zAdPSU3g
	3MtGY6FvZm64AdOTlfiG7HBdsCiUQh7yyxYUOUHlvTMFSx80d7tjpckiiNlsr0Kg1SRDhlmtHUY
	I4C2ycv4C/sMs17g8EabYA65b/REt5ccKjxQPgE4baGQyZVjpIJebfTDbKjrr5GzAWnqYC0CR+A
	wYZ9pYXgAc02QW/CXBjeynL3H6LshD7AuKiCF5JlJAizcZdhclOwkEjdyAEkelZdGGqUbx1wERT
	SzslhhdKYHEYCe/6DBmC33y2wWj326xO+OwQFeBm6tKzsJeds3wnLAk4+XSN7JxiSabxUd2kUk4
	nRalXgfyvpieHkHlt62+E49vVUXYZBPd5GlPp7YrgHSr5odXmk5Gul/WFn5GbMsVq0YJvQGpg2q
	sEXwEXHQyM9oxOnJaLbbkeoXS6YCCCNTC+GsM+AuDhVgaK5keLlN6Ic73QViz2Kl5W+wDvztP8Q
	iLBi9TorzGTm+zduCUtlIWbOElGUuqihOzIKPPhE6N70IJx6I4P48OR6rYRHjq1SXnnKRicn0
X-Received: by 2002:a05:620a:448f:b0:949:70ec:7e76 with SMTP id af79cd13be357-9562784233fmr2902112985a.1.1798383275148;
        Sun, 27 Dec 2026 06:54:35 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:34 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [RFC PATCH 4/4] sysfs: remove the non-lazy private binary files
Date: Sun, 27 Dec 2026 09:54:29 -0500
Message-ID: <20261227145429.71634-5-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145429.71634-1-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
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

sysfs_create_priv_bin_file() and sysfs_remove_priv_bin_file() have no
users left: the devicetree was the only one, and creates the files of
its properties lazily now.

Remove them. All private binary files are lazy files from here on, and
kobj_type.priv_bin_ops->lookup() and ->populate() are not optional any
more.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 fs/sysfs/dir.c        |  3 +-
 fs/sysfs/file.c       | 66 -------------------------------------------
 include/linux/sysfs.h | 34 ++++------------------
 3 files changed, 7 insertions(+), 96 deletions(-)

diff --git a/fs/sysfs/dir.c b/fs/sysfs/dir.c
index f8a5e0eee..62ee7646f 100644
--- a/fs/sysfs/dir.c
+++ b/fs/sysfs/dir.c
@@ -65,8 +65,7 @@ int sysfs_create_dir_ns(struct kobject *kobj, const struct ns_common *ns)
 	}
 
 	kobj->sd = kn;
-	if (kobj->ktype && kobj->ktype->priv_bin_ops &&
-	    kobj->ktype->priv_bin_ops->lookup)
+	if (kobj->ktype && kobj->ktype->priv_bin_ops)
 		kernfs_enable_lazy_dir(kn);
 	return 0;
 }
diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
index 634893489..c858c032e 100644
--- a/fs/sysfs/file.c
+++ b/fs/sysfs/file.c
@@ -662,72 +662,6 @@ static bool sysfs_is_priv_bin_file(struct kernfs_node *kn)
 	       kn->attr.ops == &sysfs_priv_bin_kfops_ro;
 }
 
-/**
- * sysfs_create_priv_bin_file - create a private binary file for an object
- * @kobj: object we are creating for
- * @name: name of the file
- * @mode: mode of the file, of which only the read bits are used
- * @size: size of the file, 0 if it is not known; reads are not bounded then
- * @priv: what &sysfs_priv_bin_ops.read gets to identify the file
- *
- * Return: 0 on success, a negative error code otherwise.
- */
-int sysfs_create_priv_bin_file(struct kobject *kobj, const char *name,
-			       umode_t mode, size_t size, void *priv)
-{
-	static struct lock_class_key key;
-	struct kernfs_node *kn;
-	kuid_t uid;
-	kgid_t gid;
-
-	if (WARN_ON(!kobj || !kobj->sd || !kobj->ktype ||
-		    !kobj->ktype->priv_bin_ops))
-		return -EINVAL;
-
-	kobject_get_ownership(kobj, &uid, &gid);
-	kn = __kernfs_create_file(kobj->sd, name, mode & 0444, uid, gid, size,
-				  &sysfs_priv_bin_kfops_ro, priv, NULL, &key);
-	if (IS_ERR(kn)) {
-		if (PTR_ERR(kn) == -EEXIST)
-			sysfs_warn_dup(kobj->sd, name);
-		return PTR_ERR(kn);
-	}
-	return 0;
-}
-
-/**
- * sysfs_remove_priv_bin_file - remove a private binary file of an object
- * @kobj: object
- * @name: name of the file
- * @priv: what the file was created with
- *
- * Nothing is removed if @name is not the private binary file that was created
- * with @priv. The caller must not create a file of that name at the same time.
- *
- * Return: 0 if the file was removed, -ENOENT if @kobj has nothing called
- * @name, -EEXIST if @name is something else.
- */
-int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
-			       const void *priv)
-{
-	struct kernfs_node *kn;
-	int ret = -EEXIST;
-
-	if (WARN_ON(!kobj || !kobj->sd))
-		return -EINVAL;
-
-	kn = kernfs_find_and_get(kobj->sd, name);
-	if (!kn)
-		return -ENOENT;
-
-	if (sysfs_is_priv_bin_file(kn) && kn->priv == priv) {
-		kernfs_remove(kn);
-		ret = 0;
-	}
-	kernfs_put(kn);
-	return ret;
-}
-
 /* serializes the creation of lazy files with sysfs_update_priv_bin_file() */
 static DEFINE_MUTEX(sysfs_lazy_mutex);
 
diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
index b7a495a85..c86696d1a 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -356,16 +356,13 @@ struct bin_attribute {
  * burden. All such files of an object are served by its
  * &kobj_type.priv_bin_ops.
  *
- * With @lookup, the object also has lazy files: private binary files that are
- * created only once they are used. They take no memory until then, and stay
- * from then on.
+ * The files are lazy: they are created only once they are used. They take no
+ * memory until then, and stay from then on.
  *
- * @lookup: optional; @name is looked up in the directory of the object and is
- *	    not there: call sysfs_create_lazy_priv_bin_file() if it is a lazy
- *	    file
- * @populate: needed with @lookup; the directory of the object is about to be
- *	      listed: call sysfs_create_lazy_priv_bin_file() for all the lazy
- *	      files
+ * @lookup: @name is looked up in the directory of the object and is not
+ *	    there: call sysfs_create_lazy_priv_bin_file() if it is a lazy file
+ * @populate: the directory of the object is about to be listed: call
+ *	      sysfs_create_lazy_priv_bin_file() for all the lazy files
  *
  * Both return 0, or the error of sysfs_create_lazy_priv_bin_file(), which
  * fails the lookup or the listing.
@@ -474,11 +471,6 @@ int __must_check sysfs_create_bin_file(struct kobject *kobj,
 void sysfs_remove_bin_file(struct kobject *kobj,
 			   const struct bin_attribute *attr);
 
-int __must_check sysfs_create_priv_bin_file(struct kobject *kobj,
-					    const char *name, umode_t mode,
-					    size_t size, void *priv);
-int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
-			       const void *priv);
 int sysfs_create_lazy_priv_bin_file(struct kobject *kobj, const char *name,
 				    umode_t mode, size_t size, void *priv);
 void sysfs_update_priv_bin_file(struct kobject *kobj, const char *name);
@@ -648,20 +640,6 @@ static inline void sysfs_remove_bin_file(struct kobject *kobj,
 {
 }
 
-static inline int sysfs_create_priv_bin_file(struct kobject *kobj,
-					     const char *name, umode_t mode,
-					     size_t size, void *priv)
-{
-	return 0;
-}
-
-static inline int sysfs_remove_priv_bin_file(struct kobject *kobj,
-					     const char *name,
-					     const void *priv)
-{
-	return 0;
-}
-
 static inline int sysfs_create_lazy_priv_bin_file(struct kobject *kobj,
 						  const char *name,
 						  umode_t mode, size_t size,
-- 
2.47.3

