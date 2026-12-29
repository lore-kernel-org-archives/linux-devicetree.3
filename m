Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561239;
	b=cgzQqs42d2AYUxgPAvRufXuk3tuqZNLqZvLAg3JraW+zn3UrNno2gOm7iejZglQtuWqb
	 Xp+iu7McfI8uWcw66/mGpzDdhLkqv+Xp8DVGDkQZXh8wZNlFLeG4nxSJyJ2n03LJihQqn
	 5H+vhUd5da+EZP4eVxis2EVYe9x3XkTxaG5IRuggAcQ+vZ65XZNsCN/IcXPyy9tRzE/a6
	 l5R41+o/GqbdNYfy2OTchNer4blxSntAjkRpbPtWqAiOcLcyWdIl1NxwKtu0ftIATfg8j
	 kY21N9ulx3v3kqk7afa1jtiEvCYhdJw29JpMAakvy/p892kCatdsoGabZwj/V0pkOJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ynRjpJM/Zal9d0aQtHbMTqThF0qSBEEb5ZrS7jJBiFM=;
	b=yPLHiELAb8MlgC6IpmkaVu+LUTWcq459brxrvFyUTt4An092J5rVQFrBQA/aDt4u315j
	 rzWDFUHbqNcMdmcr8qqrijrtd3oTYdyux6RFwQiecYImLuPQgVIjrgOEVR3hhNHaKE4mS
	 QuPIecUNIPzw9y/jkdB/F4xhjjfuBDDfatzHSBl7mGxJ/yv9jfFWj7F6ol/uYk9a6aFXl
	 0ntw/hbXzmMIzLH1EYVvfwY0sN3ZaD3/VBUlKDGZExtPc3OZx+OkSP4CCtC/8LuKQtd4B
	 q05mEp/Wiu7G3w93WSQY02u7qQpdpbTlw2/TTxuzGNg2zxTD6HPBJbfd30duEuFamlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=r8mOOewP;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82927606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 16:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82927606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=r8mOOewP
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3877846f8f.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561237; x=1799166037; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ynRjpJM/Zal9d0aQtHbMTqThF0qSBEEb5ZrS7jJBiFM=;
        b=r8mOOewPyh0s+AFFvDpepjf/jjsDlyv9OGbNHcZq0BJ0NgNEk/NqwVZn5sufSYkqt6
         mDt2BmaBvLAh9uTis0R1Z6FkSq+7V35c/EpmdNaylkylVw2pU8XU+HSu5f+tUT5qDSx8
         dQqKGm2ZI4TTLkhnEbcjXqYkrTPVLZa+Evb+g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561237; x=1799166037;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynRjpJM/Zal9d0aQtHbMTqThF0qSBEEb5ZrS7jJBiFM=;
        b=V1lGgTS6tfBG3HusszbUY5ZCLwEdNnvuxkZ5utfBaQHKDWI5S5bCVwC6/OR50WmdqJ
         2kHUHb6t24OS+mT4hY66xbDZ4g3gNwODR21Ycw/A1ZYv3G1HykXi30wwcIo1d80Ez9I0
         B9Mp6D4lvHdlcwT0B/FIBmEVROxIAQ/ESKJC7rV0czshxtJqDuZ59KKEMWEfyEJ9o1Zr
         4bSOQ7t6W3aVlUwnoRNE9DAi+0RkMzNK4IjKbAOul7lhdnHOZ+XH7cbr7iXv5pJDrZR1
         eD8Ilfs/kXG5vheC7v5s8dbBaSFg7Iv9PZ7P/V8RFwPmUcCl8Rjf6ZeJcmPDnKHrtEvv
         k+uQ==
X-Forwarded-Encrypted: i=1; AL+hErFcRLKki70pza4wF4pWOqlAy27Wkhtec+eXDeVYUzMqMuSLbs8XHVaS4OvdNd/+LPubUsTCEsFJtBPm@vger.kernel.org
X-Gm-Message-State: AB4q+uF/TP0nfMPgsl38eaSvpUHR2EsM7yjFnFrHl8bvlWqvr7hUUlKQ
	5AVGW7l7ErB9Keuj1sMfJlSAMJ6yNOxFAJL5dC/9ot77GV8cYpHLxcz2k7+3t1od6Sw=
