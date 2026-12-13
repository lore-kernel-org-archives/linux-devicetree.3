Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197670;
	b=wczHu/L2duJNO7Ub1x7d/goe3W9t1dsP+Y4sc6g+o8QIvVfTNmbvztQw+a08pFlhvfzz
	 AdvHFVCvwxrkn343WjnNZEr8OhC61ih5lgagCZ+KgDwy1CWy8wR0jqWGzjLPBj8XKeuNH
	 PAzPLVLbh69ny2xr/RLP+7W2zfiMXwpA+HEAIQ2PmZ4PszZwlRU+CdhNC6OvSBkereAZF
	 s4cw4yM0pEqa+IFb2O4Sq3KK4trxSWpjOEnJUFiGqlvJd0jfB816y76Z6+XxSF4Q5LTQR
	 PyDxAHYAsyc17SCOJAInL42cXfUpMUY3s00M0bSOpUOz8evcf1cSf1rXimuG53uK0Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ks9tfaDPaZIpF5tOYeN4H1PdJSmQvmB68RBtVP0ttTk=;
	b=h4w/sf54vxpJnj9rFtaRcUvZcrLNEaKHwHO0vgtQR4HaIm+seMmz2Wf6p124hhyno2rB
	 X77OZIj1mIq+QXXEK115QUUHzzn579kUDFFRYEtbcUj1rCDcgi+kOnuSGG+SGr3QRYKNU
	 LOWAbt4aeTl0HjPKYXOuSfsj3czSLrk3zKFEVvAryUzVRo8/y5GIoyWybTZrODhBw0bNI
	 hmYj8wcxC4IqRdbrNdzVKUl0HX8yRanuLDEnUIhjYNjFHUXjUhEWbUJI6KFwWbr67oxLZ
	 D84XrEV1F7tGZKl0D78w7UHZ0dZZfDF/wW6wIhWZjZKWPhpkeiJnOrF4avubZ+FO17A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVs46bnv;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2FA606A32C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2FA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVs46bnv
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5578d07096so343147366b.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 13:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197668; x=1797802468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ks9tfaDPaZIpF5tOYeN4H1PdJSmQvmB68RBtVP0ttTk=;
        b=kVs46bnvyEhmgxFKdFpjyuEtqrAQmKHE5KClFefv1DYQecueYay60YtlnruxXiRtQQ
         pMAW4ws7csebCG9I/gdwGsoPVktHKyCDXTFjym1grchxkdVEkmcBaCV1Mmmd++sgFU6M
         U0sP7cUlVUz3G9BmEvpNdGQ9RbkGBYAKY+KJ7ejtX2TQyTIWTQ5xZvCnUlx8hTEG+Gpc
         sKOIK7yHcnqzI6fdnifdqyc6TYtbEXMQ8Vqt5qh8gKEtrzkGkUPoG/SNL/eA7EWy6Cdk
         D4x/HTBWm/HmUuXlzOejnG04z8ejUAaJeUuHSn5n1ldQy8pk6r/jS0IMm0Ny+HBF3buD
         9SuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197668; x=1797802468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ks9tfaDPaZIpF5tOYeN4H1PdJSmQvmB68RBtVP0ttTk=;
        b=KSJG0lkNij6TBVr+5jIcGi5rXPCmJVoyfJglKJIo6Se4ldY8YNzLmKIhzhTjQz/B4j
         Oea1frmLdQ3V9k95xqw7U9VEtWshy8K+aWXpxRla+sIP7d/a00bulqMeq/iVp8bZdN48
         DjEgWzZdKUbtcDPA/Fo0PuPwVhg8GFBZFxmSczBJ8OHCuCGstcW4CdaQIS2Lrv9wwei/
         cc+xvZmm4dmTCJCEFKePJSvqjDIXHSn5Yj7HbonPc4mDM03q9OGz1lF/vAqiuCYbJ+K0
         uq5DQVcg3PjKiSfD71R0eUGK6T2+Ye0Lbbyz7pGyJStVEN3kFP4jPEwJYhcfF6Ir464o
         EK3Q==
X-Forwarded-Encrypted: i=1; AL+hErGXEw77sMekgKYBba8KWmZ0Ga6r5qRxoc9q9lciYvEKRHzxK3oI940c7fEyZallh/4dwpZMH9EIPB+f@vger.kernel.org
X-Gm-Message-State: AB4q+uGkOTKAbhIJE8AwywaReybaG0lw7+jeWFbaZKB1A0aQTnwJvQc5
	lAOx0rtJD+9XVXa+VhqiYAVzIp8Mi3hwwEUlA4pMU2160CQCo6trtmY=
