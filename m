Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394540;
	b=2hYu4/yHn9fIahZJxy7Gdg+KVLheOUxG9aFG1ADLS+gQAmoyHrptvFRBDqYwWQad/jfE
	 nPv+HW4EPi+JTGyVohnKHA0DO5SODMODqbYJONdQ6ab4fTsKHa+d0lg80vuVGNx7Vn2aH
	 noiLDtPt2+PUGQPr0aairXY8FF5nN2rkCZWS3ues+OIsXYeDnTHRtnd66GpZlIUznghpz
	 b3t9PufCuZRbabblA+KPxuQqPQq+7mBUVkCWvRuFq9Ko3MiXzhHU67Xeq3eUUJvKQW6GL
	 GirLR85C8XgiWQCL5TxeHZPFpYkZsu+4gn4PTQmlM4i/NtnOi/vRzGOuCm2fTa/Y6YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394540;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=klz0ua7T6gOS3jTSOaOt3eR/Zr0NsCWeM1Q/VVaJnPE=;
	b=dB8dGJ0vj5zOZoVGrksZC+gXmeAT7YVOVnR1SehDxauWRK3ofauDer1ws0Yzs/4Wd1au
	 YVimkjFZNSTKD8jCwViFNJrlwSaPR6w2/VM1reCHVHf/YPo4PH4kAwk4FtgIh4HthdIig
	 pSWFE7G0p1Xg5E0mvtdVxM3x7hSluVB9YWloJ3jm+MFpy3OIoJ3PclUGd7VHo/Qdjociv
	 W1EanVDNxy6hZ0gCpLLu9rELqOCWqDg6ddugbVh/2aQwAt+XlAEQEGh7/2FcVYUV0FQba
	 P36c+GCw9vSi+NFavXnIikOF+g/bNFAcoyPyKUS+e34+7bzQAwXXeZOJRyYKVWYboHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCQgryPR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C201606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCQgryPR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC2481F00933;
	Fri,  4 Dec 2026 14:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394540;
	bh=klz0ua7T6gOS3jTSOaOt3eR/Zr0NsCWeM1Q/VVaJnPE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GCQgryPRCVkCejH0OsE0CQMiM6VvZpXV6/PNQa+lzEQjqh6VLAoWacpOWM9wZ8Dv9
	 bqYBt62iKzCh/36r7I1WeCHXsJycfqYM7mLQLeRLPTHG+qgotge+6MtAyhD94JJR/y
	 M8YFgNfAmZhK3c8T1bwp9jAO6neNbZc9N4BtjVECnongphCPhuWhhwgBuFpj+Gq6JS
	 3BRcEbSZU/+NIRb1p0Az07nTEkLOWv0Z7tAvcr+3g2bZcXqvYGMZrTNOL1BBB3hz27
	 4tj4hDXgcXHjbCIC/GhpFGZTXlRr7s5NmEd6pZB+kwmKhH52HKv4tLLFy/k1iyQvYG
	 bGKbPCNli1xAw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:50 +0100
Subject: [PATCH v2 06/20] ARM: dts: ux500: Correct STUIB magnetometer
 supply names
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-6-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The AK8974 driver and binding use avdd and dvdd for the analog and
digital supplies. Name the STUIB supplies accordingly so the driver
can request them. Found with CHECK_DTBS=1.

Fixes: df44ad87abcb ("ARM: ux500: add the sensors to the STUIB board")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-href-stuib.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-href-stuib.dtsi b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
index 729e7e1fbfa7..a7a7146980bd 100644
--- a/arch/arm/boot/dts/st/ste-href-stuib.dtsi
+++ b/arch/arm/boot/dts/st/ste-href-stuib.dtsi
@@ -91,8 +91,8 @@ ak8974@f {
 				/* Magnetometer */
 				compatible = "asahi-kasei,ak8974";
 				reg = <0x0f>;
-				vdd-supply = <&ab8500_ldo_aux1_reg>;
-				vddio-supply = <&buck_vio18>;
+				avdd-supply = <&ab8500_ldo_aux1_reg>;
+				dvdd-supply = <&buck_vio18>;
 				pinctrl-names = "default";
 				pinctrl-0 = <&magneto_stuib_mode>;
 				interrupt-parent = <&gpio1>;

-- 
2.56.1

