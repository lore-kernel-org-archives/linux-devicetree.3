Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561245;
	b=DRgDSC5OPWf57mTMucg58jRUMT7Sbn012/eoDciq4aggjmDKNL7rWGEq+td9T/LOCoD8
	 ZvAPrwrRDmWmUugxu51w9xVwtDMgrBYwQvsC59rOqcVG3CfGemO25ru9dc6vhRCG5QVHJ
	 XiNveWibcr6aJBogB6Ih35XpbqL9JST+63GusUs6MlQZRDVUMOq0TMgLyXscuwMhC6btg
	 Zp0Hh3USQQTBgAf4wNToW+nPXh6dKK/dQjooNIb9dds0uyP3CykdMf8/pRclSzCRhZnx0
	 QvgWT0nj64TAQbMhogeTlMvDk6WlP7sKE/CxFE1eTgmSXcOtMrI3vvgr0XMWNIpkllQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
	b=d3RzbUzC2xeGZK/q5XGWI5NB8SsRonhE7M6RO7MLsJ0SlMwZ13fLA3lTY/V01CjFqDOP
	 iSidY2kslRMwvV73mdT2Qd00we9B8xpGWXF7xwMMRxV+ZQCVBhASOdFvmS+5t2fXfeCyu
	 QHyGrDKWlEk1dnpNUnFEeA5BAKgF9HPu3jNZhFEgKDnDKDv9Kw6ZrebdarwusJx0WT9Fr
	 dyAlO8Wvh2XdXknpP7ya5oNo7I0x4CZQxRp6aYoDl31QkwBUfp/Vvi02+2nnnJOgRkQGR
	 +OtIBISf1rAFPC6GGO8v0STrvES1ImJ5f1Sjramfz6vCbTR7V7I56NuNQ+3yeO5bYMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WYZ0kjp+;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC84606A6A3
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 16:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC84606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WYZ0kjp+
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so52580625e9.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561243; x=1799166043; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
        b=WYZ0kjp+4Za/78bo6RrxTDltcWMTGPvilH7r856cO19TF64WAOkkYpJn+YKTlag7tz
         BLwZVpmw/jL9jkmgxAz47h8U9KFVRdLgzMugxRTVz1C57+4O/DbA0HLe2BbYqNw5DLty
         Y1R+gwBKvm8gl1bRjDVJuP5L1z8D/xSsaiUGY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561243; x=1799166043;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
        b=xWuqSw9Wn11ksOnW0MTqEbB3NM2BFOTRgvWRpjL0yj+Z73JNHiXlU7jxjax4O2d54g
         BH0Gh6Le12jEQwJaEmdQldjrgDZRHXEwqZjWNb7P2MZZiM/fuENj+lO2hR4hZPmi9x3R
         gvSFShtoE5UVVx9iqW50iYaHl4Grn2mR9Dposya7bnzAzTlRoh0a0h8h3W0IlnBAU1Ic
         5Qmm+lZrNGGaVvoCAcdlwbzUfF6tqH0JxmurxN6C7RLyoOQKZ4CWo1or7CRCEIb3L5kP
         F7Z15i5PiPDayHmzwLqd7CieBi38NoEOXw5YL9HmnxvjjjJxMiB3MIubMHzjz3XuJHOT
         GulA==
X-Forwarded-Encrypted: i=1; AL+hErHXHAoJC7caRQtv6R674s93/jvsERkUvimnoXhhMhY8WcbzNa5FSeBax2PgWOtdoTTnxbRjaVugkDhq@vger.kernel.org
X-Gm-Message-State: AB4q+uFMb/Qw9gny2weEm8v1yFAoMiIXhGA6VrNmkd5SK3nhz6eDs4Eh
	q2PWEPYdhf6uJVcOtScCuCH4kdOewb7/n6+Sk1nwKElo43viJwct3+uR5kqEZFFKLnA=
X-Gm-Gg: AZFdTZehqoOAoAemVU/+4bQyyK2HmCagi3BDM2CEjE3xRvLZowAvqXDzWxs/O42/yQh
	eyO/97jIgQPJYcjvSvkZYyuGj1+gRSYgCJXz/EOoD3SsRHtR4kvtbfqhDP5D3hKuNYer8oCV8p3
	7XvtXq3b4E8bytslR4P4IK4yl/tBQwgnK2Tilvq1cWcFCvqNosqif+h5j/CYHRwf6jt+tjk3prO
	a34NeCyo4zOUKe32fHSJo9QIxJQXm5Az2JU6Y7Lb12WpiPb3nqGl/BJ5n8JwYOBh43iUXmFjD+j
	6kefB4FhMP8P2G6BCCkzpXRD5BGc7TORHPVLtYdRNfVYdDF6d0gWPT6wOQC/esLeVbzzDcHcEQp
	Y43Ot8dyubHZYvzxJc58XGbQSdnlC/hDsYsF9vTjesYUBYdpQBVqdsDNYen8ZA/kUvcqdakAFuE
	1lBBWcI4QscwQWCwOe1cAUcuO8WO/d+J21qkCKOzM8UHPB6CN62c1V1kX7KbiDchbEj2fwHQ8AL
	yqTzP9RUiAcpd8+A2a9iVDnNwszJg/Busq/xLpWZGcFPsTxgWF7yNCBKNkgLcv6zd/ePn+1GQWa
	H8sYTGRMG9NDH9yUGpwD70n4yA6XNDnV1GtyYkY2NBXHoQQtil6MJ/+GKH1rT2Uqtq/N4cI8PDO
	XkjX/QoviVkipVOpchGmFBzjbbXWEqn87mx3E4RkuFaOz4r9IJnqA7onRHlN+I8G9sJDM8r6YVE
	BJdzTEKUh3Z6oWjaHjGeJN3r1/4J2crr4xqZ+ghgc42SWP4I9rsSn7cR709jtTWQs+Z/smlzuHh
	er8Pf+fg/85
