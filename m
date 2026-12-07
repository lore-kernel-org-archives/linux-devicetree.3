Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647727;
	b=B5nvsFmcxXrve94nl2tYTBkgokCt6Ysp29jINp2ufpejCvclH3Ql9H1yU/valq6iGTbI
	 dFJFl1z9yZbKMdVg0bVqecXSFaHXOqBj9LQ3VyXivKLlh2xq4pMwv3bj66Opbk0hCHRkX
	 5jOevrWK+MxXEG9iWyEy3ec7WOBa00Ub4rj9MaiupChfBlQDKvJD5udOQzmyXRfWZ6BPD
	 bmnaE/ZEtMWz9O0lRSXEaDD+ko6BXAZBGjGK9oqJfKR45DzbfxcPJme0w4knYiTLsBfIG
	 J2egB/zuK3Tu9EUJ+M/cIrgTg3K48MlSNXcxwV9unwGoyJX7k2g2ddrTbIUKzMUAmow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
	b=f9XEQJ9N02SvNBv2zFn9ZOSuTxoRhS+VLlMX2KeZ/EafvWrlUVCE6tKFVYEHhODEBPmT
	 9ANQQDVhYBsEQTRsQp8YEQr03qDJx9f7i0smNC2rAYo93Xy49U9ylopNSOha/YNOo0GLR
	 5UvRfl8nPVkic3MR3ONqTd+hSanvhZJh8Ff/eccQZHRJLFo9GMEe0OIzNQHAxX0KAOUdX
	 CJKvxfwVDQmo8jzA6INW2nAzZLj2A8ybEn5HeCgcjkXvQSAxRO6t6pheV4ZqUytndmUzj
	 UwH0Kf+C8m2gWnJXRR+0jkDbcJZmaS5xtzddn6ZKD46pwoMXY9QnCLjHkQqZAi9gkxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dat8cxgL;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B205A606A330
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B205A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dat8cxgL
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso2323568b3a.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647726; x=1797252526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
        b=dat8cxgLmtLT5aQ9A7Bfz0MQZF40xqbjAdPUc25pEVONFXE5Ztxhr5e+vEOlvxy7SB
         QU9eXMShvKvCNU7jY8EAO4ZsIAwDyejg/8uTsYlq+PEMbcVI7UcaRIzqPSoaaOXT8FbA
         R02j23c9aZCLGGE4DQjFWVf0GqI3y5Sa4gbVTsBxyHmjYn5PggVVp0oa24ftPs+0NADk
         INpiODDSQIZBRHg7VCaVj+YSL7Kw/OfRLus7zqatTYo19KKJIwpjMzk3eVivS2hyj/Ye
         Wixvnh4ozBh5AKvGD6cO7YCFcrst8zadldABqIS0T3DRYZ5bLtmiF5vxjdAA4jLjjvHW
         aG4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647726; x=1797252526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
        b=0c9AC7N3POCs5D38YMh4ayRdKmgwwgWXuHuAlLRk41le9Bm7UmoOBM97GicULQRCE2
         TrAR4B4eFfMUssRjStkf/6EEztcN/l5Gza6TgxkhljhDZzuteYDLz2mqTiCXBbfQTA/9
         UH33jaDbIDJAgdfiQU+zabtCUAz4Bu/twfg1nw4fipEFM8dMBLnlSykaNdUeGvWBRJmn
         LN7DCBfHnUGQBoBHUO+X90EFTnLfxeCkP392fzv+6J1jAvVd7ZHtP0trdQuI7XA1ppNV
         hdi/rBZMu+aNmYoQtugELyiQbfeUo7MJNZkjnmO5RMdDQsvNcEgTj8AWCabeR2kyh3yr
         EHSQ==
X-Gm-Message-State: AB4q+uH+82OTssUHZphMY5w619MqkUvUlHZ7n9uEgz9xniT8IiZBo7hd
	LGoCeeR5WFiE8eONSdgiRJowqIHd1jRg0rtOQdal6XFMW3k250EduWUV
X-Gm-Gg: AZFdTZcd36IKl8mlj9nW7DJD+W3IBUVHrP30f2VFPY6ac/wWsS7m/qwU2p3RQ/RgXMG
	85TfYzyGjfWR6ijAuMdyaa0Athu0S79VWuievo/rtJkCfHb00augSqOtzMpcRFewEqrIqMmBriy
	K02z36Dp2xEVDulULxNUnSI4GYHNPmEIpNCRzEstXyg/xegvndTu9D4CoGk29yqAVu+DJ7bFZIT
	uXyV3wYwEIWhr3aUXtrIqs17kOxAdmkIVGqT8sD8zN9VUQswoGktv/myx2+7nOOD7QVqex7INrJ
	AOn2cmG7lnH7NfYa+lM74QhZLxhdyiamBimLrkZC9BeVmg7/rm4CCMKvrsQrL1l0WQ6JDFwTAjQ
	/plRrO+tyRQLbZZ5icc9ULBfJl2w5Re5wYNQJwAidgSKcmq2Q9k/xpOzmTmKHDP9u8g5QDgVtPa
	F9obFIHe4T1IADqvG33/U/FFaTJwYUiCCkAZ8BJn/yvB3vkKD1g70+75U8jyCM3+NjwaUl8iwFR
	LYaD06+SAonSeRup9QqJS5aQEktaRlfq+lnxn5RPYsZnzckvKgqmksWFeGUwHK8EKekh9ka3Qye
	yE08Ol+SiH9KiomwSSs4imgctlowi7x3lkeuiKs=
X-Received: by 2002:a17:90b:5190:b0:3a8:3f1:25db with SMTP id 98e67ed59e1d1-3b5cba76899mr9740622a91.16.1796647725769;
        Mon, 07 Dec 2026 04:48:45 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:44 -0800 (PST)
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
Subject: [PATCH v3 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Mon,  7 Dec 2026 20:48:35 +0800
Message-ID: <20261207124838.434594-1-jerrysteve1101@gmail.com>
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
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 258 ++++++++++++++++++
 4 files changed, 266 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

