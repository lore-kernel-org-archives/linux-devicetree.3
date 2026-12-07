Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658363;
	b=TOTTo0h4+/sQOp5xmI4QWjqzbj0EeFpfRYTMSBWv77KZfToPFDwyirlkqCorKx+hoBPs
	 B5Rz4OewhfFX2rpY8cHeHicPu/DrQundPkPoBLMGPej2zI8EWyYYTOyashPj/0cxtFDPf
	 eNHFK88Cj24Yr8aLVGwSvwGKD8tuikNgcKpztfiiwkTsaQogEs6SOeO5ThMMzCDFCIEC9
	 s10BTsjXbLPxq1Vb2qUS4rQlNAl7YX9P57Vw9g0cgqDzp88mGAlrHKTLkYAV2ZZOyi1w+
	 95a0QK7kkn9yF/mtyGJULBu6zdQIUQFyw2jcg0RMPjeXpeoclrjfvLcrnQFT2ZIE3dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658363;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=rxkrorwO1Lz9Uc6kOUEYkwu3QYiI9L87uqkr2P2VtNNt+oAVHgDO1TZxzvrb7rIG0EaG
	 wvGay3L49C0oxgNBf4qZh8pPJkeuKadJECNeT2eh4+h0+TCcK7EQOebKjfLJEj2tYwL5w
	 iqSqesJlh8DRoiDD8IYSZvVcmsdnuE3dj+mfuBCl5KnTRPGTxydC+NXvCfKUSLJ9HCPY5
	 e7wky30cKjgJt9o6k4cDzFPF/evd4rSltLcojY+3xVlItc91exgyuyrPRX4XCXdnJozDo
	 SUgf7FgmhaNTBY8ZfWvU0p4UyElri74sKqQU8ma/Qf7CxbSE29Deh6PW4RRTwvoJjsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GyB3MiWw;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49051606A681
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49051606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GyB3MiWw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EDFF74E4182F;
	Mon,  7 Dec 2026 15:46:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C1B61602E2;
	Mon,  7 Dec 2026 15:46:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA74711EA15CA;
	Mon, 07 Dec 2026 16:45:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796658360; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=GyB3MiWwXF2lPKyYaUDPKwsN1F538N7/rDi4o56DuLg1NVdGnudAWtMhZUJWpD1cTSaJv7
	e+SScIKI0gD9QkNc63hHsSSB5MaIk0/6p92n4BE44YSDfJXOkiFd6w5tA5xgUns4R2uQzX
	5lpIGwWeDl5kpRAVGDxzXfQ0oDKw0CIltEePHu8Ie3/k/Y+JH77wOSNJxQHocD7gvfkAF3
	rtwokTS+JoLq0Q+hOsnKvUuoPICCqjA1dAlntM6K3SU3KWdj696ak+NUGzGp8wETfo/iRU
	Gad1gLwaHDq823TDFerz8BlEPv+aOhx39hV25UWYMgBIbgdK0L2D5WNkMwoHCg==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Mon, 07 Dec 2026 16:45:09 +0100
Subject: [PATCH v7 4/5] MIPS: dts: eyeq5: add MSI controllers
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
Message-Id: <20261207-eyeq5_msi-v7-4-aee08bc49c87@bootlin.com>
References: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
In-Reply-To: <20261207-eyeq5_msi-v7-0-aee08bc49c87@bootlin.com>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Gregory CLEMENT <gregory.clement@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the two EyeQ5 MSI controllers. They use reserved-memory regions as
their doorbell windows.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 arch/mips/boot/dts/mobileye/eyeq5.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/mips/boot/dts/mobileye/eyeq5.dtsi b/arch/mips/boot/dts/mobileye/eyeq5.dtsi
index cec5ad8752285..ab63a90ed3e92 100644
--- a/arch/mips/boot/dts/mobileye/eyeq5.dtsi
+++ b/arch/mips/boot/dts/mobileye/eyeq5.dtsi
@@ -309,6 +309,28 @@ gpio1: gpio@1500000 {
 			resets = <&olb 0 26>;
 		};
 
+		msi0: msi-controller@5840000 {
+			compatible = "mobileye,eyeq5-msi";
+			reg = <0x0 0x05840000 0x0 0x10>,
+			      <0x0 0x05840040 0x0 0x20>;
+			interrupt-parent = <&gic>;
+			msi-controller;
+			#msi-cells = <0>;
+			interrupts = <GIC_SHARED 7 IRQ_TYPE_LEVEL_HIGH>;
+			memory-region = <&pci0_msi_reserved>;
+		};
+
+		msi1: msi-controller@5840010 {
+			compatible = "mobileye,eyeq5-msi";
+			reg = <0x0 0x05840010 0x0 0x10>,
+			      <0x0 0x05840060 0x0 0x20>;
+			interrupt-parent = <&gic>;
+			msi-controller;
+			#msi-cells = <0>;
+			interrupts = <GIC_SHARED 48 IRQ_TYPE_LEVEL_HIGH>;
+			memory-region = <&pci1_msi_reserved>;
+		};
+
 		iocu-bus {
 			compatible = "simple-bus";
 			#address-cells = <2>;

-- 
2.53.0

