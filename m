Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394566;
	b=bjIGTECK6D9YXX0EV9ztn9B+UBH43LcIUj61ACXveaU4wkgZcsn4nqL9x0Eip8GTChGl
	 yuuTpfuTDJDXzmCuLw7/x0Y7qZA4699SSQXr5/CL+HC8ldzDvTWPkbmUIA4wTByUhp8P3
	 WIr97vbfn+G7agbbcM8ObTuucO/sOtlC2cm4BnLWVRDQfizDZUudrjp3D80vQ9qHhOx0g
	 WJAahfjxJ1sR2XrpbI6O4BnBX42ZfaVE6HDm1nGkzczNWLGT6ldzA36OF35p0iryDyv7A
	 20TpokZwJiTffEIZspLtyO5efXzEvQS7NZ8BQmUIUXejJ/BYh5fTeLOlmT9Yb3Cyzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394566;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=OmYvrk70HOhmdcTLj1sUQ7ohQ8C0dQzLT9pRzuSGOAU=;
	b=kt3tgCd+h+mWl7hnFrNGHamkwPM0kBVWPv5CN10mfVunrf2B/Y/Z+nX+Ftl4Gb9divSK
	 vcEv5DqIbt96DdhTS0awX0eHD3NHqiLVwymrMuL2seLWtKzOOuQuR2sYLFBAuP+M6cQTS
	 3j3IabiYjRMDs6tFaDIBR2HXkVJfWzplslJVkQ24HAXTjV3eNmfB6KD303dPaRX07YrR1
	 vZIQ5TkbgbVaHDgtBV8mV4+viuIZNeUY+e2D6tRJbPHzRz4kvpwZwZgW3RaIg46EOyIg/
	 WZbgWHtjbNOm3gMD1kdExqNexOFqAQaqqNfJtkwGZD2Q5Ny4dUOdz/63omzRRJSKBNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1Ht4hcs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05990606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1Ht4hcs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4057F1F00935;
	Fri,  4 Dec 2026 14:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394565;
	bh=OmYvrk70HOhmdcTLj1sUQ7ohQ8C0dQzLT9pRzuSGOAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a1Ht4hcs+9MiYKdJLRA1+QxpwD7Dk3p5gy+7uBqVfHDk/WGVCjEjrtI7WMh2Cxn/c
	 HS+q9vIwXcHA3ELlCpMia6k44USBBJ2CoCKngfZXc1OSjtWenp2KHEjjVXhWRThHjF
	 2Vtv038gqaGuOpDS5P19s1LkBYsFVayxmP54KIJYWqhGbyGI2ZbOvLNhrHIb2zbKcl
	 VuRec61QAQ/AFc045aAEj/Lfq8uBThy17hCB+LTTA9VW2de47nF02EwA08LpZkHv1E
	 01Li99rUkmUmtFjiDf0GtKk6wJhjOjknRU9F7wDzBV+WHaWRloO/3/a2uaN3hVgwus
	 Y4f8IQsi1vOBQ==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:29:04 +0100
Subject: [PATCH v2 20/20] ARM: dts: ux500: Connect the AB8500 ULP PLL
 supply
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
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-20-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0

Connect the AB8500 clock controller to its VintCore12 regulator. The
ULP PLL draws power from this rail regardless of which board uses the
PMIC, so describe the connection in the common AB8500 include.

Codex assisted with the device tree update.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-ab8500.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/st/ste-ab8500.dtsi b/arch/arm/boot/dts/st/ste-ab8500.dtsi
index 03cee37ae478..30c3870c6cea 100644
--- a/arch/arm/boot/dts/st/ste-ab8500.dtsi
+++ b/arch/arm/boot/dts/st/ste-ab8500.dtsi
@@ -34,6 +34,7 @@ ab8500 {
 				ab8500_clock: clock-controller {
 					compatible = "stericsson,ab8500-clk";
 					#clock-cells = <1>;
+					vintcore-supply = <&ab8500_ldo_intcore_reg>;
 				};
 
 				ab8500_gpio: gpio {

-- 
2.56.1

