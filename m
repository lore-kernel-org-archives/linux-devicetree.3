Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408707;
	b=K0wKGbpAhcRMNKP0hD4+F2jtMO2ODn7rOb3VbBD4vxZ4EyhAZxEvxIBLNDrNNgcD7zPC
	 rg4N9xioyfl9ArExj2gVmP8SaknrSiGEStBYhzY2Z/rCYUpul1OTbVDqPa2klQlHx23FQ
	 yEFW4Cd29eJwFwjlaav5+WdanhPFjHtWSqVCYOOiz4Ur31s932exoLvohWn/UMxKa2WGh
	 uSlN11DzbevaNhp8a6VXPaIPHEmNbutSQ52dHGQXMu38BYUJxxP9RZyxhjpSC7v/tt20D
	 ZXZ1MfCGslIzxRPUTa0OjUZfI69QOmhLx9Pi9bGTGZ/XyOA4HXKilobJmL5yGJDlWyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
	b=a3k9DVo+EG8JLO03saqRv3z6TK2muDvOhMiagNMr3BBf5Hrqi5s4nCJ331fdgogoKvUh
	 Yf68Hjt/UE8v1swdJNF/yqf6A3QND0w5B2z7LI3OmQLLuyzK4AHD45hnfabkWvSqFr0yJ
	 T+QpeomQCqJOhaqSQcDFk9gnSukVEx7mM44VdVijiJwrijeFsy/ZYd1Nd5dPikpgca8bd
	 b6uBA9ngUls3JDn64vUV5GTDINh34345XhXmha45BDuzIs5bSuTAPxnrfh5glwtXLC9PJ
	 7j1eIp9syD5vsWQ/vKW2xsaci0IGpJ1Q2ADXONaLB660Vkjk4cHJ8DCJmCiHvrTWC3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEw7elLq;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301D1606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEw7elLq
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so965931f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408705; x=1798013505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=hEw7elLqhsqGp0ZXT3pl6JUl1NETkvFqFo/lzpuuMHHPpjrvytSMvJ+M/tPUzuuk/y
         dW1VNaV0vcwtlxzBbOBvxTvNYnU7Mk6zj9qjxo+0GH+cABUroHwhCYxS+Bm0/C9uHDRE
         K/OI/2ACxgsDdkwLR60k4p67ob/BQ2Ry41M2/KSs66fHItLHFe/6q5Ao5aGyFeg9Ya+7
         SYZkp6KRLC8Sb4R1Ql1kTP2EFvD9X83vNF1WIXo5SSl4ITchvjrySR7vziMgZHusmJpk
         WozhUwJbLTfWj0++WyQ5yzbYbDIA3EZlIxEXWHooqyP3I/t9sfJqXGKZ6l+Kiwq5kkh8
         tWhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408705; x=1798013505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=QgZOrQtgZyFjgwvJLS9hGrA5G80L7eICvJ8W+o8HS6/aYkGDUbNuzmB2w7wjmVMwBt
         LXciTkoWJwpxbkXERF1Ed1mD2c5TxdGcx/WSvZqF85pTqgWNUwMIZd41AcP/MKQp8ciX
         wb+fl+SVOZ+tAwzrc9IqC7QY5QSokYGf+4gOo5mTymgG1ehb43AZBj1qa3iNr0qjb26H
         wtaXC6ZOZguEFW12/6ymqUStWXwl2qg4EHECwQBmXIIFOa5brkz3cYNIY5C+DbAETFjJ
         26/tiTiad7Yo7BWtCrirDoAAiwo1P1X3OF9WslMlGRLqNBGNSqBlsPdBzE9UkmmwF7kZ
         HNgw==
X-Forwarded-Encrypted: i=1; AL+hErEaUzvglBQoRcUZo9S037hRbQv2sGqFG/aeLRAAKhXh2eg+jWh7Si40Og20n3dXjYb5ka5JIjVGYQ29@vger.kernel.org
X-Gm-Message-State: AB4q+uEQmJT5uuvVkQwvR4irMKb74ksLVlyRFjKj6SQL0s8Si31QtLaG
	7axwcqXBrh/ypO6nU465QX3panfUYU8OqiPW28/6NtwAymIYjJT/Gidr
X-Gm-Gg: AZFdTZeegxKMyZiv09RTuKSW7wZEBJhB5N/DArbCP+LXTqAMkkVMUvLWb8h1t28ItRV
	xLnlLPmvaXNxf1s+3xGSz/DM2xbdt6T7iMLutcY1BP86ajJfCh3BDPDjP8VDvfuKAeQCCGnBkRY
	MbzuE3aqhjicPAoz54eQgMonOKkvkLXINWKIgThQEj1Bb3zM9NAY2QhDiGgk6xyTuPQj2lWP87V
	nzqI6+ak7QHcz5v6pIZx3P1rO/EmLzQUGaNreGxndu19i51aUTjwVOumSrsUdHH3qqppV8O/jrz
	EtAyZUeKT43x+NywQs71yPHeYujBuKTb3VItGr+qpdpRN7jLxcqZFh9HgwP2d5Mpk5BE6QQiVGZ
	BVylKOKMaEWe6JrPFZK6twAR2vdBGDLjibRSxyC7rJcS0q7aJJXiOlxhGmwxJ0d0dxuI6w+dL8u
	ddkBfAiKJALJu0y/Wm/W/uvFBB13zfHuFkQ38AkvXckaHr6rV9u4msW/f17x9+U01NzfcDF6NNI
	U7OIDKEc5nGJtAWWEXNPaIN0XSiqbZpzBftjZJPw1V6S1UDtqEaU71Sne+QmN5KVuEK39fDI9N2
	t+rkT/EsdIkH59IcMQBk/leouqgKD/JfHzRRFJlo2QD6JgKwZn9E0X3A1pilg+lYbL8TSyMllCE
	+9KQ05G9XU4NzlTva7jMZ
