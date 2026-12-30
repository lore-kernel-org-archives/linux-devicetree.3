Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619024;
	b=peTh/ohYK3TTySmvawOM2+MgC1NA2tGZ1CyjJ0J+fH52tgSTfeyqt1kOtqJTm4CCZO18
	 0BLDtLuo/762IAlhCz+b81VSSRRr6Astf009Qc2ZOmbZLbFGYCbWJBtu+nnJ6mynvAJpc
	 8UW76qfsuAEDKTFzBJotlVA6vwKNT5WDBCxADR9M1ty4mLiuxfB3btoaXZLW6RsRli6SU
	 NqeatnHviXLNA/MTcMIYeeyHwMj8yH96cxGX+rPKaKYEfl9Xt+kM+diZli6UJ5Tkqxnkh
	 bJ09YU5ix+PSvvAe0/0o5o7v5RAA3/9Dxg0a+66TLGg4VMX9hfiWB/QlhGe16Z+yBaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
	b=s3+CT3c0axJuTvlGOgX8ikvxc9Jls1tcs0qlbFE9ukoFqOwAyuh7V13kYKXdjQRc1dVK
	 HgdwQBfskZVplvl4mx2GVUKSVjw7NzF+FKoHP8hbpj/7p1ou72wdi4NG647yFhRO+I2G5
	 /MEQEjZy+wohy4tD2LO4Bu2jxBr01HDj65/PBJdhq+kZ1KTe71fQYcfRExyocx7uV3was
	 XgPv97Knv0/xBKhH05uAG/kMzet+d/xOgv5uEmxN30YBAGi8OAaU2jpDa8xHRrwg4uE2I
	 MMHACXJXDBHWYLteLyUD5I0CDYb4A/HvxdZ4tSitv5AWY6wSQJIMBSDtLcIIw9sHLRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KknpkywU;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A2E606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A2E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KknpkywU
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f15e363f36so3203554f8f.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619022; x=1799223822; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
        b=KknpkywU4L0zibcC7/F1oARjD+XTbvggGPprhOVFMpb8Jqgz3NrTzUGCNP+12o7Rng
         j11zL2Jd7rBEdF9GC6WYwo2MVMS7A82kebrLY75hyQEGqRSO78smpbCV/UYL9sWvyTKE
         twDo7m0VvnDxNKrUC8+X2T0tNCK3wZHcUK2GV0yPWGeOBYNMy2GXRI81aCQpIik2TEs/
         ERFxcZlXe7zgpXtBGZ6u4fiXCoIaY5pM9BUH3BJQfWa7uoR6Uvbax+PnydCsxeM+KtGw
         c5Kpf9j/vQ4ISHmEjCjLzGvvFzlXssNpxalz3rF6qLjZWe3qKy4pdOH4aqOgmnK8+QY2
         lDqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619022; x=1799223822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
        b=cYCQHnK68j9Lio7IaGydXqJlwPIAgrZxeCA/GMe4ewTZTgPXUiv0BDDJmAMJbiqlO2
         O5T14Z0sPmIq6ZlfNuuvdcI/uF9WlcQqq1il/Ighpz+6koQY1M3mLux1yCqZrbvw6aFE
         bedboLezFpNrT3pxR8gsdLOoVIX2ibnhOarATzOrjU6BrhwIB6SUU7Do6wCiGuRjJdmY
         xlDzMlmQsDjyBPQo3to199/Zd9kFkx4RmTm+jt+r8u0Af0HW3fP2AWS09sw5XRq9P+/0
         GvNjANQSr6nZzFqi7TH85AL6p9Y16Gs/0CEsCftCMy02mw9+rqmhsW47NZp/876qbzmj
         x47g==
X-Gm-Message-State: AB4q+uENz1kUUIbHJTF3GYi6zdu1bvAiHVJ2oHgY9vsnl4+wWdau6Unx
	9dIt5JxMf+eJDjGPcbjVDTUCVxEZaJK5ePZ74z0emR9XeGws0aYSdgxH
X-Gm-Gg: AZFdTZcLc1nnlaK45rS/ytkZnXH3coM+PqvO8C/i1LeFfQwjaqQeJ4s10kXSSJn2S2r
	odFHi9lcgLRjML1PHXAXavddKtqqaw4+OUtSGakASEmGEgnNbxRzOIppnlwx+yvzWDINDar6agE
	MLiWdlzoQPRq2Mw+K0cf/9HxYD/W+Zoh1iB6FcYMCNL5WRL4XglbG0O9EmwJPfj6ZlhNkaoDffz
	WqHBMK2NfFdl+C3acn6h3pKj7baMlIZUYQWFxTdjXyLNV59Mz2diQb2I8ksGGVhTNxfzrsc2IVK
	QO2rAmie7l7H0SMzEWUpWCaRyYUC9BK6Z3gP39qwPk+CpGdMPgkYYakH4ywf/SY7Lq3MMjyWNDJ
	psVGQmq69vgPNspVgi0pA6t7/zw5hcwnUo61+dFD2qkRhIqyAXLHAOzvtsbgYPU6ZLVHf5A4KwD
	EXeV4lrcu+CYOInRIDe+COBQxZVSk3s/9yDJ9TI3llYEIzbkEaV0lxgOrZK8dWC+/FZPq5jXi/+
	3p4/gHrWAuROOJ1dHZ4Pq+xYvR06yws9Hccakx6ZQRZ8v1LstPW8zEX8C+FOVtPgPEYXWN3+mRm
	1opw3+B87gAZy370w2epvOnIxY0jO+8HS3TJjOvM9a/3PmUE
X-Received: by 2002:a05:6000:220e:b0:4e9:3ada:a5dd with SMTP id ffacd0b85a97d-4effe8bb430mr42328456f8f.10.1798619022296;
        Wed, 30 Dec 2026 00:23:42 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:41 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Subject: [PATCH v5 0/3] Add Magicsee C400 Plus support: vendor prefix,
 board binding and DTS
Date: Wed, 30 Dec 2026 09:23:27 +0100
Message-Id: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA1kohX0KuJiOvNbI1rLpBWh9
 O6OuvwW7y3kKAanY7NQwcvcnkNFu2koXePQgy1Xk4rug26FH7G35ACnnQiP99m5PXQ5xKDQLFT
 DseBi79/0dP7b5+6GNH1PtK4fnJ7gy3YAAAA=
X-Change-ID: 20261230-magicsee-c400-plus-59bd1a12e2d0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2

This series adds support for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box. It includes:
- a new vendor prefix entry for Magicsee
- the board compatible in amlogic.yaml
- the device tree source for the board

The DTS has been tested on a physical device: Wi-Fi, Bluetooth,
Ethernet, GPU (Panfrost) and SD card detection all work.

Signed-off-by: Josema <jomadeto@gmail.com>
---
Josema (3):
      dt-bindings: vendor-prefixes: add Magicsee
      dt-bindings: arm: amlogic: add Magicsee C400 Plus
      arm64: dts: amlogic: add Magicsee C400 Plus

 Documentation/devicetree/bindings/arm/amlogic.yaml |  1 +
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 ++
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 4 files changed, 44 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20261230-magicsee-c400-plus-59bd1a12e2d0

Best regards,
--  
Josema <jomadeto@gmail.com>

