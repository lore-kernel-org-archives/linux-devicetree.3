Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942837;
	b=nHXqdYcoeL28cHt8pCYnkjccK2FC3aFntRsWiA+1UzpfObXu48VSVjobzMyfjC9BtIFq
	 4WrtryDq2W6hro958qAhf4n4rXCms5cPbn3qlGGx67lnnOvIfULlIM2lmvBwYPLGLoDh/
	 QDxq4rPMzO/aczFzGOsYkDgoBhWZBOEOHg+tUWaiI+udJJtSEvKLyTuVJZxZYGa/C7Rnb
	 1UpXcawsU7lzP3Zqkm1d4f7bIlhYPS2nTcZJa54BHDfu3SzQAsnVnX63chFaXHrMI+WxJ
	 gAYvDTZO/HsEpQxkKNuiEoC9Pi3qXT8a9k6CK4CYLOmMlOmoTtcO7ZoP2wCtBTUR7kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
	b=qmVsbJKuZiVjmkHy+4yXYtNBahChw80VSYtUdUaXFiBiDJVkpW2TJ8NLSpfeTOBc3sDY
	 U9DR4qCQ/XohAUm8Ou3Gx0IOtaX/fA6bdodeIoJ6jLsr3I8FCAAdkb7BUa5wcnWMq5JdA
	 Ic+LmlgClWXJtT7Rjqj5Mi53BI6GF+Pd1iv6kt2vPa/OpmJRN/CtW2Rf6Nmh+TCg9tFs9
	 1AEzKFMV/pF+5/9u6+IHvIDjhjhUorVWTG7DYaZxSeH3UoXx1TYKhQTuKcEp438jfvv+t
	 AmhcDwQy/OFwaxJBrvAASgUaCYLvh/ZGQdQsgDabmqK94S7XsOVWdaK/Q4TpssRGZbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpBv5Rq6;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5CB606A6AD
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5CB606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpBv5Rq6
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso494630f8f.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942835; x=1798547635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
        b=dpBv5Rq6Va7kLRBlHtgwNjX0S4TIMVJobxPA4yDIzfaJXnzcoN2v2Iet51dZSZgpU6
         0bAqXO2LM0H+bDxVrVrIAtcIb+Ia0FO6vfWU1q8h0c+4ZiSz32tJllcnoL0H9+dkyjkA
         lGb+DDLntFxGVAcHd7LsyijqJPVGuZjBnDpnsTkAM7Bg9eq31w/k4ts/yLg0QYRO58nW
         +N6JobIdfNIhJ/dOjM+GuWxW+WT/kfLQInQ8jXCSq4+zp5PvL7JNc/DB9e/X6kK7RTjH
         l9sLhikHJH+f798JkSaiiqN7zRs7SEyD8lsJx/IPFbgfDygc5uQCwsSfkwU+niczViTF
         r3jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942835; x=1798547635;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
        b=d34IkEqat0iou7L2apbpnpKohrm162wgO3P80wCvLO2gd+6XhH+vC/vgF/eWhNIDqD
         EM1roaGp35nv8+DmRbOQj4ci1/Y1M3Q9RhOQD8yrXI5zUychEwXmycW/e6PKPLERTHCO
         ggWnNuC6eBbyTRXmGh5IdUAqSkKyccOjuV3cUWmnlYmYWZmpjNMP2kwio4SrtvdVAQ/B
         iPconjncdjWXnbQZVJkKyFm86o1vzyaaMfObyky4F3Wk/UYDqxLmMkmrhEB9iRNN3f/b
         uWf2aqsplB8Ifpb0voo56mxp6TsdcuyJA6n85DS3JNaqaNuXuu34ffYvM86FvKwbXTD4
         CylA==
X-Forwarded-Encrypted: i=1; AL+hErH2vf0+sC/C+p7s2ibDgi4btNC+mllfWCKounmxZc2K4VW06YGDNU56GjrPksZ+Qj0emq2joM9X2ZId@vger.kernel.org
X-Gm-Message-State: AB4q+uF4TtczrG4ho9RvgP0uXavMPWGMQOv11hlq0ePbzsK/TsYk/g0F
	hzlClwPNkIDIP2DgA/GT3FS7+LVLbeihlBO9Nz65dXQgS1kRKlsdXSF7
