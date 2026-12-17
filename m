Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480900;
	b=Pj71F2rdT/b3nUMrHvDJlIu93p/RKa0EpgtSRlDcxTODeo49jWKHHXgTLy6OjAEq/S+H
	 pQTMWZV/vYUswKHlCquunBxp8mrqMs6GGdtQVAZdluh5aIHEC1gXCPR8af6aal6VfaZEw
	 B9cWHCA58LcvtB+JzFBuhHEPFSa13eGjgjiHYCASsxHcIPXW0npTlykZ8dsU4jiTuJHpU
	 4a4nT6KlHFBNA3+kAFpeZOEhlKiiQ5ZCa8GR/cgpsgomFoWTNXoRRzmcYyrzwz/VmskXR
	 D2mV+4vt4aPN8duswbBNbdM/EXzzuuPyp/JER0h6eCsqmlYBJr53OtneVkk9JpfmDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
	b=lMbDIDg0/xHkD9qiNoCD7uu9Wz0dXzh5CF4IYnr8njaXjOEduY2470rdYbB1KlFYR8s1
	 8yRNn6c+MfwzbVRCRV4B0CJu9wUh7WJeEPMqlhsaE8BAYBu9L7iX+Z+Xck5mcGWyR6nG6
	 sKbxGwtWvAead7kjDZYlFqMEnEqact7hgRwHK+XHFSw3LuvaMYCKUbxIReaOTaEdJrauU
	 PIgyo9/L1L7HTzmgm62XQrUk2eAclZFPi8nHBok+7P4BL7CzgUAKLy+4Ys0FYDu0MkJ8M
	 TtRk+peK784yezMKY4U2EqWhUjLqgBSi2+t2TAubDEak2AcfHyhUqTJuC5EAeX6aL5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdYUfcWG;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE72606A321
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 04:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE72606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdYUfcWG
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso403930eec.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 20:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480899; x=1798085699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=gdYUfcWGojsy+E8HZ1Jbbq0D0bcHdLT4NB3hK8H7Cm73NaOFTrP51OBcnIcUulnmtc
         86a0g0mEU1YWC4AXfGSzG7Any9C0ZMe/8chIkK0R03xUjhTGfBm28y/7kcO9TSJPkWN6
         rqdCXcIqRPyGw68Abta95mwCxgGobRnAoJoNuOVZ0Y2tpeEFu45lZShVgd/6MsAcHVRl
         kiUGxK0yDoRC1IYz93nwNVqNcbL54v4OLQSUMjtXOk56jwZWFjE9eAAgTgEXWavfXanU
         vsnceKtI4LkQrzPedVI7q2VFvRC717uGbrJAgaDfpVBuyXVEMybNgd31C96OCWroSqjz
         x4mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480899; x=1798085699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzwQ42nMGB0k1uBsZDkRF5jjue2xYSMtgvCOQe8hdU4=;
        b=fgXu15aQIfH1OgarliFdwxwSi0LQce/Fw3D5cz1jhnEdVXcQmpfbiiPJVx0bZ/hbik
         cVcntOoSl4fNLoS3JbdKfGu+AOXj21hkAfeZuZKNSrHY33u/HI6QFGruL1ghnlaykY5R
         sZ/7nJrXfwYikrDesAsV5t/uKaLgolHk5aqpeZyvJm399k/Q38OpFiXBJH2fAGfhne9f
         odt8WyfjQaxEaPQ6zCmx5pMJqTi8F80xRkJPALVpm9IkW1eZxXdEzzDseKwV94jQA9w2
         Wui1+6/MHejamcJ2FneRTtLy+qT6Onctt2XLAXhfmfth2tpj8qVAscG9N8N8XLDo+wla
         OGSQ==
