Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802290;
	b=rfiq644DLIjKEi/vrgP6/ZSp/QiOMA+fEcybbLuT+y/7D4cx8DX8l871cY0u09JZl6vB
	 59qrvouo6/pxJEeXANAxpRDRHnucpMYJkjb18Qre9vl+X8s8Oyq22ay+WqMLn4PyE3GAj
	 4eDDvcApLg3C7v3aVGzxI7qKSgVwV5vShyaKsjeJSiqWVNE8qZ6ggv3D7eqclT6rJQljq
	 xEs1LmxVFCs7r43ORwxpe86j3aiXwWY0tWKjguWBSlV/DiqOkpmz36op0irf8RTxcp3DZ
	 z+3V3OaRybCI3uTw3HZi9DEIH3+LXBF0RALz3WQxbDa7KdwauQrTcDNhPXxPTzXpy2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
	b=GUfzxuuthcGTIHRKWKlBGDFoaFakEXLoVEVb+duJcfCKz1/8qazeQTUTKxWGN3XET8ui
	 W95YtVGhRFfkDtBvPYLHSyum5Iw/lYGIHgTFKgdYzS46qVYMjdAZkdZdriEC57/a8BvXx
	 uVGnu47AM3spCll0zVTgyBWr9zoLX06569HBCi8Dbc9D/pbYB2bWoWSYSC/eSvidb4OYF
	 wsNfJcBnkJO3UKrZ357URkhNZIxfdnXDkF/z8mGpy6KtDIDu+bph43VFQuXIBoy6VkpNY
	 x5pzBqVc6QZDUIsDlMsuW0GB8QUmBe+iUgmsvSVIymCA54iyAskK+qYQ+SNaDfvn7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4LTm46Z;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D52606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4LTm46Z
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f01f296937so5947235ad.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802290; x=1797407090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
        b=R4LTm46Zm4nV3cQhSmqwY2uMbnLX1B1qZWRJAvp7I3YM/8VDXuVFFeVDzuZAWHa1Bb
         li/4z8zxBh3Ta2Eb+1HwQeRFTLFgcW8bJY3MyZb4Ea3MlhvyqOC2eObjWTfypH7py/no
         6l/OGwGJ8MXi60+qqRWCJRjUZjrTPsOeT28o0cUfSnHH2+jHtFaN2f/C6XuyS1ERIu4Q
         00G+nGpLz2H7eohnyr9iaEs3WUYi4G8TbAwEtXBkhgG65Uj0aYC9HxPxwWuMRUXQANc1
         YOzBmRfMVXi1JJ/hGlxwm+v4SQbOx0/VTYImWwuZ+EeVx4VA7hr7oRM21jKqlU+dh07U
         iKkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802290; x=1797407090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4/qMRjFT7nFlhmgT1l0HOYmI4pprfg/2rFa/Ho9VEiQ=;
        b=wjwXOuLKvKACFzO+eZmNTwzLQ+6m0oXOioQfsBRDpMe8hUfI2maidCDUn9//iC46bN
         TjwcKGuOkWOPF6GtzVaeAEWFRpKkgpzmYiTp1QRIfnmkzE5qh/9oBnk32WsAHQi32XnT
         DiZfw6nOoQ+FWxrUtQcbV6w0oh4zJjpKgG5vY10vIhbCsbnCD2mjhZdrK3exN4lm195H
         Vo7qD8hLx0eeyAGxUqI4FKW16P2YWQ/wRmhsrGSWDTXFz+/DEYVMr8K5NoQV2VLVpS7C
         tAa5FDeO0LFXg4nERU4q6zjcv5Jg+8t+9aRDLYQCX1jCezi+bqcmimkY6Xx9u53s3zqA
         v3Eg==
X-Forwarded-Encrypted: i=1; AL+hErE7ehnpVQuZuPqFmXZ/5QHL1IKPY3rTvyKgoTYS9nEXRM/arC7cs7V0TyIFj2U4W2suCxA9ENYVwbuj@vger.kernel.org
X-Gm-Message-State: AB4q+uFtfpEtU76XHXOhrfNWMOsJQJqiHxegYiJUF3DIIf5bNTnuFSMy
	IBtvTiTafy10forvHwdY571bdQvmhnoISerFSd6ULAzpdwyWF0FWSAy1
