Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383275;
	b=VPceDyVYnkbGkNOQqbn+4aE+FZPZ8pCh8rJeGXmlrhcCmpuX9s40qO3O0Wi+0w8n7NIx
	 0truPgbuM1fMb0GASAQjeqYJE9v3dwsPUSSfGL+ZosdV1xX+WjUyV9zggH1IHPS87Lmwc
	 +DXKx+OrOBP9DfO6X2euTk1ib4SfW/JdlBun62DeKhVc2JFtE9Q+sfvwIagfBLznUeqfd
	 qT2aJVmRcPTeB+jnh6EtXu3D7I5xyQbeVfwpZ83bmeQPduEiasLVw4hy6eP/FjORWCXBs
	 X39KP8X5VqUpLZFBpRtz4Mc1jz8R1TpDfcVlChCGFcEUsMQXX0OTpdq0EmQyzlR806A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LRD3TWS4eOWeVdwDMs/YeDx+TvoKOl/gFFIk0hxTdk=;
	b=5JOffEsj8Gv+vXR8kiN5WTnZIrRH9GBC8sj8YoSHOIn2uvNTZi8xSrxVTaRIU1e2wk6V
	 6OFtuTkF1CAmoKzepEPGybh7WhBDd4Ep7vsc6VJMq9tZxViFDCRD5gQtpmUvQKLsvyUOt
	 rreslnx0sNTaSRyoKHueTMdREfew5FbOSXO222F58rAeBTz46h+eFfAOdH1Wwyt1jvNtf
	 eI0bT774g8AjLj0wREJM/ki6VN+yQOa5pKFumlbQiouN1/ih4DnIn+SfWuYmpD8WpxYh8
	 pGoa9b57hUitcudJh83vAjZBNYy+ENPV57DeIvrC0OmJT7gUQ13UaOrjANc8ykQQJ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7Ff0qVC;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B5C606A682
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B5C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7Ff0qVC
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94f7bb4890dso756598085a.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383274; x=1798988074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LRD3TWS4eOWeVdwDMs/YeDx+TvoKOl/gFFIk0hxTdk=;
        b=J7Ff0qVC5l/LtGbutQHeKz6ZallI6gM3e5Z2vDOzgpo70NyWBa+Yti8SNemQrNsCUD
         jwi7Q2iZFvE/48Az3z+RDz/p6g1eqiiIbj00kHJMS1cWQSgg0rFgbTb4l5a7X1J5dRe3
         LKSAYW6166IIuF4ViIpjCMeDwuXCKZh7VLube037BrqMBt0bwjuJrJlTdPJH5zhqFhLf
         WXhz6RRHccJa0eWZ3QLN17mi92v5FHR9XGPeDrCkjybMc21IG0GPAn6zxiIMcOA+YRp/
         fsF39Fn/qKuuw6hTV0U/+zKkF1X9jVCV4PWE2z9OzX10v3jOfFyAPhXM5bT7nzAFCmHl
         MTFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383274; x=1798988074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LRD3TWS4eOWeVdwDMs/YeDx+TvoKOl/gFFIk0hxTdk=;
        b=rbUF+oJDWaG8YOe5r8gWj/VhF/EqZIzx2VvwFloZkGyyBT26yWlFyMkBGoGGlH5fHG
         2SD6kaby+Sd9D7fUdHyuptZE66yyV5bdCUPBGYY/GYIobT3BZsqQWMut8oJB2JymCge2
         VrZtvSrbVd9HkaDGiZRl4FO0qM8kTrc6kwc92lDOKIgJ+no4mPZ8M0QBUFr9lUspmOPT
         K7sWcovvBF7lrFJqbVlpQMmStb3ESynHXEaTd9FvL0haGfRTlrIswXNCRN0gsfLS3wWt
         ay5sCU0WhHv9G360t7XJ3mllcKIyrPFC8T86/vn9qkTigHIXSn1zkcPMCofz84tQipIm
         v/pQ==
X-Forwarded-Encrypted: i=1; AL+hErHMHBzkHe+QPTSgB26ibVp1ndQZwhJhKRfKcSxp1lCTUzn+oN9CnjcQKaZWZA0v282/FyNpX/RoHCn4@vger.kernel.org
X-Gm-Message-State: AB4q+uGcCeY8AVT46019jb/KRgKswsdJ3dcWnKvYdhDIIj79yDRFKbHs
	SjaVOG8GAcTz23zINyZ9m2B0AvcpYyLjhNc580WHSrrNn24BYqof/dWa
