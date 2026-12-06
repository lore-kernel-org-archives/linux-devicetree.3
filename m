Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585735;
	b=fyJDkz3CPb4gOe3Eh2nhu94Semw8cBPPEOGDk1qTX5coQ5TjGwYXtziZ+1CRAnDXYW4V
	 QMMGDBcgmDNFeekKtKczyz3zTpDs+TlsIKPin+VU9hqhSpLA4Fjw8vSwRPpT0cEcEmMPy
	 YaFMyU3nbG+cDwClb1KChmvhDBRkw7/rN0C/E325GhjMMrNJgqPaTNZIvm5ZLOapmWZ88
	 6v6XwqLF1hbd1vzwxBl0r6MRS2PL8Asmc4xumshgh9QArvbE/P+rrvOxY6+mSkX3YU/uK
	 GqkDf6d0k/ADtklAhSYRcRXPLtR1TtkW8z1Pd6+J4MZuegLEcx25oitNB3k+cUgR9BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RB1vxklt+qaLBZD8k285CWMMAfVFrFr8Rnrc/NAezOc=;
	b=1StPjtxCCpv1RKQF02Rft73jPvr4mXpih14CWIf/yxFALduzS7XC5hwUzhJzg59q99Nu
	 5cNAgeg0YHc3nAbdx9zQHdDbqqiJx2o5C0xT9MiqY/CIEcQpxclE5vXmfOQttocm1nWf9
	 LLR6HTXHu2GQh8gsQhS5f9LTdg/OagmtTuoF5ojLgQ0lPy9LrwQjbVhSlK7MIhvz+iZAb
	 T92ZLo7E9hHtHopCFkZBoeFTQ/i58XhguLJetUVIAc1dRso5YU8VCP/lpCN9KsJD3TAKx
	 RY6LMM4FJyErkFlBl7DEszrlrS1v4RRB++G9HSDXjupZGIdI8FJxkWCImy1O4xOso8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdRrr957;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFC0606A326
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CFC0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdRrr957
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dee593f18so2828673f8f.3
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585733; x=1797190533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RB1vxklt+qaLBZD8k285CWMMAfVFrFr8Rnrc/NAezOc=;
        b=WdRrr957hsWLIonwqrnuTl+zgrsHmsLTUN6Br9Bfv4ezfV830zIpma5oQPchSbhDsN
         dnQB/I1HgK5fc2M/fWEeMIcfBvuPZ4k1/CBTgtMm6JBwjckE5VPu3dTZl6rCq8zXJ3y6
         qrEmpPOnDF+O8DNS5+t4IVdPAJUYZUK66ec5o9w0lIk0THPv4/y8zofbZ+MmU4ArnGNC
         UkEiH1skja7lgG2MVmVElmBgd61bFoM3HIhVgNow2L25GkGms5Vh1NskNwHUoKLbDJFv
         haL6h7ik5d4AnQAfNv2528A14rC5QTmnc5+zK1YPQfAzlhYLuqliY3cmVfS0WGUmo2sK
         huMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585733; x=1797190533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RB1vxklt+qaLBZD8k285CWMMAfVFrFr8Rnrc/NAezOc=;
        b=LkGXZm+LnEjtl9Vez5xHfbqGqzKvSn+Q/6e492KfOLWKL4leKGn9Oj2wTDsQmeOZcX
         IwklB5wLsLaT5yO81bw05Ha2HWevB7oLAuse5fuUr7ncHGMwuGxkQhk2UIECaXEuBI42
         g1/WB4pIRTkfQxpXTPKy8HgFccjHf+7BU8PLhf2wsC+/visXjfQSAYMGAQkZrGSZIY0/
         LpzJjjMUK2NdogPgOP8iBqOstDMZUSLPwLOqM1R63RuRrvuYs2B3f/2KdQPd90fxzw9p
         zct5Rp8Irks4wpBEKoDv9VruPRO/XJVnI+QTX1BJDxa1sLmmLQIskNLb3FnmLA00Z4bv
         7/HQ==