X-Gm-Gg: AZFdTZeVWpHrdzr8kVkmQhkbmAw48jlexBI23k+ATpoVlSZZ5v+SbT3wYDnCEFz9yTi
	Z/y6M6kuy35pxEOR2r2ceZHNP5UiEcGJUH4MUXbmfGtPzdPJqpPfzedKlUamq/iEJVDPOcLYpTc
	Ex5pjbaM4+/IpiIiiI4Zxk4G2uQ8uIYVdJ/KXY0j3EdrCQl5yH5LVRXSvUeE9JzR2Tb92coOjkd
	ndiEpgI2SvRNpIR+i7Leqah8Pcg+51wulfy8bKBJep09fTxYjZcUl4OGfP/hQ/qtd3+yjsQIZ1b
	J2X+99aA5ulFMSFU75jV4Gsxa3fjHhyxdNKh4eCgCEv/Q7obFxRos8wG6CZY4xdUpaRvxBBykPg
	BhmflE619Wpje6Hgw4k6LfDFNB7zxODHQXBVrC31UCV1zwzgzXlV5uOQHMveKnaoyw2x8FLZEfP
	mHO0Ar0pQU8hyEkw4xSgJbkHrpHoBEOtsSw+OQWoZcM6fwk4ijFGjCXIQ1NSLNusE6GnMDhMoKy
	oLVMKYeGCPDuOcGpv/D9av/RZc/0pFcRqGKPkSU0DIivGPoqbFNE90oO1fQaRoZrQ/7kwvtZIbj
	P0sk84JHj4l9tFATODF8xQsywmr4asywE02ic6bPKojAoJaCtIh2M7OsC9hKUW4SESmGlEuGNQK
	Ytv7FYdTUipqhXlGio4ho
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id 5b1f17b1804b1-4bdcf85c52fmr39421485e9.2.1797942835255;
        Tue, 22 Dec 2026 04:33:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:54 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 13:33:49 +0100
Message-Id: <20261222123354.89289-1-midgy971@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined v9 series per Krzysztof
Kozlowski's review ("DTS CANNOT go via accel subsystem"): the driver
series ("[PATCH v12 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

Fresh thread on purpose (b4-style).

Changes since v11:
- 02/05: commit message and the rk3568.dtsi comment now reflect that
  the RK3566 has an NPU too and works with this driver (Jiaxing Hu,
  TaishanPi 1M), but its MMU is a v2 revision (rockchip,rk3568-iommu)
  while the RK3568 NPU MMU is an earlier v1 revision — so the nodes
  stay in rk3568.dtsi and must not move to the shared rk356x-base.dtsi
  (Dragan Simic's and Jiaxing Hu's reviews of v11, 2026-12-21/22;
  rk3562.dtsi does not include rk356x-base.dtsi).
- 04/05: the YAML comment no longer references the driver series (the
  binding stands on its own).
- 05/05: added a Link: tag to the Rockchip lore thread documenting
  why the NPU MMU is an earlier revision with 32-bit DTE/PT fetch
  (Diederik de Haas' review of v11, 2026-12-21). All other patches
  are identical to v11.

Note: 05/05 depends on the driver series landing 09/09 (the
rockchip,rk3568-npu-iommu compatible is matched by the IOMMU driver
change); the driver does NOT depend on this DT series, so the DT
series can be applied after the driver one.

The whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict; no warnings remain.

Same base as v11 (v7.4-rc4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact DT content:
the NPU probes, powers and submits cleanly, conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match, 0 WARN.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board.

Midgy BALON (5):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu
    compatible
  arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible
    for the NPU MMU

 .../devicetree/bindings/iommu/rockchip,iommu.yaml  |  3 ++
 .../devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml | 15 ++++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 16 ++++++++-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi           | 38 ++++++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      |  9 +++++
 5 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.39.5