X-Gm-Gg: AZFdTZdH+Rng4qTRwCdljBwww+GQ+pFbiAJx2rYQiNT0QXn3FVq73++z3N8yoyskG63
	JmJiThUUn5hpSxP5tN1T8eaC0r97NVxDUX74KMMDIdQFvPaBxKHnF5VZn9BxTwZcZCTARzdqI56
	lRuiu5FX5DRyzw6cILFtvksL21v/vPRPTKeEs8SsT8HiFeMkckSsTFAWUpVDRvMsQ0OhlWK5Mye
	V7CKMLQWV0wF2Q5v4PSFlY6E54cXeWtNed73bCcWDOMw+81F+zNddKpz4gBlv9Bz7WF1fHL5cK7
	jROGxMx9uwrSp/VvHT/6m0UvPeLG8c/FIcKxrxWdtmVSDkT3cxcFp/xx7gN/7UoHcxeaA5XRWKH
	X7JHAoeP252yji5y/HJIbaUF5QUxzD12wFcYCiPQQKtOhFDZSHr5rda7Hai8mXS8WhlTy5aVX7l
	Em6NXLXjTlRm5KZL+SjMH3JPya8R9U0w9P1OqdrneLpykcYn68dQC2VYMblVrS/86xND79zZeSO
	Bn3TvmLQK3aG5WwnNx7VAFk0Zutnae2joU6+aYzHwkGGRgf/EZJc8FSIQguS0Bfi8+op5vDw7qt
	fDYRKp3LzwhU3zIByJYnMgbbwie9yfyY9Q8HR9/c0MIGmw/PUuTNunP4q4uY/e2slUxRZZYpYKC
	mfWUnUi5fjMV2k8D1pBxTrYAbPvkZYl5WyLx3EoRrH/RM9gIO/FmvglDMsQ9mvD8xKIz78Xw6PK
	y6KDg=
X-Received: by 2002:a17:907:2da0:b0:c55:6a04:bdff with SMTP id a640c23a62f3a-c55e9e3501cmr396277766b.19.1797197668190;
        Sun, 13 Dec 2026 13:34:28 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm102867766b.0.2026.12.13.13.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:34:27 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sm6125-xiaomi-laurel-sprout: Enable Bluetooth
Date: Sun, 13 Dec 2026 22:34:22 +0100
Message-ID: <20261213213422.81366-3-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213213422.81366-1-majidhhdri@gmail.com>
References: <20261213213422.81366-1-majidhhdri@gmail.com>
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

Enable QUPv3 wrapper 1, UART9 (with GPIO 13 falling-edge wakeup IRQ),
and the WCN3950 Bluetooth controller on the Xiaomi Mi A3 (laurel_sprout).

Although downstream trinket DT labels the chip qca,wcn3990, hardware
reports product 0x0f / ROM 0x0102 / SoC 0x40070120; qcom,wcn3990-bt
requests a nonexistent qca/crbtfw12.tlv, whereas the stock partition's
cmbtfw12.tlv matches 0x000f/0x0102 and is listed as WCN3950 in
linux-firmware. Supplies (L9, L16, L17, L23) follow downstream.

Tested on Xiaomi Mi A3: hci0 probes on 4c90000.serial, loads
qca/cmbtfw12.tlv + cmnv12.bin, powers on, and scans BLE/BR-EDR devices.

Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
---
 .../dts/qcom/sm6125-xiaomi-laurel-sprout.dts  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts b/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
index 139f2b401af5..766bf9f0beec 100644
--- a/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
+++ b/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
@@ -21,6 +21,10 @@ / {
 	qcom,msm-id = <394 0>; /* sm6125 v1 */
 	qcom,board-id = <11 0>;
 
+	aliases {
+		serial1 = &uart9;
+	};
+
 	chosen {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -324,6 +328,10 @@ &qupv3_id_0 {
 	status = "okay";
 };
 
+&qupv3_id_1 {
+	status = "okay";
+};
+
 &rpm_requests {
 	regulators-0 {
 		compatible = "qcom,rpm-pm6125-regulators";
@@ -556,6 +564,21 @@ panel_vci_3p0_en: panel-vci-default-state {
 	};
 };
 
+&uart9 {
+	interrupts-extended = <&intc GIC_SPI 312 IRQ_TYPE_LEVEL_HIGH>,
+			      <&tlmm 13 IRQ_TYPE_EDGE_FALLING>;
+	status = "okay";
+
+	bluetooth {
+		compatible = "qcom,wcn3950-bt";
+		vddio-supply = <&vreg_l9a>;
+		vddxo-supply = <&vreg_l16a>;
+		vddrf-supply = <&vreg_l17a>;
+		vddch0-supply = <&vreg_l23a>;
+		max-speed = <3200000>;
+	};
+};
+
 &ufs_mem_hc {
 	vcc-supply = <&vreg_l24a>;
 	vccq2-supply = <&vreg_l11a>;
-- 
2.56.1