X-Gm-Gg: AZFdTZfcapQvd/vKifLVGfRkV/8sU5gGhAAjJQbsYywKVY+jI5b9mtQm955R5Rp+FI2
	nmUlYVly9axo5VgX150xKVGJO827RqDQkKXhuejI3nXJIqSU3w3t9gkAfGPh+o2dnyqhHPZxXne
	mGTotBn+x3xuoeQyy5Su2d8166CGHFjdQ90GmL1xCTvEsN/YKaTI/+gTenV9J/C1DEvhdEWMlU4
	4WZ/LsFEJ4JyyVsCZoJ6TBdj8yCrS/OZ9ayHvXbx9CSuJxrg4xSuNmr0wNocB6SXjBLN+nB/5hF
	EbmXwZwZ6LniFDmMHdSxv05t2bceq5hvWxna6RZ6kobBb6ep7XrguCd1dgNvL3cPou8Bw3XY+NK
	2MRlIlb+FSDjzL46OPhlgQnx9SagrEVxQjuRVODheZRmgg4thw1wPEs3WRp1druZv9u1VRR4PjG
	HOhHjU1J5s6F7Iqu45i1FsuIKg+OAtLoK3xlWRbwCJCqs1Mb/A1e9xhJQRUgkYuvMck7KdnwA9Z
	q1GCrfNNjER6lxVg/8QlWv8WmeWaCc/ZXR/clJ53FO6YPd86lmFMlLxBAiFX4txp7xXDyuiemfs
	rsDTYM0kTPplx/Fd/+af87Y8sIa9OHyWvHPky6V3lgR9rVZz5ic8ZmJNpNwty29IS4UPpaoUhzO
	JZFLmngZGLqvk0HqORDztcctnIWZ9ewAGXFXW0dB54fgfUGcC+LfkelDZ+k6absiEGK8wgo3tVL
	ApD79Vl1Q9jzezdKKQE229djlqw4PjZEgZkoZHYH0sdzsTlhcM4oL8dKk65ca4gANt1piLglTLG
	jeX0bj6Tpbg
X-Received: by 2002:a05:6000:25ca:b0:4f1:5493:5cdd with SMTP id ffacd0b85a97d-4f154936057mr22269994f8f.37.1798561236894;
        Tue, 29 Dec 2026 08:20:36 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm45703030f8f.15.2026.12.29.08.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:36 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:26 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

At Meta, we want to use live update to upgrade hypervisors in place and
preserve service fd stores across systemctl kexec. Our kernel rollout
stops automatically when host health checks fail, and it needs to stop
if the new kernel can't give back state that a VMM or service handed
over.

Today only the process that opens /dev/liveupdate learns whether the
incoming sessions could be deserialised. Opening /dev/liveupdate to
check would itself trigger deserialisation on the first open and can get
in the way of the real restorer because the device is exclusive-open.
The collector polls procfs and sysfs, so it needs a result it can read
after the event.

Expose the incoming deserialisation state as
/sys/kernel/liveupdate/incoming/state, so a collector can stop the
rollout on state=failed.

LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
an attribute group, so that the next patch can add directories below it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 22 +++++++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/Makefile                    |  2 +
 kernel/liveupdate/luo_core.c                  | 11 +++-
 kernel/liveupdate/luo_internal.h              | 30 +++++++++
 kernel/liveupdate/luo_session.c               |  3 +
 kernel/liveupdate/luo_sysfs.c                 | 65 +++++++++++++++++++
 7 files changed, 132 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/luo_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
new file mode 100644
index 000000000000..1e01b9daebb0
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -0,0 +1,22 @@
+What:		/sys/kernel/liveupdate/incoming/
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:
+		Incoming Live Update Orchestrator (LUO) state.
+		Present when live update is enabled. Each attribute is read
+		independently.
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of incoming LUO sessions:
+
+		- "none": No sessions were handed over.
+		- "pending": Deserialization has not finished. It starts on
+		  the first open of /dev/liveupdate.
+		- "deserialized": The sessions can be retrieved.
+		- "failed": Deserialization failed. Opening /dev/liveupdate
+		  returns -EIO.
+Users:		system monitoring
diff --git a/MAINTAINERS b/MAINTAINERS
index bbd8d7748bd7..875e1f32d5e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15546,6 +15546,7 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-liveupdate
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
 F:	Documentation/userspace-api/liveupdate.rst
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index b73e19587f7f..9e339f70cdcc 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -14,4 +14,6 @@ luo-y :=								\
 		luo_flb.o						\
 		luo_session.o
 
