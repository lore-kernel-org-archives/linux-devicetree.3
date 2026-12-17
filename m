Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538375;
	b=kuHtL/CtcOcJkH7l4JkqCDh0SiHM9hi6vAvnDKznffQCXg/XNnG12ufNtXwqdGF1Mz01
	 89U2XChXeLPtPN4TJr7G1s/Xq5P2e8yI/2gYEeo6v2nW+RwwvlCg1rPgvhpvRVU/416wg
	 XFiMvDBDy760hcQZakrAnu3bnqYta1ZrFTKwzC/KJ84f8Gq4e5GnG+eW8bKGgbbTiBq7i
	 C7QCNS38Lyea1ZF+dSRBNfn5HcG34EKaLPyy+TRV3lVwvl4z6/59ZOARNNMJw0gpZRFBL
	 2ItQ2Qj4pLRKmS3DR1SBzlDA2ICl3at50UPCQyQ+ibK3oyk1UEYe60VpVrMbDZKwfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
	b=fivOYR1NQJOujuXI6l0VwDy//qFSXiQfJGk1U6GkJsqcR5Qdoe4G7ClhwnR1AbJo5m5O
	 NK6hSJUcl8cLC5dJJwr01E5UlV6iYjcCAL+gadFPNIPPiMOlF07h07cdbp+7r/UxC/00w
	 ciCdAOsGl5GisU/Gry0F63UczhRJ2ee3wliuw8EmBlQk8NhlI6W3cg2zVChUMAYS2EOuQ
	 Zsi9+G+5ORGyYvU0jtYO8Gjdy56Vq42AL9mptEDgpiUinAhpta9XSYVvCKDo2YS2+66bE
	 PInmuyPW1ROGM1s2OFDhCIH7RRlhgmqCIQQfeBFzcSVgZxtUbCn0IBGK1Rl99HlZGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="MO/0g5MB";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB64606A6A5
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB64606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MO/0g5MB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso10725805e9.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538374; x=1798143174; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
        b=MO/0g5MBdWW+2mHZGylTuEk+b2Vp1NMUOiKSFjv5jUV8oVBUaL07LQWhoxUX8Ik8cI
         0J+PupTmkV7PbicTqGZYR/v3/vuy+btKEiRQ7E4RSmMBQjbLfr+vQqn7HpY0vWVIa/6K
         XK6J5sIROOjZGlTH32qyBJ4S5QN9EMsU63tfbY8TVJEbTsuqTXprQMUm8otxSttwNI3+
         +CX6mgdJTl0MKg3HMIuoNtzM19Q3KqAZnuLbfsn3Ii+B56pQrByDz9VuoogO4eV/cs9/
         rb9xxpleN8YbjC3BhXmKD+r8ssO5NPYIdWqa2+AzjdSsqp/ihZGYch2o1dwV7I9ggsGT
         5b5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538374; x=1798143174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
        b=xQCS/hPl6S7IaLLFSXkFIIfuyVeUtXliPjdl6SQmi9Xs/XaFKZJvoi3w4AaaP2vn7k
         TK6/zIVIs01tP+lNo53S4oVeoVfjSSgGRwvNbaODvam94sigY5LqNBlWKk44ZRHs6xOB
         mTq9tiDhU+duMpVnER19EVeNxdR4n+Bb7xkxmdCcq9+AG8EmxNT5QVR+cg60rE6bXgnL
         GpqncSBrMIS1HV3vR/H2nu2/3NyQO3S0NDIwRy2weDsVGA1bUsZzvDanrhsF1A38VJAK
         kOWRajaIMPmWOnLN846FLHE20uDQF1jnxk14p6ertcokH+9DjYCbad/T0zmiBOpsYech
         0RxQ==
X-Gm-Message-State: AB4q+uH8TQ63GCz13nx61dQs6YTcCcYEV4O5chPOrOBk9lFOV8+nCcqo
	qRW6uFMmiNyuiNzZJRDzxx5U7UQgXCgDJOXDnl2fPfpIk+J81nx9ZOdroSeVMg8cxEQ=
X-Gm-Gg: AZFdTZeNmbACtUWw7SHEys+iIMsps5q4kHOB7BpVWxmQ9jjRJLwC+6M1tE2HbfK16Hq
	K0oh0DUxVYg5JR9O39l4j+QiGw7q/98qFq5g50DXZQ2MjBdTADLVclOUq8BgPw8Q9ZTIiQU75ah
	uTwVuS6/XR41OJgW6ymPxQ5C3TYoMfSqNJg4bwp+9CxORUcOYSwidZxtVaCCG24b2kVLt4iRqPX
	zYK1mZVfJPDUvflB6SKgPX2ptV3ydCHg/p+Z4BC7qNiIkBSl0au6cMpfUnaHD/4fDafkHdQf/zh
	20EdKxi4xMC6wpVlmLsvoS/XpEt/wgl9x3/k2PWZ0qtjqp5hJxGRsIKRJyPD2xIwdLExMwQHhQ8
	4CzyhwbKrNv59jku0VA0rfbbnOckN6tqBXVGMlt/8rkScpfilzcM2Lga0VJL8mqYFT9RFaThogW
	OvxGn92lkdrqryUrfiu71x6z7SLbB+Oot44TX0nZ+gIS2PXYgdLDPaau2VtmJqGhHa6K0rwRQAX
	3ZIJFwcSrdSTiQDgBJfdfA/j7RevS2KPrTrwEBN5XzDyw8Z7Jd7wZkWZCEDDubNx7u6apCQ27hr
	wb9APEh3eAGYJtwiMEoAfD831FrT/N72NQl0uv+jiAUDeL7ag4ZWj2lpKjI83fcThjmhnA==
X-Received: by 2002:a05:600c:37c8:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bd9e0cee8dmr61810835e9.24.1797538373761;
        Thu, 17 Dec 2026 12:12:53 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm10575225e9.2.2026.12.17.12.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:52 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:44 +0100
Subject: [PATCH 3/3] arm64: dts: allwinner: cubie a7a: add SPI-NOR support
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-a733-dma-spi-v1-3-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=NODlL5H3bBuwkwyBn7qDOE7U4irrVbIPdwgUFQCAt+E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTva3fl5ieegoLOkR+KH5O+edmdPncj3RjEs7LX1zT
 qDkZ8bWjlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEzE4hDDP8U3DPlagQX1x5sY
 Vt/wym2eNnEx944UplbHe1ev7D7zdSbD/8IQ5eW9M3fYLZVr+P6oX+aFgMBnD62qVE3leX9F6g9
 f5QUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

spi0 is wired to a nor flash on the PC pins.

Enable the bus and describe the flash.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index d3f2709d6de2..4584146f313e 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -372,6 +372,21 @@ &rtc {
 	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
 };
 
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pins>, <&spi0_cs0_pins>;
+	status = "okay";
+
+	flash@0 {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <40000000>;
+		vcc-supply = <&reg_cldo5>;
+	};
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;

-- 
2.53.0