X-Forwarded-Encrypted: i=1; AL+hErGL2bs7QUFm0NS6eaOk+jh0XqCw3KZ0SUY/eGE9PmxxCinJtPjVUgYZRMfsDnBTIIY/qFVsQyAZD905@vger.kernel.org
X-Gm-Message-State: AB4q+uF/77RlqXdCa3gPugQRGjMFnl9FKpMzwNw4GmFW8LyGFeQKuwrE
	V78qJC7ZxdoKYpl4ZnEFaGf+i2swKxkagfaeNv5U27Y0TO5t3UduJk0j
X-Gm-Gg: AZFdTZc+ytHsZHV0eTa/uMyh67qBBEnlBxUn4sziAqlQAm3XU4PdYaOKp2YwnWzWbax
	2rxi9c/rbORJ1wfD1mMMMcKcq39O25n8xkLw5sKJRStG3EQquyBLHoaK/aILo+fJEFkI7lK87n7
	bwXoGE+bE4kN8AzRU4baWXOEFezinXUxq+DHW2A1gOqd3Ca0C/jt0QJNr+GpwDdzF3l9oSW6kSl
	aW1qZ57B1yhD/MBMRNycJG7DDFOLfBt2G8MhhUyXPWcJVayj3KGmKroBp6bO3hZwCG8Fvo4MnvF
	tnjGL2UBl2Y4FhBph370qPosXFX7CSpBu+gzSxI9cxlM1F8WaHzQJXNSDyPXg/Am4ZwkM78Uwcu
	TZEZXgOV6r9JKGvN7kdaYf+764rvVLUys6ruqIVxZ6g2RWv14lb1ftiw9txAyqgJtLpbbq2fPzU
	M65c9tVl04fP4rObBPNa4hN5bRqfS6/Smnz5IYMyRoEMYw3ugp8b6CBVRUAC2tS6fUyNRtfAG9E
	9j/+8AzJBdYyiZnuECRKzrY6VUPiYLgxYoIGJr4tkPtcapENz5+bt9THUOr6RThdedrfwrmPgFR
	fvxxQyElHGtt84O6Fd9QfuG5DvDXAAGg+pLWzkOum67z/94Q
X-Received: by 2002:a05:6000:2f87:b0:4a6:4ac6:d950 with SMTP id ffacd0b85a97d-4d1ebca0b25mr17409481f8f.39.1796585733376;
        Sun, 06 Dec 2026 11:35:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm19032861f8f.33.2026.12.06.11.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:33 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 0/4] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:24 +0100
Message-ID: <20261206193528.136838-1-wafgo01@gmail.com>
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

This adds support for the ASUS RT-AX56U router (BCM6755, BCM47622
family).

SMP needs two patches which are not in soc/next yet:
- Linus' "ARM: bcm: Send the BCMBCA CFE wakeup SGI directly" [1]
- Jie's "dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp
  secondaries" [2]
With both, all 4 CPUs come up on RT-AX56U (tested 4 boots).

Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only). The
WAN port works with my netdev series "Add Broadcom BCMBCA SYSTEMPORT
driver", its node comes later together with the binding. LAN (BCM53134) and WiFi are not done yet.

Changes since RFC v1:
- drop my SMP binding and code, use Linus' and Jie's patches instead
  (William Zhang, Jie Feng)
- DTS: disable PSCI like on XG6846B, cpu-release-addr only on
  secondary CPUs
- DTS: remove SYSTEMPORT0 node (Florian Fainelli)
- DTS: MAC address from CFE NVRAM as NVMEM cell, drop
  local-mac-address (Florian Fainelli)
- TWD: document the larger register window, add reboot child to the
  binding
- sort nodes, use BCM6755 compatible, add board to bindings

Partitions are still fixed-partitions, I will look at
brcm,bcm4908-partitions later.

Thanks to William Zhang, Florian Fainelli, Jie Feng and the Sashiko
review for the comments on v1.

[1] https://lore.kernel.org/all/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
[2] https://lore.kernel.org/all/20261205080738.1477219-1-hjf3108@gmail.com/
v1: https://lore.kernel.org/all/20261204151052.393800-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   8 ++
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   4 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  29 ++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 132 ++++++++++++++++++
 5 files changed, 174 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 21f8531821461fa0c05e4605c01d8d56d28b514e
prerequisite-patch-id: ce4a9efb01e7fa9ccd4d540618ed8248e936b5bc
prerequisite-patch-id: 976421534cfb14af967dfc2b1ba8f18d6576f2b2
-- 
2.56.1

