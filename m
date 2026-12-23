Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063644;
	b=VwZlVePrKc+zlu9DoDh2yWtnm+Qj4Qc5oG2bVMAqonnSmpc8I15xdFNNQI2ib2TEUuiP
	 XM3s6fyQIoIohDDHVM9JCSIok19K/23lgxxe8cmdjVCSzCoogVuysUq09FVBSn65ysd7p
	 CQZleQZDXLr69v8/JWm2g5SXPFl882OMVq237OoDVMjexxOJ/cpjCCkcvrnes096OyUnu
	 exAH+IlzKLX+QN6A5utgR20Jp3V/giTDKXFzZnRcN2u1jzxfuFEhRM1Rz8/jowd2AzbP0
	 Li7H4/byWrQZjeev0TVb7/628j268C3d3QmqyMcafP0WXQSQg8yKrCOYCs85XwFpiQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zmTMNdjPmqcItVW4bTswzP1bNVURaYEj44r9mMTlfC8=;
	b=FGJffMLW3pXqDMgbRsrv7JVWtTW84Wrj41K/IBNhTnbSA4b4WlDJBdflvj3O/i0BPV5Z
	 2yw9SvgRMKb8R6iMCDUa8ybHH1CXryZReVzj+NtCK5cUEo5drEttCRkUOtO3vnO5wWxTX
	 Ifukn3cktgbJieqyhiMfPHCoBua1QKIfMcroNIeiyLH315TT4qLZz+4gMEPMtUB/kvrxq
	 LNP7cRphkg82YmE9Fpzz5kNCAAi7f3YhWDZFX2P7IOiPGh7SU65GaYeDbpL5H/yjPS7yr
	 IFkdmB3OSYRq9kLzT19NQF584eP3X+n8BFNLhkTZId641Bi0kbFeGxZARee62IKlDIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpmFN2Ba;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8F6606A6B2
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 22:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8F6606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpmFN2Ba
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so1291660f8f.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 14:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063642; x=1798668442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmTMNdjPmqcItVW4bTswzP1bNVURaYEj44r9mMTlfC8=;
        b=fpmFN2BaGwNomIRL+f9fKda34tCBm4FxQBSIKAJ+xRzQRi+F09dFLCy22cS9wEtDcQ
         D/Kqtpd25ZUXx7hHauRefWbHp09O+EPxS1lrtXiqiq8OF+C/xurtvB51nWmDbwOQ3GXu
         NNwy/1ZVqCr+3Svct42wuk3ZKTsUsDiHtaQUyPRetkXiAm3mkRYM2L7eZ5hkgGjuvlT5
         ujuxa5adYdpKyhtwCbu/BmmI4MgYaEAhWAIRE9R8nrn6fYkQOdxV5ODK2mlv/sF5RSjQ
         QT3wLPUOC+BqUdwUxCmnHVHvySRYJ0Q4trKqYXHwtmSLdo8Dia7M/lPf25dlOgoQXVpP
         v43Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063642; x=1798668442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmTMNdjPmqcItVW4bTswzP1bNVURaYEj44r9mMTlfC8=;
        b=ootkCSISIe34aCC3c6JCeiTM8AH9n+DuX/iXzhwIP3LeotlxvriYiJh020gnPa4cL+
         VCBoDGV37ClPmcqsDYdjJXgi8Ijzzo0FtqsBSj6HPf0CmQk4zYY0AxAIYiNq2IE6VqMM
         ZTscZg0aac8caofY0ez/7NgXLdWGXFMETXF32xIyH/cuuHSp49ld0DV6vTCxGOGgKDxE
         kZqbgwFi93risJ3FWDftzIxdalBK1MwUx3fax8kNZBcS/wvcKIADEHSc9TA5PxhWimOD
         s65A9WuLTpQsMxMGTNhBBlBriLA1FmRI6gnGGRakHQd2AzF2XP4aAOsJsJEmkgKBpudf
         cMpg==
X-Forwarded-Encrypted: i=1; AL+hErF7gQdnImHgc0DkTkeHpiSZw547j45ifd6GzaEVVy/NybvB/aWMQC3o5b4mi6QFFApms7IVHq8N9cM3@vger.kernel.org
X-Gm-Message-State: AB4q+uHOyhRP3g0/9AV1H8mIRyOxdF7w71ImLL8lD++qG5RsOIjkXQSv
	msMhz3bS7LfucgPrfo5vdbEqoh8x3+SvCUgLzP2tXGhadiSVBS9zc/14
