Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798394857;
	b=tfjPo5zRTgEyJwOaTF79fLaKy+ijc+xfECsoFPhzKeymUhGwM7Pm8Gn9Pzi8b7rlSUwa
	 oMxp43IRS+bYGJSjBISQK3WPNqLatwqZ7jOXZDsP3TQhPaRx8jDkddwDExQsxpSG43ACm
	 +9NGUam61qfRf2i9bx8p7POWGKQynj6KTlzU/neoGweKtJ2qmfVhUaB63KEMkb3wWlO8U
	 ChkFx9jhdra5RpAVMc3EGMEkjokC5eeOUaJohqqmpaxiYJHZUVQRYp8yJGO1aOE0ELEFk
	 EYmpKFAdn55uK/MaL2GRrJwapm9LaGAWo5MY+HEGjm2u5tqcDWtiMekNy+BH+yVAUtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YbFQ2ltBJAl6OYRm+p6Uk5Wc+gwEecMOx+Vas9lFANE=;
	b=liosP1AmlbTEdrYlV1XhS8MhyHyQAiabIGDJiNQMQObVZ3tu7f4zq/K3Dzi2adPJOD0M
	 7Nb78CXRWkp/vJ51N3zKEZZftirQsMYFrnQzn2Rq9Ge3G1ue9m0NWR2oYooJBfcjcir/b
	 jxKW70PDqvA1g7+aJE9SK/fEdhu8X6QqRWBrNsRa8XgI1Ff/NDbzZm1E4Mf/RuLr+w+02
	 G90qPwm6a1IPGuiQF0Em9Rvoq/b+SJYAjw0dP53ExhVaTSgKL7WIrTPY7xRLYq6eQQGLU
	 5O3n2w18wFfXd3EwapkOohIaskahoW/4wRu60olgdFV+j01ztpamb9ak2oFgtVlnMqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V10c08Ul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B67606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V10c08Ul
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798394857;
	b=u8/iGq0lE7DOzIqk6O1TPVXerOmfvtQ3KMpNh14OiZ/+W+IgQeEncMil7S5pgYIvySAo
	 IA9E9P8z5FEjWyFDUG5LE8djoem94KreHUy5HJ1k6bY9pY75l4SjFAvO0Y9fAIkcvebfO
	 2d1xNQxgn26IqmkFQv4ViTyhG0LkdKmFQ807CwM6COG68GBn6elbjv+iZjRlay3NQB/Nu
	 uk63w5wS5yVVNq8GjryazMQWzwC+VgjXY4nBaI51c3VOsg8kvg7tMRqvCWZBmdY0uhmPV
	 95Ey9ElTycZCSufazXb2z1hNhn7k5TiYRsGsekXKgoYK6pjWPgSI/aOP/mkHI1glpnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798394857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YbFQ2ltBJAl6OYRm+p6Uk5Wc+gwEecMOx+Vas9lFANE=;
	b=YT2ME+MqWLZ1j4lqCJ7o1c9NremjikZLwUpR4ctrlllVloQK8iGX/uKlrU5hKe1YWGw6
	 e6XzH+ZCSwFNmp4ZlFbTeRVgrYQ/qrcrTWWZmC7h3DHf+Fgrm9MK/mPeoG20G3nazt4s+
	 AVI8NjkMZJlJEgGPMKhd4PMQ7LSH4mni3dfnUxnlHEt/2e4/GPBEaxGLJX9lRJ7BPpSob
	 TJXlwq2EUYxFGs9R6FxtUY/OHQqsvSdtl2xPGEPw0okFCYtTvLmx7QP0YmZSJTikmLCBk
	 UlE6+rVN8OusrT58vHWSOC81eJBywJz4EA1zmuonwdvOy779GsKHLQSYltHFzODVEsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6EF641F000DA;
	Sun, 27 Dec 2026 18:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798394856;
	bh=YbFQ2ltBJAl6OYRm+p6Uk5Wc+gwEecMOx+Vas9lFANE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=V10c08UlEwN9XM6hvzaL+oemI1UNfsmiM7WTrji1CzaW1RbSHFNGm7vXGXx+9NnoL
	 N8sk7d3hnc9y6hNhkjwttRu9wHR+8WgBsZMMpyPy0X/WO4YSTJLtp2bXvCY9cJcwvF
	 37x0QlNm7uhHyDB/1reQu9nZS/KFNvFTQf4YZAiFjVbbYz+N5fCe31PR9xsXa0PXdm
	 PJhc12/GC1wUvOtWBQdomyCyCNgpzmPH15ONAbFxulr46dZHDQNAlMzPhCNr++Y9vF
	 Vc2gKH6vY7oTJmqPt8jG2Ya7jXO0q9VVt5dB51liHwRxlilyOxwYM2NcsEzQfv3+Bx
	 i3AZTLr+2wapg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C29DF5817B;
	Sun, 27 Dec 2026 18:07:35 +0000 (UTC)
