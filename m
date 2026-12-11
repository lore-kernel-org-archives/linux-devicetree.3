Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028759;
	b=tuF5m6nNIu7X6JcGeuE0Lj3Z0bRr6ATbeUTeTyHb4J8P6Krz5hABGpDTG5u+6WdIr+Hr
	 juowzq7ONgyW2VufRzxDPRYeIlhBABKTEC97nTzghEYM11a+PXPyvNMCcnGgXsv7Okpqt
	 7TL0vO9YWGfZ5w7RjKNhADW8GJI26PyEiCcQPr6aoM+5R+grY/e2z8u7GZWomOUyRdh3y
	 B9MRu/uL6KCnQlhEyZP0NeC2/Gyq6urht3EBULUMi6bvZ84qFlSaflUj3qqybnhM94dFH
	 frp8Z+xrzy1YaloGyIvjVc49lHYsGpBLp8yMgJ/pCogvrDfVqqE+ZrxpN30TcW0wV/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
	b=WsJTx8WnXwc1XncwDMdWgbVvM2+hcoYJYOVHjUjOP9Q040XoO3pabUuVnDSnFln17vDo
	 uWIIVniABXoSZk95TBzNwIZesszXRxTSylag/MPdpIVKpQZ0+X1Xz1eBVR60OJm6YjQ2N
	 wZAnnN0LOwiHCNhBitnDBunaVdCwj9mAR4Q2ePmAQgErk5irgXrCgx6UOh6pmRPndwm78
	 NPOhmUjY2kVx6rxRMdoTF5bIm2kzuv5vYrjCUYk3eRjbcWV4aU6o51LN/Q8YeoPwA/9bN
	 yU7x3ivzT0WBtPSEPRNmfw73oQiu1lD/98PdV4+oXw3rIgGoa3QCymSEOP1urj7viOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTK1ODi+;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71B7606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTK1ODi+
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1003637a91.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028758; x=1797633558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=gTK1ODi+dEANUf8Pm39OaFzs7zO1fcFUkFnPcH/FzcNYnWg1yDvnDVTxRBebi6gHi+
         QEWEJca6M7ensaz2GJOZzpifyHnl/h9HSDjBTlGwMh7rGMaOD2sNnyuYWrE8EbYouaX+
         IOHtrzw1oMwmZK28fX8BrrG32MKQKgdXj1JtZ1u/vv1a/hmgDNulZmSgn4OBIP3pJeh3
         Y1IZ7ANQxJB4NUFqa1qqEEIPzjTKmv9rWe1XmohmCiQ1pLGVOdRoIlQRlQ/NISvhh/0f
         xdODyQjb+qx8E5j0rzNm6vq9bKlpOX3fWfMJwq566QT1aYPPLy244aCSHcB8LDX4P26i
         ceaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028758; x=1797633558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIrPHXTzOylCJz7qP/hzDartCXJypTN6d588gKlFSNQ=;
        b=wyurygP9x/myLpOEasoZmxhfLoOVPaaXz9ArUC/ECA8qFaEN3wNeiRG2RLV5AvTNnF
         21I5Zj+k6C8YjAYi1qqDTd/2Rs4V3oBR7/+pLyHtCmOODH65Fg0SEnSVM2C7xke89pRe
         E+z5eE//bPC/d6T1Udq+Fq/ZoBuyQfjE1fpEbbHsBaD9t4w1dycw4afKKzWTIGouZVu5
         wiHnYD/Khmjppz81RAdhbJl3Rl/FrUh+TZ8cPUbEQgO8SkEr/EPpn/fk7unEh5RB5lH+
         wo9KJ24Bpa1DG9TD43FSAt7fy0Bf+YVwNHsoaHvWiBFZ9CQdPlxpSe3BDNrpWlZLA7nj
         OSbw==
X-Forwarded-Encrypted: i=1; AL+hErGcAePw8vZdID4HXAdvbeeFhgdPlNWL3h3gr3FLINRtHkOEi0Ubh/qPtReRateb/oa9rleWGSnjzQAQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEO6IOQ2l9G6tnYMWrG/7/HHKo8dOhsjp1umqYQTxzsJIxGBUqO
	WX9J+YlSs7VQm8tyrTNci8VMj0j9lIlN0PTNT8RK/hehGj5dO0gdmRWS
X-Gm-Gg: AZFdTZc0re4pKHK//+AgPKcfKPtQw7KP501hRDnKZAYsc4nlsRnw5QmOx6IxIMlMLFV
	9OAvS0JUo2Mo6a+5LmRogsia9BVulUKkQx0ZH+3cVLWu/w/oo5eOKlCw1fzz7G6VklkKVpAipeh
	ESQQEyirMCy9e8Lzvq7hc8tAPaPkrgCdevUjjXsZve4UAajRuYvBmrR6XxMpWOk0Q81vt1o7crc
	FeTHqrSiYp6aSDn8Bqcf1LEzvKu/NQR6pgtmPmBNjw2CSkW8BDP4HhG3zqadi5a3flilGqfvmPN
	jjkMcgOVYhWTzgXMszZonqdRvrPvNVCgRkpTxWSDkhigMOdfyzGTWHT3Ysa9/XsngKzTPHmU+SG
	MXJAulNenoAu1UgZSvQBh2sjkycZb9acqY0NQ6RWGYbxDSm+n6EnG7lIw/y5M6oURwFL8JJZYDi
	GxLxdxA80GmmqKZIttFC4jEVcMuUuF3ACDqfnmwA+BgrDJ8p2mdgwVUQrxpfe929rd208e5RigP
	NtWlPCJpU/xxncbzBOzjL6401ratXKj9EyxovhZstCXFE7QYABrfsEShgJNzeyIC1i45/vz2hBn
	qPy5YZwL/fPXTWd1APMUVKq0vuYdgM/iC3Im0UZ/In6+DeYsxT+D4g2F
X-Received: by 2002:a17:90b:2d48:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b8ba1c732bmr3398756a91.7.1797028758058;
        Fri, 11 Dec 2026 14:39:18 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:17 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 0/4] watchdog: histb: Add HiSilicon STB watchdog driver
Date: Sat, 12 Dec 2026 06:38:43 +0800
Message-ID: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

The watchdog integrated on HiSilicon STB SoCs reuses the register layout
of sp805, but deviates from the standard sp805 in several ways that make
the existing sp805 driver unusable on these SoCs. Add a dedicated
platform driver to handle these SoC-specific semantics natively without
regressing generic SP805 users.

v3:
 - drop "hisilicon,histb-wdt" and corresponding descriptions in Kconfig
 - reorder node properties in DT binding
v2: https://lore.kernel.org/r/20261124012755.328774-1-mmyangfl@gmail.com
 - fix issues reported by sashiko
v1: https://lore.kernel.org/r/20261122065549.3265519-1-mmyangfl@gmail.com

David Yang (4):
  dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB
    watchdog
  watchdog: histb: Add HiSilicon STB watchdog driver
  arm64: dts: hisilicon: hi3798cv200: Add watchdog node
  MAINTAINERS: Add HiSilicon STB drivers entry

 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   |  52 +++
 MAINTAINERS                                   |   8 +
 .../arm64/boot/dts/hisilicon/hi3798cv200.dtsi |   8 +
 drivers/watchdog/Kconfig                      |   8 +
 drivers/watchdog/Makefile                     |   1 +
 drivers/watchdog/histb_wdt.c                  | 305 ++++++++++++++++++
 6 files changed, 382 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
 create mode 100644 drivers/watchdog/histb_wdt.c

-- 
2.53.0

