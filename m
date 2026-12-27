Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383118;
	b=X+bnvOfc+ZqmPb+KN9xCHQEUAhUtRsh/SDrG9MaRSa6g/oo2Sx/rZujGBr+sqiBQOjP3
	 myPBYxARRUlxM60b0ZcoSHq7TTVy/RARhYfNETxNrxVXK3V2cKvrNB3kSWC+riG/OBtvE
	 kw3V2ALONz8ohXBeHKl5jd9XV7ymKe/xMELhIC6eiizbhG0lXtzUG/b7m0fwFSuJIxvX9
	 bu+v8v6YYj0SQnMPHafEvNx2U/gVyJgn9rPSXS8AGc8DeigDHhQ/+5hcZESg/xMxSaQ3P
	 syTVn7IIfX3RdCinuHgEAvpDE8PosFdeX5u+D/U2EIff/8FMYNl58xPZPQnc7wkEcug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dr5Jx8b/GtnrvcuHsog1eXwNHUumPzQFGbMMG1/f/p8=;
	b=QqQyYTxWxfnT/bD8a9UMd+G6ZPleo/NOVeOp4NfuaJ0OJZo5pIoYHLM6GQAoy29qx0ML
	 ctRCsOEd07WN4RF66MnHY6tjnIqjq3AShIfb8+gAyj+hmaz1MiLNdnaeBm8fDoyO9A6vq
	 96H6G2I9czFDp55f6q06OfPxracO41Zk6y75onVlfolkcbbYdBQxaESY6Fv65Kcc06e0U
	 JX0Pg4kz2d7ArSeUpfEUpERh9aBi2YR1d09Xe+pi7KG4/dIX55Nf1R3z3I4JEta679/vB
	 tb8ofHMGoY/6TaJuwbfgKxRQ3nYmUBZJZOpGCGphNi30puigDDmyLt2i8z6vH8o2gew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOG+Qi6M;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C72A606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 14:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C72A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOG+Qi6M
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92683777baeso2390456d6.2
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 06:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383117; x=1798987917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dr5Jx8b/GtnrvcuHsog1eXwNHUumPzQFGbMMG1/f/p8=;
        b=hOG+Qi6Mh7Xhc54DeBNipPP18gKvX4CzHvDhQ28movT6ObXbAlV/U2rgXe/IkT1zul
         DmTNTPEu9YWxnk0kCyOlSJgyu95fFXD7j/ZZ+oTHp8/UOpBWdVfKJ90c9h2qwn8HdnvM
         fh7YDubgxEn8tQ74+fmpR6A8glaP8GfBe6d7pwWbSUZJdx9qANFH3vxEjXdkTm7/3C7Z
         h6y1PSBDQDwk8Km8CzNJkHij/th3a1ZNMfeaFPwC6A1LsF2nkj2pxj51UyBHK+JZ2rgz
         4Muk4AB9kYKBdsBGFO888vl5e63BLuat/Ob0jJsccNHgWAZUrOJ8GQRMzFyIXU0hnMd4
         qL3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383117; x=1798987917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dr5Jx8b/GtnrvcuHsog1eXwNHUumPzQFGbMMG1/f/p8=;
        b=0oD3VzaEdIWwzbGvVDbpBtap5m5h3ubUr9h6pfrFcZeMIobRJjiKwFvyvMY8m9cP7f
         Pw+pKoad7YjOfDc35JQOvBEMW7x9jCcgkjzCJHbv91tdYrBHeGXdeNZxKTHh7uE9/HT2
         luZgffEf8h1Y37St4vE0UJ3E73rA+E1mRFI4eUj+a6d7fSCOgoF3Oe9Ve1TX0dg3Tl+J
         dwgnXvSJNqY6Bv8Fv0Tj2RgLwybuSk48P80PyJBeYv/U4GVGX3eShKzbUsUBBhDWFvc+
         paoV93zpgI2aGRkoBYVwV1yB/0ZWHD+LAHAHrH9fQHGOhuvkZLyD60V829Gob6TjLc+Q
         Misw==
X-Gm-Message-State: AB4q+uHoKnIjJdP9yW8sAvwVZV1pQ5g44CT5GwVk6gAHXcCHVjYXEkd7
	1xxeqYW7nLCgrwYMST8p+LrHCi9zAxH4ObmXNsahsXxwnI8TCmNzBTxKhc79wnMgqyUFzg==
