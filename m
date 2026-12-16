Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414826;
	b=HVDKf62DkY+O92DDHo9FrFa63cYZ1jhKJ6B3lnJU5FDx2aL3diUuTl6JU5wkJyLMXail
	 AfwwIm/tZaUQjLVdzod0SMKRx0PKjWHVesuhDDQDX2mXI6zHLC80sxIGNYgq6celWm5tM
	 /EGnj2itbFJI/O8xD4UzSEaluXHkL6SrlhvCYxg/8tKtubKkcXPot63YJLS3imv4ebD0w
	 FOl34SfVIO/F6tNXoviEHuFcgmTUToPFL5Cd5diJVurFxjRtsY59qkShh4v2284NthCzQ
	 NYoCxsXSj04chg03BO5VPvT6p4qdrc/A0JyV1hWpXnRN8RaAw3m8u0Y72ju7gRhR4jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
	b=LUCXczGUPQfj3nAeswKwj35d6G8+U4s9guPZwzQOeXHjZeSz1jlrWxmPo3N8ZMS3bnaD
	 USpe4tkpi3iUQAUnDoGhgJC/x6cllzRYCQjeYpddrYVvtLtCMLpsXRK4Eeuj/ro0moHfJ
	 0gyoeVqbDug5DQBMYepbEw8pfMP8berLG/hFsJL5ailsoKGiOzsNfUdAq2wG8NedYHIsI
	 zfgScNrSOTrnrpelevIwjwZ6K5liB7wKoxn1BAmgklD9pui2jOg9Y1rgU6MPkgJDtIMEE
	 kHOfRVXjRJRu1aIcuNV6wp5DLCfeAi4m7oHoxCcapOEuOtA9kqT8pqj6qXIuD6bkjew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9Yf2pxd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FF7606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21FF7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9Yf2pxd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so14586985e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414824; x=1798019624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
        b=u9Yf2pxdaUxBpxJLdQU74ITXi9A0nag9i/DDwESbaBIihpeM/Mz1NY+HKXIUwNDsuZ
         MshrTaMOe8DyIjh9G7YyBbX4bXnF1to2vnGstjMmEtYmb/Wb1uOijdTSsuxLGfCJ4awm
         QSTw3QZ5l6pBwdJQ3VDGIA1TlTp/wOuL1AOj+N3qENQFtf8E9r8T7i7TiM0xzfHktutB
         z73l14PYNtCwKPICDAIKxn8hkJFUK1MHlNicUmruSxxFimGbAu7y4W4IEh4XyxfIM/o9
         8+a70QnnqkgJQOqlIyLzlgjvAVfkj/jBF4BweKylCZBLgsOAQICXjmPIRNdsACjhlsuZ
         9w9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414824; x=1798019624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4Zsl4jj/xbtwe0kiLnIG0RSbJdHVzAo3VxQtguq0LA=;
        b=RNHby2g9AjEBpjFhrlOba8Bwka/xpJLmeG8+xrO8rrj1n0bFn+gPL0g7oAjyNjQinL
         z7keOSV7NIJ1nT6wosBMfSRNqXm5cYWGjU+vZhsmQIXNpNh3wdlBztu03Wps9HUWpW7r
         mHHNSCo34wY9ilPCx1hYQAP3ucowYpesxDXUFx1C/JHpJlqCuIOmr2Hw6nEQAkL6g2NJ
         zsPT1sR///4Kflq4LjT0gJJYP/peAKZkhiZxetVogybk4iSVa/5pErEhwsu7cF7Xrbrx
         UEFXvggSKqVgWepR3rweH3BeEMeGbKORt2QVKZ+Iq94dWM4/r3zfaSgdD1MmX/qLh6Jp
         /U/Q==
X-Forwarded-Encrypted: i=1; AL+hErFzyl83F4dKQcacpg/Pwi/gAJWMt9k5RSrD34L+LeqXj8/XueP1QdrhdAuRpQUDN6CqASHq2BwAuRsh@vger.kernel.org
X-Gm-Message-State: AB4q+uG7d2rT7ptxegCTfPOeeUSlFUECju1IybI3u6CaPLi4068ABACZ
	WXaWIGuqYT07Rke7b+sSVYcXhqt+rFHPD279Gti/OcZszIoBHtnO404F
