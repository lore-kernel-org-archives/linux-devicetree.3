Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826024;
	b=1ytOEdHwmUikGwMN2vZH36TcsmK8Q29Ha7sEQaQ1fR/AKI8WGJTOAr6w9EFoRUMmZ4mc
	 1zkCWYpg34oyrA1ty7eMxEvR21PvDhQ4eqcovdsGzt2EeIGrE5098o+BXJNMD/3OyAOG5
	 Zxy5TCD4oYvPectPXihGcaeecgiAPbvnP2r43H3a+hPmS5rv7uqgaFtm5em7/FC98Aqp+
	 WOPrUwlnN3CCkauHiNXLFXgLMJoHJA3fFijTZOhrNxk67oQ359aw9yg55d/2lLDOlR3k8
	 lzJLjQW5kD/m3lLRhP2YCpnESfK06H404eAaic4UXgc7/N9zuSL0TSreGAp8QO6IGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
	b=hmCzHsX+0/9FzRgPrTw7JoLLJNJL8oq7WRTH3+Kb4633JXdrK0FbbXZK2HZ9sQstIut2
	 tUqoqug+U+/HD5lSG16GFyZ7y4kLn/F79Xeqxv4voBMI89X5jtdKqEJt+mQfxZEj3WqDm
	 Al6LTxCKM1L4FVYuWh1ipMPN4npFoU4TZIQdfTis41lLC9yO8frRLqp+w93SVYQE6We2U
	 nHO9Jt9JKMYxkTELZLvXRULKkZreSjeUb5t3vToQzGK4eDVcHAuQnJ8s4Mkqut7mA6xGH
	 E5YIHxH1pLIhrAp4vaeoqS5IAXRwuhlDpkSiMXHatIG1AiD33IHahqlXJ64YyRZr+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9dS2ize;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E82606A685
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E82606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9dS2ize
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso516149a12.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826023; x=1797430823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
        b=k9dS2ize6dALy3Oa7lhlZQdyeDHZrHrfoQyl2kp5Mc/in643HXzLTQXt/gjpVMPLfG
         s4gblosRwlMRFBQtJS8TbHBsTbwXDT/AiOkfDY6m0Z+63ir02M2fdAS8YPFy482lEZ58
         iwdREe8faDT+0Qf6UUEATDdcutG1M2Rx1FJlJ9n1xCSq6BQrXv4qgb3adnbuaCiEO4Q0
         mzBGbBQQI3csaIYO8NeUA372i6gGK4AHOoIBG9CUiEJPXvaCSg4v6FaKlCjUMoyG8Tkp
         1Uzok7w+MsuoTBLBF4hZQnwVeH67KzaZIhTHCaEgqN0f6MtCVzmOg+sm2thfxME2WCRf
         jFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826023; x=1797430823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
        b=kdwxC3wT9jcq4R7L9aQX9UoBFHeJum3jFlAcEG+mQuJIGLYnSp7S9L4jlLmMAr3S2l
         03359Efqotvf3luDWTfuNWy/JVDQ2e+Shgd5XG2hDqOk1JXvKom3lO2h7eNS/lkVknCo
         IUrP+ScCm1w336zIz9C4Yag9/xB5KkBg/bvDc68tRoaMbukSS9pZnUsd09RNCSUlLadA
         MMvdxB6ip6M+p5QfRbzEFNP+KVQH3Rs9G+Zgd5peo++0zbRMWe8GUveOIajqqExwDr1U
         e2Kg+7C6SiG5GqwlZh+WCvo61diobXCbmHkkVYDaAMnUXkQgRln3r0IjcAN+x/Bz9MXO
         cgTw==
X-Gm-Message-State: AB4q+uFaWYPJjeN1Ex3cpXV+N4HVi6VF5jQ5hQ0DeKQy+etCuegwrxJs
	G38fkqdjhze/5g9vcY4Z6PlH8Y/G3FHkQRLjUQy4lJBE0fRS3mtsIRUW
X-Gm-Gg: AZFdTZc1HCT36u33KQttNh1ioWC985u3XijYmwN8iUR0DitXVIRhoglbFP6MQdliKNr
	ShqV/VHk7vjY/rS/ImFfQisccTvnmytjQU6cs/99Espo5yfBF4F9OJYzpuRfVLW0292htBYj0/s
	qD7LhzCdFjcwD7v+hu4MpIBIbNpH7qID7TzbKFgy7QaqiS1enSf6rRW1RSEhgRutYPEl2A3DuMO
	d9iOhX0FuiUB2v/Hh/eRUbTrqUZ5bVEWvAtH8O2eKGutMxoFrLQeEA2dcHbm2+4J+wnAX8205ce
	JmGq0scgtN+jPMceJEx2tRdHVKtA5Y0yiJEGTRKfIbbxh08cNWdciOuTs0qcGMFMiZwSa9tAN0P
	Vs0+IekF/YBYK+rsTnxyCPL7QLS5WMmTmk7wFHlptR/efxgdR25tgJZMp9wU0YmPvrXrX2OMdWx
	mrSAHru8BlmfYMQTEiI4abc6pIlQkWIZr+tk746q1IkytR7TMTUDBgVxfF27YjEqdeZQnRVQFZx
	+l9w/xJtGHofkAI77XYojjV+uGUwehMPwnOsmcipdiCAjarogkUl+trhkmSW7U0NJDxhs97aa/j
	XpwyaquefHzjRC7k0O2a0R32TraPgugivLK2H355DDTflP5pWh4fUMfaVfnIzTORaCnHr9l2NNK
	wIcIK3q2Lfk0se3g=
X-Received: by 2002:a17:90b:5803:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b86f35a6a0mr3457000a91.21.1796826023260;
        Wed, 09 Dec 2026 06:20:23 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:22 -0800 (PST)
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
Subject: [PATCH v4 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Wed,  9 Dec 2026 22:20:12 +0800
Message-ID: <20261209142015.722249-1-jerrysteve1101@gmail.com>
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
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 258 ++++++++++++++++++
 4 files changed, 266 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