X-Gm-Gg: AZFdTZdlIw9Du6L7PL/fwhJEu/XpaLrwyWbC7oyfoSg+OIjqnarS/6Op5JTOCJusmWV
	mVC3KeMbQ/IqWxM7qA2hLSoVgqxPhnu2eSyIQI+eMGbDLJUkyr3WwuBf18Al5aAnZyIr3hD7428
	sVUn1z4Lsd5WEkUIcTAlcnJp3/w1bORnx4cXBT+8xL9TaGlO3BeIgRs7Rq5fx2AkOKjq/2bt95s
	Hs/K0tQFdd1fobbMAGTl19WDL7mrzhwFmgLMynRtrSyq4MQAyS/NRmZ7q6eyl3p83ugQKE7gIm/
	6xqQQxw1ZTK0kYwhuOTpm6t/DlWogqHW6MMLJuU6ucd7HXfK9Bnncgxf1q8tYml0Ahj3UovZbjI
	qDWh9sMRTbaUI5YVEhdM3Cfd3ud7DfBaHPrM0at0w6nleAf2XW2qMgwqFF8vLOc6XSZZJQpalNx
	c/7iVCpIBZDm58JLEfSeVudOr2jlb31VF1yUKO/DnQYk5oa4Bjg+fvl4WTiZg4W3sel1mWYesyM
	zC4px0Bkw9BiQrlkywuBx0IeIpAHFefAzaMDGBivNaJzdQz9nh/ux1dRJlma97yOC612H8oU1Kq
	zWgyXpzgLcD5EukEjDFH7nh+16smqyybyULjb/7F/KoyNL/EXJro+sGh64kGWqNGSonR/1b5vmw
	FIO+2zCsG2g9c4moLlPCJ0dk+wetypEBAheNj3bI7PxaASpjc3MY=
X-Received: by 2002:a05:620a:f03:b0:955:58a1:57de with SMTP id af79cd13be357-9562ad91079mr3074490085a.32.1798383274057;
        Sun, 27 Dec 2026 06:54:34 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:33 -0800 (PST)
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
Subject: [RFC PATCH 3/4] of: Create the sysfs files of properties on demand
Date: Sun, 27 Dec 2026 09:54:28 -0500
Message-ID: <20261227145429.71634-4-zhangfeionline@gmail.com>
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

Every property of every node has a file in /sys/firmware/devicetree
from the moment the node is attached. Hardly any is ever opened: after
booting Debian 13 on arm64 with the devicetree of a phone, none of the
17659 files had been looked up, and only the directory of the root
node, with 7 of them, had been listed.

Make them lazy files of sysfs. lookup() finds the property of that
name, populate() goes through the properties of the node, and sysfs is
told when a property is added, removed or updated. The rest of the file
handling goes away, with the search for the name that a file was
created with.

The callbacks use properties outside of devtree_lock. sysfs calls them
under the mutex that the report of a change takes, and a caller that
frees a property after of_remove_property(), as pseries does, gets
there only after that report. Files are found with strcmp() like sysfs
finds them; of_prop_cmp() ignores case on SPARC, so an update that
changes the case of a name reports both names.

With the devicetree of an SM8550 phone (3591 nodes, 17351
properties), sysfs has 17600 kernfs_nodes less when the system is up,
and 2712 KiB less in use. Files that were created stay, so a system
on which something walks all of /sys/firmware/devicetree ends up where
it is today.

One thing changes for user space. A property and a child node of the
same name cannot both have it in sysfs, which dtc warns about
(node_name_vs_property_name). When a node is attached the child is
renamed to "name#1", as before. A property that is added later to a
node which has a child of its name was renamed so far, and has no file
now; a message says so. Two properties of the same name in one node,
from a broken blob, were "name" and "name#1"; now the first is found.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c       | 178 ++++++++++++++++++++++++++++------------
 drivers/of/of_private.h |   3 -
 2 files changed, 124 insertions(+), 57 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index cf12396ae..68a86ec06 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -34,8 +34,84 @@ static ssize_t of_node_property_read(struct kobject *kobj, void *priv,
 	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->length);
 }
 