+luo-$(CONFIG_SYSFS)			+= luo_sysfs.o
+
 obj-$(CONFIG_LIVEUPDATE)		+= luo.o
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..27289ad969d2 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -75,6 +75,8 @@ static struct {
  */
 DECLARE_RWSEM(luo_register_rwlock);
 
+struct luo_incoming luo_incoming;
+
 static int __init early_liveupdate_param(char *buf)
 {
 	return kstrtobool(buf, &luo_global.enabled);
@@ -198,10 +200,15 @@ static int __init luo_late_startup(void)
 		return 0;
 
 	err = luo_state_setup();
-	if (err)
+	if (err) {
 		luo_global.enabled = false;
+		return err;
+	}
 
-	return err;
+	if (luo_sysfs_init())
+		pr_warn("failed to create /sys/kernel/liveupdate\n");
+
+	return 0;
 }
 late_initcall(luo_late_startup);
 
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 6c034be2d390..7022854febda 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -77,6 +77,30 @@ struct luo_session {
 
 extern struct rw_semaphore luo_register_rwlock;
 
+/**
+ * enum luo_incoming_state - Deserialization state of incoming sessions
+ * @LUO_INCOMING_NONE: No incoming sessions.
+ * @LUO_INCOMING_PENDING: Deserialization has not finished.
+ * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
+ * @LUO_INCOMING_FAILED: Deserialization failed.
+ */
+enum luo_incoming_state {
+	LUO_INCOMING_NONE,
+	LUO_INCOMING_PENDING,
+	LUO_INCOMING_DESERIALIZED,
+	LUO_INCOMING_FAILED,
+};
+
+/**
+ * struct luo_incoming - Incoming session state
+ * @state: Deserialization state.
+ */
+struct luo_incoming {
+	enum luo_incoming_state state;
+};
+
+extern struct luo_incoming luo_incoming;
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
@@ -123,6 +147,12 @@ int __init luo_flb_setup_outgoing(u64 *flbs_pa);
 void __init luo_flb_setup_incoming(u64 flbs_pa);
 void luo_flb_serialize(void);
 
+#ifdef CONFIG_SYSFS
+int luo_sysfs_init(void);
+#else
+static inline int luo_sysfs_init(void) { return 0; }
+#endif
+
 #ifdef CONFIG_LIVEUPDATE_TEST
 void liveupdate_test_register(struct liveupdate_file_handler *fh);
 #else
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..d4e895cdbae9 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 		return err;
 
 	sh->active = true;
+	luo_incoming.state = LUO_INCOMING_PENDING;
 	return 0;
 }
 
@@ -624,12 +625,14 @@ int luo_session_deserialize(void)
 	}
 
 	kho_block_set_destroy(&sh->block_set);
+	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_DESERIALIZED);
 
 	return 0;
 
 save_err:
 	kho_block_set_destroy(&sh->block_set);
 	saved_err = err;
+	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_FAILED);
 	return err;
 }
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
new file mode 100644
index 000000000000..87b423ac8c2b
--- /dev/null
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -0,0 +1,65 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/sysfs.h>
+#include "luo_internal.h"
+
+static const char * const luo_incoming_state_names[] = {
+	[LUO_INCOMING_NONE]		= "none",
+	[LUO_INCOMING_PENDING]		= "pending",
+	[LUO_INCOMING_DESERIALIZED]	= "deserialized",
+	[LUO_INCOMING_FAILED]		= "failed",
+};
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	enum luo_incoming_state state = READ_ONCE(luo_incoming.state);
+
+	return sysfs_emit(buf, "%s\n", luo_incoming_state_names[state]);
+}
+static struct kobj_attribute state_attr = __ATTR_RO(state);
+
+static struct attribute *incoming_attrs[] = {
+	&state_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_group = {
+	.attrs	= incoming_attrs,
+};
+
+static const struct attribute_group *incoming_groups[] = {
+	&incoming_group,
+	NULL
+};
+
+int __init luo_sysfs_init(void)
+{
+	struct kobject *luo_kobj, *incoming_kobj;
+	int err;
+
+	luo_kobj = kobject_create_and_add("liveupdate", kernel_kobj);
+	if (!luo_kobj)
+		return -ENOMEM;
+
+	incoming_kobj = kobject_create_and_add("incoming", luo_kobj);
+	if (!incoming_kobj) {
+		err = -ENOMEM;
+		goto err_put_luo;
+	}
+
+	err = sysfs_create_groups(incoming_kobj, incoming_groups);
+	if (err)
+		goto err_put_incoming;
+
+	return 0;
+
+err_put_incoming:
+	kobject_put(incoming_kobj);
+err_put_luo:
+	kobject_put(luo_kobj);
+	return err;
+}
-- 
2.98.0

