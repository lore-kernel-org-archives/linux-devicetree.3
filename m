Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808392;
	b=k0LpkFtf/A4OIkLlW3h0y7yesW1OKU/4syuAvbQ4LdpF+AciFaCjSuKiOZ0ibeU3oeMy
	 adVBL1OuR0yw8pkThWQXVhLAQV6Z9Qm2AF+J4SnXJnfZcy0D0W1/FjobdlFXqYD5M/vir
	 Oq+i3y190EQ5woaMCPTFSwOWrxfM7bL/+T/BGplP3Dcq1NkQGb11tI+bTftg8eEdtTlVf
	 OBTi7Dd/laa3zfkbo7qp0MGFvtodpevUVQcdH7aT5ejGnUssmGYkaSAOUJeP2+JwbCK6D
	 W3klMJZY8grdBdwuwfPc8Hjt5+uUeaNFuZ+Z38DPHO6uy+9wp9ZJN+e0UGUJiN/1eoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ua7kzoqgHJzwQ/fo69dj/u796elWEWL9a/50qUDgUes=;
	b=YwGv3rYnPGGgTRye78qUcUYE1x3hxPbQQfVP4fBcUkHMTgkcmFo2w4THuI1ur/Ub0KLt
	 VqrEzhDbH1doVeIA9kuUKVuKsOZPe9uV57sbeNVrperhCAUQgph7N9sg9S8Rk1OHOPjqM
	 OqSOlqXVtju+YXfglvYPVzyQxx1Km7Z4gnKrc6tWqn2dUrwACcPaNFJCSYRsmiJu+KH69
	 I+vRWMxF8YiNMbcHZXcjtEjy7y1YvgcgEw/f6Cc/5Gzqp7lTKPs2Ocnb2KEFrgVaT+7r5
	 Lo+gBhTZtEk22NDGH64FKlkBsj//IR4bkPyEPCyYWPGkCBh0ek9NhvBkGWAwSfFuQeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Iq1/pjLF";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B44606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iq1/pjLF
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efce145bdbso283479f8f.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808390; x=1798413190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ua7kzoqgHJzwQ/fo69dj/u796elWEWL9a/50qUDgUes=;
        b=Iq1/pjLFY84N2bNviZLiBJWYL1A8XkqRgfORDQtREYL9AOmVDlQM1VTHwO0Pu/2gBl
         IUql1grTRH+OS9bEzDLEKuU+y8YYDvbj9zAzQC+qkxlEsjgI+qrMLA1jYzyuWg+EFfNX
         acZIMGa+zLXRDYxOqNtAblPp7Eht64pkKVmfBBmtPgtOO6T24RzchgruTOKUxk/r8ubL
         6LqUgN4a/4YekjAvetcEIoz1JlTZesPk/R/jB3dQHunwW2XbEKfGgHb3PDrBt7PDlMZB
         EWAvQRqXfHrBxXbkDSk7UC4auw6b+RpEQpnp36rm1Bs7FzxPvQvb36N7DQPLqFPjgVyR
         fl+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808390; x=1798413190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ua7kzoqgHJzwQ/fo69dj/u796elWEWL9a/50qUDgUes=;
        b=cQ/yQ+rzRM82+QnT8cVAS9seIIe8LmdhsqkVoo7y2veUizTDEr5MjXtg+MNH7qyxf4
         3pkN5Mg0UrmdMJkSvsfq9wGdLyl2sSLMaxY7VfkXN+lYp599tBhBhP75fmsiioQ1g6la
         Ltn8ioBdf2+oA3flGi+fFeHdv9tM1SxT2HOxfsaFgms3wrVC+VOlMmiZSoSqSahxTulD
         6BDn2+uPPFGp55EeJGSjwm8JtMs9fE9o4GYyHtNzGGXnZbrOKI39V32WaHajOdDIz2lT
         bVNLVoABhdsFchAm67M3PSlH3bquVxJVB08fN5cqd0SXE4mlR2GIWjiM698k6EzAqLFN
         gU+Q==
