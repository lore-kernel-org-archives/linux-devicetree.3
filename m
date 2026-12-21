Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854238;
	b=aMFzGL31OnTB7xxCBE97gefoZE6iTSNjq9Zi8aLbyLnfm5wqLNSnHzNKjdDz6NbimJuY
	 xexXqS3Hk4da3GB+YnTDTcPYU4cwuRygF0prADabxgQ8KpPa1V1hoY0kSq/Oesxd9S7UG
	 vLPjksmyAK1Y1/KzFBeXGBVuvmza1KgzEBBNnKoj/YcLHXMsEGA60EpVz88apkRSh4T3D
	 fwzbWPVdjk/gSUGs6REDbdKU5n2n77+80nAwd4wUa8/DkDN6jR5eM9CsdvRv6eDIZz2RT
	 YP13jPu7bG1w7S60OhPM9i3xRfsNQ0kCQgirTDAE6xIcTqTyX5UNWviOZE+0ULWE2zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
	b=C/O14OGJNoWCoW8m5esomXGTIfgEtx4Jb3Q3tGWurrpBrx9uVnldpizChkLoeoRF2pik
	 CL7XQnpVKIRJIn4FNkE838CJhrT+pPMn1CiP9Aq1t5Cf/FPoruwougyWz1W+HxNvQCaS3
	 VdkkJn5ZJgnpXZFrUrL2EJ7KDg1oWVF3dPiur4BLNVmtw4n52quduKIkFTViD3pQ4wlAB
	 KIL5uuV3+zDwuo+9h6+0Plb+L4hQjhH6P4NvGQPWpo0WHFJK4dlxscst6cwOMZJp9QrFz
	 /EwRSPpguysFed+YMDOeXhRUmJ95ErXP1QA+LO0czxiSC4LkGz89NdY0evVmfQbjYyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qR7jnhYL;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0416E606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0416E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qR7jnhYL
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so532845e9.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854236; x=1798459036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
        b=qR7jnhYL7Zjgr/N6YHduXfTi/rh4gm5hywjghe6AbnWOWd1ccR37O+rzECfsIqA4Ff
         192NpSvvsF+uZpqegqh2JgpFfUCOtJASGbUjk2X406OS27tpY1/0p85Os9tC4gazFa7N
         RclN4s1vGFYtT3VivoZNIzeFFi7B4TDG41CT/ax8d02IZthjZVA02dNbhFMIKbiMi5zK
         HaFGPNJf/UDuBPxfgf6CNOGMxNdTXtLpwoBs9vevhu0GYlcJ8CYvpiCprvOcl+eAk8qI
         T21Xge145XbfadFn401J09LoCcHb8zrCHYapelK3MEcxxObXmkVj/xlDa+RqeznaZ5GK
         QpwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854236; x=1798459036;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
        b=MZv1XcGERiXeRa1Nc85RXN9T47jWhtmjLHmFEjap41HHfiIG9y/n2Zt5QPsnBGbPrn
         4V5OevWR7m53sr6LZ2paeaNYv9aOgpXmW5PiSPtfgZC45I2QNB7T0RzGKYIlprldYj9k
         hA48ZNtpxaxP9LR+8obkMgfwL5blkxA29PgTXkcjp+L3Zb/3CSNg31WfALiRytz8ue8G
         P1JD7XHtgV5O2Ny5GAGnaxD17yChFQ2DWk0ygLB3Co3u2f1bBg7zoDGJuArO8wiiD1H+
         JyYX00DcCZOgn4UbMraeQibwBEhZmuf/BqrdJTkpVREEZor1FT0CPw2+Rme1CrACtlXn
         W8og==
X-Forwarded-Encrypted: i=1; AL+hErHX0xJG0xZCsEVq4timniNtcvYlxss5gg3Nw6fClTbbpV1s1tp1vCXvENaBQ8n3xLgPrnAbO4NEZ6oL@vger.kernel.org
X-Gm-Message-State: AB4q+uG0E4F3geivE/5KQmk3gqnSw1Fj8ps2P6PsfuD/k3cMtsuN/Sq3
	D+iFsVg5xBgOUodIGOWPoAYlW6L8PTbSstCNwppfS0FmVOcVucOjHsHt
X-Gm-Gg: AZFdTZeBIYp3+oDo6tRH1KgKVwViT1ynB5eble0hVMHO1AHaV3IiY1Baw6SOWqytGd6
	/a8zQxkj7pGdGQb2ni91fNdg1yT05ZG0i5YUaPRkuko4LdJ5uzH5QcPyclj7KDjWdRbOShG7WHj
	aZkG7xh/FK85mJ/c3OAJPtlYaB6hb+W+H/3W+YkbDlxnp5yZ37neOgXh40bbyiwd7rz9OYqbsLY
	GlScfDzMVHf2BdniMFUOlwxzhv8cGWZnSHZ0XEXZggp7pGOYA5ZKSzH/308IfsuXdmGnUlpkPZi
	jWy9lilg00shhrdD/rURjE3AfZp1ahRCVv8+0AtNDwyjXHs1gjLHrKDaOgCnSUH2lCZgqoYmBPB
	Ji9h3qJXpo4e1o8PkGVlOSFjyiZXsFCTcUOBT1cftWJuhZxdBU41cFRCdpjW5srKNuVerx5z99k
	xZDKyJtg3LzL29fZcozn13y3JtfsgQPyWrUa/oibQRlRkT9d4ISZZrVj3QJLMGrY66a5vNJGDp5
	TDBuijM0FacVis9om219QTfo02x2/DdBFlawVodyXyWYmoGYJ7f5OrIY4xC8q7WJ+IBrrqApUCT
	3BkoKfeZKY3RaeoOxI/ireDHPAFDKWQPyNN2/G4x4Fr/V2cna7m+gOioqCXLMJZ3ZabQ5vsZ2si
	1bSSKfVy3qph2H+okuK4pYg==
X-Received: by 2002:a05:600c:468b:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdb258b829mr117197845e9.15.1797854236317;
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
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
Subject: [PATCH v11 00/05] RK3568 NPU device tree support (DT series)
Date: Mon, 21 Dec 2026 12:57:09 +0100
Message-Id: <20261221115714.99826-1-midgy971@gmail.com>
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
series ("[PATCH v11 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8.

Changes since v10: NONE — the DT series is byte-identical to the v10
DT series (00/05); v11 only changes driver patches 05/09 and 07/09 of the
driver series (Sidong Yang's review), which this series does not depend on.

Changes vs the DT part of v9:

- v9 04/13 touched both the rockchip,iommu binding and rk3568.dtsi in
  one patch (checkpatch: "DT binding docs and includes should be a
  separate patch").  It is split here into 04/05 (binding only) and
  05/05 (dts only).
- The whole series was run through scripts/checkpatch.pl and
  scripts/checkpatch.pl --strict; no warnings remain.

Same base as v9 (v7.4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact DT content
(deployed as extlinux l25/l26 on the v10 and v11 builds): the NPU probes,
powers and submits cleanly on stock mainline
(v7.4), conv2d-cal int8 maxdiff=1, MobileNetV1 int8 top1 match
(class 550), 0 WARN; Fluster-verified above-4-GiB behavior of the v2
MMUs on the 8 GiB board.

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

 .../bindings/iommu/rockchip,iommu.yaml        |  3 ++
 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 +++++++++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 33 +++++++++++++++++---
 4 files changed, 67 insertions(+), 4 deletions(-)

-- 
2.39.5

