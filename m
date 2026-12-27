Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383273;
	b=bPtsBY9vIxzwccHTTfG1JtaOe9Tnd6f3rgKqznV3PMpY3FbM80HZ7xbArbAP+cWLGCkk
	 iY2eSY47XyfA/vaxZYZSWXAbNp2+HqmiZdzZCP/YcYCSCIqefza/rF5nJ4ODzmDnhxZK4
	 CzDz7TV6mYIeNDtLbTEyqAVFAycYuJ8716GPClrcNUq+fKc4XHp+uu3V9ZCVqxWeDogpg
	 ZOGjrhTGT1lgKnJTF5QpOG3x4hRsPDHDxDLl0Gq3xJ2MpUkZwhp0VLXQnxhLF9TIX0vm7
	 m0vzVkCZYjifM/ekUMXuZTgoz8sEfQQhR1jLjbFUjmCb9sjco66v9Ab87uRaITbEcCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B79TT4ra4RGI5cL8ELuHdK0mjppCc+BlQZtdwp1ZiYU=;
	b=EqLkNV1UYx4zSUieSSUKxzZmP6gHFIoZwcwjGm6ealHsYOYkVjCzeRgrT/oGPykafqcf
	 QZKhOFoqSjhOgDG4uR5aJIG+RX81lmV6Jnc4TZ/0yXgclBNrd2KI6yzLXchoaGjeLl7kE
	 taQ47bvB13CjCeRaMtXMLyjK5llYfpizpAQPcSc+4ODlixkaENX8dNs9lsk1nS/XdE1Hq
	 FqtCRHIj3fm6XQbiIgIwDH9vqgJSVoqitc02TCaLC1E79E8PrAJtzGhC0gmdChBvlOtnH
	 8Ncc3Ot7UmQ2928pPaH3XiWyn4W0TxVt23vG5KLMVgEuOi2HXuDS7neiigJNSmJZ5lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxTD2p0t;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E11606A31F
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxTD2p0t
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-95460a4e78cso570568885a.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383271; x=1798988071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B79TT4ra4RGI5cL8ELuHdK0mjppCc+BlQZtdwp1ZiYU=;
        b=qxTD2p0trmzj+LKbNWe6kyEMj9zyXV/8wF/09ArZjaUanYhjkrF7UHDc9XGA/w4tG5
         l//wXSTeL5F+kHoRncQ8cq0M9GnAv790WIep03298QuHbIocfdRUQp8OhQzjrC9feZBe
         w56uxIALmk3zSTF/CmNKbCfuU1JZ/0pb0hFMvQGPhxTZmz6ONtMR1ZD4VwWKolkYDY7L
         CT/OucWcmvqMfjEBI6Sat4oC4KzR2S0jIzy2DQqfdMtSTLgN2HutFqvRXB5FVmTvhaI5
         +1GhISShLkLMKJUYqKE/CALOvEP4CdKii/HWT7Yb+C9m6m9kDHpAk8rl0nFma1nnVKjI
         wN8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383271; x=1798988071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B79TT4ra4RGI5cL8ELuHdK0mjppCc+BlQZtdwp1ZiYU=;
        b=Epb5anvu/oVEd6saq5SoFst0z28CynoYxuG2PEI3UI9TO97Xo7CeDcMi16tdZaO3sb
         J/n7/D4DSmPItCdTG6NR5YOEvLmCxJISiV71ZITrKwTm6TXjzjPRW6wC46pN6EEIkMlJ
         /VY67eMWcFZW4ffaMki5u69KtFL5N6TH3s+MMXqaS4ictkuHsa1BiIgLDntRHimukAbC
         57Q39veFRZkcelM5xpdkpT2ig2ge4ANQ24lWm1ZyYyf3X7GPNzyiWeQQiUBVgzQv48ec
         +MBqCH07ywVH9yhHAls8QhYsVrxs/21NM2SkWBKaMBxm8tkX2E2nZ1bvN50TVQrlT9/8
         DThA==
