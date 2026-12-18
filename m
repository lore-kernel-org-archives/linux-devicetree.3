Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606255;
	b=NKbUKItM13mZdahntBFgjscgMbvLGcP4SzhlnYUyYdcYmjm0eMmOzpfAvIIzZz2Iq2IS
	 KhlExQWblqvHQj33ESTh11dypRt0ZsdY5y2L8wjDu04ryiF5Q3OEutssRJFVQlHH65jKU
	 G3+P0xva5il4a/kxyoq9GyG4HQ/zsS9XB4pD0BUnNc9Ir17jJGg+Kz+cAfG74McgNNZze
	 G0C6MUOMIByyzhnY4sI20TojchHGBuXn33NG/9VzG+a6+wx3tfAOHizJ+KQwzHR0zR85j
	 KFGQhxKUHUtbYthrCUrweUu8cbsl5WnQwwn3it1UjElHp76tRs2U4omqtizkoTpcYfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
	b=45fUxwQ8WARuSMUlcJOvY85qS4ZZLqhl/Ldl9hpMazdQXNs7ZjlnhnMtRjqo4kg1ytbW
	 jA3D6ga3rAuVIIy69fOksqR1HoaO9CgCSkv6ICWT0sP5xxxdTuwaJyOZfwlrbNsScweXr
	 6awUQy124S0LKD4X5vT4klKXeF2TMDG4p+0bin9UFG64qJfBzQmryyHKc2Suhi+kxGfA3
	 Rn1ia+3nLxLQrT+y/ELQeUOFnhcqSaGvus3DZo3bMN4lAFsn9OrUGbYpDjxmpAlbVeL3Y
	 z0LMxlcVYPWbKCfhVTWrUyInl7RrfOCIlYcjnCUuPm9uYNg8IGx8zJgA3UcYkCi1Afg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3JuAggo;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85FD606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85FD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3JuAggo
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4e8cea62795so398748f8f.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606253; x=1798211053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
        b=W3JuAggoQ7ig7vHrIQKwDcCGePN2s05JmM2p4W3bxDXYZRmGtpLFVOJfeshl9NrqJS
         9BBtzLy6yF8S6IUBK+1rPVByGpuABWqF3I+b/ac4ZmwJIzB3JgPtoOJ9a3B7K5J+snV+
         bGAEmM7xx3Ki+pTI/WCUQea01XIsJ+PM+lDHqMlFgcoaOA7TgTQq5kRbPuSy/KYj7zpC
         dXTKL7CQJqqn2lsRHfsrOp9GTjrTTTl/z8l4ld2aLpqMDIdyAYOPqFYeUPrjyX+mZ3up
         MESXqCfhQ8lnzOrjdUaS4Ys+J31SyHEkNgQHhlTfeThIgxwP+u0fXEbMT8LFpA27I9wg
         oWkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606253; x=1798211053;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKAPGnsFY/LW/f9eCi4buBMIOadTpQNpypuzgUp454k=;
        b=YW3RocZJ4rUbUjNGYUzinX+HXbTFMZMtd8FnUQ+dam0RXCnyteKwnOaMGYPdNTfKQp
         lTjgG+EQc5dIERFuiJmTFbNs3QFbrG+J3ngd0HDKhzSAFrKWIFdDn0phM1qizReXpAIf
         6vQEXqwTq8vWdKrreLKgf99YvZLNtPxWgF9c8I3Dew+JqrL+kfEVZhNjdjX9W71gkTkN
         msgFeS1Ui33tpdBHfW+ETxnG+H5s+ohNO7cC28L9Ge+iWBMIqD1g6EvMtWenA1+7kqe5
         eBrNXK1rG6lepHd4mBnpr9TU6n64SgqcPpJjounC3iTwl7Q8zhhqNmJ+/dgHnV3YpnZH
         KweA==
X-Forwarded-Encrypted: i=1; AL+hErG5mwcEI/53e4ToP3xRdYQEEtDtQIiNEWm8Yvc4rygKYYvOP+Hu7xtox0pUO1jFPkE0o6iuHz1PdqoA@vger.kernel.org
X-Gm-Message-State: AB4q+uFaFNTU1UJCyonnj3VHJI7a7iAeyRXR+If5/wlpEv0KW/xct0Nx
	ckWU83LPsKH0qi6M8LF13DWji47LzeywwLY9VbhwMbthvC7isknCZKen
