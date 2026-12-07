Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677475;
	b=xSRsDhlTuOd4088zfkRtE9ZoTBnqsXgRGuEJBJUiZa3zSs6Zn+Gdxs3ZiuJE0bDB/1jt
	 +2OWyk54/KFrRlGuYPZqZakZg6xrp8S/OhXt/PntKaZ1nb5PROuFY6+mLQix/DrJhHoBB
	 BrRjy3FK4EUpLqfftofJCM67vr7JqFV1i46NNaBBBC597MrJehrupTXBVwrzFNUtNEop4
	 L8Hf3AHK4fdL+Czhj4limO+UAp5zjUNarMtGNh/k6CHBwFMHs9ZdlCKLiKGgtSM2wXGAn
	 7v0S2Azgy+RSCjxfviej64l9biXAn8VkPlVSfJ/aF8eWp5jJJb6cIIK3ZPIJ+ji5YZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jdTiGTwglbfOqc/8amEFZh8pCtk9w6L03gA93pJ0ZyI=;
	b=0tCUQUU5JWx47peDknH5W6/Jg3vA9kcSChEXBQlBEMuS1hV5owXJtFYwVo0oHvuXU1/I
	 Ci+W1hECqOhywfk7oUkoyUKN0uoTGXZu/7ITFMg0gDr0pwTKAO5MfThGmS6kRHBNv1/0Q
	 07KHS9Tdw+K7NXLJxOfrRDlmGdVQsR4eYZ7qPW0fnsPmVRN4Vr1i3cQauNBEQ+DccMJFM
	 4N4oRmkweusFokM0pMwkViHnYogAXBF68/aybVu/vbEHZfnTX48BaX7p87UlJRONFDf77
	 UkM8cqYgypzC00hMNR3LBVweyYmSh9cI8Irn8RdRGv7JWmG1M5ZgOu1LYKWUtgU0teQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hpY5ZT/N";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B221606A32D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B221606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpY5ZT/N
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso344053a91.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 13:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677475; x=1797282275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jdTiGTwglbfOqc/8amEFZh8pCtk9w6L03gA93pJ0ZyI=;
        b=hpY5ZT/N5EAXHEhw/03WI+IBqh/vRRSlgQ68fDy+4wTrjxnVUJrDJA9TJbkOQTpVSt
         R1UQN3TNtLmhsGEJqcr9QpG8cOUQNuLwxc+NA4xa9UitZSuHHCtUSfQzwe6xHXKDE/i/
         25sIBm/26TOC1OLo9IrDOCEind0Pf0BGQN4kf9ud0udf545tUF/+yK3EuVatQW9Bz1EO
         dKXCVker/c+A8rH6GgWBaWB5cMss/nbPABnke7QSmrqIB3GfaLLRzjsqhHk4CsDNAXES
         QtloGdfNg/coYELWFu9u+ssAnAzlPX6gY+08BYcgcKrCedOuGGd5EqJEid3/xo3B5Q6q
         OtYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677475; x=1797282275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jdTiGTwglbfOqc/8amEFZh8pCtk9w6L03gA93pJ0ZyI=;
        b=j6qPIfB1MgozQkmNaDeQ27x/MHwZBqTSNO3Vqbh6RQpc/7xApH6wOaVaiX48eLKcV6
         gRKaFtzppnxWbrv3sQHZsK9Faysg3B1BuiHQuPHym9GzH6dfUXGgE2pfjZ4Di0qw7jZs
         8lxdzR8iNHQYLIdLoFZAYkaMgkJ11+CLeB2Mb3tLPFCEOUqYAUN7e9hA1BdoVgdBJGXn
         SA4uij6jWFGa+PPADplV451qc8prd9/ylI+rJ4MmpFxWhCsZ7YK7f+9YdflwYZ7gaYfq
         rHyAwXEhx/gtxabmeSj0R02MjJrD7BW6Orgw361Oj2wx2OU17EfqUEl0mJbQwyyt0Kod
         R8DQ==
X-Forwarded-Encrypted: i=1; AL+hErGr9nsIKrqzRQ6QDnqZJal/HbT20rmn8rqCdNLeKof+CFgVmScleGcd/hybGYVvYDQjwWMFMzsjx9ct@vger.kernel.org
X-Gm-Message-State: AB4q+uGcGJ/s+NPjBW1p8fdCK8HTEjfV/nsNEiP/yx1gNHDrr01RqUQP
	5EGmEktD0GbnZHE8//w3f0mo+gRW8oT2b+hBq5WUDlfgUk/YWxYMSPTi
