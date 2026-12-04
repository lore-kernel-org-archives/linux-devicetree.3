Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394529;
	b=s7UEJaapt+H5Je5yVb3DBMIHmyPgY9vEe9huoh4khRfjuxNGFsKRBnuT9puvwC+Bwbsd
	 5bsPZqGr4MwrkB3sZBT7WwcK7fuI/3axlyVGD1eQWGXajnYIgpF3+Pd9iY0EHErGpJIyt
	 nWfG+BoPlFeEQGQxuatzGVTQKs+pG1BSH/MA2g+UsDknsvY7ckhZIGY7wRDlWjgO86ki/
	 w62yPrDM2BVMoZ1yb+xvoJTqYB4lnoRcUEINB55HVbJZZhBMZIacFF1gTW4OT7RWNbcIx
	 jYDTp2LvOJRGHYbXrW2fUlptmiqUEofFqjZmx0pWN87fWy6c0oL5SjApeyVOsx+x+kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394529;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=ajTDlJtCBf0KJVkFhTKu0qOQauhCS+ieSYhKF4W4uDY=;
	b=I65DTJ+dRl9nv9rBw7jHAQ6wA46X03TwgneMdKB1RPZg3gewj9cE4HX1GMJVGgsbQZWZ
	 l0tjmheKgIXkjz2eBDzcKMrAEKa9PrvigTZoBvdGqNld1BHb/m1uMq+mUlCVkgWZZ30nt
	 NxdKgVTlWF2btT5F5t0MVg6WWsTzu9JJSW78lHKBLEOMMdRb4gLZ7FOp3xLZOCnHebn8M
	 Vd56Plzd1Mt7UOweQefDU2ot4FyI5dekzElM5hNP8uDO2mJHJRe8RMyogg7JdYNLb2G/W
	 v6bY4huL6V0YJTRl58UDG96WYJhGZHoxufPNRysg5UgR4f3oRWV90pkuxZ6gsVZn3tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmaWaUij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED87606A337
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmaWaUij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F971F000CE;
	Fri,  4 Dec 2026 14:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394529;
	bh=ajTDlJtCBf0KJVkFhTKu0qOQauhCS+ieSYhKF4W4uDY=;
	h=From:Subject:Date:To:Cc;
	b=GmaWaUijvF3CDwToDF403+IVLgv4JMJIoun9t2oCMp0qAcrkaRN2T51SXEh4GzXAx
	 iWQecsjguYCZsAvPslkHDPKYWxvKasRz2A6IeiH+aW413i9eJsZGV6rXXy1v2x3Qfz
	 gpKcuv3m8jzpZaigpZU0xeAeNdnjeVCkw+2y9xAnwH+ZGnblARud9LeVZkfFtiSGYy
	 2qjxyhUcVTFFfoLBYxLIzAU/ozf/v6oddy+ANPhLC7A9CzrtWcamNL/dgGzJVYmkEM
	 nWzzPidqXiRi8MUXrc/taUBYodB/VAKVx0TqXA1Q03MTUYGXD4pgNb6SmAt3NLmLmd
	 ZaeUC0n2TJTmw==
From: Linus Walleij <linusw@kernel.org>
Subject: [PATCH v2 00/20] Clean up Ux500 and Nomadik device trees
Date: Fri, 04 Dec 2026 15:28:44 +0100
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQ6CMBBA0as0s2ZMWwNUVt7DsGjaARq1JVOsG
 MLdjZzA7V+8v0EmDpShExswlZBDitAJXQlwk40jYfDQCdBSN0rpBl9rLSX6JaMdFmKc05vYp6c
 NMWPrzrWyzpnaEFQCZqYhrAd/6ysBU8hL4s9xK+pX/4SLQontRTnfaG9MK6934kiPU+IR+n3fv
 0Lh6pvJAAAA
X-Change-ID: 20261126-ux500-dts-after-powerdomains-7c351acc858e
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

Apply a series DTS cleanups.

Helped with an LLM.
In the age of LLMs there is really no excuse to not fix up this stuff.

There are mot patches but they require updated bindings to go in first.

