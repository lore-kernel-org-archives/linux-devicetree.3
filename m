Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408707;
	b=nc1KNbMCswfdJ9x2fEwVm9k9PrYWt3gD9aHSwH29+p/8RoIY62jBr2ctfJQbpQ6yCzO8
	 bjL09dJynS75x+LSGErIFp0Mohes2/E0ug4KHy4hmlAuDtjZBzOVMbF+Jz6Q1LlIXHYqX
	 QDFjbZirwWxObvzeSwayg8ltqVPDoOtlYxY5APZFB/imsy2BaE0HST7OyVlp1WAOcwuze
	 /E7Jqb7f8M1+Ithg7pYsic2Lzmpq72J/7xmd33ZUXBKHlzrOIrw8w0bBx/YmkNdpSvT+Y
	 NDRmw/UO7gcS4alwEJ51yQD3bDxRvrh6hGWj1V6dekdKMLjNn0YyNIvm3CQez5UJIBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
	b=10yUpYb5+iDrCE6rv6X6bE1QvHBKM1zbRvyJTHAoH7UFfBWqnAf/uGoySWuPi1DiYNIa
	 bkLLvOsnNQfu4eUfo8E6yy10Wy2Fey2kXrimBorhDficZDFeqmyU66ECiSqdueFXFfsWo
	 J6b3dAZ3HSuJ16mz+5v15qe5Be1ndmxmaoIX6/bAphjxtvpEtm972U5gIfCI+kz4nCYML
	 KN3icNovjiUHjg/IuKBJEYdq0blX0mVdUbxdjlTlSjloSYzpveDuywzSpcDz0HtSbzOP9
	 GYxTs0nwtQ5DQ/0Fw7ddSaxnJ4l2XZurwmwjcOUgzLzFB+HTceG7sIWuISj22yypuKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABp3QBwC;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA748606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA748606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABp3QBwC
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491971ac844so1277555f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408705; x=1798013505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=ABp3QBwCYuFNs4OIVNY+uMNEmLHxPonAVa+nDDo0c/WhR8UKnzBnXqP3EJ78mDzNMq
         O40/Er6JIQWphQpO9RtTB5twg2iwc3jRTtALuXWEu3fJ4/DXeruBqfpq4nqmr+RYP5Cq
         Pcn8nGzGNYv6p5RUCxwiT8QNrkyKpC7UaUq1N2Bexe1xIuarMmWm8AG8N7SxVJpt5biK
         sdvzOXJ1WUqDGrorqwI0VwfhyAV8g89SmmpeNeNz7xfgrJpj8TBou/etpwGEQPT/XfyV
         qvqjODpsnvpy6IFC5CllH1Z3MFxqXTkBjbFsJmZiHocBxh6Z3wogaYnxWJC64sJATdrW
         gz4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408705; x=1798013505;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=w5ngSBCC5Ol9My4Ihgue1PqeVGaWcjldDb6MPKp+1caYB4lGchB/CBtgGElpbmn8q1
         ABSgHzm4YtlGI8cWgjlZ/hH8x6uF0Iw9qHKO0D3nB+hEybb4tK7EuhMkZDbH7zNx4UU6
         Fjd/Hhds602GckYfPqpHLhH5+MTuKhr60gU4in+I/V6/qM4gCkXWlN9ZTM951wFiwTu8
         fbxHd8lYIR9BqStnCyAXRZJpIo5H6iaHzU96v0/CdcW6IVlmvT9xGcOUfnmemcopLpBU
         SIe9QsA4cFqExu/XNr9ief023BLavWi8za1jV707/wpkPkubmYPVyJ1nH5MlidQ/iWuI
         DKHA==
X-Forwarded-Encrypted: i=1; AL+hErH0Getgx6TJyHCqrPmS0GiFXml9cSiqpdkI7naXsuc13FbbfI8GYVY3pKxs+POKIO7bvfWBgWpqRSzP@vger.kernel.org
X-Gm-Message-State: AB4q+uHT7gTI53qvOvUihoCo38ZDHIUiGLz13ZAniP3ttbF34j3P0xZH
	ES4gqgYiesuuahm2mfJQSBi8ro+Hdxe5m9I0rE2qkedmGDZYzEBgIiy6
X-Gm-Gg: AZFdTZe8bsD+p3ccToCCu3jrl4jQoNymm3boL1b8NQptK38gUMdpYMaU+7H6xs4gYW2
	71fEdgFrvrSN0muEt7vWpM6r4bR3aYYiIGcMpn4L9XXSslJLIUA1WJnU7Nj7rJp9MlUPUKfwIlG
	VHw92nLLOHOVSiqBT8YhD0q6MtUiYmJNqzjTqYN8AR6JGpDBwsNm/wy8BNTKcj3/vupt31pmC1K
	tmu1SSXXq+xj+/uF4mYzNxvPu2sMdZEdVxvRk1NRvVU/2+BD//Ik+2/1UfHLZgH8B4Ezj5HYRtz
	iwxuFaanHm8DtPkdk91YHNyL6p89ID0l6q93O2dyOKp/ppIUbrJO7p4meqp/WhvAqxkULLcAgWT
	TuXZbZ1oJCeiA+uICDnZvPkC9EYrnG+KAxStaonn9jO4PtaAeu+NAG/xb3XEymsD1OvtAkG9TWa
	qSuC+HshQclKlHla0f6pz8YHZiRuANDtxVonb5uhRyUc9hHkcdbuOyUZJEJLlUqp5BNQ+zsA/1K
	zEHLU+vS/abC+rdJ3M6hPOGz+mt6LB9ORDoIC5/RjR4gaHV6JKIG0oPN2tKBs8DY9sN98z7/ouG
	nnlnivUsiJbXbfQHCKBEvqpUXezr91FtZarGineoXxYaMM91HI1gvmhweFnEQz85Azg3HbwWNGa
	CMjLEvmzNy0OyDds4h1xE
X-Received: by 2002:a05:6000:2087:b0:4e4:5e8c:5270 with SMTP id ffacd0b85a97d-4ea7fc2c8e2mr2388948f8f.45.1797408704779;
        Wed, 16 Dec 2026 00:11:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:44 -0800 (PST)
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
Date: Wed, 16 Dec 2026 09:11:29 +0100
Message-Id: <20261216081143.2332759-1-midgy971@gmail.com>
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