X-Forwarded-Encrypted: i=1; AL+hErFcnVgurEXjxAvbSSPgT79iaB9tStjNcciTJ2sYbAjVyEMwafqyqq5Ut/euMez9FWinRHuekbY8LfLo@vger.kernel.org
X-Gm-Message-State: AB4q+uF1cJYx7X1UtdcEh2HroDKnSJwFTHp9JAon8Gf4saVnTvzYVLO0
	Qng5KmDj+io34zEW7zJh1MeqRITlDMKH9u8mZ3W2Tx/tQqbjW0k6OYJk
X-Gm-Gg: AZFdTZfYq+abRPzUrvGcjT+RHCpg1bzJ+UsY11LVAJvjeAVhw7ysmjpjp5/BWy4wsUc
	TJRt5w7YXNspzkilQEWMgErlxkBGzjNYxpC+uuqHEAbKCtrL1OVIt64xQ8B8kqt+sq/bql2B9VL
	uiac7dc4Dk5AnOmUzQ/gCku6pJ5A8Dij3vfEwiWXop8/ypRuZ2esviZkU3dgTNsQwY3YSEunO9W
	EcmZvJOezXcG2rgWAxHAulLQgxpQupTfkhud3b81NTgJxGj7nt6sZyvuMlJlu7ejIiQ1GC7imVR
	wgh4L+xYs1Z80ULgXmxtk9cH+hHh/o9ODtsEaaJT147J2cSeYn1lhMfax32oDOdok8b+1qxqZC2
	j5IyLNPFhktuq59vBw0lloxlcud6o2sfG1WSbdb2JfNqhySYjVABQVbyjRwh4fHz5JQ34fKpNTL
	NAqul8PODA5nHxPB9nzjd+7xUUbEXp+akg5Mp98GdRWUwQS0EKBbIdCM4S8CjJfQJyrGxSuZdvI
	7UUoPRBMC/Vd2ugsWP9vUkQIksE0TmXb5ldkqbgJAZYShIhJxMDMOWIaOWMset3HpPbwIIkeCXo
	nsALDNwDHhwjs+0NZsoeYJne0dn56fAFGwSv9wi78gpgEPpBUFR0znUPjtZUeFVSr8DCSNQZ7ZL
	YG2VMTRKP46o603r2b9C04mxkpwp5X8Ddgl42MsIwhhJF1gSKfH8=
X-Received: by 2002:a05:620a:2990:b0:95c:5f1f:88b4 with SMTP id af79cd13be357-95c5f1f89aemr1370033385a.76.1798383271305;
        Sun, 27 Dec 2026 06:54:31 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:30 -0800 (PST)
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
Subject: [RFC PATCH 0/4] of: Create the sysfs files of properties on demand
Date: Sun, 27 Dec 2026 09:54:25 -0500
Message-ID: <20261227145429.71634-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This is an RFC: it adds an interface to kernfs and one to sysfs, and I
would like to know whether the direction is acceptable before going
further with it.

Every file in sysfs has a kernfs_node from the moment it is created,
used or not: 136 bytes, its name and its slot in the IDR. Most files
are never used. For the devicetree it is nearly all of them: after
booting Debian 13 with the tree of a phone, none of the 17659 files of
properties had been looked up, and only the directory of the root
node, with 7 of them, had been listed.

This series creates the files of devicetree properties when they are
looked up or when their directory is listed:

Patch 1: kernfs gets lazy directories, whose owner is asked on lookup
and before readdir to create what is missing.
Patch 2: sysfs offers that for private binary files.
Patch 3: the devicetree uses it.
Patch 4: removes the non-lazy variant, which has no user left.

It is on top of "of: Drop the bin_attribute from struct property" [1],
which is on top of "of: Fixes for the sysfs side of the devicetree" [2].
Patch 4 removes the non-lazy functions that [1] adds. They are kept
separate so that [1] can be merged on its own.

[1] https://lore.kernel.org/r/20261227145312.71222-1-zhangfeionline@gmail.com
[2] https://lore.kernel.org/r/20261227145155.70808-1-zhangfeionline@gmail.com

Memory saved, this series together with the one below it, measured as
described there, plus the pages of kernfs_node_cache and
radix_tree_node:

  devicetree                         nodes  properties   below    with this
  OnePlus, SM8850                     5732       38111  3492 KiB   9732 KiB
  Samsung Galaxy S23 Ultra (SM8550)   5340       32538  2912 KiB   8168 KiB
  OnePlus, SM8750                     4101       19823  1708 KiB   4852 KiB
  OnePlus 12R (SM8550)                3591       17351  1488 KiB   4200 KiB
  Google Pixel 9 (Tensor G4)          2320       16891  1460 KiB   4176 KiB
  Google Pixel 8 Pro (Tensor G3)      2255       16341  1408 KiB   3952 KiB

