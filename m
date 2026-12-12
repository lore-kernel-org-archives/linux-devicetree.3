Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063998;
	b=Eex3LKDr1wixvTIpRHg7OAQIIdYAF6DqMWvLFVMBlt94to3dicSkRyxq6UgJxbVtdJXM
	 +61640ecQUCW4Ty77zvB4IV3eqiWSM4GyY6S4kiMG5kXaUTsdEzrO1bMiBRbc665eMWvz
	 XEEDQhgwSoCOs5GqIa3Hxxg0TItvSaZNC1AZIWLzsNprnau+Zo+vKFsHbAuZDqOo0Ks33
	 COmofzdn0otrkfXLslvPGXZFWigsZJpB53wcO4MfzvUaSVxxQmOQnUFJiy8/du74B7Ifc
	 On3hYh/LQoRGB+9xjf60ZuabnLbZMpuHlSXCOdRecKtUITpsSP40pUeQucOEox8PhEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
	b=4H5i9pbpAptC/S1psAvKEn+8DWM9pNp8TQiHfkLLzoK3Mbj7FamdPunyslCHREi89p4F
	 NUkVm6j8JQylvlj1uQtSVO18ZDHdLneC4/XN5SvKBZp++yuQRSHQuqCKVcIfyP4SMrdz1
	 ho3K2M+6RvdBbKR9p6EQ0kKBj4S1RTrKJrEFNPSa6ipf4atZBRs6E3fi87wgaVrIk5esL
	 /hpdmZNz+xEwipGWKhIH5/PpSVALErCT/Cb/miVPHXkQV/qBiaNWFyEVZ6HCj231JViuJ
	 9AAz0DwHErk1sR3Og4XC/jCUeu440O3+W0h07iWRQNoMvg4vVVvjfHaKLosVxbGwizQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt73bB6D;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2577606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 08:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2577606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt73bB6D
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso750477b3a.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 00:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797063997; x=1797668797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
        b=Wt73bB6D3orxD0MAyeedOWPgW9z9kBvRqrWfk1uNNvOImOO5nS2tVgZ8S6YhtJRjS2
         n7KJCBzN0DR2At02QyxVujsJlBWYzPwGkG9LxAbeT1dapNb8cyyiqPN5qBwTjdD2Lfb1
         X4orIv+gZdWDqMN0VNZCigJOxNPF0laKUq3qLobQy/GUYg+JARMr1MwWmL7VRuxK91iV
         jhJrt5onDr+Gm3r9ZQDATTsLGpV3QR+htZD/tNT3Sl/9IuAtfws9yHuLEc6fFMIFau7y
         jov3BA8dpLsvSlkuyTfA4P7adjzpQGHW7P7b6u+G7RJOTrYm63rmcg6lX26YVBFmt/kO
         Rzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797063997; x=1797668797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
        b=sCOKt5zm6qIxJ4SjgXXR4e5rL+O4nCWckBwz3tIAI1Lo8jq31ZYKvtcjpZwmU6euhA
         qQ1bW/7L3vGhEdgOKkvoUl3c5pfLYPb58rRk4pi8+6AKQtIcZuLGBfzR4qW/VoBWvrgv
         PoWFx05Fs7WRVhtaoyXGK5ppT6a+IQIt/kM0on6Tg2Gx5uVCDy0+IsUw5XXvD0OSspFj
         n5vI0z0Pfh34KcbEkZ2PRuGKCpwf+aVzosPwZWoB/f8mXrg/QLdrygL93V2DjHpX9F6z
         KbFMaqSQonT2U6N7Ko0pgIXLlNG+hxqylnFBXKl59APYA81W58vPLcZcPyMiAEGO0Svz
         TZSA==
X-Gm-Message-State: AB4q+uFWaVNqTjkSVdKd53m1DC6IjHNWSEMO4SGKkODFcgCAleQmmZmr
	yCYlK7Rr4Dzu2w69VA0lmdEPzAsSEAgXmcOzaKYuP5WJ0Ie3xCNKyS0J
X-Gm-Gg: AZFdTZdwxPWkjlgUzhC1kMPDA4+vyBglY+5KEVuv+zAgFuqz7+tHZvP1j+D6OZvgySZ
	7sqq2gmXXbrmmzpoZTAkSDriDHUWpJVe7E8iQWyfDdOPrMyKOFNePjde/xlH/7MxZ6qde1J51TL
	fekOpaVjinYdkZcSUx2eP/Fh5E6IOvCWKsbW8RXirP+TWiVUlp1mve8bZ1auPUiDtqO/YQrnMxu
	Y/f1kyeAOR8khJ9WW0gyO6Z0F68RjTjJ75Chb8oQmrxVMTRRXJbBpq2rFjBh/eSv7JZQXeeZTVt
	IJtUVoVbowhb3YpE2v9oiYv7SnJXuQBLJhWAvw3jFsrOMr+7mZt2E9ujz+A0KyY2uycjYYiKK2a
	C70XDqxcoXYHIATKnRQ54P5ucd8UIqwiup16Tn5yvS4kBh+yZn5ZoMTFGOuybbRPDbg6pp9CLWA
	div0Dfo1gH+dqdnh86vD8y0Q/Za70LqRCPGLh2kt6XdbQKKtVjDbEXZ0p4QjDFDp9Zn7fyFvzg6
	ktPeTkQUtsZtqbGcp5cfu5siH+kgND9BOT28a1J/EogRL4MorxXszSMFOkN/FtS5EQoD3mgu83+
	tlvPLWRNhquvHIaL1MvVRUttN9EQCeqnEVylWLe0MMEsDJmCzvWSHCKPrDY/ELJTNPOYrB/l4A2
	A23Y/FqpaubpyakzIQS93hcLmxjIcFToGtXbBJ6Ts
X-Received: by 2002:a17:90a:e7cc:b0:39d:f08e:e6e7 with SMTP id 98e67ed59e1d1-3b8e03f782emr789401a91.9.1797063996926;
        Sat, 12 Dec 2026 00:26:36 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:36 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v5 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sat, 12 Dec 2026 16:26:26 +0800
Message-ID: <20261212082629.81478-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Changes in v5:
- Drop the snps,aal and snps,pbl properties from gmac2io.
Link to v4: https://lore.kernel.org/linux-rockchip/20261209142015.722249-1-jerrysteve1101@gmail.com/

Changes in v4:
- Fix the Acked-by tag of the vendor-prefix patch.
Link to v3: https://lore.kernel.org/linux-rockchip/20261207124838.434594-1-jerrysteve1101@gmail.com/

Changes in v3:
- Use generic node names for the vdd_arm and vdd_logic regulators.
Link to v2: https://lore.kernel.org/linux-rockchip/20261206034545.183825-1-jerrysteve1101@gmail.com/

Changes in v2:
- Add the new DTB to the Rockchip Makefile.
- Add the ethernet0 alias and drop the redundant serial2 alias.
- Use generic node names for the fixed clock and fixed regulators.
- Add vin-supply for vccio_1v8 and vccio_3v3.
- Drop regulator-ramp-delay from vdd_arm and vdd_logic, their settling
  times are already described by regulator-settling-time-up-us.
- Add compatible = "ethernet-phy-id001c.c916" to the PHY node.
Link to v1: https://lore.kernel.org/linux-rockchip/20261205121507.52434-1-jerrysteve1101@gmail.com/

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 256 ++++++++++++++++++
 4 files changed, 264 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

