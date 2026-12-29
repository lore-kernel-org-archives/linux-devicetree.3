Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527670;
	b=nSl3ZpuBXSauPXuht//8EKc5DE0YHOnAhTTKPada9ZgHon8nbybace7M+3aFhKPaknFE
	 bJGFfSsywdWijZpUfCYoUwhwPwwFRo6+ZxesnANaoGFVXzWQxfngTqjGnprfuigJ/CPox
	 RIKpmB5neSPMeH0J7oNiEfxxwwk2V7iRe7A/NpA68fdfRTI/WOrr6yaqttdSj/XvnaQWW
	 fECnH1TqY2n1VgDKFGOEq/E9VRIcG7zhRiFrFf0EtGdsqOLXi0nX1Vi3uf9q0yAVqyaWk
	 /qInYMYtF8zSuXQSFaX0BJxX4uxpVN8D+97xMacStN8K8MRZx5nCD89aAsI+q230P0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
	b=QKb5N8Uz8qOUlRgD3OPmmDytIhdzuWcfmy1P+mpTtmg/Vd8DF85qhc5zjKJ62tBdNmFC
	 PZDRXy9wyappUoyD2R00lMLpZqtKgKj07D0fPuOhevo8W3KcQjazSgH6/NXJ732L0Z+t7
	 jdioq9t/3J/hx+XWNvgRrXK4SxUihyaVKf2vC5lrdc0oYrpcbssuN4CGwcSkBC9BHlPv6
	 HA1wcrueXiT9vfDJ4v4+c9Wxn07M9wE1taeT6iDVoCQLj7oU+dHUGPR90jgsDKyrodVJr
	 ctNMcIcRH1YNiWGK1tr7F5iSW1zvOKiG29GDpOVCF3WnW0i0cvWHsVB4rxj9t70MBiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYV6pKF6;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A673D606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A673D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYV6pKF6
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38af265f23cso13208666eec.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 23:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527669; x=1799132469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
        b=RYV6pKF6PIlC/l5JQe1YO2/VvWFrGuXR60KRzwiioMn53cfPy5aZAqF7yVSHBugAPc
         Kik45MxWFLvO9VVMZ6bESC7s4kFee/SscVNsX5S61V4jpSdFbONOMzwxGo286EQ/OcBo
         I6UeMFytxqoe2+/sITVL25RPLS26VAaLb+hWLIO+ie++0cjjEXibcJRmoIOQZHVZ3mSH
         FGmPpbzDIrpoNL0MVjsYPqITzP+pf40AdEK2SEnFmDrV1IgTB1c2YkqPkmtpSbeIaN1U
         ywBETie6U75TQxp3BFaB+gczi9hLK48q2z2SR0kwaXVPq7WhuKSGQjDLOtT7DKGhb9Ek
         PE+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527669; x=1799132469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cdFutoTF2WYZyT7rj5X5GAG+6x+H9fI6CyIcmwawlLo=;
        b=tb+3Mh2mNJVeuF2OR7Hif/MGj4Hr4QZtSy56V1QW0goX6Z6NoHjJ1Q2l+HVwsUb7cd
         kwzh3TXZWF0YpMq7Gjr7FT+V1K5u7i9BG9mYRExCHpP92mF4ZrUwkDgEyzrj5gqJhXbJ
         7SNV43xOpdZJ9b4cmnFMFFbe0PkqpQUHVhyvvbzSeC3CLck3XyVqNXjmHhy8vJi/8O91
         uS9ds03RRoeLNIMg1BSxQYWoNoxSMq9+9PESmicJQ9JOPtfr8gf1Iib9rtF30wb2AHu/
         Ane0giYTfjM77wvroXcnlvbpYPfMdO4PwgyjJdkwcpe1FWXg3PZpJ6bRyvqQBAloNYib
         mTaw==