X-Gm-Gg: AZFdTZdVVxezdvKZU38cZ1t1m2wlTicm2KBFg4I4Me3aD5VrtDuPc3xDEkxOC/5iL/e
	QjMJC04zTBzIwOveQVUOFPJpTrJP8+c2NEGj7b61lBMuOrUN5qDJQnEF+tLOl6SmVhUNJImRBSL
	5pPdU1E5y+gpEaZo/qG6cSOtIakkiGuVHZsxGBxzAa9TJ9MCIw/70Yge2M8oHfjUDQOZWC1/ZEW
	Y5ML5BHAiIdpyVBGTc4wz5iyEZtYztU2LYJ9ivrv13ttwoRy5K1yNeBN5qF2C8f3zmfzjM0OIUH
	uUYFa5DBZoO7LViiq6Yvb0yLR5z19XxDvhfW6JYGfwnGUnus593g3YQxXPmTXqMjwwdBjl8rWq+
	guCI49EY80nyTxLFDLJu+9xRb87NDuaoU2Nlg4mkQ0lWmGvnBQM60HiXGgLxfVXoZYY5vlo20Uo
	LKDGLhUoVRPr1FMXKWCgEI+tg4s4yGGEnz8G9iwSHRLsFBP/pkUPvlg406WEehPRn9RKcvgLvnV
	Cm0J+c2f8x7g3rpMI2YJkbq1/RTeTtdoBqDLr2R8J2VWiijTCOc4MVuWkQL7unhEz8oYW25y+w+
	DcqQMb8OOg10ON5OPbJ38N1u4YR07A8bqxClanrMffaH7FuldltltnFUGYK2rRqN0CoitbTVmK1
	ErcAd7F0GeQIdKT1SivHsn/fOFLFt+MCKgWkIaH++iCBtuKXsOFv/B3SmY6eSVI+KMGvOV2oDKi
	ArHykRjYReyFUvhzWfeeyQgZrD46WIgg==
X-Received: by 2002:a05:6000:454f:b0:4f1:3c7a:5a0b with SMTP id ffacd0b85a97d-4f13c7a5b4bmr5777808f8f.41.1798063641873;
        Wed, 23 Dec 2026 14:07:21 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:21 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 6/7] arm64: dts: renesas: r9a09g087: Add ETHSW node
Date: Wed, 23 Dec 2026 22:07:08 +0000
Message-ID: <20261223220709.169970-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Add ETHSW node to the RZ/N2H (R9A09G087) SoC dtsi.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a09g087.dtsi | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
index 1838ffe4f2e1..1a7f3090c90a 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g087.dtsi
@@ -1030,6 +1030,84 @@ mii_conv3: mii-conv@3 {
 			};
 		};
 
+		ethsw: switch@80120000 {
+			compatible = "renesas,r9a09g087-ethsw", "renesas,r9a09g077-ethsw";
+			reg = <0 0x80120000 0 0x10000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 562 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 563 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 564 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 565 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 566 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 567 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 568 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 569 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 570 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 571 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 572 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 573 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 574 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 575 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 576 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 577 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 578 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "switch", "dlr", "prp", "hub",
+					  "ptrn0", "ptrn1", "ptrn2", "ptrn3",
+					  "ptrn4", "ptrn5", "ptrn6", "ptrn7",
+					  "ptrn8", "ptrn9", "ptrn10", "ptrn11",
+					  "tp0", "tp1", "tp2", "tp3",
+					  "tdma0", "tdma1", "tdma2", "tdma3";
+			clocks = <&cpg CPG_MOD 401>,
+				 <&cpg CPG_CORE R9A09G087_ETCLKA>,
+				 <&cpg CPG_CORE R9A09G087_ETCLKB>;
+			clock-names = "hclk", "clk", "ts";
+			resets = <&cpg 402>;
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ethernet-ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				switch_port0: port@0 {
+					reg = <0>;
+					pcs-handle = <&mii_conv0>;
+					status = "disabled";
+				};
+
+				switch_port1: port@1 {
+					reg = <1>;
+					pcs-handle = <&mii_conv1>;
+					status = "disabled";
+				};
+
+				switch_port2: port@2 {
+					reg = <2>;
+					pcs-handle = <&mii_conv2>;
+					status = "disabled";
+				};
+
+				switch_port3: port@3 {
+					reg = <3>;
+					ethernet = <&gmac0>;
+					label = "cpu";
+					phy-mode = "internal";
+					status = "disabled";
+
+					fixed-link {
+						speed = <1000>;
+						full-duplex;
+					};
+				};
+			};
+		};
+
 		xspi0: spi@801c0000 {
 			compatible = "renesas,r9a09g087-xspi",
 				     "renesas,r9a09g047-xspi";
-- 
2.56.1