X-Forwarded-Encrypted: i=1; AL+hErGAdqPkQKnj44V2JJBNH0TzgQoBL5GppqguVyQTHHSe39N1O0c267T0IcA5wgPP/p1bCsL5wherddun@vger.kernel.org
X-Gm-Message-State: AB4q+uFKBDYC8KXxIDPNNmlHxJR9uT816qtJ1056OZZ8NdU2LOejvGEQ
	KZ+uUdk57fhcNtfZEslzZKJMDAcAhxnX0myfUkaaXTs9G3+WVvukCLh4
X-Gm-Gg: AZFdTZeqcODvdrfr7owTVwb0M2FDOiR6YqC5T6MbjPOrAeDUYZZQ/5IcNqOqz/SUycF
	TnX+U4AoyfViBiH6dF5qtpVuPidr7QdZQw4qqukcDxKXqbMY1Di1gSB3sY/iyhgL6paFsQCW5WR
	8FFekli+MJKlaa3e5NtSzntgHwJUa1mw3RI7WYEffUDCZMRjq5TwNay7AvpXeBRR3oSGD1rCQiE
	h00NgvyLz9I+3BblKgPzh0ARSupG7JFdVe8eJLD7rxKYo1CW72Ztn9D52Pe+bBDkxobT/RbMtsk
	31ElyTh25x4N60bZxn3tHzSgC/BuhGtmsnJSgzoIMyLVNVDATmYMyL0EnfLXAJ8/LWBK4u0pZPn
	oqUVeqi6E34pf/VnzSrv0QZwcQjJ5hvelnI7cnXdhjDQ1zPhjPx69uGqKL8G7mVuyXh3A1I8Lc+
	1/BiXovnRJKszyv9dHhRdt6OdMdY3r9Rj0ulyjGa+cy84CurlIswWA/UYwAXsz1Vc2Kvwc6Zh2O
	xwR0ytOWMpQWU+yoYAGisE8JgjCtCdWOCUNFH9rrTADd15TI2OsR9/hjRluZepNx9KfGbso7Sw8
	jcaJIJ1YgN6Ks76lLDzOOqLRqcHJ6HYmt6B4XQajBHbXHlUWjS5OR/quPKl6YzV6BExwU9p2p/F
	VIPT7540Bdrzg00Bf3kx6CDD0
X-Received: by 2002:a05:6000:2084:b0:4ef:bc7e:8539 with SMTP id ffacd0b85a97d-4efbc7e8a45mr3495446f8f.30.1797808389404;
        Sun, 20 Dec 2026 15:13:09 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:08 -0800 (PST)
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
Subject: [PATCH v9 00/13] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 00:12:55 +0100
Message-Id: <20261220231308.40951-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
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

v9 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v8, Jiaxing Hu's Signed-off-by concern
on 12/13, and the human review of v8 (Jonas Karlman / Chaoyi Chen on the
IOMMU compatible, Nicolas Dufresne on versioning). Same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v8 (series-id 20261217001735.3242899-1-midgy971@gmail.com):

- 02: the NPU and its IOMMU nodes moved from rk356x-base.dtsi to
  rk3568.dtsi -- the other SoCs sharing that base (RK3562/RK3566/RK3566t)
  have no NPU and would otherwise inherit the (disabled) nodes.
- 04: the NPU MMU gets a new compatible, rockchip,rk3568-npu-iommu (also
  added to the rockchip,iommu binding).  Per Jonas Karlman and Chaoyi
  Chen (Rockchip), only the NPU/ISP MMUs (v1.0 revision) have the 32-bit
  DTE/PT fetch limit; the v2 MMUs behind rockchip,rk3568-iommu (VOP, VPU,
  ...) support 40-bit DTE/PT and work above 4 GiB (Fluster-verified on an
  8 GiB RK3568), so rockchip,rk3568-iommu stays as-is.