X-Forwarded-Encrypted: i=1; AL+hErEd+QJAW/yrEEBUCryz2udzpK4CpcDX7XiDfiWmtOB2GviNt3aLAJ1nv0xz4AsncB2IxJs2EeoCfXfn@vger.kernel.org
X-Gm-Message-State: AB4q+uEXhPZ4I/LbwVakf8oEb+TpjiwwUJN7YTVa4TmC3i55Bs4ss6aa
	H3jL/DTiOAt7Bum9D2lgn3RDsBzeR3x6UKg8SwjJiVHG4awkiuGF2U3B
X-Gm-Gg: AZFdTZcB8iK7hMMILz+FWXQE7ni9m9RrgpDTi3n+8NsIUAAL9eJo1DVngXa/rQJQt13
	XbNpWBcrTOEIzItQlf5ZyODebsWal4u61X02Q7btyTHkq20c1zD4fOkt2EA9rEmXcHqJ+nTkQ7z
	O30UZtB8DGKS4k8ooQ9zi1MDsHAAcdilYj2G1gmh10kZeR/F6sUUzAyzGc6ACm4CMlnm4GViGdr
	uBloi2VSbsQho/Otycg371PFC0iLxfCjHESDo3IgTx2gtyYplkcyeAnejLbuiox/OkIKWPcsVJj
	VEY3rJclNs2kJXnDEYQMPwTkAJCYtMPawelZ5okM/ZEF4day3RpVJtU3YG3H15SN4liRYRrVXby
	W9BHcJKwFWgU0/QD7PJ7eEaN6cKgvTnLRZjr/LCLXzLNvTRUjw/yfRKNUeaWSeji8qe1UyFvAjh
	Cmoi4e0YCCPVdM66Z+8x1ENmL8fhYDDUb5JZkdbNZn0QdF+ozZGmv8XmvYO/5SlQR2baVOqfiWS
	xiR7aV3N+atHoOmxwW7wDrzE3/5UK2MUmKBBBibJrfIw1kubmGHYyMsvfsH9ZbuTkk4kuxq8liz
	njxEc2HdpMVM7lwUZVf/dJZlh+U4wth8jxiWNiaKbn58OtJda+cXI9TWqUe9AhKyQS0=
X-Received: by 2002:a05:7301:e26:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38b182ceeb8mr35182230eec.9.1798527668332;
        Mon, 28 Dec 2026 23:01:08 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:01:08 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kever Yang <kever.yang@rock-chips.com>
Subject: [PATCH v8 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
Date: Tue, 29 Dec 2026 15:00:25 +0800
Message-ID: <20261229070025.647-4-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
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

The board can restart immediately after a power-off request. The
Firefly-RK3399 rev. 1.0 schematic shows GPIO1_B5 (PWR_HOLD) feeding
the RK808 VDC input through R78 and D3. GPIO1_D0 (CPU_DET) goes to
the board MCU. The MCU also controls VDC through PWR_EN_SYS.

The current device tree assigns GPIO1_B5 to the backlight. This
makes shutdown depend on the backlight driver deasserting the line.
If the driver never binds, firmware can leave the line asserted.

Use GPIO1_A1 (BL_EN) for the backlight and list GPIO1_D0 followed
by GPIO1_B5 in the PMIC node. This follows the vendor kernel's
release order and 200 ms delay before requesting power-off.

Sashiko flagged the unbound backlight case. Claude Code and OpenAI
Codex assisted with the investigation and patch.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Link: https://github.com/armbian/armbian.github.io/blob/main/board-schematics/firefly-rk3399.pdf
Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64..7932b7c7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -27,7 +27,7 @@ chosen {
 
 	backlight: backlight {
 		compatible = "pwm-backlight";
-		enable-gpios = <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		enable-gpios = <&gpio1 RK_PA1 GPIO_ACTIVE_HIGH>;
 		pwms = <&pwm0 0 25000 0>;
 		brightness-levels = <
 			  0   1   2   3   4   5   6   7
@@ -343,6 +343,9 @@ rk808: pmic@1b {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pmic_int_l>;
 		system-power-controller;
+		power-hold-gpios = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>,
+				   <&gpio1 RK_PB5 GPIO_ACTIVE_HIGH>;
+		power-hold-delay-ms = <200>;
 		wakeup-source;
 
 		vcc1-supply = <&vcc_sys>;