X-Forwarded-Encrypted: i=1; AL+hErFJFAHzh1ftKtWR48auCQQBDjfIvSsMU6zULASIJSg0HyJHrqiR2XVDCZlageUJCmImNMylsvkILPVB@vger.kernel.org
X-Gm-Message-State: AB4q+uGjndcL5p/4q5E1XtlxX+ra4V9Rp57z+d6LUGXqcyswQw5ybzjp
	byx+tMDgkOyOhrOc4IDwES/RGnpQtMPmmmMKxpbpxKPFaW4u84gSh0k5
X-Gm-Gg: AZFdTZd2Z5wO8PQSmj40Oix+mS4iWT7ojVLN1+g10q9WuvvXjtSOz6d7TXCAuSV0Tgt
	zZjjfvmFQo7kg9vdVmvQo1gaNNPTiBLzs+IDwtvkAHI2z5gzQ4T983UaN5OmFFqxz1Eyrs2cPjp
	ya5IEEFNb5j+i4sdSbzu3v2h5hjCrHM6YE1GqXaQVfAC45abFiDQennDzongihrzSe2IN3xPxc7
	MS/4RCRVjXEAkptjmLgPVTkSK7yIKYSADziTggSj4T1ILNQfnhdkC+/iv7ZwvlRMzoQC3uqXd/I
	rJwPrBcw69hLbtQZPPrjwz58+a3J9UHPCZzViVDpUdUCpYsmKaxn+UaLKDrrpravmavsYODPUHz
	mvk/rSUVegPdhNU7UZhg2Fmfud8344HH/ZmEhQCE1hLgcZQ18bwUri4wu8EQvag8taAerDQBJi5
	njUlRp0PHY6kv/5xYI9xBCMOse7OK0EoGG+7fLygle/3Qloz9RbSc174DalhE7pKoH8sqgAbXZr
	qLJvHBzV4tXP+vx16fFGgvrGTGW7eq35o9BrDdd+NyhcYMck1YZive4EvapMPvdaiNkS/pcmZom
	eFDU+sfcjwbEqV2g9JtdzTzJ31nAFi1O54bU00+N1HjhtitohJA6avotp9IxPWSZSVi4PyRVENZ
	Acl9/sNzeJjB97A==
X-Received: by 2002:a05:7300:2306:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a725a51bamr545473eec.6.1797480898848;
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:58 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] arm64: dts: rockchip: fix power-off on Firefly-RK3399
Date: Thu, 17 Dec 2026 12:14:26 +0800
Message-ID: <20261217041427.926-4-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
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

poweroff on this board drops the rails and immediately brings them back
up, so it reboots instead of staying off and U-Boot reports a power-on
reset.

Firefly's BSP drives GPIO1_D0 high while the system runs and low during
shutdown, before writing the RK808's shutdown bit. Mainline does not
describe GPIO1_D0 at all, so nothing drives it and the shutdown does not
stick. Describe it in the PMIC node, with the settle time the vendor
uses.

The BSP releases GPIO1_B5 in the same sequence, and in testing the board
came back up when that pin was still high as the shutdown bit was
written. Mainline describes GPIO1_B5 as the backlight enable GPIO.
pwm-backlight drives its enable GPIO low whenever it turns the backlight
off, including from its shutdown callback in device_shutdown(), which
runs before the PMIC's power-off prepare handler. When pwm-backlight is
not bound, nothing claims the pin; on this board it is then an input
reading low, which also lets the shutdown stick, although that is not
guaranteed on every board. The pin is therefore left to the backlight.

Claude Code and OpenAI Codex assisted with this patch.

Fixes: 171582e00db1 ("arm64: dts: rockchip: add support for firefly-rk3399 board")
Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3399-firefly.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
index 3d22ae64..4de9adad 100644
--- a/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3399-firefly.dts
@@ -343,6 +343,8 @@ rk808: pmic@1b {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pmic_int_l>;
 		system-power-controller;
+		power-hold-gpios = <&gpio1 RK_PD0 GPIO_ACTIVE_HIGH>;
+		power-hold-delay-ms = <200>;
 		wakeup-source;
 
 		vcc1-supply = <&vcc_sys>;
