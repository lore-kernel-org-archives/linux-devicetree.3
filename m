Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698295;
	b=GHMCfLqnBC7l9BMfS80E8k9p/UhpUDhG1b1uaQq2JlpxfX/0E4FO685iAK9Xyy5cFu7/
	 lEeyKo4mGco4/erPzKziZU7uOZy9egSYoXBt3xz8Gpdxu8R4crVpSZVYZyxvMnaTbG2oB
	 7PXDNvVfQhyAD/8BZnWWeR2Z5lUyXpZ8nTevNnUa+b7W0XruYBPnrazRj14rLKiS5R2i/
	 AdLeoUF2w1+GTtbdRNfZ/bjOVxcUUFVlAQUUZfUunAQX+sDqHP/AGBuVcOTze6bqKwPJ4
	 VUfw8100NynAnS0wJqPjgbXKdoFfnOCqe4GIYz85JvJBl+IeyBEN3mFbzZOdy6dvuyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
	b=nQXV8bRRyYIcdX9jqUyrvvDbPMga1KF+42FPbxMVKgQUc/xn9T0SzlXGZbumMrbqCjg2
	 NMbzGLXZJCUmcfpvKgdB6V+D+YYZJ9k5d0aGm6uY7YllXQjaLkHQ7FB3KnI7jecqxp+sI
	 W9RG6KhGOvB6cgZX6tIf4RfetrdADW6S3OoJHBTdJSwRkJBFsRzWTeumEuwktXnuyQvlL
	 SXMs9Xdjpj9S3VH7fnG6TUnD0K51XY/tiOWQZx6sqvhMzSKT+4FB6vGYY0kCRDSR7/hBl
	 8+O0VyHk7MXgmh+/daMUEiUa0m/PPPAM362u2ihgeVwp98Ah5Twks+sBWItvNkSjUww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Uo43Z/O6";
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2583D606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 02:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2583D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uo43Z/O6
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so1230747a91.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698294; x=1797303094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=Uo43Z/O6imVXkZeqEZwIFl6miqXVyallKiio7ZJrh8GsAOQPG+8piJ4VSYrdZzigvf
         RdfPKArTJvlSP6KGhR96Q5mlWAylfHyOmfxl3td0uLeWQfpnzqcBNi1iet10laREQomT
         oJWT32V8RfYf/FFkce5FWjEsP5BxIHGmYve7SP7Pkm9gcXhotTvuaUK0pYxxaHjWo/Ay
         cC0lUnCP2o5RaIZ0GMieS+6Gilz9yllq3uph0pTJ+/tHPF78kQf8z9OTK30rjzgGDtfK
         fZAfs0ohLbIU7Qcyqwb5FS0VbkLlY86QeCWkLTjXLSSGNuZOj9nQ1LSMaw9Gcuu2wpJy
         m01A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698294; x=1797303094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=CeQtDnGIZplZIEX4wMDacongzqrICXfwe+dNSaGbLYcFWVRa1CiXwWyD0LtOnm6sTA
         8oGPUvovRxJ7E3UPeA/Yp+va5E3PMn4VL+MxAkBiwyyLEHsCoCdew5rIj2ckvXQOJjuE
         JP/A+TcymjRXLRfCXY0RGp+SbcYeEbuCbN9R2le12R9FGhWGc32LU/ePZip6dBONpuFc
         Bavi4Eo4ITeFi8msoYVH02kp/4aMyGSPDQ+mHDfJOCjsm3Na5grFWpNtAOsTyUKiOETc
         ZqVgJwEwkvTtriSNGFQLYv109q8inbNKVearPjjKp+iVBKfRCfv9v8bJKivoFUG+HnyZ
         3RmA==
X-Forwarded-Encrypted: i=1; AL+hErFR+VpEVM5cU7+zD0/FCM600qpOXojyDKAUYOh4KzjdSaMEd9xF1/KSBTFwWmk6tOLM4F2NRc8ygg3b@vger.kernel.org
X-Gm-Message-State: AB4q+uEVGAiA3FfPuusf0KNQyBAp78bxKpf+f6EVWMKE3waSQUVdke8B
	mhD/kvzgPdH7GIkb0eRb52eC22+DGYU8OkB89P9qc2qzuSdN2OAYhbYK
X-Gm-Gg: AZFdTZd9rX4hyKLghnu7jDXBFXjgRXg0YlxBzQTZy0VExvMYB0A1uCCcPI2saiYeJh5
	59Z6nE5dF0k5cb3n8swfVTRlIv9tWQbmS+e5aLf/0pBCnotzjgJtTyD5zFZ4mB2OwbI0OC0KES/
	lsOrpSQZhcy4+da5E3GMYPsX9+g0kPhVOBmm8/Gxsz4B6Av9Gv1nAxpB1ZCdwTCwMQpeE9CuRs7
	B9MVbMJvB1AdcDIkunYO+46CzLzDKPnGqloAG/cp/nthdweBZvejNxkjXPh1yTN/x5l5S3/KXwE
	IxT19a4LFHlw484pyz+GK184XbD3B8FF1lwVIOGMLkTZwA5udukhltxNehn241R5qPJaQxuPoBt
	37MbQX22UpPen4N0L2fdmr2K5P0nkUgdmNc4BdlySHVjM/WFiRLooFfeJZ8+t9I3VWXmgXbaW0f
	3tGl8SP2woW5D+QDpbDiovE59mXbTcbDSIOfHto1JoZZvz+hUZfTzQQleiYaUpoBXCWvNeVldOw
	M/I8HYe0jQ+CYG5gyWid9vTfrO3CQBiZvzHTsycBpFiHyuRl+P6hot3UhYZFTseylUIz8i7VDF9
	+H0K4Zs7PtOKy/e31VPJhiN34TuLnDXnCBQfHdP8qg==
X-Received: by 2002:a17:90b:53ce:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b5e0536f8bmr11213344a91.9.1796698294473;
        Mon, 07 Dec 2026 18:51:34 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:33 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header
Date: Tue,  8 Dec 2026 10:49:32 +0800
Message-ID: <20261208024932.2843062-9-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

Reserve regions (for GPU, DSP, ...) carry no data useful for crash
analysis. Exclude MEMBLOCK_NODUMP regions from the vmcore ELF header to
reduce vmcore size and capture time. crash_should_skip_region() now also
returns true for MEMBLOCK_NODUMP.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
---
 kernel/crash_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 394a0bbcd01e..edb3947fc313 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
-/* Exclude NOMAP regions from the vmcore. */
+/* Exclude NOMAP and NODUMP regions from the vmcore. */
 static bool crash_should_skip_region(struct memblock_region *reg)
 {
-	return memblock_is_nomap(reg);
+	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
 }
 
 unsigned int __weak arch_get_system_nr_ranges(void)
-- 
2.43.0

