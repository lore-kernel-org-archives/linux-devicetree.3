Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573380;
	b=qgw0EAbHFv7LHpYEaEXscJUPuMG5HIC+1gR5yWn6/a+ddg0DnNcp/GLfHgZssogLrZiW
	 DS2cCpQEXldUDZzg+8MYUF2f2oWCzuPjga7qAFeP4M30H7ekemcV5sKHcaX13H78NNCH1
	 onCAdvPVBLmayRNihb6D8Zu/hpOMa8mChHvsXEL8Q8VK3fDM2NnsMJ/k/8yk5PTlhMP2X
	 xUJxoPXqGf7elfcAWyNY7rbzuZPzCcFpJFUuczrGvDUMHk0y9bq/xgLEv9iq1sMbzldBb
	 JkRflp73O964zcgykMBe+ub3JwOZllNRr6DtZlDWRoCoMyZIlErak6MAizU4RppNJkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
	b=BKs/8NF4DFkOMVnCmr/0g4PCRkVMa65I9Y35hVDV+WwGQkwZE4kzj0iVAdFNlE57d04U
	 J/MBT7bp1FsDiarXWRSiG35WUbhTkXZ5n+nMxWGgC2O4/qPgthm2uNU9YvSSuOm4Bsj98
	 PdMD4vuvOeIAT98UiPazLIqlarRBdKCIuQc7eWY3rXuITVe0N2W9jw6fVPyOPiBRdj2e9
	 /NjP887TROwnvoui3jNXinfzvV+R2Xq55yDEB00yGkUk2c2Ai8cltfK41BgQaVVuAOrNm
	 crdz5Za0NZkjVWrUmEOaEASLkNiKDPYBr7nzVZGxXzYJJwpS/c8LHHDWfuNivzKxYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ra89Du/Y";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA21C606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA21C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ra89Du/Y
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so5378305e9.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573378; x=1799178178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
        b=ra89Du/YPt0E/TCDVKbqRHPo2hs/r5fK6hdrXXNxiqPot23CA36HL/91TzrdDjalhP
         hpZGxZWu6i3uU2R4BA1L+A6B0Amewz8E6e+KT6E50j+3isdSe+0ju41nJTt+4adIIR0F
         AgTKB8fnZE5uW6BL/vpldD/IVCey+aElOq/fgZwVdKsgXhqifZfPcNT5gSjpIPOHgjP0
         Rbwb5hSVDUewQLO4RmlYWEW2981qmxG8IexWevG6R7uq2eJO+v4CKfGUVqJWY4J6rWWQ
         Zc9oU8FDFaktmIq40w2KGNIrUWllkRzsXTwewkN8ldC4UlP7u7XzWX/oOS19T77DIm3G
         qefg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573378; x=1799178178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
        b=WhWwH7133rU5JVnxsC7FQKo+koxCGnY5gbbIvwx5ISHqo62oxWyQVIX2wNADbcVG/Z
         FA9mOLOXYf1K+kDrZnJQN2tCAus+3AT+TGYZ8/rK9W0Kz3DZc6kD3S6joxqOddyiwrF7
         PBmuPx/79FJpCRcQjqFPUNUKKFERoRx5FrhQRid4XyWAVS2xsYCB1TWcEb8QBWEiMR5T
         JNaJNQTDHlPTHQRJGwL2cXCMQGp043AALIZsf828nYLlLoCZMIN9tKBj8D0JvyJvLC1Y
         PtaQJBEScAoHj15V/IdxsAvYAsmKZ7TTxD6+fnUJKWraiIMx5gXiYHKcCyyL7UiQQ5qX
         wPLg==
X-Forwarded-Encrypted: i=1; AL+hErFR9Oa7/ibvH572GUUxW1tUUzn02mskGfiKQX7HxPYrHvSkZMfI+4ITMb2HIM+KlK9jvv879sBVxiwf@vger.kernel.org
X-Gm-Message-State: AB4q+uHziWG1W188ffWUY3F2k03NUkytalrdYrqpYPreoQ3n6kM3JmiT
	v+5r+D65eW/g3iItw701wtndb6Ws5kfLGAj5qWT3xRXmHqUor2hlCViT
X-Gm-Gg: AZFdTZfOJlVgExdY2usE/PXW8DDhYSDN5X5bBYev9lmsdhoN00vN/JfnE6tUd/MFzVh
	UtQ4n/8UmtzA+wnr0+U0HBNU9Nx70bXaDrPSAQCctZjDAH8eum+dXCmLcuKN3teKqoJnbX6c6Wb
	rcNSI6yif4G0fueJrvjDo9nM0EFZV7PUuWEkwSQbz+gZFkwYwpu/D9C25FMKzM/oU0AUiy/yqG2
	PggvHg/KC0SSUD3VD/MhQD5SwhXhAJ5vpPM9J7b0mn3+w/21fos6tvf+h9yliLw2FCj0f6CASSa
	lqSfZPWBelUAyock75HJJvyYQ111UI4oqDFhKcEf4qZ4Yz4Y2LeTaiSOedXkuhHJQLBHNQEXG9Y
	MR+z+of6rAAaq199yknxIM/fw55mE+CC28Um9rZ3aTjmQACSdkbkbg/jj+Rh92WCeS7jGlb8fDD
	LmpQ9yoNtQAoH8IoKg/HCReeBz5pZ15Pa0nasjTumKbfSu2n8gw+qzuKvhEHPw2nbG9C4+qsf2E
	hK7+AwAfDASZVPAxo5BXs3G8YM7hgWLI3HRv7TpjHM3VOfT1izoFV0N4p5tgmU5E1t9NDIRltRl
	P3K0nsgJYFZwnv7ULKsg76UGRsyrl0WbwRSm5vHF0qPNZ3owGbyZAdbUcYCHBAtIxwGBg1JJNPz
	EfxmdOYrP8+v2
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a92 with SMTP id 5b1f17b1804b1-4bf39370bc8mr97204605e9.9.1798573377995;
        Tue, 29 Dec 2026 11:42:57 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm70082560f8f.40.2026.12.29.11.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:42:57 -0800 (PST)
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
Subject: [PATCH] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY as a wakeup source
Date: Tue, 29 Dec 2026 20:42:49 +0100
Message-ID: <20261229194249.270488-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The Khadas VIM3 uses a Realtek RTL8211F Ethernet PHY whose interrupt is
routed to GPIOZ_14.  Mark the PHY as a wakeup source so it can wake the
system from suspend-to-idle on a Wake-on-LAN magic packet, matching other
Amlogic boards (e.g. Odroid-N2, Odroid-HC4).

Deep suspend (mem) still hangs on resume on this board.  That is a
separate VIM3 issue, also present with the vendor 6.18.44 kernel, so WoL
was validated with s2idle (freeze).

Tested on a Khadas VIM3 (G12B): with the PHY interrupt registered as a
wakeup source the board resumes from s2idle on a magic packet (uptime
continues and SSH comes back); without it the packet does not wake the
board.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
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

