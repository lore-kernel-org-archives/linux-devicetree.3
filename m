Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833069;
	b=mGx9InHKVgfJhO/gLy7SFCyh2K72Xs8a61aJS6z/PAbx1yS6mhJ/N57q1FVRHR330sDM
	 9xZR+ZUPV19zNKuxLHcK4yeur1uxtzwMZUbjyFdhl/Y1p7GuTMSh2OurNk8/CZtpBT7FX
	 +ITYr65mVxrIqCdUIxHqI+j9w2XI3V0iXMtQzA8vp12EuXRBDUrDCCYf2Evo8pCJyl0QX
	 CrufgLnLdEcW0JDo1Ubk9se3MpJOY2dJjokbhbTOvsZBLF6egr9AdTLU1GRMBhagZbp0k
	 PYa0lvLbOCH9APhMFleFhbBbeBNretA2gjsAHLITj3829aSS/swqsdjskA5t0Q/R0wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833069;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=nttvGnvZMNFr/Sr16GzNljeziqGGvxrko6fMeEB/t/4=;
	b=oymKNMW9k2+nfkvLIrUM6v03oXzCqTh01b64oLBRK72LHF3oaFMGLSqBOx4BFgFtGO2f
	 jGbWF0lyZGwPEHzR/Smqw8YZdmbDWIQB0BguHsM9hWHTLC3DlB5sv1dLE+Pb2mmeVeNJH
	 283EPU1aJNrleMn3idvbWv4u0lFlJZei3xXhQuf5wgqv0JoQf+ZRwQDoMTuN2oFAqAVZ4
	 BNWKQjkl55aFP5uvgtj/I/r9eU57UWW6HEVDoI4tQLpuZ/wCmWp1nARXlVmLF3teAyv+/
	 RK4VlsG2hecKpnYApmu3YjyNGD8Oc1sqUNKfDX60NfPWkx6UrQT2GLhBjEYRnVttFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=fJOvKAxo;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1836D606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1836D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=fJOvKAxo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797833069; x=1829369069;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DkhI/lMEyS9S4sJORVB7PT6ShAI+Az9SboP3Cmi1qVM=;
  b=fJOvKAxo0xXMaefklvOCwPoH0J9ye20qq/LnGkEqfA51KtOndLCBw8jJ
   jbxleRcnM+h8Mt2iNYrVGE2jIdbo9M3gLZlfUVUNKFJuENfOoKdkhPiMo
   N5b1ajYLtPfLIlxqAEt0bKVlHI6uzVNaI6altgC1sTmJFnDNImk5CI7ju
   Yvzg7tbviaApJ/IXIGjOwQKePmz+cOz+EVtvGYRV6cp51UfaWuYzWXtQq
   szJZWuJeNRKaqmJZVnvx95Vd6skUMEDaWNJMdmxuCApWnTfghCq5ffcsx
   62sWdCsNHQgOnsA022Y4Jmetk4Js00cUOSLgCLOnp1oEJ0y7dUyE2HeJu
   Q==;
X-CSE-ConnectionGUID: vyxU+dvmTzGzADr2B7ieCQ==
X-CSE-MsgGUID: d6+Jhh44TJyjrkpnm7Y6iQ==
X-IronPort-AV: E=Sophos;i="6.29,117,1794898800"; 
   d="scan'208";a="68381596"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:04:22 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Sun, 20 Dec 2026 23:04:21 -0700
Received: from hyd-ld-i35088.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Sun, 20 Dec 2026 23:04:17 -0700
From: Shravan Chippa <shravan.chippa@microchip.com>
To: Conor Dooley <conor.dooley@microchip.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>, "Daire
 McNamara" <daire.mcnamara@microchip.com>, Alexandre Ghiti <alex@ghiti.fr>,
	<linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>, "Shravan
 Chippa" <shravan.chippa@microchip.com>
Subject: [PATCH v2 1/2] dt-bindings: riscv: microchip: document Motor Control Kit
Date: Mon, 21 Dec 2026 11:34:08 +0530
Message-ID: <20261221060409.1448973-2-shravan.chippa@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221060409.1448973-1-shravan.chippa@microchip.com>
References: <20261221060409.1448973-1-shravan.chippa@microchip.com>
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
Content-Type: text/plain

Document the PolarFire SoC Motor Control Kit base board (RTL v2601)
with the "microchip,mpfs-motor-control-kit-base-rtl-v2601" compatible,
built on the MPFS095 SoM ("microchip,mpfs095-som").

Signed-off-by: Shravan Chippa <shravan.chippa@microchip.com>
---
 Documentation/devicetree/bindings/riscv/microchip.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/riscv/microchip.yaml b/Documentation/devicetree/bindings/riscv/microchip.yaml
index 137a6f413430..989d9950558d 100644
--- a/Documentation/devicetree/bindings/riscv/microchip.yaml
+++ b/Documentation/devicetree/bindings/riscv/microchip.yaml
@@ -38,6 +38,12 @@ properties:
           - const: microchip,mpfs-disco-kit
           - const: microchip,mpfs
 
+      - items:
+          - const: microchip,mpfs-motor-control-kit-base-rtl-v2601
+          - const: microchip,mpfs-motor-control-kit
+          - const: microchip,mpfs095-som
+          - const: microchip,mpfs
+
       - items:
           - enum:
               - aldec,tysom-m-mpfs250t-rev2
-- 
2.43.0

