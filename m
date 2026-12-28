Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423134;
	b=kt9NbQAmkEZyrnErCAN81bmn/kyJ+8fKuPSYCd1dOHPUbLx+84Ok+O9y3v/e9ycGO+Br
	 sEzSOnXTlyQqWXQkGBbX3YrYyCtNvD2vuGEjS87o384t5WsOmqVaeOqi8XOkzAyi1hByB
	 O/tGJHcdTd9wcpGCCyPNLZ9FMWPvIjwzQaR7UXQ7qVcK+tS2RfhdsQq7p5D0cAgO+5Eyx
	 COEdQsfSaAHGAFQU/VwRNkn9oEQtcFRN2LBpcBJYH1rCiBDNPsKjKHiU4+6tLqwTNufJ9
	 EtHwEChT5Hhagk05aCWTC/4ktzBbV26IypfMLSdkc9EByfKB47p1rzLjJG2l7uO71ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ecdB4gCyqlKecVFtQqwH7undzxnHVE/IIR/Sms0EXQU=;
	b=tCOw5COD/Zy/vvXzkQ79UDumWVmbY7SKr1q+/dc/gXdE9B6wz5m2F3kZDls10LDNx9j3
	 9/xhYQfll90wS4t6pcCqtCauUM1fewH7w2KMmEwNhBbv0KioHUXBhWtxFG+GNf3iOOW7G
	 CizwGIYTpwmn48AP7VZ310/Y9a6hP7nmmo/FRieBJPJBnezBAMJe1nNrFSj5NyywQIqFB
	 8QpUPMIOHr8nUU42HWXpnBo4guexXn2d6/+M4HYP7CCLn9rU3ZaYP24JDyxZMDi16L5xR
	 HW+mUje7DWVQjUoKDQAP/tYUTQdEJOFJkrPbSjOQUJ+q4B+b7grMMc915+jz+V74DHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWvZJbyG;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FB9606A32A
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 01:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FB9606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWvZJbyG
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5604f82e240so68381781cf.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 17:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798423133; x=1799027933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecdB4gCyqlKecVFtQqwH7undzxnHVE/IIR/Sms0EXQU=;
        b=TWvZJbyGFkalDRgKW12xXJPHp0XsMSjZmNSVwKeESJHirMDchRPqZkG8uexP10k3dn
         nQ9HwoKj29HwcxTll6EWxSG0JGwSKUkAY2yw9t2iD9sqx1Y2bB6BYQThboP/I6NVF+NR
         ZGtydrrD+jnV5oUANqjZ+KZYa+m/fpkd4vqOPNrO6F4e0uRdtxQLtP3Upnu515Vfirvz
         1SVDUQqpkNQWi7v/Ig5LlDNh0/i3ufD+UfH7CvwVKn6R2FEzNk+YEK6ov/pqjOU2fG1x
         6q1oa2m5ZSg3g3wq8Gq/arcNERvel5Cx7NkOe87TL800XPN3TuHIJZmYhc325SH3lztR
         Kdrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798423133; x=1799027933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecdB4gCyqlKecVFtQqwH7undzxnHVE/IIR/Sms0EXQU=;
        b=a+bS/u57GXErRmJ+N0JdCYaZIOlh0O7LCH7HwgNAkH8lUTS3pO/O663mVKX9Tr0NpD
         jh2izzpobeQhFYxvdEIgx/NTq2tkEIr1Hj0uPfs6GeAsuTmyChxkxNQG42LFZ62dUVX5
         L2tgnVX26kqEjkfiS4Jgg+EbtaC4MSnWsYPDsm3+GVweg2nq5XS/+K4I4kexk0pj/DdS
         cnPHsJENhi23Kuo2aBfB23cRTNcniuVshty4GIkfahwNenID+UtIsjVds53bDutaTSYo
         mOKL3ZuegWpMpdGWCJu+ciFdNhZso3LZqb1VncgXoJ9AvCmtIOIpNLXuG4AD2M+Fqsw5
         yN8A==
X-Forwarded-Encrypted: i=1; AL+hErFp/yKjy2cWdcOJDpgIWgOCdlbVZvVT3wIKBWht2XeTKfrKHEjztdvIJ6DFf44+Jk927xR1BzMO5mu9@vger.kernel.org
X-Gm-Message-State: AB4q+uFPuOZju9AMqqe8h6IAKCCG9YlM+VI8dmmhN0D3xDJWb34Lmf4o
	OIRS1olZi3fMp7WdEWpjhb75UE1BPirsJBAB74g/0MfWsBqhQX6t2/l/
