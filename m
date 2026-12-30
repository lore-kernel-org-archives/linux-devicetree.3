Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628316;
	b=3Is9c2J8c2q7SI6y/ImLWnD5qGIdyTrD97q1EFhuw0o6xNkL6UOu61AochiuWCB2+Gzx
	 f6XzYXkYUwbNKvO4z/vuKuNLU8Ame38CwFjj15GV+0rdG5GKIMkSHu8fD1yeDrJ0oXzxz
	 776L2kUWenb+wNtDClv8vXfeyOHlAQYOgr/NTu5WqtRgPw1a4z7OOtMg+qsr9kT0sGlu6
	 qCs77+YOC9HR4mtmRQ14fQy5wdbjsDbylfOJOrtyJIgUa/lvfQKYJWcSRaZgt09Z0BPLY
	 fl2Xat/yJ+c3pxVrX3IYF1UFWTCPbu6RDw5mHpCtXJ4DjmwkiKPe9LJqcnnFOTnGRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
	b=J3HIhbXDEjV2lzriJYiMwDSOGq6dmIBMVF+yIRXTsYP46qUsbZIEMlvHTeCcPgaaIpOW
	 C8/8wmisItpe22Ra/wmzPCkyHj70jRqI5cXd89mT2nNC91wLYn3S7xXIMyLWKFADM7rQi
	 SGc0wr3QL7QfNJ9dbpjKP695fKJedEZOUE9e/Eg+o8ZqWY8oT0xUcTFIbICWfRc96KhGQ
	 QLEgZ0KZaN/EcuatwzaYpGxiN3QNyghaCRhJ2RToRrt/eiChV3BJlM0GT1YAmFG9Gbcd0
	 zd+G6HIJWC+eJvKIPL7hSILO3BqGmOmPUsxfTSmiCPR6IJayRvuOSE/iLcnMOtj799A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BEW9/yTu";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A33E606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A33E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEW9/yTu
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso50634365e9.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628315; x=1799233115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
        b=BEW9/yTu9944Hom/a8YyoRnme2yEOReIAGAGzTKzUYPps04xHRsUtgg/OyeMKBy/q8
         7Ay/nU2B55872FACxK3EDJqi4J+yNPrckpqMWOUo7WF7TyxHDVya1n+J0TESGxXPV1vT
         /E+7z2++WoANdkl1nZgb/RmJzs1Zq/7vU4uL0OMTYsnG/XE/9/PJlRkwPjlBrk0bPsGy
         ngpxzGU+UGffs8g/I35yY58hci/6LuYtTCAn80HlGJ/cpdn63rlyMVlRgDUlRjkqfaSQ
         s11vm7i/k9LS6OeGJCs1BvMdaYJb5m/IRRRt4XSTIlyT5wLGtPHD/MIuwYUWtW0o+dXM
         5oGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628315; x=1799233115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
        b=Eot9YlZDZVYg0dAml+fglbXVnboAqqnwhIonpcr4mrBCWcMNjuP3Wq9zmRgUALgPqe
         wA4f9kRvftxH26XM/DEyrJQjuaTJhdXJ6ptI3uRvgYl4QGOOus+y4FNI++tu5fgVLXtD
         dBpFegFlCBzi96pIbcgQDPaME7P+/9NU1+vY9tb0bkmnJsrZsELZZ50rBEfdBfEiUFEW
         Vi8120J22TGlfPGVzIgqO0WRrfNh2pgrj5XQYPUK9sVgNaAn1YNMOQ0MH5epaYQ6a2cH
         KvdJHWnZfTUz+9o3IofFaXtJWDzCWgjFV/L6dK9SQncZEYMRblTiGNFOR7LAisL9R3tU
         0Lhg==
X-Forwarded-Encrypted: i=1; AL+hErE+VWflLI19FBBwhJUuy1GXxaFeOKDp22GyiZ6k7ePR0jhcMdRrLt0D8xBxK1Ku7t0kg9kGOVIbR2S8@vger.kernel.org
X-Gm-Message-State: AB4q+uHJWj2TusxdILd2BA0XgM3kLAQgxvi4+vFt0Haf5PXbX1/Lwz/d
	zqQgb0mSVKFrPuDk1QEkfHtwSXlhTlHon9nRVNuJOEAIRHjlgERrTRh/
X-Gm-Gg: AZFdTZcm3ViJZTpyXUYIIntjuESMnn16NojzBztwkvXDRAREqVryR71XYxOBhNKMXC8
	yUsDruEpGHnaqhBrLOeI3usiERv4G++V34iYfbiBNNHXcOR2P4E4ZtvpkXMKDvJRfeibAzY2DCV
	5IWmMLvPVk7DPhMalkgKo+woMK9hDjhrVfguk2WA73t948m9lGYx5JEqx9W+ywFOY4kfwN2C0dV
	NRUii0i0n8OPpSZLxKHfBgmtG7azPPFNFsmIEnxJ1XEp4ObKlVWYUi5bjQTsGOKXNhcGOFkmbpu
	98hGwfbLQWN0s46BHdl6Vs+g0CAww+cDYpGoGtOk7RmuCw6rzE+X9Pf6kwqBhEfRabihlPnMjMR
	NCwVSkTp94t32OCHap4IovmAstAu3yGWLFTk3Fh0yY1zJZ1fqPboTj2sDZpuOtC24gQ0wRF8WZQ
	6WhaAus3VUnt/6A2IeJTL5x+8mi0SKiZDzs6QHZttbM7BwWd/kBtaZz0XKMlfaQ5SvpTkkUGmL/
	jYzhOsxlTdFyAkJmCBQNcEcwPg7Sybadut1YNHts31sI6RSVfuwySvhl8vZ39cugId26Su4jgBL
	HHTAhDcOx/iKeIt5QJ1LyvU0z2MtpYO4sn1YRiffSklSp4EE3pEOwMDQwoVHEYMqL+Y=
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdcf8ccb48mr388917185e9.21.1798628314533;
        Wed, 30 Dec 2026 02:58:34 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm853258175e9.12.2026.12.30.02.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:58:33 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v2] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY as a wakeup source
Date: Wed, 30 Dec 2026 11:58:29 +0100
Message-ID: <20261230105829.318644-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229194249.270488-1-jnieto.alaber@gmail.com>
References: <20261229194249.270488-1-jnieto.alaber@gmail.com>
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

The Khadas VIM3 wires the Realtek RTL8211F Ethernet PHY interrupt to
GPIOZ_14.  Mark the PHY as a wakeup source so the PHY driver registers
that interrupt as a wake IRQ and the board can wake from suspend-to-idle
on a Wake-on-LAN magic packet.

Deep suspend (mem) still hangs on resume on this board.  That is a
separate VIM3 issue, also present with the vendor 6.18.44 kernel, so WoL
was validated with s2idle (freeze).

Tested on a Khadas VIM3 (G12B): with the PHY interrupt registered as a
wakeup source the board resumes from s2idle on a magic packet (uptime
continues and SSH comes back); without it the packet does not wake the
board.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
Changes in v2:
- Drop the inaccurate comparison with other Amlogic boards: they set
  wakeup-source on their RTC, not on the Ethernet PHY.

 arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
index 73aa6b5a5de7..86c2a2e88ced 100644
--- a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
@@ -298,6 +298,7 @@ external_phy: ethernet-phy@0 {
 		interrupt-parent = <&gpio_intc>;
 		/* MAC_INTR on GPIOZ_14 */
 		interrupts = <26 IRQ_TYPE_LEVEL_LOW>;
+		wakeup-source;
 	};
 };
 
-- 
2.47.3

