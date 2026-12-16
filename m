Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451168;
	b=rVxyOUrUz+YpDMZKkz+91MuqGLhJwJG483IzpE+J907Y6mLge7qwPGJETi7U5y/NcCcq
	 9jD2hrjqNjxZ9hKYNKNGj0MH5HSi7w5HFeJOBJw1fX9seAvX8DUwmNcN/Ypuff38UlhII
	 q55hPn+63nOpeLNa8MPyZDZxghdF2OVMDi+fR7n8VVHYik0liXL9KnqZFyfiJgAZSqUb8
	 WG/lsGxgenvFsGqoqlEz1YZ6hPrth+H6znP59AD4ynjtF1kjb4R8da8YI4/Mx1EfqbZ36
	 VH9YuF7zVUCBHWDSPEL0Mes8IxaBVsS02hf2F868ez+8k99c7I/n86O4fLN2FkV+/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fS85IC76HKyhR3D+NlXxj9h5fvluRQ3JXHA0GunW6Cs=;
	b=kHbyxFLNS7BzUkjgDyzRrPWVY8k9xKi4p9U0QwOShlCDDtIUMqIzqdLQ5cxtVh+JSjbs
	 AmextWO62PfcJU7qpQnymqZLmB2V5EI+/W+GbFvU21AX54aoRw03AAmNR2JRkvDFZoIQU
	 ffghgXQ6BT9VwZN4wR+m6tvceSoctVJwgImDEzj+MG4Zsacl001hvtUtmax8VL5BjgbJD
	 jCjxlPipdE7LWJf0rGYX/2GZBl9WgQ4Bu7v19ATOjXU29N86XWZjj5K/RCBsPllIqqQOl
	 QirRA41yMJNQoOVJuYlkB2yBa6RDcRX/VNpsbokgkgRDajBQUt+gfQBsSD9MqfVUmYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpPTtkL2;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A843E606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A843E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpPTtkL2
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so369845e9.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451166; x=1798055966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fS85IC76HKyhR3D+NlXxj9h5fvluRQ3JXHA0GunW6Cs=;
        b=zpPTtkL2F1iozuyq6m8CvDnZkhVmGQgxDcfNn9otGw6gMCGnon2tPxyCOwUazBxN9P
         FjL0jOysbzYzFGOiDpBs84Nj1I1J3Q/XNeUDU1pph5KKdHXp78skH/3HFiEfUtFx254y
         tNZuecPfYKVW9KgYbGQlZmBAo7+BxX0tiYFEz2W+mJkK8nE8+VA2UDjxQ8O57iqQNBhe
         CQLQctmMHrM1LdxXWRZMbZCcPFC3YuVR8HW4L4hCS63AlzCFTphriE2SSbLexYEhZyIj
         +Unh+hDpcVbfrUqS1ABinyUgzqJPC3FygdC/qC6SzaP1ADOTvrYMqd2RYAlPQh1rzm/I
         wz9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451166; x=1798055966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fS85IC76HKyhR3D+NlXxj9h5fvluRQ3JXHA0GunW6Cs=;
        b=J52xNPnXW3rjmcJ3hs+p59uDeCDo/KWuvtL/J1wWzcOeV9cLexnMD0+9DN/k6e5AkV
         muvaqUkacTru+VkVPzDIEfdibqbftJvRjkPWUVu5+/4BSlzr5xX8XK9u6Rxmb8WZtyX2
         eNT6KMaJnqEbta0GZMx+1cNAP0zlJdJ1RgoT1qWLlewVlyEz6ovT8PbZbJ+x//rRcqgN
         /Dlq6Keasjwyb3ZWz3xbUXiI1RbDIxM8yYyZHDGETaC6Qwi1TFjLZ2A7VOV9Ho2VsRaI
         plD6yPbW8m+NaSeeV2QJFnz4fbJAGD1/XRdckEuV2IxMSsVCUfUshH6Sw1U55pS03tjl
         a0CA==
X-Forwarded-Encrypted: i=1; AL+hErG9LCoBRPuG9u0+JtGn23Tn1R+k7OJ24cUpn5jhkQQYDa5/ycZy9VCwOLe9q4Ryvfmb6HhGp69QNBJ+@vger.kernel.org
X-Gm-Message-State: AB4q+uGiRPZBXZ7g2SJ8+LiBuznguMFO2XthmSwi0bxnbrRhufZ6UGh7
	Q9Q+HXHn/AITBgDe25oufFAcLR5QS3p3Gkd1HOHF4GvUXEu++gBKzp0s
