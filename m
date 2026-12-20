Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783670;
	b=jLTbv6HLXZo+k8o8be4goZo0u1liwIRV9OwQ/cezcxckHPngNcaV2zhNvIxIFpy54LNm
	 NnH5/XlvTgtc6j1LS/ESEFQa4zqElBXYKlbNDopn7ZDRrQ8jamGS6h4u0pThjtaivk8x6
	 0DA8bheccU0xJ3opq3NHKLOKYpFlnAG+cNIBDrGFfVHFW3upoG6dvNFC1UviNbLw1kUed
	 v5mja68ZU9dMK/QVvPxqaHm0+mPO+9Xjyh9OMW8DkOTSZ9Vkkv8lEDLEWzPjub0WVxe0R
	 g/VXwqyi1rLLEE93SZma2ycwehWDmWBSNhppMzBzz4Jdfni6W5qEaya2DwsepUGutfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783670;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VAmZJu+JZXVVfHUX+cKKAWQctgBuQHl0DevrLYymPdE=;
	b=wyXvkYFlr406cN0EYOk/TUOaw0kBejhHgKqQ3NZETQSc+r2rwnwTzHFQ1JV901EzaaXe
	 If9YZutN4MX8FbPEnXdymg+1pdb8WVpDr7UjZCkOe52bEWIwa5C90hiTwkAFpqOjxJKTF
	 Z3YYTJ4C5f5FyypoAMEUAwMeprm9PmofRzfGAZ2FqM8L2TiG64nTZcc+7c7JaO6THDNBk
	 utAZ8tDVcHkd7meUiZkIBwHmQMraANpSYQ19ZjVQrZf9QflNzK0fhNgkczSTEmV/dGz59
	 rtDoHZbbsAu7n5q7UucltmBjZpVQDYfxBvMHKjWKCvmjYpnWR0TDrZae++AoONXTrbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YUp2rYys;
	arc=none smtp.remote-ip=95.215.58.1
Received: from mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B06E606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B06E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YUp2rYys
X-Envelope-To: devicetree@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7i+eVEFPTevjPkdSLcsrG1Im+vdw7qwAMjqKeryCp9o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797783667; v=1; x=1798388467;
 b=YUp2rYys/8JB/NGfRg9+d6LhzukplJNQp0DZgb9uLUlmpa9pOEvEaRU0UGLJxnsc5HSqOL0B
 ST/RND/DZ9YMVhWt7JOcXZmO6is91suZAT7gBY2CM6UpIgN1S5vKeVADRahPhMIzHS96dx1wZbG
 zn+0qUl+gvJwOY4nq5JgjSGg=
X-Envelope-To: devicetree@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9784112fd7bb0e11;
	Sun, 20 Dec 2026 16:21:06 +0000
X-Mizu-Trace-ID: 9784112fd7bb0e11
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH] arm64: dts: broadcom: rpi-5: Hog the USB VBUS pins
Date: Mon, 21 Dec 2026 00:19:57 +0800
Message-ID: <20261220162034.15512-1-cheng-yang.chou@linux.dev>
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

The vbus1 pins, GPIO42 and GPIO43, are used by both RP1 USB host
controllers, but only rp1_usb0 claims them. When the dwc3 driver is
unbound from rp1_usb0, the pins are released and every root hub port
of rp1_usb1 reports an over-current condition. That disconnects the
devices on those ports until rp1_usb0 is bound again.

Let the pin controller hold the pins instead, so that they stay set up
when either controller is unbound.

Fixes: 70bab1937e39 ("arm64: dts: broadcom: Enable USB devicetree entries for Rpi5")
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
Tested on a Raspberry Pi 5 by unbinding rp1_usb0 through
/sys/bus/platform/drivers/dwc3/unbind:

- w/o this patch, all three root hub ports of rp1_usb1 reported an
  over-current.
- w/ this patch, no port reported an over-current.

 arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
index 75b262e292cd..1273916bed51 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
+++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi-5-b.dts
@@ -64,6 +64,9 @@ phy1: ethernet-phy@1 {
 };
 
 &rp1_gpio {
+	pinctrl-0 = <&usb_vbus_default_state>;
+	pinctrl-names = "default";
+
 	fan_pwm_default_state: fan-pwm-default-state {
 		function = "pwm1";
 		pins = "gpio45";
@@ -129,8 +132,6 @@ &rp1_pwm1 {
 };
 
 &rp1_usb0 {
-	pinctrl-0 = <&usb_vbus_default_state>;
-	pinctrl-names = "default";
 	status = "okay";
 };
 

base-commit: 5922e72ae0d52c4776094ec1068993d1f1647697
-- 
2.56.0