X-Gm-Gg: AZFdTZcyNMk60QO7GeOzaYhGbQP6qfA7/jeVNJmrFGoRtad/qwuIYQpe6t0Zdpnqhw8
	F6U0s4brxgvlGjdAkuHIaLt3StrIoNUDncWgZhcF5zjmagI2yKYbLU+lnISMwWxY/lisu+PXA6I
	wNGSPJX7QcWQWC7ijEmtApH2+bRv1CJ99L5GcZGD9hF5vtblqTZDmCSULYUQrtPwLQzIANzImEh
	y/LkZ3+VLJBK4nsDQxFxpIPAUTrGCz4lbAWStWDic8Wru8OMyGKR2UwhQRT2KpyRAvynIy7JcW5
	ZXaDAqs83ZNuurgOug5SBlIEpmXbxEulqPqLFnEPICIipvLXpC2Hpv9akOI0snOpkJqR9cU9ooT
	7gpxEtfB3rKSABg7a1iT3xh7d+XYXykzeT4kw5ssjPlOZ12vCaPPNbA8mbyInrwjy2gP4Do9yD2
	SSwYDm5+G0Xfh8iNwZ0/2nNrXUPWq1jskH7HSssbHS8xu2m8scWV4aOj9rBc099YXxYA721bUvb
	KEMDZYSpnKbLRX9HSqp6rFnR4A8Kqd8/JamROiWj9b1GyOaJ1f14PP46bZ6wB//t3zw2o2XUPA2
	g6jsnQnezG0INRjnYcXbl3QFJwh0I9vvyfW7K1u0Ory71Ax0AZpF7Nc3H+2iakF5DpVYT82hG2z
	m3pngsE/b7tysSnrXFghRKvE3Es57CIc1t+Lz9H/VBqI4h+UnGJTJy6EWc+CnTUuxG/T/Hftp78
	o+Ig==
X-Received: by 2002:a17:90b:562c:b0:3ab:9c73:12f with SMTP id 98e67ed59e1d1-3b5e0635c9emr10625844a91.24.1796677474629;
        Mon, 07 Dec 2026 13:04:34 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm111111a91.1.2026.12.07.13.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:04:33 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 2/3] ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0
Date: Mon,  7 Dec 2026 13:04:11 -0800
Message-ID: <20261207210426.70691-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207210426.70691-1-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com>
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

Port 8 is the switch's IMP port and connects to gmac2, which is present
on all Northstar SoCs. Port 8 supports all switch features, including
those that rely on trapping frames to the CPU, so enable gmac2 and its
CPU port in addition to the existing port 5/gmac0 link. Port 5 stays
available for traffic that cannot be offloaded.

Requires the addition of an nvram node to specify the correct MAC
address for GMAC2.

Also specify the WAN MAC to avoid having to do so in userspace.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../broadcom/bcm4709-tplink-archer-c9-v1.dts  | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts b/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
index bedd0b2219d8..71522b1c5e3d 100644
--- a/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
+++ b/arch/arm/boot/dts/broadcom/bcm4709-tplink-archer-c9-v1.dts
@@ -20,6 +20,15 @@ memory@0 {
 		reg = <0x00000000 0x08000000>;
 	};
 
+	nvram@1eff0000 {
+		compatible = "brcm,nvram";
+		reg = <0x1eff0000 0x10000>;
+
+		et0macaddr: et0macaddr {
+			#nvmem-cell-cells = <1>;
+		};
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -127,6 +136,9 @@ &srab {
 	ports {
 		port@0 {
 			label = "wan";
+
+			nvmem-cells = <&et0macaddr 1>;
+			nvmem-cell-names = "mac-address";
 		};
 
 		port@1 {
@@ -148,13 +160,15 @@ port@4 {
 		port@7 {
 			status = "disabled";
 		};
-
-		port@8 {
-			status = "disabled";
-		};
 	};
 };
 
 &gmac0 {
-	status = "okay";
+	nvmem-cells = <&et0macaddr 0>;
+	nvmem-cell-names = "mac-address";
+};
+
+&gmac2 {
+	nvmem-cells = <&et0macaddr 1>;
+	nvmem-cell-names = "mac-address";
 };
-- 
2.56.1