X-Gm-Gg: AZFdTZe/5AruOGBwEG/zPbQKc9M3lEN0pTZA/pjHzTvNaTxSOEDqfoWlJjz7DFHxt8T
	efgHGQW9o4k5z/ZI5JfRJLhgZ6vucEeStgxudqH/dM9eMKsJj5RHj4QL/sPCLahClTMrcze3n4W
	T/CUInhcKKXwstIAjbB0kYT0WaUljEyZC1qP8loyfinlySpT6G7fLG53W0fVpFwq0MMmkRfg2C6
	oIuV1QjqETHZbfwWiBNd1FZTL8TSamOCa6zU7y0scNx8f/dXKLMLlp9ithmWTXrL6e3cYb2+5LX
	I2lQvK8/NlY5DqJ8QDrG7obRqG2T1s2nYdnGZupYVqQ8dqPOWooR1LmKKJ8g7h1PdsQN4DqIOiz
	F3eMnltKQLOaA7nJ3Mtqkeuqu6bDpotaMZ9xOE5Y5x6AlIm++aswtb9kC1iQ0gfU10EKS6+7d0Z
	JJqvQCgNOBpwEZ4YIpSqmWohB1w+BBKfEmSWujPRzED8dM0Fz3PQ04swaZkcfPacLMzsXkxi+KR
	2OpabC5KfODBmBaTZ1Uzb+MxKkap9GxNq0s93YeHKpIPnmd6U0EQmV9erFJY5tszm5AxMXO1qy/
	ckPxFdWqTUuDwH/R/bQC92gAr5gTrpvMY4YuRGo7O4VSL1JMK6Qu5Ws81NASx1as7MukXXO4jV2
	OHRGjozXneSNSzvtkxvQI
X-Received: by 2002:a05:600c:470d:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bd936bde9bmr31410385e9.20.1797414824202;
        Wed, 16 Dec 2026 01:53:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:43 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v7)
Date: Wed, 16 Dec 2026 10:53:30 +0100
Message-Id: <20261216095343.2504526-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

RFC v7 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v6, same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v6 (series-id 20261216081143.2332759-1-midgy971@gmail.com):

- 01: single if/then/else with "sram-supply: false" in the else branch
  instead of a second if + "not: required:".
- 03: regulator-enable-ramp-delay is an enable time in microseconds, not
  a slew rate like regulator-ramp-delay: set to 500 us (RK809 enable
  ramp) instead of copying the 6001 uV/us value, which added ~6 ms of
  synchronous latency on every PD_NPU power-on.  NPU phandle overrides
  moved into alphabetical order; trailing blank line at EOF removed.
- 08: rocket_core_reset() now runs with a runtime PM reference held, so
  autosuspend cannot gate the clocks while the reset lines are asserted,
  and rocket_ioctl_create_bo() fails with -EAGAIN while a reset is
  pending on any core, so a concurrent iommu_map_sgtable() cannot issue
  IOMMU MMIO while the AHB/AXI reset is asserted.
- 09: all detach sites go through the new rocket_core_detach_vm();
  rocket_core_fini() stops the scheduler first, then resumes the device
  (which also resumes the IOMMU through the device link), masks and
  synchronizes the IRQ and resets the core before detaching, so no DMA or
  IRQ can race the detach.  rocket_postclose() detaches the closing fd's
  VM from any core still holding it, so its page tables are not pinned
  until the next job on that core.  (The remaining sashiko notes on this
  patch -- the stall handshake now only happening on VM switch, and
  TLB zaps under IRQ-off on BO map/unmap -- are the inherent cost of
  keeping the domain attached and are left as-is.)
- 11: GFP_DMA32 requires CONFIG_ZONE_DMA32 (the page allocator BUG_ONs
  otherwise): fall back to GFP_DMA when only ZONE_DMA exists, and
  fail with -ENOMEM when the kernel has no low-memory zone at all.
- 12 (Jiaxing Hu's patch, kept as author with his Signed-off-by): map
  -EINTR/-ERESTARTSYS from drm_gem_lock_reservations() to -EAGAIN, so the
  DRM core does not restart the ioctl with unchanged parameters and
  replay the jobs already queued in the batch.
- 13: ops selection moved from a probe-time of_device_is_compatible()
  override to the match table: "rockchip,rk3576-iommu" and
  "rockchip,rk3588-iommu" are listed explicitly (plain v2 ops) ahead of
  "rockchip,rk3568-iommu" (GFP_DMA32 + 32-bit DMA mask), because the
  RK3576/RK3588 DT nodes list "rockchip,rk3568-iommu" as a fallback
  compatible and would otherwise have been downgraded too.  The RK3568
  DMA mask is 32 bits since the DTE address field is 32-bit; the PTEs
  themselves can still carry a 40-bit PA (rk_mk_pte_v2).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB), booted as extlinux l19 with this
series (branch v7) plus the Ethernet PHY LED dtb pick: conv2d-cal int8 maxdiff=1
(computes), MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%,
122.5 ms NPU vs 156.6 ms CPU (single run incl. delegate setup; NPU clock is the
DT-assigned 200 MHz), 20x open/close of /dev/accel/accel0 after submits: 0
WARNING/BUG in dmesg, no BUS_ERROR, no job timeouts.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

*** BLURB HERE ***
