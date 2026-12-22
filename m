Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947086;
	b=Rr4OBjD4OY3WPzggmm4+3R+KhfBq5+zk/OT77LkoPEVqD7nwL0/klmLbyyNjiasQ2xGn
	 n0paPEuLVvhDrTThxqf4Ccekr7efWJ2cNhmQwK4RnPPkNfIylIIVoQEVU7oUt/dyLCklF
	 csEDYgVTgU0BGptYU3P0kqlcikNgI4lXdtd/hgaThbkfs62xZL2I7cmimjY/8UYLXQgw5
	 7U/Z8N4YV2AsYs0KTAv15LzoCbtA3JrDCf7BStmG6HvkmaaeVfZU48XlweJ6dnJHyAEkk
	 PlMhH+4v9bHZh8DI352/meFxmO4VrHhw75iCOBcmn13XS1NzFsj4d2efZDtI9G/+iuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
	b=hZWnnxJ2wd7ztMXfiiKPDbFEnVfkv4VZ18DA9+h0OTm6B9Q2+Nj5K6aY6LZfBO9Jm7KJ
	 BAXuYTVKk37ODzQ3kKbm5fpVgvBwyaHz0UhJ4Dvvhf4R/kKBurRIs07IV6T3yiEv3D+eY
	 OZDSGFjAZUkXb81Oms7cTPP/JpkEueoab1GWYBJ0ue88mbhIq5q0xb5rN1vP3DHyrjw1j
	 UfEnAe5nNYC4ryOP+SJbGf6rUPQjH3oSr/e36knNGy9DWRgE4/aLVKGZIo7/1HFkmcxlt
	 5yfJ1vhFNMeq8KKOUqX6hh4mmHU3MU2t05NQsb3xWaPFU3sYymroKG5DkrIGdjzQ1gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdfGEMNU;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F75A606A6A1
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F75A606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdfGEMNU
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso7011545e9.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947085; x=1798551885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
        b=qdfGEMNUtY153hYcM4Nxe7AuXT55Ta21QsGbTSJsGhfxBnyzqX9dTpyOHFUNQaR4Gz
         iXUxz9iC5qrTEVe/CU4J2oiSUD3TtySvzzSSLD/Ua5HLgzqY9JhnRiDu6UGFP0HfeSHI
         MQnKSFHeUM3oXC2YCQMNCMry1aBuqgWcOX+AgEY+/056QNJ/sU+wshgWdQWjhsx/FBbW
         0b1AfA5O0mxRVSaUVLAosWy5N9SCkIg3lDA1RwpcGwZYMLtXgM5O7HCkmZcepl9zn99S
         7sMFMrwnR9yauKp1ws7oBfOQNqkDtUmVSO6UlvdEAtgi6G6hfM0H+A6ibNC5bmEWaQaC
         l6SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947085; x=1798551885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
        b=MJq73tcBVWdb6DoGzyBw0/wUhQSn0gfFsQKMjt7Kx9Vvb792bVtujbtmmpHNjbyUit
         FtaQwcXf5iJjg03pxPdEZZhUkPF4lB6vtos8vkEZQpCs0zt/MgsbeSMs5Pzx7gen29Qg
         XDRiM23EBRyFKynBS6db2vNeldj3pRdsnf+8ZK+Gq5HaqJNp4JKhxc44lmvBnEF2jFnC
         BbXXV808tJU3gS3jG1r05bhIgybD91IqbSwNbZ3ZAbrR3sllR+WugcJP80fVR9EROEVG
         1QfAoW+rLg4grNhTOcLaHsonuTC4E2u5qmAwrsnDQdVR18stSepE9ER0dMknsonqe0kk
         f4CA==
X-Forwarded-Encrypted: i=1; AL+hErFYdAq5zAj85GZrrhpgWaOwroC3TehyTYN7e9w9VG4PocV6b3h07qR3CXnkbmOTGugQTB8DIzZalQRg@vger.kernel.org
X-Gm-Message-State: AB4q+uE+UDMUra8R1F8PU4Ski4rOcoH+4htRy5cz6g1K5pJG+D2z3jbk
	leNN7FNQwimMNoHVEtOhRh2vaY3p5YadX0rG90kCyObtgYki7O3vMuq8
X-Gm-Gg: AZFdTZd9tkeVNH4bnQ8yh6xZGq0M6FVPVDRXUghhVjswU8wj36hqrqhLF5SZTzFXBuQ
	p1lZJPxFVDv8aoPvF4o/LM07e0Z72aMqsQ7IvvG0A9tBH7ew0aFoBZki7Jf8EOVDTsSsjCesIml
	2pV4sicTMy2ZMfE7wXwIY/Z5zSwwwqcvt6C222h7IBEG/w5ccWZxfGfpQjy/D2G1ujsilGBVM6P
	wBWz7U+TdPljV4hSSd4uIia71EBEiCmhXxwW+z/V3dZR4q2pRd1N9KGB1LgkyAoLY3xk7156Ede
	BuH8u6CeBdSuvzifO0wihRDNakGci3sCCD/dppoi8pslMXkPHA83DEGOZmpj6o2T7vfGDRr5Teq
	ETtGojKaeE9V8m6MohUknh6knpEIBV1yLRKwqsapoXxtUrlxKMw5y1Tyq5TGJE2nu8AtsxSqWVk
	Sa3S5poLsb2wnXwW3EIIawYJhdsWaYaSZ/etcF/vcloVsRXE7xKOeHEMv1qg86vX4QZ6V9F2wCj
	L/Ne3SpAXUlrE1/LZIL9120/vcNxzIeTdv3cVuzwvylwiCH+rfonjo4/Kw4w+fXL5kixpKT2mRA
	0dCNhpO9CwIYg2rPft9Cbosnhg2qOLTzObl6Kae+Y6jTljYLI+QTlciWzMs5M+1MxfPuRqihr9X
	9wsVUCDc1vqEHil0KE7C9
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr41700385e9.10.1797947084702;
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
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
Subject: [PATCH v13 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 14:44:38 +0100
Message-Id: <20261222134443.120120-1-midgy971@gmail.com>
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
accelerator, split out of the combined series per Krzysztof
Kozlowski's review: the driver series ("[PATCH v13 00/08] RK3568 NPU
support for the rocket accelerator (driver series)", sent separately
to dri-devel) does not depend on these patches.

Changes since v12 (sashiko review of v12, 2026-12-22):

- 02/05: assigned-clocks on the NPU node now lists only the CRU
  CLK_NPU.  The PVTPLL compute clock is SCMI/TF-A managed and must only
  be programmed while PD_NPU is powered on, but platform_probe() runs
  of_clk_set_defaults() before the PM domain is attached; the rocket
  driver now sets the 200 MHz rate in its runtime resume callback
  (driver series 03/08).
- 04/05 + 05/05: the NPU MMU node now lists "rockchip,iommu" as a
  fallback compatible (also allowed by the binding), so rknn_mmu_0
  stays bound to the generic v1 ops even if only this DT series is
  applied without the driver's rockchip,rk3568-npu-iommu match entry.
- All other content identical to v12.

Note: 05/05 still benefits from the driver series landing 08/08 (the
rockchip,rk3568-npu-iommu compatible is matched by the IOMMU driver
change) for the below-4-GiB page tables; with the fallback the node
binds to plain v1 ops without it.

The whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict; no warnings remain.

Same base as v12 (v7.4-rc4; also applies cleanly on v7.4 final).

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

-- 
2.39.5