X-Received: by 2002:a05:600c:1987:b0:4bd:ccad:aecb with SMTP id 5b1f17b1804b1-4bdcf8c7071mr398632295e9.12.1798561242584;
        Tue, 29 Dec 2026 08:20:42 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm257035445e9.3.2026.12.29.08.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:42 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:32 +0000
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
Subject: [PATCH v4 3/8] liveupdate: add sysfs counters for incoming sessions
 and files
Message-ID: <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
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

Our rollout also needs to stop if a file can't be retrieved, and we want
to track files that userspace never asks for.

Today the process that tries a retrieve sees its error, but a fleet
collector can't see that error or tell whether a session went
unclaimed.

Add counters for the incoming sessions and files to
/sys/kernel/liveupdate/incoming/, with a directory each for sessions and
files, so either can grow more attributes later:

    sessions/count
    files/count
    files/retrieved
    files/failed
    files/dropped

A collector can stop the rollout on files/failed > 0, and track files
that were dropped or are still held. The session owner already knows
which VM or service it belongs to, so there is no need to expose session
names.

sessions/count and files/count come from the metadata the previous
kernel handed over. They are counted once at boot, so a collector can
see what was handed over even if nothing ever opens /dev/liveupdate.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 25 +++++++-
 Documentation/userspace-api/liveupdate.rst    |  7 +++
 kernel/liveupdate/luo_file.c                  | 17 +++++-
 kernel/liveupdate/luo_internal.h              | 19 +++++-
 kernel/liveupdate/luo_session.c               |  8 +++
 kernel/liveupdate/luo_sysfs.c                 | 58 +++++++++++++++++++
 6 files changed, 130 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 1e01b9daebb0..63ad884ab34f 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -2,7 +2,7 @@ What:		/sys/kernel/liveupdate/incoming/
 Date:		Dec 2026
 Contact:	liveupdate@lists.linux.dev
 Description:
-		Incoming Live Update Orchestrator (LUO) state.
+		Incoming Live Update Orchestrator (LUO) state and counters.
 		Present when live update is enabled. Each attribute is read
 		independently.
 Users:		system monitoring
@@ -20,3 +20,26 @@ Description:	read only
 		- "failed": Deserialization failed. Opening /dev/liveupdate
 		  returns -EIO.
 Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/sessions/count
+What:		/sys/kernel/liveupdate/incoming/files/count
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of sessions and number of files handed over by the
+		previous kernel, respectively, as recorded in the incoming
+		session metadata.
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/files/retrieved
+What:		/sys/kernel/liveupdate/incoming/files/failed
+What:		/sys/kernel/liveupdate/incoming/files/dropped
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of successful retrieves, permanent retrieve failures,
+		and files discarded at session finish without a recorded
+		retrieve outcome, respectively. Each file is counted at most
+		once, when its retrieve outcome is recorded or at session
+		finish. Lookups of unknown tokens are not counted.
+Users:		system monitoring
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index cdd74627ab75..d9d7b5f9a39b 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -45,6 +45,13 @@ For details, see:
 - `sd_pid_notify_with_fds(3)
   <https://www.freedesktop.org/software/systemd/man/latest/sd_pid_notify_with_fds.html>`_
 
+Monitoring
+==========
+
+``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
+and file retrievals without opening ``/dev/liveupdate``.
+See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
+
 See Also
 ========
 
diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..5580b9295f88 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -110,6 +110,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/compiler.h>
 #include <linux/err.h>
@@ -545,6 +546,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
 	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
+/* Record the first retrieve result. A negative status is permanent. */
+static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
+{
+	luo_file->retrieve_status = status;
+	if (status > 0)
+		atomic_long_inc(&luo_incoming.files.retrieved);
+	else
+		atomic_long_inc(&luo_incoming.files.failed);
+}
+
 /**
  * luo_retrieve_file - Restores a preserved file from a file_set by its token.
  * @file_set: The file_set from which to retrieve the file.
@@ -613,7 +624,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 	err = luo_file->fh->ops->retrieve(&args);
 	if (err) {
 		/* Keep the error code for later use. */