From: YuChia-Kan via B4 Relay <devnull+raspberrykan.stu.hqu.edu.cn@kernel.org>
Date: Mon, 28 Dec 2026 02:07:32 +0800
Subject: [PATCH] arm64: dts: amlogic: fix Wi-Fi host-wake interrupt on
 Xiaomi Mi Box 4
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
Message-Id: <20261228-mibox4-fix-wifi-irq-v1-1-e88f31d6596e@stu.hqu.edu.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMWQqDMBSF4a3IffZCkjrhVqQPDjf1CE5Jq4K49
 6b28eNw/pO8OIinMjrJyQaPeQrQcURtX08vYXTBZJTJtDEFj2jmI2GLg3dYMNzKqerywtZKq+R
 B4bk4CftdrZ5/+08zSPv+pei6vqY5X5V3AAAA
X-Change-ID: 20261228-mibox4-fix-wifi-irq-50d78fa01043
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1648;
 i=raspberrykan@stu.hqu.edu.cn; h=from:subject:message-id;
 bh=5dWnjaRz6blGYJGreZZd9HYQ0RxR+HRQSYG+3CxevAk=;
 b=owEBbQKS/ZANAwAKAZoNcluxItUHAcsmYgBrMVPoxkJH98oq6De1EsTBoBoRBt/q9Tw9sLooy
 h1nfSJruvyJAjMEAAEKAB0WIQTDd02egjFwFlgfDD2aDXJbsSLVBwUCazFT6AAKCRCaDXJbsSLV
 B6QED/9L9TYdFvcS2JvIPxRTMNuv7bwUchPxmUoaR0gUoKqmHIVT7apLMprwgzvSx2tRB0d8SmO
 aiG0B2xQv7+LLyw2wcPEAbf3jR3ZCYz3qkvKMDM6mQmYTX/jR2+mfZI1few8JSvoKwaKPhH1g/h
 77gj39Yym03a5MlqgIpyxl2vBUyF/J2nDNk0Ueltu+ZQlOp0ZuJT6bv4bsARO58vkftKO9DEYPw
 uzLHOKEt1KZ5S4qceOVLODOq8Fd0xRYNAVoFr9f+GP+yqmxX6dxAlILA/bKz3uIRgu0FnPiPshO
 9/7A31APKnsZLd/8Zx+a+h9WkohNGA/bYW4WPbBSQ6zyKYzQ3rMAP3w0N6igQjDIyXupYA3JgIV
 K5FrR7YRZi6Q6Zh9gis/sbGPCLICgPl4iRArdOAfAlTL7hFzbrJc4Gf2NXIOqEMwt825EECWsRn
 tqwuBicBFZyQ1exgkM8pxK85ifV4XQ8HbVCryspvP6hVMSlSctmks3Le6STEfhTYPp/ToUK/QtR
 rgVPTWKwJ6sDIrux2aQehcxvoyOi27yiOC7FlX/l3UY03vScbrDYtt2vzEzniwlNUw90X/Ff+rc
 RZKWF4wwHIK7zvBz1wzhvQt165C8eluuTjhuA8XdL4mR6xVEH17Y4d/mI8XXSNPM+D/p4SvUJbs
 hGHi0I0+mZ7KSRA==
X-Developer-Key: i=raspberrykan@stu.hqu.edu.cn; a=openpgp;
 fpr=C3774D9E82317016581F0C3D9A0D725BB122D507
X-Endpoint-Received: by B4 Relay for raspberrykan@stu.hqu.edu.cn/default
 with auth_id=2020
X-Original-From: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
Reply-To: raspberrykan@stu.hqu.edu.cn
Content-Transfer-Encoding: 7bit

From: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>

The stock device tree uses GPIO offset 0x56 (86) for the Wi-Fi
host-wake signal, corresponding to GPIOX_7.

However, the Meson GPIO interrupt controller uses a different
numbering scheme. According to Table III.22.9 (GPIO Interrupt
Sources) of the Amlogic S905X datasheet, GPIOX_0 through GPIOX_18
map to interrupt inputs 89 through 107.

Using GPIOX_7 directly as the interrupt specifier selects
GPIODV_27 instead of GPIOX_7.

Use interrupt input 96 to select GPIOX_7.

Fixes: 36f28822232a ("arm64: dts: amlogic: add Xiaomi Mi Box 4 support")
Link: https://dl.khadas.com/products/vim1/datasheet/s905x-datasheet-v0.3.pdf#page=94
Signed-off-by: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
---
 arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts b/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
index 3b293dc31..9a07e1b52 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
@@ -286,7 +286,8 @@ rtl8723ds: wifi@1 {
 		nvmem-cells = <&wifi_mac>;
 		nvmem-cell-names = "mac-address";
 		interrupt-parent = <&gpio_intc>;
-		interrupts = <GPIOX_7 IRQ_TYPE_LEVEL_HIGH>;
+		/* WLAN_HOST_WAKE on GPIOX_7 */
+		interrupts = <96 IRQ_TYPE_LEVEL_HIGH>;
 		interrupt-names = "host-wake";
 	};
 };

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-mibox4-fix-wifi-irq-50d78fa01043

Best regards,
--  
YuChia-Kan <raspberrykan@stu.hqu.edu.cn>


