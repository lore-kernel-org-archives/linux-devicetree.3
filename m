Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267242;
	b=HEtfF85UPSnlf0AWt5pphemNmXAPtw21R72zNPN9eYi2nxIdBTwLGA7S3LAsl3vO60Cf
	 P8jivHDgWmH+WXNghWwSFXfko5AV6x8qezF82BgSQdw2vYm9/5v45jV8DmFbZpMmUVfnV
	 x/qkeGk++EI8JkfByCNQ+0RMe3BYGSC9LgcJVPJ0NWvUdiU6L6T7wit1PnCNk32QXuvQ8
	 p0k15VAqjsRvjR6lw78r8s56+wDKzWKbhlJe6ZHsCNF3Iq2MJQqGh8RNv8bm+fbmIlYtr
	 an+kqPoxYvO2hdY43KW59Ah4pCVOqYQSEVs3pHZp8hKQT8XJIpvaukBkYKWm75b/dBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267242;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pnQO67ykgS9kOmYLerB/KUB3C44TgXBxuqA+mz1BY1A=;
	b=x1x1eAlA70/6Yp8RZuPHhklCHF2D5hhDhgN8hVBlOvib4snhZUQlJN8EfFGMMfduMatT
	 cuSx6QQZpT9B61HCMMgqhW8PT8MfqtONVrDEJQME5+F0VsWpAembDrAOQ11pmVFXbHqF3
	 aLui0Mfwx+eJH9IavyIAnpi87x5ystdwvoALZq1IFinDWGH85zwD3CVH/ScNkh0WkEhnx
	 rRnkYbOEjHvf1HHcuxlvmZXfWECdPraGz+axVeuCAUkK2OHRb46+0iWW5taSI/LvjbCBM
	 +YhFYKrYy2SrFdeMzl84mTpCwRQ0rsDzUxI7DyFHABSKlo2j0lFIb0fp4bFNeww/YzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r8rbaacW;
	arc=none smtp.remote-ip=95.215.58.61
Received: from mta1.migadu.com (out-61.mta1.migadu.com [95.215.58.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AA1606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 16:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AA1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r8rbaacW
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wyzIPrY+jb5BZlT5VX23Eub5wVu2DqQ0Uz0HMsud7uk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267239; v=1; x=1797872039;
 b=r8rbaacW3L2lfTLMQbz+PXSFf9bfjHosPNmz9yW2wejtv/aWUbahADApU/xwaUWoku8COZVw
 Z8c8IrMz685d7hNyrqrojKhAa3ydjOoxO9Qp7lSltpiaoxDU7v7+likZ5m9E+NqqxC38MadFhyQ
 LIpHydc3qLp/uPvu6t4PYyFE=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 342b2b588763c265;
	Mon, 14 Dec 2026 16:53:59 +0000
X-Mizu-Trace-ID: 342b2b588763c265
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>,
	Andrea della Porta <andrea.porta@suse.com>
Cc: Stefan Wahren <wahrenst@gmx.net>,
	Phil Elwell <phil@raspberrypi.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH v3 3/4] arm64: dts: broadcom: rp1: Add ADC node
Date: Tue, 15 Dec 2026 00:52:54 +0800
Message-ID: <20261214165301.24998-4-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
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

From: Stanimir Varbanov <svarbanov@suse.de>

Describe the RP1 ADC, disabled by default. Boards enable it and supply
its reference voltage.

Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 arch/arm64/boot/dts/broadcom/rp1-common.dtsi | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/broadcom/rp1-common.dtsi b/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
index 980a5f3b231e..d4dddc0271f0 100644
--- a/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
+++ b/arch/arm64/boot/dts/broadcom/rp1-common.dtsi
@@ -231,6 +231,14 @@ rp1_i2c6: i2c@40088000 {
 		status = "disabled";
 	};
 
+	rp1_adc: adc@400c8000 {
+		compatible = "raspberrypi,rp1-adc";
+		reg = <0x00 0x400c8000  0x0 0x4000>;
+		interrupts = <52 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&rp1_clocks RP1_CLK_ADC>;
+		status = "disabled";
+	};
+
 	rp1_gpio: pinctrl@400d0000 {
 		compatible = "raspberrypi,rp1-gpio";
 		reg = <0x00 0x400d0000  0x0 0xc000>,
-- 
2.56.0