---
Changes in v2:
- Fix the pre-v60 HREF proximity GPIO override.
- Rename the Nomadik I2C controllers once, after fixing the camera address.
- Populate Ux500 GPIO banks before probing pinctrl.
- Link to v1: https://patch.msgid.link/20261126-ux500-dts-after-powerdomains-v1-0-791cd62d8870@kernel.org

---
Linus Walleij (20):
      ARM: dts: ux500: Give memory nodes their unit address
      ARM: dts: ux500: Put CPU cooling properties in a map node
      ARM: dts: ux500: Correct HREF thermistor and pin group names
      ARM: dts: ux500: Remove bus clock rates from I2C peripheral nodes
      ARM: dts: ux500: Use the standard battery chemistry property
      ARM: dts: ux500: Correct STUIB magnetometer supply names
      ARM: dts: ux500: Encode Sharp proximity hysteresis as bytes
      ARM: dts: ux500: Give DSI panels their unit addresses
      ARM: dts: ux500: Remove unused IIO channel inheritance on Janice
      ARM: dts: ux500: Fix SD regulator node validation
      ARM: dts: ux500: Correct GPIO key descriptions
      ARM: dts: ux500: Correct the PL011 functional clock names
      ARM: dts: ux500: Correct the STMPE interrupt pin property
      ARM: dts: nomadik: Correct the camera I2C unit address
      ARM: dts: ste: Use valid I2C bus node names
      ARM: dts: ux500: Correct memory-mapped controller unit addresses
      ARM: dts: nomadik: Correct cache controller and clock unit addresses
      ARM: dts: ux500: Move the pin controller out of the simple bus
      ARM: dts: ux500: Move addressless devices out of the simple bus
      ARM: dts: ux500: Connect the AB8500 ULP PLL supply

 arch/arm/boot/dts/st/ste-ab8500.dtsi               |   1 +
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi               | 147 ++++----
 arch/arm/boot/dts/st/ste-href-family-pinctrl.dtsi  | 369 ++++++++++-----------
 arch/arm/boot/dts/st/ste-href-stuib.dtsi           | 151 +++++----
 arch/arm/boot/dts/st/ste-href-tvk1281618-r2.dtsi   | 136 ++++----
 arch/arm/boot/dts/st/ste-href-tvk1281618-r3.dtsi   | 110 +++---
 arch/arm/boot/dts/st/ste-href.dtsi                 |  19 +-
 arch/arm/boot/dts/st/ste-href520-tvk.dts           |   2 +-
 arch/arm/boot/dts/st/ste-hrefprev60-stuib.dts      |  10 +-
 arch/arm/boot/dts/st/ste-hrefprev60-tvk.dts        |  10 +-
 arch/arm/boot/dts/st/ste-hrefprev60.dtsi           | 107 +++---
 arch/arm/boot/dts/st/ste-hrefv60plus-stuib.dts     |   2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus-tvk.dts       |   2 +-
 arch/arm/boot/dts/st/ste-hrefv60plus.dtsi          | 363 ++++++++++----------
 arch/arm/boot/dts/st/ste-nomadik-nhk15.dts         |   4 +-
 arch/arm/boot/dts/st/ste-nomadik-s8815.dts         |   6 +-
 arch/arm/boot/dts/st/ste-nomadik-stn8815.dtsi      | 152 ++++-----
 arch/arm/boot/dts/st/ste-snowball.dts              | 363 ++++++++++----------
 .../boot/dts/st/ste-ux500-samsung-codina-tmo.dts   |  13 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-codina.dts  |  14 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-gavini.dts  |  16 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-golden.dts  |  18 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-janice.dts  |  19 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-kyle.dts    |  15 +-
 arch/arm/boot/dts/st/ste-ux500-samsung-skomer.dts  |  15 +-
 25 files changed, 1028 insertions(+), 1036 deletions(-)
---
base-commit: ce2efbd2e360243deaf4b2a7502714da1a50d06d
change-id: 20261126-ux500-dts-after-powerdomains-7c351acc858e

Best regards,
--  
Linus Walleij <linusw@kernel.org>