X-Received: by 2002:a05:6000:1788:b0:498:7be6:8d69 with SMTP id ffacd0b85a97d-4ea596e8c28mr3600814f8f.6.1797408705513;
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v6)
Date: Wed, 16 Dec 2026 09:11:30 +0100
Message-Id: <20261216081143.2332759-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

RFC v6 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v5 and Chaoyi Chen's comments, rebased
onto v7.4-rc7 (no changes in the touched files since v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v5 (series-id 20261215104332.1959585-1-midgy971@gmail.com):

- All split subject lines rejoined; checkpatch --strict clean.
- 08 (was 04): reset-before-detach comment shortened; carries
  Reviewed-by: Chaoyi Chen.
- 09 (was 05): the attached IOMMU domain is tracked via a refcounted
  struct rocket_vm * (attached_vm) instead of a raw iommu_domain *,
  with the kref taken after a successful iommu_attach_group() and
  dropped right after every iommu_detach_group() (domain switch, timeout
  reset, core fini), clearing the pointer at the same time including the
  error path.  This fixes a use-after-free when a client closes its DRM
  fd while its domain is still attached to a core (sashiko Critical),
  and the WARN_ON in rk_iommu_domain_free() from rocket_postclose.
- 11 (was 13): GEM create_bo reads dma_bits from the soc_data cached in
  struct rocket_device (refcounted with the DRM device) instead of the
  devm-allocated cores array, fixing a UAF on unbind while an fd is open.
- 10 (was 09): regcmd_count sanity check is scale-aware (PC_DATA_AMOUNT
  holds ceil(n/scale)-1; on RK3568 the limit is 16 bits, not 17).
- 07 (was 03, folding was-10): the probe-time 1 GHz clock kick is gone
  entirely; the compute clock rate is left to DT assigned-clocks and
  later devfreq, and the NPU works correctly at the assigned 200 MHz.
- 01-04: dt-bindings first, then dts; rockchip,pmu dropped (per Jonas
  Karlman); pd_npu in its own VD_NPU group with PCLK_NPU_PRE; CLK_NPU
  assigned 200 MHz; vdd_npu boot-on/min-825 mV disclosed +
  regulator-enable-ramp-delay; sram-supply and duplicate &power override
  removed (RK3568 has no NPU SRAM rail).
- 13 (was 14): per Simon Xue (via Chaoyi Chen), the RK3568 v2 IOMMU
  walkers are 32-bit for table fetches but PTEs can still carry a 40-bit
  PA, so only the page-table allocation is constrained: GFP_DMA32 with
  the 40-bit DMA mask kept.  Matched on the IOMMU node's own
  "rockchip,rk3568-iommu" compatible (covers RK3566 too).
- 07/10/12 carry Co-developed-by + Signed-off-by of Jiaxing Hu for the
  patches folded from his Armbian work (confirmed by him); 12 keeps
  him as author.
- 06 (was 02): probe bounds check uses rdev->max_cores; soc_data cached
  once in probe.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB): conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match class 550, maxdiff=1, exact=99.2%, ~129 ms NPU
vs ~156 ms CPU, 0 BUS_ERROR/timeouts, and no WARN_ON on fd close.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
      accel: rocket: Return the error when a job of a submit fails

Midgy BALON (12):
      the remaining 12 patches (see shortlog below)

 .../bindings/npu/rockchip,rk3588-rknn-core.yaml    | 21 ++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 18 +++++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      | 39 ++++++++++++
 drivers/accel/rocket/rocket_core.c                 | 16 ++++-
 drivers/accel/rocket/rocket_core.h                 | 22 +++++++
 drivers/accel/rocket/rocket_device.c               | 17 ++---
 drivers/accel/rocket/rocket_device.h               |  4 +-
 drivers/accel/rocket/rocket_drv.c                  | 28 ++++++++-
 drivers/accel/rocket/rocket_drv.h                  |  6 ++
 drivers/accel/rocket/rocket_gem.c                  | 23 +++++++
 drivers/accel/rocket/rocket_job.c                  | 72 +++++++++++++++++-----
 drivers/iommu/rockchip-iommu.c                     | 26 ++++++++
 12 files changed, 258 insertions(+), 34 deletions(-)
Midgy BALON (ceab4147f):
      iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Jiaxing Hu (dbb7275a7):
      accel: rocket: Return the error when a job of a submit fails
Midgy BALON (ed19f4456):
      accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Midgy BALON (ff68c16cc):
      accel: rocket: Count the RK3568 command stream in single entries
Midgy BALON (c1ed03bd8):
      accel: rocket: Keep the IOMMU domain attached across jobs
Midgy BALON (3287c91aa):
      accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Midgy BALON (097f1717d):
      accel: rocket: Add RK3568 SoC support
Midgy BALON (daacac5f6):
      accel: rocket: Derive DMA width and core count from match data
Midgy BALON (635fd3ada):
      accel: rocket: Introduce per-SoC rocket_soc_data
Midgy BALON (56a11a27f):
      arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Midgy BALON (90c7c7285):
      arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Midgy BALON (4b1d74b49):
      arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Midgy BALON (30ffe6f2d):
      dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
