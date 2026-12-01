Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114331;
	b=i/vg8pKDs+KvjVeHWGCkfHqbPz68Sr+W2MI2Pur6g6rdj2SyVZvE/8MlJtrXmxfF/0to
	 MdiA/MopmwZJYzzTs61sewUtiJvHWFzMwV9UCgZa7J+U37PMfWM6Qatq4KyTqZ/GNSSoa
	 mTV+Bg9sUF03HJWGU5cUzWaiFRzLlWdmsSgWHTFf9gD2aM/MR9pZGAPxH5ec+CgB8PvVF
	 Vvf7he3jrx2XcVHf/Kchw9VZwT+NKN1xCf+skjlcnd169H9pKYKXM1xQI+bbqZMIR1qC8
	 61KVY45eT8DnVRpZeeFE1stqKjMpWlT0IkVZulsZe12nHoxL/84Sh+d5B/EYKwYAI2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
	b=kD24KH4ZAFXv6b+PL1BJiYxZZXds/wYALBbExaR2tUPYxwwHOKBq+tbtwExb/u6jG2Nt
	 TkRG4izGUCxDc8lrNOSGAPmGOBSHnbfAPa2l1r+pUNquvCm6AMmK3Y2D6Ow3MQP54VLwy
	 0iw15uxPpG746LPIKwn5oizMyMHnSFyShP1AUNL73T8OWKdIum8R3sCvULDAIFOZXedHi
	 UTP16z/vkTxv6cbxbFg/pRLQanmJDSUPcXHRwsUgxpwGn48xyJs/UCeXGkE4htyJ+16Y0
	 7Y1LoVJBQAdBgG4lLkf4kRWWSsD4E580WWa5rEgIC6mmKKAMYWiByTwBTUe+hvUWWFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHYjU4Ao;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49248606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 08:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49248606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHYjU4Ao
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b467581b98so106486305e9.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 00:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114330; x=1796719130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
        b=zHYjU4Aomms/Hjdo2dkI2Enx/bPlQlzfVOVqaWCKc+EqvuzubdSFg8OIGL2EZ8sQdv
         BUbco89PxdDmHhqLRzj2xfOU6AZyg9mpa8avI3XmM6y4EHTtw+xk2IZX+W9iSJh+V+Fd
         i5zSjbf8l1mv2wMZmdZ2rlCiq397ofdTrmNlmRSF29L7hL7Y4ga9S50iS1p+5LJtsGP0
         jjH6XDJIp2xAXSRifq1Fj0/OE3zA8oYP/KpLxcKWtweAYuz1qt9CiFCoP5Uqm3BIikwE
         xlBIh3y7wRkKaSvlxoclLPkhHYu37fWoo6pLPmHJuiTPKxcnXuCsERcy3efeWfV0tZIG
         5vgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114330; x=1796719130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/UrgNqU/UaI3X8NKDMAtbVjUT4MQwtDcwfQPWErCG00=;
        b=xZBzXiADQN/z7Kf2qcQCRl+jjCt/nbu42PlMrYm0/6qvl7/ubSenFylEy4b/UXNm3L
         glXh3Axcxv4smd5iYMVKmcoEp0Z8f9V9QsOtG2lT1xrrdR9GMH2kVh/UUtGkgaHJh8gP
         b6Nl/WZOWCB3Y+vkvXSxcE9gpMbBh4ryAngbAhdT6Z0+h3wIS5nZ24bexdDYCejuAjti
         uDobtdnp3VK1rk9xZ4Vm2fXqCqF6ymzg+RKH00/us0c5vMLXhWSjWBK2b24r/ge8/bd4
         vioYu9Vd7N+z516bf0PK/OBn6bei1lT0NwPehoTw54XbOcZ6+s39kn7gZ6LNuVXfjgo1
         GQbw==
X-Forwarded-Encrypted: i=1; AL+hErELFWF6gFsV2q+HjgSKpm5sVWeKItezvR28RJIHzav4+V/ahGqj0sNRDR2CJZt8//uTo5oXXuZ7vMGY@vger.kernel.org
X-Gm-Message-State: APuU4Z/a9V50Bp4rQoUY4K6B6JeUA1uGrjtlfpA9xowFcqwP6eNIyhzr
	4KF1LFlG4g5azQUyh4eWWparuCNMUnudVJk5QHy6zwUxhIdUbEC27wCA
X-Gm-Gg: AZFdTZeuvWFqKhpw1xlBWZ/qdeppcUr9A6GHHpZDsopbc5aH3OYbr/UiBMosFgca95j
	k/2tYxI42/L6aabV9ek/tOau4OgzCCUlVN3VDo6vVSAOahhOxig1yI0GrZOlHUvZqM+Nf3iGV4X
	iazrDDB727jAeL9n7t9MOqNTj4Ce1Kp4/B7P2Gci+smoYNI1HcbO1aAaz6zjcJKOqgOIDI1uuxs
	qOOSJpIj6sy8GJhsvyPyJvLIcCKQykjTrWpchGeO6cib8Xu7adU/9WEXzBExNfUhIa13bkAP4rK
	A0AQZgz2FS7ZqjOwCD81x0GojbKvEtTFZMOTQ+XCoKWfQW4EEdR18WlbHQcxIBvS0GSmlUZLktS
	bKUoVR+/44OstKFOmtIQpQyKlCeBrzEyqQockjiGaipjDHkogJu+TL0u8h6wOifMfqysrMUJC0C
	8tMTIR19BNeGWebK1MqIbOq3UadFUubzmiXRs/1MNhJdGhKq6lv9pmxEjsyYxoeamLCgpDHKfZL
	OO6DXnQKRMMV89QX5uR5a/oTtOiqBxks1fqVK11+SMQI/sZi98/kBOORR2xiO/Yjvf5ghrtfbr1
	B2c75Opcid8AIK4GAhC611WKXWuzqM4oE3aFtvFrFbYwudbVmLU7vJg1bP1ty1J9IIICpIOOshR
	bB8QZSD5t321M3XxEuq0cTzlfr9oj0n5QPOKd2wU=
X-Received: by 2002:a05:600c:670b:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bb88922df3mr676084885e9.12.1796114329414;
        Tue, 01 Dec 2026 00:38:49 -0800 (PST)
Received: from vitor-21h1cto1ww.corp.toradex.com (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1015999825e9.5.2026.12.01.00.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:38:48 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO
Date: Tue,  1 Dec 2026 08:38:38 +0000
Message-ID: <20261201083839.25423-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vitor Soares <vitor.soares@toradex.com>

Add the wake-gpios property to the pcie0_port0 Root Port node,
describing the SMARC PCIE_WAKE# signal (S146) routed to GPIO4_IO00.
The pin is already muxed in pinctrl_pcie.

This allows the PCI core to use WAKE# as a wake-up source, so a PCIe
device can wake the system from suspend.

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
index f3d21d788b85..46e2c164b56f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-toradex-smarc.dtsi
@@ -664,6 +664,10 @@ &pcie {
 	reset-gpios = <&gpio4 19 GPIO_ACTIVE_LOW>;
 };
 
+&pcie0_port0 {
+	wake-gpios = <&gpio4 0 GPIO_ACTIVE_LOW>;
+};
+
 &pcie_phy {
 	clocks = <&hsio_blk_ctrl>;
 	clock-names = "ref";
-- 
2.53.0

