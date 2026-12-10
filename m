Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908106;
	b=IFAyrbQf4kRCQStqdZHgf1fbTvrYe5R3/7KWK0vMsuObURVxZuWbx1CReeoqHNJaYCCn
	 17sbEF6bZraFyC7CNHb3d6yiExR+NmCzXlb1dqmHl7OeIwO/bkt8mrGflM0ZdIO97tTTC
	 9kMTRqte+io3t4RtA1A4yISp38HAefybXVmRlAOKSAYBfZeaV4pcEQPD8WwjRhUndIKzl
	 A5CMJunCOiDE8EQ5e6//FtUvy79+1m8HCny3qjn58zB3QSZgA7BhLHXe2mY7dMXY0cBG8
	 NRlTCKPicjBmKUQ/r+JFC1514W0WYFms5UoMIZ/iJ3TaBoPNY0eKdoFhlPxtg47dhjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
	b=qfBsRVK4Tccp7AHLmvaKfKqt/lSLWk8Twgz6zw0Fzje+WdUfuGI3GUQK0ScDTRTQ0N6O
	 cTSEA3+rCEkN3QEd3EtTUiElaKuYnG4u5Gs1NVliPaiuYRyp+WD5trRYE2Keom/6gjP58
	 dJuOGwytT7Zakh+JwJp5rOCfdfXUzMAT0vTv1vPncNES18YGFe5YKQ3VBnkvqnBSE55Bo
	 VO+Ukd535FNc409j6dcYfOm7KrJ8WbP2KrnmlVvT4W5F305JnT61syUBxwmNYzzAe6Nzj
	 LzMM1KUxhT4JikxdkbDS0zpk4wHsskHBq1Kf38S0KUgeuP1KLBawEDPRjJUlO3Oqn2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqvfpY7h;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02B4606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F02B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WqvfpY7h
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so6841915e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 05:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908104; x=1797512904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
        b=WqvfpY7hXjXUGcPuWzPMdUd1zZYRIpdMJwsHO9ArENpkBzUCoRrob0wG4ghUoDQOOn
         a/G2oTi2Tsqs/vutslPkcLnzSiFzSV141QV6R4W6mJwS5RqBDVyGYPHB0HcFqhqfU/f0
         L74lgGGLqQztgOvk8CQHaCPSXiZ8Tw7Ffk8yZKPHX6deqEVt10wAhBk36XNB8eV8F34r
         RRGT9A+SQVHWB89O+631WmEzyVR3HWyc1tDNOl8TSiRX/cF6kAkvQ5vaF18R46qqoAZf
         nyr8Lvp3FxMUui1iAf3twO0tDDj3M8W7zuB2WngrmqO/V1Xk5gc8ZlAgaTQ+bwIUtzcN
         ZCRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908104; x=1797512904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1Yt0OpUKyvRd1SFwcdgqc+s4gbfywt+EqWgnmWZojY=;
        b=k7zSWLBPsMXrnOqNKhAJDIwwBo/xN4hKwobJ/gLbfWKRGQJLkRpDtRXq+mZPTcjuKM
         bavONJn2HXRfO11MAK+uQvCG5UdO+zp+4+CLx02ALKsKmo0WPEuWwvc214CoXVPpCs+v
         FbSm20qRTEAzhsHDoEf/7wh6MAtVHB5ymaKvpnL1B8M26a8nupAQtf9oG8Hspb10h4p0
         5troSqCjyBlSkZgaBfZP9Wg7j6MuFU8ktZP6tTAzMUeNZuEGzk8mhn91HY0+fqq0/J2v
         6N7xBEmUZVmTzigz3GhVGASHc4fjis2BlHG8WlLStvvbUSJSvn1MBB6Fk4olDiBvUQgr
         BEVQ==
X-Forwarded-Encrypted: i=1; AL+hErEjC1THWxWKocG4u4FKioLgpHCafch+H/KDleVaEjnBsB1mhrKOSwWYHExCFDTGCHlkMmpO/FX3/DR9@vger.kernel.org
X-Gm-Message-State: APuU4Z8akmz22SfQcATNWnvu6S7guNfuRlCFrpI79djekEvGDnbsnZtQ
	QOPHO/OjnaR50C3j+ELB66ao6mOmT3VUzU7ZYDUA7mvbk2anH5h4QMZ9
X-Gm-Gg: AZFdTZdmsrMtzi7xojJVXA90XAbsO9vjT95/WVTyMnItT7x7inz4RCQPvjzOm/7MzRO
	F5tSTqZWrGyxPedQ1/kO8ZIm8Ll6V52YSfAX+lv2nvbEWBBD5rF3DvuPU1mpHcjPwZAIxRnKfbs
	c8h9bvrd/o+0TW+/lkG/fvA8TDaNG1f1Vn0AxNTHmTPX57QVOHtpbjRUZJNbnzWOhT99oXw8OhD
	7pyzWfCeBt7ny/+fsyk1wPZFtBAaMMeua1bNRQ4H4tKoP8G75xh1R+U5wmv27CtpMvnfjENVue6
	GHprHx/0F8j9mQ6F9DpF/V9aeYxyPlArtzP7io4SokmJJwu+VwpmBR3ScEMjYAQZ9pCMuupQqs3
	c+MRNCHzL41FhN4/zU/52H0i2a534Bx1Li7jMIabOLfEd14ZN8Vl5aqIl+YbbuzLfVAbQEyydJW
	9A1qbuXDR0TGy9KJ/qTTR0IqJkS9z1MjXzixR16J+aAgO89/MBKSMRPmzTKSpUd6QnFxNJZDsMs
	zlVHUrUq2MeXlcvsoMGZiduYhLtpAE76rSeMAgC1ySJKsZYRgsCbM2A4CCTFc6brBTKKYFtxTME
	jLw/jxXSBSlXxU9W5gNVVN41evJ1k+pw036HnrVDQ/AxMgw3scA=
X-Received: by 2002:a05:600c:800e:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc0ed31000mr116421155e9.28.1796908104294;
        Thu, 10 Dec 2026 05:08:24 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:23 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/2] ARM: dts: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:19 +0100
Message-ID: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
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

This series adds the Luckfox Pico Mini A, the Pico Mini B without the
SPI NAND. It boots from the microSD card.

It applies on top of v4 of the RV1106/RV1103 series from Weihong Guan
[1], which adds the SoC devicetree and the Pico Mini B. The binding
patch turns the Pico Mini B entry of that series into an enum of the
two boards.

Tested on v7.4-rc6 with that series, on a Pico Mini B with an erased SPI
NAND: the board boots from the microSD card with the root filesystem on
ext4, read and write. dt_binding_check and dtbs_check with W=1 are
clean.

[1] https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

Angelo Compagnucci (2):
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
  ARM: dts: rockchip: Add Luckfox Pico Mini A

 .../devicetree/bindings/arm/rockchip.yaml     |  6 ++-
 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-a.dts   | 44 +++++++++++++++++++
 3 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-a.dts

-- 
2.53.0