+static int of_node_create_property_file(struct device_node *np,
+					struct property *pp)
+{
+	/* Important: Don't leak passwords */
+	bool secure = strncmp(pp->name, "security-", 9) == 0;
+
+	return sysfs_create_lazy_priv_bin_file(&np->kobj, pp->name,
+					       secure ? 0400 : 0444,
+					       secure ? 0 : pp->length, pp);
+}
+
+/* The names of files are case sensitive, of_prop_cmp() is not on SPARC */
+static struct property *of_node_find_property_exact(const struct device_node *np,
+						    const char *name)
+{
+	struct property *pp;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&devtree_lock, flags);
+	for (pp = np->properties; pp; pp = pp->next)
+		if (strcmp(pp->name, name) == 0)
+			break;
+	raw_spin_unlock_irqrestore(&devtree_lock, flags);
+
+	return pp;
+}
+
+/*
+ * lookup() and populate() use properties outside of devtree_lock. sysfs calls
+ * them under the mutex that of_node_property_changed() takes, and a property
+ * is only freed after of_remove_property() has called that.
+ */
+static int of_node_property_lookup(struct kobject *kobj, const char *name)
+{
+	struct device_node *np = container_of(kobj, struct device_node, kobj);
+	struct property *pp = of_node_find_property_exact(np, name);
+
+	return pp ? of_node_create_property_file(np, pp) : 0;
+}
+
+static int of_node_property_populate(struct kobject *kobj)
+{
+	struct device_node *np = container_of(kobj, struct device_node, kobj);
+	struct property **pps = NULL, *pp;
+	unsigned long flags;
+	int i, n, max = 0, ret = 0;
+
+	/* Files cannot be created under devtree_lock: take a copy of the list */
+	for (;;) {
+		n = 0;
+		raw_spin_lock_irqsave(&devtree_lock, flags);
+		for (pp = np->properties; pp; pp = pp->next) {
+			if (n < max)
+				pps[n] = pp;
+			n++;
+		}
+		raw_spin_unlock_irqrestore(&devtree_lock, flags);
+		if (n <= max)
+			break;
+
+		kvfree(pps);
+		pps = kvmalloc_array(n, sizeof(*pps), GFP_KERNEL);
+		if (!pps)
+			return -ENOMEM;
+		max = n;
+	}
+
+	for (i = 0; i < n && !ret; i++)
+		ret = of_node_create_property_file(np, pps[i]);
+
+	kvfree(pps);
+	return ret;
+}
+
 static const struct sysfs_priv_bin_ops of_node_priv_bin_ops = {
 	.read = of_node_property_read,
+	.lookup = of_node_property_lookup,
+	.populate = of_node_property_populate,
 };
 
 const struct kobj_type of_node_ktype = {
@@ -44,19 +120,31 @@ const struct kobj_type of_node_ktype = {
 };
 EXPORT_SYMBOL_IF_KUNIT(of_node_ktype);
 
+static bool of_node_name_taken(const struct kobject *kobj,
+			       const struct device_node *np, const char *name)
+{
+	struct kernfs_node *kn = sysfs_get_dirent(kobj->sd, name);
+
+	if (kn) {
+		sysfs_put(kn);
+		return true;
+	}
+	return np && of_node_find_property_exact(np, name);
+}
+
 /* how many names safe_name() tries after the original one */
 #define OF_SAFE_NAME_TRIES	16
 
 /* always return newly allocated name, caller must free after use */
-static const char *safe_name(const struct kobject *kobj, const char *orig_name)
+static const char *safe_name(const struct kobject *kobj,
+			     const struct device_node *np,
+			     const char *orig_name)
 {
 	const char *name = orig_name;
-	struct kernfs_node *kn;
 	int i = 0;
 
 	/* don't be a hero. After 16 tries give up */
-	while (i < OF_SAFE_NAME_TRIES && (kn = sysfs_get_dirent(kobj->sd, name))) {
-		sysfs_put(kn);
+	while (i < OF_SAFE_NAME_TRIES && of_node_name_taken(kobj, np, name)) {
 		if (name != orig_name)
 			kfree(name);
 		name = kasprintf(GFP_KERNEL, "%s#%i", orig_name, ++i);
@@ -73,73 +161,62 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 	return name;
 }
 
-int __of_add_property_sysfs(struct device_node *np, struct property *pp)
+static void of_node_property_changed(struct device_node *np,
+				     const struct property *prop)
 {
-	const char *name;
-	int rc;
-
-	/* Important: Don't leak passwords */
-	bool secure = strncmp(pp->name, "security-", 9) == 0;
-
 	if (!IS_ENABLED(CONFIG_SYSFS))
-		return 0;
-
-	if (!of_kset || !of_node_is_attached(np))
-		return 0;
-
-	name = safe_name(&np->kobj, pp->name);
-	if (!name)
-		return -ENOMEM;
+		return;
 
-	rc = sysfs_create_priv_bin_file(&np->kobj, name, secure ? 0400 : 0444,
-					secure ? 0 : pp->length, pp);
-	kfree(name);
-	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
-	return rc;
+	/* at early boot, bail here and defer setup to of_init() */
+	if (of_kset && of_node_is_attached(np))
+		sysfs_update_priv_bin_file(&np->kobj, prop->name);
 }
 
-void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *prop)
+int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 {
-	const char *name;
-	int i, rc;
+	struct kernfs_node *kn;
 
 	if (!IS_ENABLED(CONFIG_SYSFS))
-		return;
+		return 0;
+
+	if (!of_kset || !of_node_is_attached(np))
+		return 0;
 
-	/* The file has the name of the property, unless safe_name() renamed it */
-	rc = sysfs_remove_priv_bin_file(&np->kobj, prop->name, prop);
-	for (i = 1; rc && i <= OF_SAFE_NAME_TRIES; i++) {
-		/* The file must go, the caller may free the property */
-		name = kasprintf(GFP_KERNEL | __GFP_NOFAIL, "%s#%i", prop->name, i);
-		rc = sysfs_remove_priv_bin_file(&np->kobj, name, prop);
-		kfree(name);
+	kn = sysfs_get_dirent(np->kobj.sd, pp->name);
+	if (kn) {
+		if (kernfs_type(kn) == KERNFS_DIR)
+			pr_warn("Property %s of %pOF is hidden in sysfs by the node of that name\n",
+				pp->name, np);
+		sysfs_put(kn);
 	}
+
+	of_node_property_changed(np, pp);
+	return 0;
 }
 
 void __of_remove_property_sysfs(struct device_node *np, const struct property *prop)
 {
-	/* at early boot, bail here and defer setup to of_init() */
-	if (of_kset && of_node_is_attached(np))
-		__of_sysfs_remove_bin_file(np, prop);
+	of_node_property_changed(np, prop);
 }
 
 void __of_update_property_sysfs(struct device_node *np, struct property *newprop,
 		const struct property *oldprop)
 {
-	/* At early boot, bail out and defer setup to of_init() */
-	if (!of_kset || !of_node_is_attached(np))
+	if (!oldprop) {
+		__of_add_property_sysfs(np, newprop);
 		return;
+	}
 
-	if (oldprop)
-		__of_sysfs_remove_bin_file(np, oldprop);
-	__of_add_property_sysfs(np, newprop);
+	/* On SPARC the names may differ in case, which makes them two files */
+	if (strcmp(oldprop->name, newprop->name))
+		of_node_property_changed(np, oldprop);
+	of_node_property_changed(np, newprop);
 }
 
 int __of_attach_node_sysfs(struct device_node *np)
 {
 	const char *name;
 	struct kobject *parent;
-	struct property *pp;
 	int rc;
 
 	if (!IS_ENABLED(CONFIG_SYSFS) || !of_kset)
@@ -152,10 +229,11 @@ int __of_attach_node_sysfs(struct device_node *np)
 	np->kobj.kset = of_kset;
 	if (!np->parent) {
 		/* Nodes without parents are new top level trees */
-		name = safe_name(&of_kset->kobj, "base");
+		name = safe_name(&of_kset->kobj, NULL, "base");
 		parent = NULL;
 	} else {
-		name = safe_name(&np->parent->kobj, kbasename(np->full_name));
+		name = safe_name(&np->parent->kobj, np->parent,
+				 kbasename(np->full_name));
 		parent = &np->parent->kobj;
 	}
 	if (!name)
@@ -166,25 +244,17 @@ int __of_attach_node_sysfs(struct device_node *np)
 	if (rc)
 		return rc;
 
-	for_each_property_of_node(np, pp)
-		__of_add_property_sysfs(np, pp);
-
 	of_node_get(np);
 	return 0;
 }
 
 void __of_detach_node_sysfs(struct device_node *np)
 {
-	struct property *pp;
-
 	BUG_ON(!of_node_is_initialized(np));
 	if (!of_kset)
 		return;
 
-	/* only remove properties if on sysfs */
 	if (of_node_is_attached(np)) {
-		for_each_property_of_node(np, pp)
-			__of_sysfs_remove_bin_file(np, pp);
 		kobject_del(&np->kobj);
 		of_node_put(np);
 	}
diff --git a/drivers/of/of_private.h b/drivers/of/of_private.h
index 895f868b4..a690d522c 100644
--- a/drivers/of/of_private.h
+++ b/drivers/of/of_private.h
@@ -146,9 +146,6 @@ extern int __of_update_property(struct device_node *np,
 
 extern void __of_detach_node(struct device_node *np);
 
-extern void __of_sysfs_remove_bin_file(struct device_node *np,
-				       const struct property *prop);
-
 /* illegal phandle value (set when unresolved) */
 #define OF_PHANDLE_ILLEGAL	0xdeadbeef
 
-- 
2.47.3

