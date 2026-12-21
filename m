Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844552;
	b=nltCthznOMmURl91nsfk28oFbWYJP8wpQQ43xBVG/dO7y2K7ZiOP3RVosNa2G3USfynT
	 FljLk6M52+7EcU5g+Tsid3ESztse5asJQk3J+WRHz4PS4cCraQWHxkkCBd+RYefRTY2Mx
	 ISlPLTKfEQsFbJR1NS9mNEQePs7yOXzoMfkoBPzdJa28ge583EL6ZHnzB6+9IrDFys7Yu
	 ByOjoQfiJF+f+VFMmm5hhebIBo2KUJr5m0W6QV/1hifkp6UyX9FtJWr6SD2z8jYALxWWx
	 Dm2Dup+MkCClvbQeGowo96yzhRMZZHruQBzcgHkRQ/eP2R1UBa4sT+bowE/txCNe2BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
	b=cEKlgWUUw26XJrHtP18C5/khDVZG2xSWUe1dFxnHYkx3U6JiBv5lys76XSW51BQWDQpE
	 yzr8B/wjzn3d46x56bqlJZE1e+X5uCxULVl+cF9/afDn2u5EnveSfBufxyEgZliLmv83T
	 RKQwPKqmcoojfYUvc4j4cW3U1BShoUxLUdLkkK/6RanNfJsybRQB9+lEQ67HOrtUGwV/g
	 4BaEG9zXGO+i/+vyd2HiKMe728v+U3bDClgKQeTYlOQ3B5JNQN28eAxvAg/Xb0Uh9kCyy
	 pg0QK9ebW+NN+2TmU5TMuodOpwgs/4DjHCZgVovKrTYxpjgy0o1yVudB1XQZU+AkMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nW7frGUD;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504ED60A380E
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 504ED60A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nW7frGUD
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so34643785e9.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844551; x=1798449351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
        b=nW7frGUDuDxWtobSF3kKd1cMqs46wkBYxB2/zjIWS40Tp9Avng6J5MK5RTqXD7TkiR
         Qw9JL6L7qSPx0YbDrzyfrj/gmEnLBpG0qKDlsZgU1hXGGZ59hSVynt8trk+0v6F7e3IG
         C/Fkpf47CjYwS9n6BU2t/CPD9wc4xPoU2GApu/S8P4UrvzD9d96d+7oS9yBOCGYQSmsj
         +XQ+LRW1bGCXJP8f2Z10Ud+M1aOds2OCpK25f4zy12RyIfqv+Q1pjINv7YMVHeG5QkDH
         tp/mupj/+Y3FV9NT7Sn6TthYPa2k5pYcR08ekh8bUQx/8XOwPt6wPHZMBTRHVy+yeL35
         AYwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844551; x=1798449351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
        b=E3GogrlcEu7wEvEalKGO9To5ttZZPAQQpfsTB788rJ3KibLnmvJ+GO1vnPu8j7QL4X
         M9sR0ynYBx40Bavqts6QnyycIyjtVLJWzVkoCvUtYiHvDR9qOuKHFqG/zG8gLLKHAVfd
         66O1FSZcSMmagNtuaX/Hw9c6SQA5cwWU6pzay+SNkvesq52hYLjltTu1KVI6WN7SBEkF
         Bx1nWd+VpyFDZz8gl4LPfJyjTbXNdt2VBZN0eYSTj1hXLWgHSojwm0ssbEOU23AZ6vaE
         SgxY8HNfHP6UJaY8/skqdF4IpzGExj78GXapJ6HQo408UAxLnoEaDFlUjJID+4r1z0Mj
         rhNw==
X-Forwarded-Encrypted: i=1; AL+hErFQ/bnSp/ixp0P219qx9i0U+tu2mZMAHgnWufaTHvxp9xA6ve9mtfLfuFOJuM4/QI64UnbwjMCBxf7W@vger.kernel.org
X-Gm-Message-State: AB4q+uGlf+3zWSDH/7ny1eTd1+ZSoTAyO7N+IEs6N1S3fJEyl+A+iUXA
	4wsF1D4F4gdWsu/Nysv+eAedLnbZQ6aMEkmtvk9cxPoOiZt2/mqvlQBZ
X-Gm-Gg: AZFdTZelpCPWg0fLDPoN8bpZvT5dOG7+nHbAGum7SuDhhOqC4cnUO3lLt17fWR3sPx3
	6lnHXgDcfQb0qanU1FtzvqUenSyMhIhRFx6bbPkZXEuiGfFy5QeKmqI8AzitO4wbxFnG1KhKApZ
	/Iuj0e4EedwfJEWglbjPcozzy2zRgTP594idLx4P5vi9VjMUL3E11jQ+wPhQ0405PEfOYoHeQLK
	oS4Q2Led3uyqAeSA3hYnsJEreh2TTSOlNl48G3rjKB11nx8DDmIVktLzhRvpsgElCrHeTu7GQlL
	Xw5O+PUCyWyY+a95fCpRE2sx7ciXiZhci9vcvYqveF0cvC13CqoMAndkit+3OC6na2hfDQjrmVp
	2WZdBowhe2u1rv8g9fBurWfF6Ss+hfOHPlYz8Kc90rA7wkLT2RZFkRlQputVlYqBl3Hu/JCOqsN
	hYPBBZRo9691CI5iaAMTNYxgKeeyynB8LSPworh9rYzO9dUDL1yvR0cZt2f7tUPbUYf0x1tknkw
	5H4HY5uInQV22PMuqzCNV4U7LyfC7vmAQg19x6a4avJHIufEV0WB+BEASgDmuy1wAGmNxoGV8Rl
	kvcqWHspZnWhiefEHHUOsMWYnB7bXKi12Q+Pj/9U6tzP2jdhNP9Ri1vqJ9vlYVniTR5qkdEwgWN
	F8AFyR8718nEvrgek9ggITVkhQXfiw+yxxfEDg1DUdQ==
X-Received: by 2002:a05:600c:6748:b0:4bd:94ef:40a8 with SMTP id 5b1f17b1804b1-4bdb259ec78mr101595225e9.31.1797844550627;
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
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
Subject: [PATCH v10 00/05] RK3568 NPU device tree support (DT series)
Date: Mon, 21 Dec 2026 10:15:44 +0100
Message-Id: <20261221091549.17221-1-midgy971@gmail.com>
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

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined v9 series per Krzysztof
Kozlowski's review ("DTS CANNOT go via accel subsystem"): the driver
series ("[PATCH v10 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8.  Please use b4 or a fresh thread when replying.

Changes vs the DT part of v9:

- v9 04/13 touched both the rockchip,iommu binding and rk3568.dtsi in
  one patch (checkpatch: "DT binding docs and includes should be a
  separate patch").  It is split here into 04/05 (binding only) and
  05/05 (dts only).
- The whole series was run through scripts/checkpatch.pl and
  scripts/checkpatch.pl --strict; no warnings remain.

Same base as v9 (v7.4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with v9 (identical DT
content): the NPU probes, powers and submits cleanly on stock mainline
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

