Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472916;
	b=srQC6Sp2D+wRCAvokIObkw9LuR26Sn/cFfI2S4ixXtrbCYBPtIwtevKgCFEBffXA2z7Q
	 Xrp0gXFvA7iBs+qWiQT0PEHesdI169HL2ZKhoQ0kVbU47YWg8bpSyTUQzbSc2vRNpuOcM
	 /i7YqcojSDfYyVZ0eMBxhum/eJlgf4khrD6x4SmkOg5JKUPMDPHx21uMXJyWbnq8fjVM7
	 ol7zVr/vuiyBKEQ0fT1ccZMn8mkj3/ncDkYEng4IInD/AoWK9v2uE7CuMvxvC6VwQLsGQ
	 Aj58vMiQWHQs5Vatrr6UcB4scGT4eWPKE70hOR/epxEzXtbDZnUnlPH6bbDxSbdxlJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
	b=QVbC8GFqllf3IGYS+iYXbCSlo9kbipKAy2puay5GE5jpbJEXsOWfaFKDjmmLxblbAdEe
	 qU0RQF92w1Ig/Vi0j8qoYhFUc8Z9D25rFL5XkbrItuub3k+Wa64F7/sBas7qMcBb6+cBm
	 zIyPZIROYQVQJpdF1cdvtWzIbig7lmA1y+I9L1822ZNBA/hvgCNnONRP21kGx4Wm52YgJ
	 Iavy8NUHj/PxccED6N6V12yOX81ifilWviTTDyKgAQjo3BQRzqNTDQcarfJtj8OSPiB5y
	 gxGIAC/oKHUic6rZMFExYc768lKQI9k4Z8IE5QQD7GPgM50LG5Y3oanyLKh9J0mXd7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scEkfK5x;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F36606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 12:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F36606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scEkfK5x
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cddac941ed1so812106a12.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 04:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472915; x=1797077715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
        b=scEkfK5xdS3S79a9VBmjaLMFhFssalIy7xsXI+8mJ5HJKr59rOdfZzMCVbFiPFMr5K
         RKgWVPH0u1RtgQq44KOmimVrLFrsCoi8UmOWyUJCYUolpPVg7WvxZs0My0WSDbKCjjbY
         HYhaHAp6uG9RPWZLPB18uJ4v6XU5CKG0s4d6aUoCW33hGNfqIzFneRjmWYqPe3KpIVUd
         JLbJqiaOxyNOymhvoLZi+8XvA997yOs+f9RcGnByzqfPcm0VOfXy/ZaHL2KmWd4cHKeK
         zVSdVqdHPbiN7dRv0i+oqCmsXrXIs4k+2CnE0EztPx2rje6RTOW4zKM9IvYc1nXpfqiM
         SmMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472915; x=1797077715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d5h20Jz65kf3ag8HEPfLO1Ob/0JSbhx/iF5iqsZRPhg=;
        b=B/rZhVxyybz/hobRKAaeuvWl6HvobW0GpZj92fLJsOHg8QVwD/qD4O9Ml3Vu7BSZ7E
         fWwIwEU2iaoKMOuAn7sUkKXUyGHueffoZWn/E8bNgKyghbc1pocK+b1OgMXL5aNN7gNw
         gOvwvcIbWGHKWkGIEE9yCZMLjPdo9XsVK2vbIqb81hwr7PMKSldYYf6zsYLVCsYriiM9
         SzyV6boRfg+Bu7CKEmpJ6dRoFz13XCWEMbWKqqoBd9DZzsd1fA9jDvX2OhOm64CFdl4X
         6obR8Um06/UkfZz4ARvJ+RHBxlyd3I5ywQt//wVMw8LY2ayKn68qx2LY0N1XQi4UqdmS
         ZFDQ==
X-Gm-Message-State: APuU4Z9CSe4HTTpmeArVVFlm8vKAbbIQxyUtXxBHmN4ls2RVpnbz8sge
	Uh5nheqDdrAYvEaBGyY7FAxvDDguKKbt4UCO8N+FKIAJoTvyyXKGARO5
X-Gm-Gg: AZFdTZe6EOo1CZ1xp35LjcGgazIdvlkFCWuq1BaBW0DbQq2Jgxld/USyQEuQA/OXe85
	V6f+2Onmsd3eMocVNa85XN/tqE87iLOJqMYKgySXBJqWt7FsI92ni8Ha8GHF/wOgUz7GVihboic
	KcOyzy98kOt26AozLHvZik/Q2XKYeWN7lnSaMlT3WZxbanwc23NQ5gR7waKAtjm6JjtL3KicHLX
	pP/oGklLntmN4T39JvcKeq97VjOYOx3mnqC6igKHdEmWLdAkcgSUX3oBePHqM9dvu5U0/j/auCX
	cv15VrljemXh1ktMLK1SolVX2dO/fogs3exvamft/Atc3twfgQtFXUGYyEc3AAuAlC5rxcYvZZT
	tCKTh4XQb7Sb1kE4bJbGdMb3B9A0+4etb8hb9YQft1qVNWmqFUbe+DKNpU3YaLMbZUjjPD6R1hj
	gkC7FRh6jLoqhzJozEuOnBXLt7l5D3CPYyW9x5TFSq31TjylpnuoLC4cc/rYzc0fKWECxZwYMOP
	ZpUHMGMbAx6NDIxNLL0t4RMVVKQelo5fM6ZWXKxeeAe9ZLBKVqCnVgctF4i2ZDrou6sS8Ql+NbL
	apaladR4rrLxRscg+vqF2mrJsru9vKGlpvQvXlg=
X-Received: by 2002:a05:6a20:431a:b0:3fb:a69:848c with SMTP id adf61e73a8af0-41562919195mr5188344637.63.1796472915474;
        Sat, 05 Dec 2026 04:15:15 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:14 -0800 (PST)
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
Subject: [PATCH 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sat,  5 Dec 2026 20:15:04 +0800
Message-ID: <20261205121507.52434-1-jerrysteve1101@gmail.com>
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

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 257 ++++++++++++++++++
 3 files changed, 264 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