X-Gm-Gg: AZFdTZeXwBjFstAFpLT0vwFjtVDESu2MAiEAF5zOdP1LAl617Dq/EHj4+skr+UaXk27
	h30ALLx1bldNAxBCwRgvCnXpRGUZ6JfuPdsSRUS5eORponAfqu/pJJcIKWNalSM1bH4hN8+M6zh
	Yc37LA2Z0YZ35Zygsq72RIG6KeHy0Nf3jVKjvZvn4qySYfoXcczzitq0Kg96dcsHU0OrI7++Xck
	iGTCzqKLeqkPnRI97u0LAj5eM2P9SwxxpYStqxMs4pIHRkHbJQV+U1sNOQH8Cuy323HOKvytucJ
	tds3F8XmxmiUv4FnY6pIXvRJrvVPiMV7M8Jv4I1zEEIqfysNwZ03IPp8WGjevFR5dySEvEVbZuZ
	Q7n2vlEN58WXgnzyLY6RSKGojJEZdT/aVj9o1HrFltNPbAWwHQeMOU0FRYr5wtv/hr566AcU8ac
	kP0abu5L+JKXOClm9UttAh1U32ej/PGBraCB+fhnHl5aktf4fWfsDGszA7ZDjhtPArfp8r/1lQx
	rJnj1k7rT9bAOd8mrIjwifXlv24+AoknSjBcmHLTNMHgEhl2c98rTwRbI5FJ2JSM/98OCZ3a5Dl
	GJTkoOR1+k1yxEJckOLjNi5v/2ARx830iiUTuMaRXhgloDNBzRH1Op4zpJvtfva/3UQONkVl47K
	3C+8Yr3EQ624a3c9Jx7C2KDXjMz1D4r3SJULwYl28eycdsymlwiBFUqQClpRIKaha1+69IShNDy
	rhn+6Y6nF73oJJ5shN2/Pa5YY87QE=
X-Received: by 2002:a05:600c:8b85:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bd993d3ab7mr21857655e9.9.1797451166016;
        Wed, 16 Dec 2026 11:59:26 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:946:dcb7:a13:ef9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec0fsm32242835e9.3.2026.12.16.11.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:59:25 -0800 (PST)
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
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 1/2] arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes
Date: Wed, 16 Dec 2026 19:59:09 +0000
Message-ID: <20261216195910.3028043-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

Add the Input Video Control Block and Arm Mali-C55 ISP to the device
tree file for the RZ/V2N SoC.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a09g056.dtsi | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
index 36164c5b28eb..70deba642e6d 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
@@ -1859,6 +1859,53 @@ queue3 {
 			};
 		};
 
+		ivc: isp-input@16040000 {
+			compatible = "renesas,r9a09g056-ivc", "renesas,r9a09g057-ivc";
+			reg = <0 0x16040000 0 0x10000>;
+			clocks = <&cpg CPG_MOD 0xe3>, <&cpg CPG_MOD 0xe4>,
+				 <&cpg CPG_MOD 0xe5>;
+			clock-names = "reg", "axi", "isp";
+			interrupts = <GIC_SPI 861 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 860 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 864 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "isp_vvalid_ifp", "isp_vvalid_irp",
+					  "isp_int_fstop";
+			power-domains = <&cpg>;
+			resets = <&cpg 0xd4>, <&cpg 0xd1>, <&cpg 0xd3>;
+			reset-names = "reg", "axi", "isp";
+			status = "disabled";
+
+			port {
+				ivc_out: endpoint {
+					remote-endpoint = <&isp_in>;
+				};
+			};
+		};
+
+		isp: isp@16080000 {
+			compatible = "arm,mali-c55";
+			reg = <0 0x16080000 0 0x80000>;
+			clocks = <&cpg CPG_MOD 0xe5>, <&cpg CPG_MOD 0xe4>,
+				 <&cpg CPG_MOD 0xe2>;
+			clock-names = "vclk", "aclk", "hclk";
+			interrupts = <GIC_SPI 859 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 865 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 866 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "combined_interrupt",
+					  "fr_dma_writer_linetick_out",
+					  "fr_uv_dma_writer_linetick_out";
+			power-domains = <&cpg>;
+			resets = <&cpg 0xd3>, <&cpg 0xd1>, <&cpg 0xd2>;
+			reset-names = "vresetn", "aresetn", "hresetn";
+			status = "disabled";
+
+			port {
+				isp_in: endpoint {
+					remote-endpoint = <&ivc_out>;
+				};
+			};
+		};
+
 		dsi: dsi@16430000 {
 			compatible = "renesas,r9a09g056-mipi-dsi", "renesas,r9a09g057-mipi-dsi";
 			reg = <0 0x16430000 0 0x20000>;
-- 
2.56.1