- 08: the core reset and IOMMU detach in rocket_reset() are now taken
  under the device reset_lock in this patch; create_bo checks
  reset.pending before allocating the shmem pages (fail fast with
  -EAGAIN) and again under the lock together with the map, loops over
  max_cores, and the unmap error path also holds the reset_lock; the
  device mutexes are drmm_mutex_init()'d so they live as long as the
  DRM device (open fds / GEM BOs outlive the platform devres group).
- 09: rocket_postclose() no longer uses continue inside a scoped_guard
  (it bound to the guard's own loop and fell through to a mid-DMA
  detach); the loop now holds the reset_lock, iterates over max_cores,
  and skips in-flight cores via a flag.  rocket_core_detach_vm() waits
  for any in-progress runtime resume of the core (rk_iommu_resume() ->
  rk_iommu_enable() dereferences the attached domain through the device
  link) with pm_runtime_get_sync() before detaching, so the domain
  cannot be freed under the IOMMU.  rocket_core_fini() masks and clears
  the NPU interrupts under job_lock before synchronize_irq(), checks the
  pm_runtime_resume_and_get() result, and only then puts the reference
  synchronously.
- 11: the create_bo error paths use drm_gem_object_put() instead of
  drm_gem_shmem_object_free() (the latter bypasses the refcount while the
  vma_node is already published, so a racing mmap could hold a kref on
  freed memory); the below-4-GiB constraint is only applied when RAM can
  actually exceed 4 GiB (totalram_pages()), so <=4 GiB systems without
  DMA zones no longer get an unconditional -ENOMEM; num_cores is
  published only after the core (and its locks) is initialized.
- 12: reverted to Jiaxing Hu's original patch (no -ERESTARTSYS ->
  -EAGAIN remap; that remap was dead code since drm_gem_lock_reservations()
  returns -EINTR, and it did not fix the partial-batch replay anyway).
  The commit message now correctly notes the -ERESTARTSYS replay risk;
  a two-phase submit (panthor-style) is left as a follow-up.  Authorship
  restored to Jiaxing Hu, his Signed-off-by kept.
- 13: the constrained ops (GFP_DMA32 page tables + 32-bit DMA mask) now
  match the new rockchip,rk3568-npu-iommu compatible only;
  rockchip,rk3568-iommu / rk3576-iommu / rk3588-iommu stay on the plain
  v2 ops.  The ops table is static const.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this series (branch v9):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%;
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG.
- local 900 MHz / 1.0 V DT (overclock is downstream-only, NOT part of
  this series): identical correctness, pure inference 5.6 ms (3.1x),
  0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Weihong Guan tested the driver patches (05-12) on an RK3588 (YourLand
CodeBook): patch 09 saves ~25 us/job of submit-to-done overhead
(0.82 -> 0.09 ms; MobileNetV1 13.5 -> 12.7 ms, SSDLite 40.8 -> 37.6 ms),
same correctness, clean open/close; Tested-by on 09.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (12):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  arm64: dts: rockchip: rk356x: Use the NPU-specific IOMMU compatible
    for the NPU MMU
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

 .../bindings/iommu/rockchip,iommu.yaml        |  3 +
 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 +++-
 .../boot/dts/rockchip/rk3568-rock-3b.dts      | 16 +++-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 31 +++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 10 +++
 drivers/accel/rocket/rocket_core.c            | 68 +++++++++++++-
 drivers/accel/rocket/rocket_core.h            | 26 ++++++
 drivers/accel/rocket/rocket_device.c          | 29 +++---
 drivers/accel/rocket/rocket_device.h          |  5 +-
 drivers/accel/rocket/rocket_drv.c             | 73 +++++++++++++--
 drivers/accel/rocket/rocket_drv.h             |  6 ++
 drivers/accel/rocket/rocket_gem.c             | 88 +++++++++++++++++--
 drivers/accel/rocket/rocket_job.c             | 80 +++++++++++++----
 drivers/iommu/rockchip-iommu.c                | 34 +++++++
 14 files changed, 434 insertions(+), 50 deletions(-)

-- 
2.39.5