-		luo_file->retrieve_status = err;
+		luo_file_set_retrieve_status(luo_file, err);
 		return err;
 	}
 
@@ -627,7 +638,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 			  luo_file->file, GFP_KERNEL));
 
 	*filep = luo_file->file;
-	luo_file->retrieve_status = 1;
+	luo_file_set_retrieve_status(luo_file, 1);
 
 	return 0;
 }
@@ -724,6 +735,8 @@ int luo_file_finish(struct luo_file_set *file_set)
 					   struct luo_file, list);
 
 		luo_file_finish_one(file_set, luo_file);
+		if (!luo_file->retrieve_status)
+			atomic_long_inc(&luo_incoming.files.dropped);
 
 		if (luo_file->file) {
 			xa_erase(&luo_preserved_files,
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 7022854febda..d25ea4be76b9 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -8,6 +8,7 @@
 #ifndef _LINUX_LUO_INTERNAL_H
 #define _LINUX_LUO_INTERNAL_H
 
+#include <linux/atomic.h>
 #include <linux/liveupdate.h>
 #include <linux/uaccess.h>
 #include <linux/kho/block.h>
@@ -92,11 +93,27 @@ enum luo_incoming_state {
 };
 
 /**
- * struct luo_incoming - Incoming session state
+ * struct luo_incoming - Incoming session state and counters
  * @state: Deserialization state.
+ * @sessions: Session counters.
+ * @sessions.count: Sessions handed over by the previous kernel.
+ * @files: File counters.
+ * @files.count: Files in those sessions.
+ * @files.retrieved: Files retrieved.
+ * @files.failed: Permanent retrieve failures.
+ * @files.dropped: Files discarded without a retrieve outcome.
  */
 struct luo_incoming {
 	enum luo_incoming_state state;
+	struct {
+		u64 count;
+	} sessions;
+	struct {
+		u64 count;
+		atomic_long_t retrieved;
+		atomic_long_t failed;
+		atomic_long_t dropped;
+	} files;
 };
 
 extern struct luo_incoming luo_incoming;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index d4e895cdbae9..fb4fcde1d951 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -537,6 +537,8 @@ void __init luo_session_setup_outgoing(u64 *sessions_pa)
 int __init luo_session_setup_incoming(u64 sessions_pa)
 {
 	struct luo_session_header *sh = &luo_session_global.incoming;
+	struct luo_session_ser *ser;
+	struct kho_block_set_it it;
 	int err;
 
 	if (!sessions_pa)
@@ -546,6 +548,12 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 	if (err)
 		return err;
 
+	kho_block_set_it_init(&it, &sh->block_set);
+	while ((ser = kho_block_set_it_read_entry(&it))) {
+		luo_incoming.sessions.count++;
+		luo_incoming.files.count += ser->file_set_ser.count;
+	}
+
 	sh->active = true;
 	luo_incoming.state = LUO_INCOMING_PENDING;
 	return 0;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index 87b423ac8c2b..ab3f0f84b49a 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <linux/atomic.h>
 #include <linux/errno.h>
 #include <linux/init.h>
 #include <linux/kobject.h>
@@ -31,8 +32,65 @@ static const struct attribute_group incoming_group = {
 	.attrs	= incoming_attrs,
 };
 
+static ssize_t sessions_count_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_incoming.sessions.count);
+}
+static struct kobj_attribute sessions_count_attr =
+	__ATTR(count, 0444, sessions_count_show, NULL);
+
+static struct attribute *incoming_sessions_attrs[] = {
+	&sessions_count_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_sessions_group = {
+	.name	= "sessions",
+	.attrs	= incoming_sessions_attrs,
+};
+
+static ssize_t files_count_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_incoming.files.count);
+}
+static struct kobj_attribute files_count_attr =
+	__ATTR(count, 0444, files_count_show, NULL);
+
+#define LUO_INCOMING_FILES_COUNTER(_name)				\
+static ssize_t files_##_name##_show(struct kobject *kobj,		\
+				    struct kobj_attribute *attr,	\
+				    char *buf)				\
+{									\
+	long val = atomic_long_read(&luo_incoming.files._name);		\
+									\
+	return sysfs_emit(buf, "%ld\n", val);				\
+}									\
+static struct kobj_attribute files_##_name##_attr =			\
+	__ATTR(_name, 0444, files_##_name##_show, NULL)
+
+LUO_INCOMING_FILES_COUNTER(retrieved);
+LUO_INCOMING_FILES_COUNTER(failed);
+LUO_INCOMING_FILES_COUNTER(dropped);
+
+static struct attribute *incoming_files_attrs[] = {
+	&files_count_attr.attr,
+	&files_retrieved_attr.attr,
+	&files_failed_attr.attr,
+	&files_dropped_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_files_group = {
+	.name	= "files",
+	.attrs	= incoming_files_attrs,
+};
+
 static const struct attribute_group *incoming_groups[] = {
 	&incoming_group,
+	&incoming_sessions_group,
+	&incoming_files_group,
 	NULL
 };
 
-- 
2.98.0

