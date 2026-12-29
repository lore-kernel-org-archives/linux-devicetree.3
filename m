Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556719;
	b=Aqq2+yIdMttYzwEFpH37H/m6hDrvd/nsZ+ek2qtSj9m4Zw44LisShyVv5IVPQiVEW0PL
	 ZdNMnuFfLLy4yJY+DHAaGTGVYbMerEyQl+3ZDUibOLNrQpzjt0TYmfnACDUJtmYF5JWK5
	 i1hBgypIOy0MVBRQadRgPiXeyDgCyLFh4cbrjJwD+CNERYjosSeM20rNu5iHxeRg3d6U1
	 +Tpa/XTCxU31lhAVPvV/C6FFCgqCaSx/uJL1rc/zcXWxCnza3SZ2J9L3o3sR98lrFLqSe
	 ztXElVhzCOMsxfKVJn9qOn7YDAL4dakoGTKHP0ty3HjnHoOVgwKJMUz0LYp/0QBpBSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
	b=dyymTT1FhyP5QPMmkD8I82RT6jTA4c1I/gu5wXWQ19A0bttY4JxCZhaIQWhkEk9ohiOl
	 RiLqOhirdH4RtT17tB1xYHOOEXvXHy/SvJ7D9ya9FaHPuAOdVj+W4qlkQ65rHZLo61wPy
	 KBGkKjPez/Itiwc5yNHk70mrU+j/mVHLeoiTaLAn3hK3wajgvk0hUuWP4Ws4lHcu2JLOW
	 8x8/+geHdOrpQIh+DkKS/FUa40TpvXQpHwo29FWDuqxhRRPBnaCbCxZttmW4NypBfiaV2
	 kBv2SYfoGpjOXuWtwh+sg8VAexsghdhlc3dGOtXDWkH0VJ9dUVURe3qCOLe5W0goHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxacXgyl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A334606A683
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A334606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxacXgyl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so54109635e9.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556718; x=1799161518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=gxacXgylbmJjmAlinf9QUwcoZVmIfkOPD+P4Gd5UZNyuTQ8V+lH5TtXkDpME7oYr9a
         sbKehE5WaPjepm/SFfoPCfKyFkDa6p4FfxaUFNmMWzEUTk2iTFKawugST/h31iW1hBAQ
         IrzxdXBNBTQaTuvF5M/L5g+/J56w/OQL7DjqeBs1mmPMiHl2DEZ+4tmMQPRu4HZWw/cb
         9AIJEiI3B1lsGfuETOmDnrMBp38dszpXC4e/+JIkc9NUkJzvHlQAFX9OnukE5SFweJkP
         aUTN9eA7wAT3MDAy0rQK6ESolm8qATuAoQ2YTEAwJAo865WP/3MMjv8wykZbp/IbN+G1
         CAUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556718; x=1799161518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZfNsLNtW9YfA7N4CHOsTs82McrnYKYDGmmnMBgJG9o=;
        b=fmla694FGF24Hba+hrmXfVsAfrcZt37pOmbDo0evfhDhClXEc2WvU6ItReHC8kvq9K
         HtJUSbZuGMcOh6SkYKWpeSdnUHxER7pt/bBZnLLGrkifGY9shy+xasyxdzP056eJgS6x
         J35guAnPZqV10gqmpskhb33pUpgTgU8Mz6ZpZsyEdhHhU+gNnNMS/lIeYjrLa7msuK/P
         A+Zb8lYDFmLiph0zu30XOJDIsC8baRAO12584NJNdFVmAABg/cKrMGYaDia1HusnG6EB
         YXMS4g9pqYRTjr9apIXkSbAjLnfANmDl2o508ZOQiHCNc2CLalQl6VC4lonTk2wqtwYn
         Yn3Q==
X-Forwarded-Encrypted: i=1; AL+hErFyU59sGYgVArt+q8rhW6JpP7IPk9az+h36MuWVx/EMm/xNzFMpqgQxXK6xp6ThBT6IMqvljHY4R2mQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEEsh5srtI6xjiRlsCowrpYrWbWjUKXfY75IvYCkO96ui35BkAZ
	eOpkbMKbEYPVuZgzA/fyQ1j9JGQBbL1wm1qRA5OI4bF8N35+xMMITbX0
