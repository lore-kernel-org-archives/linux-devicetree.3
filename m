Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394551;
	b=J05TBbed/j14TKmaJUZQVM3TpCCC9eVcj+P17MHfSwiEZrsK2Vhi2f+1N00IunjWvYi6
	 x0x7INq4kyCW+J+uDnRtQ0gnPvQpu0JvhU5Ix2dUrzQdSSh1CLe8SbWkRkrw2sXugcQzD
	 JsSw+ApQ5eg3YO+VvEHKjYEkkpE1QudNBIxiYGCNFZHnrKicPADwMzd80PpuYGGYTVU7j
	 q0Rsiyc6yWSDWyy+Yqv74ieuWLBB2HMZDSgckKfvIrD9yH0BWJ1qjWCvYgDCU74PONU4L
	 31nUrfUIofVUckSJA0Rtr9T3Aj/mh0kXe6mj5XT300lhj2u2yQjaVfYhP1GfACxTR/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394551;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Yjf1nlid2RxibMkFZUC9F480BQC7qNJljbiK4xF8UDk=;
	b=C2sw/L4ooWqiqmiVm1hmWI3yK7OwH9Aegm6ldzBRq0kun69x3ONmINqJBPuVQR2PdNQP
	 Oxy+0UMTNQpjluM2ssVlnsFeL5pXythqWILLCHvHgeAJuzEilqtB27xnOX0d+j7cIQgaQ
	 ZT+c8hMs59HFMo7cJgggTj50xxyXjEWzbX21jH4HKzzpoHHzmTk/I3WkkM9VE/mbVFIF/
	 V/irH7Lkhpj07cTvVm86lBKYIEbKpDM14oQajGbF+BvLSwDTjXHTVkouX4RGL9U0JCKtu
	 +fQd7qIcZvWCj9DxCNBfvcblyfBuGf1YKA37isDxMhXkztDEl87gq/v/LW1FUMTcrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNag1rJ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB66606A333
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNag1rJ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9671F000C2;
	Fri,  4 Dec 2026 14:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394550;
	bh=Yjf1nlid2RxibMkFZUC9F480BQC7qNJljbiK4xF8UDk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FNag1rJ7sBRyPOFka+sFF7KU0TA/YXM6RRaRPKmN9AQIYlXy4A4AnxV2QFgkeRWgb
	 xOgWlPtfeuoRNPGysBqJd7JVb+yLBMT1iIcBt6qduS/hhRgrWzwzKNN9H5gmWWqeIL
	 091uQ1E7P+7naSNngDuWjgJnYX8KkZRhV6A8haUYkAz4TsxhMqieLFEilFtg7xKHP0
	 KM+flgzWclsYCgmUsgjVcXPH4Wv/FcscfUNNP20ODyYmarxq9NQqfEU8iScPQdUJqQ
	 Mvv2+lq/csOwhxdpu8AukfOdLXU9C5G/P5nLRun9PY6Bgkkts9Bq9hQhKE1M4JPm1L
	 5g7JNuI9BiyqA==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:56 +0100
Subject: [PATCH v2 12/20] ARM: dts: ux500: Correct the PL011 functional
 clock names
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-12-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

The PL011 binding calls the functional clock uartclk. Use that name
for all three UARTs; the clock specifiers stay unchanged. Found with
CHECK_DTBS=1.

Fixes: 5a323fb4f759 ("ARM: ux500: Supply the UART clocks lookup to the DBX500 DT")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index 2682e250b23c..7bb09b45698d 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -881,7 +881,7 @@ serial0: serial@80120000 {
 			dma-names = "rx", "tx";
 
 			clocks = <&prcc_kclk 1 0>, <&prcc_pclk 1 0>;
-			clock-names = "uart", "apb_pclk";
+			clock-names = "uartclk", "apb_pclk";
 			power-domains = <&pm_domains DOMAIN_VAPE>;
 			resets = <&prcc_reset DB8500_PRCC_1 DB8500_PRCC_1_RESET_UART0>;
 
@@ -898,7 +898,7 @@ serial1: serial@80121000 {
 			dma-names = "rx", "tx";
 
 			clocks = <&prcc_kclk 1 1>, <&prcc_pclk 1 1>;
-			clock-names = "uart", "apb_pclk";
+			clock-names = "uartclk", "apb_pclk";
 			power-domains = <&pm_domains DOMAIN_VAPE>;
 			resets = <&prcc_reset DB8500_PRCC_1 DB8500_PRCC_1_RESET_UART1>;
 
@@ -915,7 +915,7 @@ serial2: serial@80007000 {
 			dma-names = "rx", "tx";
 
 			clocks = <&prcc_kclk 3 6>, <&prcc_pclk 3 6>;
-			clock-names = "uart", "apb_pclk";
+			clock-names = "uartclk", "apb_pclk";
 			power-domains = <&pm_domains DOMAIN_VAPE>;
 			resets = <&prcc_reset DB8500_PRCC_3 DB8500_PRCC_3_RESET_UART2>;
 

-- 
2.56.1