X-Gm-Gg: AZFdTZc5EI0L6CWA/cS4iw9CRboSjw2oNWo/BK2uoKqsGyrAVJaMHmENy3n/2/JnG1U
	IQlEXSkIta7loRl2OqzczSRrgO/8YcZe/2O1AgAyU2j1cwVlUXvIqf1MlUst6P4OqG3jKj+3xXM
	63hmFDWX30+r6gbhESMj5Fyyfnvaotx7IhdQFxx7SF9TgKrcxYYmXDCnfWMnbMjGYF2i7b2+/sM
	YXqXnjk/QehdD3Cg/3dLrwEltHJgiJoQMcElVWWXeOqPYT9UC+VMXgqU08jt0Bvg8bvzJUmwRpm
	XWt3MNIGRP1PUhAYxrvTItBsEWW1zO1reIwokF3hxdLuiZOFtLWMUgtfs/hitM8aJcKZ1COsgnI
	no9fHNCqPi0qHvrBFMe7FZmc04iqgj+78bcqr8zViiTmc+nIXe8TV/Yj2QDpjM4g5S4KO8l9qcx
	hymBAJaXvsUjqCj043nzlz9VyKBi9Ef0LGaDYDhaBuQtAS/cduQZp2w9oW5mZO4koNff6Yswjdz
	9t0YT3Sp128Ye8xXq1DVN5lR6+72OxsCJnnwl7AUpq8YoxWSDy8Fbn4BY+pZmHl9ypiZB5bycan
	S+Md50oBITZuc2IAV25Bp8EHnuEk6QhKE/7rkB/xD3ZCiqCey28Xd+8zA0dm+aap15XoeWu3y6y
	i9cObez6GDBaK2y4SHb7r
X-Received: by 2002:a05:6000:18a6:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4ee5041daeemr379477f8f.2.1797606252805;
        Fri, 18 Dec 2026 07:04:12 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm18806074f8f.42.2026.12.18.07.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:04:12 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>,
	Jimmy Hon <honyuenkwun@gmail.com>,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] arm64: dts: rockchip: Fix hym8563 interrupt pin on Orange Pi 5 Plus
Date: Fri, 18 Dec 2026 18:04:10 +0300
Message-ID: <20261218150410.104673-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On the Orange Pi 5 Plus (verified against official Xunlong schematics
V1.1 and V1.3.1, sheets 08.RTC/FAN and 11.RK3588_OSC/PLL/PMUIO), the
HYM8563 RTC interrupt signal RTC_INT_L is routed to GPIO0_C6_u (RK_PC6,
ball T29, 3.3V PMUIO2 domain) with an external 10K pull-up (R229) to
VCC_3V3_S3.

GPIO0_B0_z (RK_PB0, ball L30, 1.8V PMUIO1 domain) is actually connected
to WIFI_WAKE_HOST_H_1.8V on the M.2 E-Key slot, not to the RTC.  Using
RK_PB0 with &pcfg_pull_none was copied from the Orange Pi 5
(rk3588s-orangepi-5.dtsi).

When GPIO0_B0 rests low, binding the level-low HYM8563 interrupt to it
causes a continuous interrupt storm (~4,700 RTC IRQ/s and ~28,500 I2C
IRQ/s on fec80000.i2c), keeping the threaded IRQ handler in D state and
raising the idle load average by ~1.0.

Fix the hym8563 interrupt and pinctrl nodes to use RK_PC6 with
&pcfg_pull_up (matching usbc0_int on the same PMUIO2 domain and the
hardware schematic), which also frees GPIO0_B0 for Wi-Fi wake.

Tested on an Orange Pi 5 Plus running Linux 6.18.67: idle HYM8563
interrupts drop from ~4,700/s to 0, GPIO0_B0 becomes unclaimed, and
scheduling an RTC wakealarm fires exactly 1 interrupt on GPIO0_C6
before returning to idle.

Fixes: 236d225e1ee7 ("arm64: dts: rockchip: Add board device tree for rk3588-orangepi-5-plus")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts b/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
index 1459866..572b892 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-orangepi-5-plus.dts
@@ -189,7 +189,7 @@
 
 &hym8563 {
 	interrupt-parent = <&gpio0>;
-	interrupts = <RK_PB0 IRQ_TYPE_LEVEL_LOW>;
+	interrupts = <RK_PC6 IRQ_TYPE_LEVEL_LOW>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&hym8563_int>;
 };
@@ -298,7 +298,7 @@
 
 	hym8563 {
 		hym8563_int: hym8563-int {
-			rockchip,pins = <0 RK_PB0 RK_FUNC_GPIO &pcfg_pull_none>;
+			rockchip,pins = <0 RK_PC6 RK_FUNC_GPIO &pcfg_pull_up>;
 		};
 	};
 