X-Gm-Gg: AZFdTZdbLmQ2sFyyqnlV0ldaIPayLyOXJZ+gPPVs8DLHk+rUragjbtQvgMpJRg+fQ2e
	XwTOfGxK3lUTD5j3ocLOyPOsuo02VqmjKAWyMTJ6Y0ibzESkcMeo9WhB6p3dcb6ED4T1DeG4pA+
	I1dHCw/9KFnITYXhO9wy6xpTMt8o0sZJ16zqerb9ro/hKbU8362W+pq0eUOVQ6tua+PIZamg2KN
	+/VT9o5yI/+UjXImc5aOn3aMhudaWaQXt9pNOpFAUt/96unaSKLGhowmoVkqNE96iTjOcMbKi2M
	Gt8sZNXvxOKMtS/UeOb/FWeoKtJrOspuBChdtgGTfbvEZd30Dy9USPwE9SxQ7QLEieRAiZBGjyK
	42kHc3pOxc78lFgHrYKG99Vyc17TpaypR6E5XrNZR4xTdL4cj48d1s9+3aAGw+rM5ywTUZyCzHY
	OljUOZFxZoz/wnc97yUXxeH/0mns/3Rbofjvcd6iqvVtC7jHJFJ3d4sYCtVho+6D95K4MUZ4KN/
	qMFccFLlT8PeJjt01X9UcMuCsgJWYdIdqC07PsE/0hH0sXQM0uwebYtrTT6qX7Z+ZWixRoErpPk
	dP0LOstrYdGtzNFN0gDHN9rDR9E9OALBsAtOVTs380bR7fUMErC0CJkLTQ9bJacecpM0txiJxm0
	54z/BaUseF8Aiy4LF9KLkRpUK651JH5MOmZmCmNkTAiHoSi2kWfvRvGEqpwzDR9QyBgV0XNqD+w
	==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr403181775e9.8.1798556717541;
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:17 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 0/2] kho: compatible string and warning for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:03 +0200
Message-ID: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

v1 restored the old property name. Mike pointed out that the rename
should have changed the compatible string, so v2 does that and keeps
the new name.

Patch 1 changes KHO_FDT_COMPATIBLE to "kho-v5".
Patch 2 prints a warning when linux,kho-fdt is present without
linux,kho-bootmem. On arm64 that case returns before the compatible
string is checked.

v7.4 was released with "kho-v4". With patch 1, a live update between
v7.4 and a patched kernel is refused in both directions, although the
two use the same property name. The same is true on x86 between v7.3
and a patched kernel, which works today.

Tested on v7.4 with the liveupdate selftest luo_kexec_simple, on QEMU
arm64 (virt, TCG) and x86_64 (KVM), three runs each:

  arm64   v7.4 + v2 -> v7.4 + v2   state retrieved
  arm64   v7.3.8    -> v7.4 + v2   not retrieved, new warning
  arm64   v7.4 + v2 -> v7.3.8      not retrieved, no message
  arm64   v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  arm64   v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"
  x86_64  v7.4 + v2 -> v7.4 + v2   state retrieved
  x86_64  v7.3.9    -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.3.9      refused, "incompatible with 'kho-v4'"
  x86_64  v7.4      -> v7.4 + v2   refused, "incompatible with 'kho-v5'"
  x86_64  v7.4 + v2 -> v7.4        refused, "incompatible with 'kho-v4'"

Both patches also apply to mainline ec4bfec84a86 and build there without
warnings. Patched mainline to itself, and v7.4 to patched mainline, give
the same results on both architectures, as does v7.3.8 to patched
mainline on arm64. Not tested on real hardware or riscv.

v7.3 itself is unchanged, so an update from a patched kernel back to
v7.3 on arm64 still loses the state without a message.

v1: https://lore.kernel.org/all/20261216102159.1434-1-kazuruuni@gmail.com/

Seke Kazuru (2):
  kho: bump the compatible string for the bootmem rename
  of/fdt: warn when KHO data comes without its boot memory range

 include/linux/kho/abi/kexec_handover.h | 6 +++---
 drivers/of/fdt.c                       | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)