X-Gm-Gg: AZFdTZeETNydyG21RSc8w5+p7ay8yHbK5Ad+zhqbCppWmVS2LKnxKml0ItheC5OTGGY
	YUPcyFA/GPdhf1Kr1Zo8H3s50EZjpq8E847pau7h3qHaAvoNxrehDWl6mfmsmw1ifNF/cL8sKJv
	dX2EN8B5Dzk3cfkQR2M4ZTPDAvg1hkT4EQxOLr6Mpe4pvOHsHfJ2+T786IxlrjZ9x28UcH5xQmR
	AmEAbP89V7LsWN8eXBEMirbNkHm3xo+vr9cJLC68G2H263relpPkv2WD7JFW4YMkDxcm9OBHHlS
	pRf2l2DEHQ4NZg1I83kEJouSqNYOP1E9XBG178VKFKB8bmgeNMfFdSsrt/ErlPidet0sShoHmld
	zCdyQjOtWSZ9iyL6XVHYsf2qVEfbLTCr2hsnA8JXd/XN4yYzmpFLRVRhexfeFjmtqIBrT+V/Kgr
	4lVylvzypyvgS/szREdYMX1trPnTQwkBT570h8xWAzFIEcKmznRW76nCDkMCAmnM8tvoRk35TY3
	TRL3PZYPdOM9/QhDnXQQeFZfgNMCne6O9DXHVZBjnDTmNRKaN44rJvmJ/GASmHS3/FO/Dr1rWQK
	DqzOEe3A7oZ7HTmLYkSe0t1vXbfBzWagzWyeLDwmuCj30eXSTJSsnkl1pUow8oM5L8Fkzs+crtD
	zdj2ujciWAGc=
X-Received: by 2002:a17:903:291:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f42c53fba1mr21116295ad.26.1796802289881;
        Tue, 08 Dec 2026 23:44:49 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:49 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH v13 0/3] i2c: ma35d1: Add support for MA35D1 I2C controller
Date: Wed,  9 Dec 2026 15:44:38 +0800
Message-Id: <20261209074441.2726458-1-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series adds support for the I2C controller found in the Nuvoton
MA35D1 SoC. The driver supports controller mode, optional target mode,
and runtime power management, and is intended for single-master buses.
Multi-master arbitration is not part of this series and can be added
separately.

The implementation has been tested on the Nuvoton MA35D1 SOM board.

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
Changes in v13:
	- Use devm_reset_control_get_exclusive_deasserted() (Philipp).
	- Use DIV_ROUND_UP() for the clock divider (Andi).
	- Fix target-mode races and recovery paths: issue STO on bus error,
	quiesce the IRQ in unreg_target(), and send I2C_SLAVE_STOP on
	target data NACK.
	- Drop the arbitration-lost target handling (0x68/0xB0) and the
	redundant zero-length write case.
	- Misc cleanups, including I2C_FUNC_SLAVE and the Kconfig wording.
	v12: https://lore.kernel.org/all/20261016010448.324856-1-zychennvt@gmail.com/

Changes in v12:
	- Synchronize IRQs while initializing transfer state and issuing START.
	- Clear wake-up control if enabling IRQ wake fails.
	v11: https://lore.kernel.org/all/20261001075101.489660-1-zychennvt@gmail.com/

Zi-Yu Chen (3):
  dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
  i2c: ma35d1: Add Nuvoton MA35D1 I2C driver support
  arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC

 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      |  63 ++
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      |  20 +
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       |  72 ++
 drivers/i2c/busses/Kconfig                    |  13 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-ma35d1.c               | 774 ++++++++++++++++++
 6 files changed, 943 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
 create mode 100644 drivers/i2c/busses/i2c-ma35d1.c

-- 
2.34.1