X-Gm-Gg: AZFdTZe34iP2ED3GQBpqju/Ydnj7RVwZtUoZsOXVCoId8KxnpoNJOJ1eWZhsKWVp+z1
	4tiMKUdEGXZRdzkxqnOj8Sz9QBAbn+ZvS9+5BaWpn7nqnpWHOiuUDI8nK20+bxjZnelNP78W/0g
	9A6vzp2MwVP7uLQaTk9brOz4RSolB/QP++7jf8s/wM22QM7lAsPP+rkBz7H3VE8iPbrjFYEVqj9
	ylEPO/UjLS5/ctKZ1+jKtUsyKlm2RsJAei+uckWqa8iMm6FzG9nKmP6uhFPOa3PveZQgcAcJ3TZ
	2StMMmbEB7XdYB2QM1kA5ad8bY4EiKa3/VBY+vqzOChOZA6wa//QlMptJa+/mRbY3CB6XfN3ENb
	VMnZOxz5uf6nxVSxIII6F8H3xLbbFdcrJlH4ueOTkH9NDCk/QoY3pC9O8UvP3+HUQ2/oYeIleQU
	UB4djknnVKLzG5aKzE3Wsv+O3SZ1o8U5zwYPOS3b10C8p16krgVUvkA5sfZtp6uqFhB/noTtjnp
	N+JfXcXkRlCl8713AzUWGoEgy8RABnmK1uVK5xu6kFktR+w01VElf2hdaIBmYlcw1UpeNwnZOXV
	jauUh4EhOFakV5df5EXq6LQwHE+5GRrqFNjBdENC+c0fUNXMoiTEMt0g93wwnpXFtn/3c24JyoG
	koULbaGn5V4uZCz65UKE+GGBj5Mau5Pd6QOM0orJcve8QKoqEgSQ=
X-Received: by 2002:a05:6214:3d10:b0:926:5d00:93fd with SMTP id 6a1803df08f44-9265d0095edmr169715856d6.50.1798383117169;
        Sun, 27 Dec 2026 06:51:57 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.51.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:51:56 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 0/6] of: Fixes for the sysfs side of the devicetree
Date: Sun, 27 Dec 2026 09:51:49 -0500
Message-ID: <20261227145155.70808-1-zhangfeionline@gmail.com>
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

Four fixes for the sysfs side of the devicetree, drivers/of/kobj.c, and
two changes to the unittest. They were found while testing other
changes to that file, which are posted separately on top of this.

Patch 1: updating a property of a node that is detached removes and
adds a sysfs file in a directory that is gone. kernfs warns, and the
name of the file is freed twice.

Patch 2: when safe_name() cannot allocate, a NULL name gets to kernfs,
at once or when the property is updated or removed later.

Patch 3: when a node could not be added to sysfs, detaching it drops a
reference that was never taken, and the node is freed under its owner.

Patch 4: when a node could not be added to sysfs, attaching a child to
it dereferences a NULL pointer.

Patch 5: the unittest adds the sysfs files of the properties of
__symbols__ twice, which leaks the names of the first ones.

Patch 6: a unittest that updates a property of a detached node. With
KASAN or slub_debug it shows the bug of patch 1.

Patch 1 needs no failure to trigger, but no in-tree caller updates a
property of a detached node today. Patches 2 to 4 need an allocation to
fail and were seen with failslab. The traces are in the patches.

Tested on arm64 under QEMU:
- each patch builds without warnings (W=1) for arm64, also without
  CONFIG_OF_DYNAMIC and without CONFIG_SYSFS, for powerpc
  (pseries_le_defconfig) and for sparc64; checkpatch --strict; sparse
- the OF unittest: 466 tests pass before, 471 after
- KASAN, lockdep and kmemleak, with a test module (not part of this)
  that adds, updates and removes properties and attaches and detaches
  nodes while readers list and read them: 4.8 million changes in 5
  minutes, no reports, and kmemleak finds nothing after the unittest
  and the test. Without the series the same test triggers the bug of
  patch 1 within seconds.
- failslab: every allocation in turn failed (fail-nth) while a property
  is added, updated and removed, while a child node is attached and
  detached, also with the name taken so that safe_name() has to rename,
  and while a node is attached that gets a child afterwards: no oops
  and no KASAN report. Without the series this oopses as described in
  patches 2 and 4. What remains is the WARN in
  __of_add_property_sysfs() when sysfs_create_bin_file() fails, which
  is there on purpose.

Pengfei Zhang (6):
  of: Fix use after free in __of_update_property_sysfs()
  of: Fix NULL pointer dereference after a failed safe_name()
  of: Fix refcount underflow in __of_detach_node_sysfs()
  of: Fix NULL pointer dereference when the parent of a node is not in
    sysfs
  of: unittest: Do not add the files of __symbols__ properties twice
  of: unittest: Test of_update_property() on detached node

 drivers/of/kobj.c     | 17 ++++++++++---
 drivers/of/unittest.c | 59 +++++++++++++++++++++++++++++++++++++++----
 2 files changed, 68 insertions(+), 8 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