X-Gm-Gg: AZFdTZcB2v0l17ZFZikICRfsi0h+1sr64PTnV8eXg4kMD8R8CVd9gh7D3TW0KYl4Lod
	+t9afo40rBl3O6RiZmfRtPpwVN+RyXUrIMykOW7PAhJrdQ4yRy4eBa0rDJjgHwrTGKsUoHJeM7E
	oyN6ONnIlLcwmc1XsZni1uRtE0Kj4THI5XfojduV3pbilt/75dN5Y5e115Yc15r3zHU/nVmBKjD
	vYxPfia0Vkjc++nD8DKOGC/w+vasheeXYqwblvTZtNNx2Xh1ZNM1VZTuloNtXlY+aNpnXgfjHS3
	OXY8drnndJtfnTR+tvkPBN9iA6CV5K6bv/6o0xq6tL2/k+SR6lwjTN/xI7aFMDmVcxOvcX8Avpe
	q1fzQ8OqkViRgYAPyBaNOfr1idGvkvB5C7MZrMncc2kqXSA6YqzPTxuL9k4Cu5XK7oU2x1Zei6T
	DTu/p4KpVJOgrOwR458+Ku9cuFeOPHkW4BaOIY3amwJlNElB7Ay2JCGGcD3JXMbdaDQAR//q72U
	v/NC3eCn5DMwCj7/kY7ALAlZ3h8xZP4GPu2Zcu5ySfXmqVDOnBdQZPR1Wg/ax0sFSsqxbteShw0
	G3xqOX4c9nf8yg/fJgps/HB3bkl91o5NCyCysqRTCG36HiYi6qPy5jWOHKx15/0+WicTPKGLDwE
	suNB6s70LjentMas9Pelw4NRGJMty/0C8gjB+zdti1RPPHqTY8wo=
X-Received: by 2002:a05:622a:4c85:b0:560:8fd8:9375 with SMTP id d75a77b69052e-5608fd8a026mr295044911cf.41.1798423133271;
        Sun, 27 Dec 2026 17:58:53 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63cc22sm215812641cf.9.2026.12.27.17.58.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 17:58:52 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: sashiko-bot@kernel.org,
	Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: Re: [RFC PATCH 0/4] of: Create the sysfs files of properties on demand
Date: Sun, 27 Dec 2026 20:58:50 -0500
Message-ID: <20261228015850.64081-1-zhangfeionline@gmail.com>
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

Sashiko has commented on all four patches [1]. Most of it is right.
One answer for all of them, since some points come up for several
patches. What I changed will be in v2.

1. readdir calls populate() again for every getdents() and for every
   later listing (patches 1, 2, 3)

True. KERNFS_LAZY_DIR now means that the directory may lack files.
sysfs clears it when populate() has created all of them, and
kernfs_invalidate_lazy_dir() sets it again. A directory that has
been listed once is then listed, and looked up in, without the
callbacks and without the mutex. The biggest node of the tree of a
phone, __symbols__ with 1540 properties, on a kernel without debug
options:

              listing it again   lookup of a name that is not there
  mainline         116 us                  1.4 us
  this RFC         695 us                  4.7 us
  with that        126 us                  1.4 us

The first listing, which creates the files, takes 538 us, 198 us
without the series.

2. A concurrent readdir can see KERNFS_LAZY_DIR before kobj->sd
   (patches 1, 2, 4)

I could not trigger it, but nothing orders the two stores for a
reader that tests the flag without a lock. sysfs_create_dir_ns() now
sets the flag with the mutex held that the callbacks take.
sysfs_remove_dir() clears kobj->sd with WRITE_ONCE(), for the
READ_ONCE() in sysfs_create_lazy_priv_bin_file().

3. Lookup and readdir change the times of the directory, and
   kernfs_invalidate_lazy_dir() does not (patch 1)

True for a directory that has iattrs. The times now follow the files
of the owner and not their kernfs_nodes: kernfs_invalidate_lazy_dir()
updates them, and creating a file in a lazy directory does not. With
that mtime changes exactly when it does on mainline, for lookups,
listings and for properties that are added, updated and removed.

4. KCSAN and kn->flags (patch 1)

kernfs_lockdep() and kernfs_ns_enabled() read the flags without a
lock today, and __kernfs_remove() sets KERNFS_REMOVING with
WRITE_ONCE() on a node that is in use, so I think that this is not
new. I can mark the two readers if that is wanted.

5. A lookup miss takes a global mutex and walks the properties, and
   the mutex is held while kernfs_remove() waits (patches 2, 3)

With 1., only for a directory that may lack files: one that was not
listed since its last change, or that has a property hidden by a child
node. And a miss leaves a negative dentry. The wait in kernfs_remove()
is for readers of that one file, and kernfs holds the active reference
only around ->read(), which is a memcpy() here; it copies to user
space afterwards.

6. An update that only changes the case of the name on SPARC skips
   the warning about a hidden property (patch 3)

Right, it has to go through __of_add_property_sysfs().

7. The locking contract of the callbacks (patch 2)

Right: "needs no lock of its own" was wrong. The kernel-doc now says
that the callbacks must not take a lock that is held around
sysfs_update_priv_bin_file(), and that what they pass as priv must
stay valid until that has returned.

Tested again as described in the cover letter: the OF unittest, 55
million changes in 5 minutes against readers with KASAN, lockdep and
kmemleak, failslab, lookups racing with the addition of a property
(0 of 3000 miss), W=1 builds for arm64, powerpc and sparc64, sparse.
No reports.

[1] https://sashiko.dev/#/patchset/20261227145429.71634-1-zhangfeionline@gmail.com

Thanks,
Pengfei