What I would like comments on:

- Files that were created are not removed again when they are no longer
  used. A system on which something walks all of
  /sys/firmware/devicetree ends up where it is today. As far as its
  sources tell, Android does not: the recursive restorecon of /sys in
  ueventd skips directories without an entry in file_contexts.

- sysfs serializes the callbacks and the reports of changes with one
  global mutex, which is held over GFP_KERNEL allocations. That is
  enough for the devicetree. It would not do for attribute groups, of
  which the test system looked up 109 of 10208 files after boot, and
  which are the bigger gain if this direction is right.

- One change that user space can see: a property that is added at run
  time to a node which has a child node of the same name used to get
  the file "name#1" and has no file now; a message says so. dtc warns
  about such trees (node_name_vs_property_name). Details in patch 3.

- SELinux: when a directory is given a label of its own, the files
  that are created in it afterwards take their label from it, as new
  kernfs_nodes do. So if only the directory of a node is relabelled,
  its property files that were not used before follow it, where they
  kept their label so far. If that matters, kernfs could create the
  files of a lazy directory before it sets a security label on it. The
  files are created with kernel credentials so that the label does not
  depend on who looks first. With the Debian policy, in permissive
  mode, the labels in the tree of a phone are otherwise the same with
  and without the series. Other policies were not tested.

Tested on arm64 under QEMU, with KASAN, lockdep, DEBUG_ATOMIC_SLEEP and
kmemleak where it applies:
- each patch builds without warnings (W=1) for arm64, powerpc and
  sparc64; checkpatch --strict; sparse; the OF unittest passes
- names, modes, sizes and contents of the 17659 files of a phone tree
  are the same as without the series
- a test module (not part of this) changing a node in a loop while
  readers list and read it: 61 million changes in 5 minutes, no reports
- lookups racing with the addition of a property, 3000 rounds: the
  file is always found. Listings racing with updates: 0 and 1 of 20000
  listings in two runs miss the property that is being updated, against
  3000 without the series.
- failslab: every allocation in turn failed (fail-nth) in open, stat,
  read and getdents of files that did not exist yet, and while
  properties and nodes are changed; then 10 % of all allocations of
  readers at random. Only -ENOMEM comes back, the next try works, no
  leak, and afterwards the tree in sysfs is complete.

Pengfei Zhang (4):
  kernfs: add lazy directories
  sysfs: add lazy private binary files
  of: Create the sysfs files of properties on demand
  sysfs: remove the non-lazy private binary files

 drivers/of/kobj.c           | 178 +++++++++++++++++++++++++-----------
 drivers/of/of_private.h     |   3 -
 fs/kernfs/dir.c             |  89 +++++++++++++++++-
 fs/kernfs/kernfs-internal.h |   6 --
 fs/sysfs/dir.c              |   2 +
 fs/sysfs/file.c             | 119 ++++++++++++++++--------
 fs/sysfs/mount.c            |   3 +-
 fs/sysfs/sysfs.h            |   2 +
 include/linux/kernfs.h      |  10 ++
 include/linux/sysfs.h       |  38 +++++---
 10 files changed, 336 insertions(+), 114 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: 9874e45f9ce0114c0d8247f52a99c5dbdb77b9e7
prerequisite-patch-id: c51fe04776d0f37bfc12ceeca43ce6da52b6748b
prerequisite-patch-id: cfc2630693833d1c794d9b07cd2a4eb389faa89d
prerequisite-patch-id: 5df4a3b5026a9cb9e14cd940b9443a8ab5a54f43
prerequisite-patch-id: 9429236fad3685406fdf44346f74bf1e76dc91c8
prerequisite-patch-id: 90d3d333ac77dfa5a71e9f1a81da72031d7ba2cb
prerequisite-patch-id: 4b28c2a2d35edd96bebf1411a8a939f3068d41ab
prerequisite-patch-id: 8b229de3313095592e6c4e16527b27f5002fdfb2
-- 
2.47.3

