Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947087;
	b=1SxmDe6zQHU2s2hJJb/kaQZSC+od4X/+tiGtm3RIBtEvb63sju0CePlyaMlRtdbMyrMq
	 Qnf5g0fbsPs+RmS0x9Mr9/ovrGl/Nh/L9LNpajKTCyQP/j6ffKVNsFzhwwkNN2SLdB5kG
	 c7/819WsADdl35f2YM+xrs6A4Oe77LFoy7lqk0giFlO1t2Hg35KiiRo/7IVYUvoo4T6q1
	 nRrPpc3AiSEMSN4T1RvDn5BbPLFzl4KHlRoJqioFyaERNS1KQzdenSTleW8BhDNC7ONJD
	 6LhOrDm0nQ7ZlLD4gCZNMptXL6qhJXmvRCH5Y4qLKg8SeBXulfP7hu3ElhW1iSK6glA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
	b=roncf9Qfi19p9cacbZ4kV4HQ8XDsy2/uovcuc6AgzxFqoTllz2dbUBhm19IYfoM/2yIS
	 WMEBFTKNbweOPz0nJapUo1/BRQoo31GXm57HO2+lvffWQpn6wcy8kmxYgotuOEaN0YdB7
	 sMdJXSekC4ldmwSVGAmlWDbmUbUc6cXqxHWqNSjQlNeNBMWxIKZ8f3edGxswsgyO+lA6Y
	 SYP02LUfZWeS9F3TgCaWLM5iOzeqrgaMvJzPT+DLeWNr/BQeQGrCU4ADufCmVSOZ1AWl0
	 /JAHkJX92S/gpa5ThSUw/jQPfOVrsEzt74Z9ZHjiXDQ7S/7/uY88fS3urgddyDSJHgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmmSfMuu;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E198B60A2619
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 13:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E198B60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NmmSfMuu
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ee4098b973so481029f8f.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947085; x=1798551885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=NmmSfMuuppWb4LbyXJzllV8dITHs7FgVLHp/WAtpOXU1/VDKHusDZ3MO/FsX4cPPIE
         oZbeTiIBQNs/GBKuojg5wfdoHP64Ogmr+JOIHL4IBwXHNhgxTBhaUn971a+dcN9zAbjb
         MsDt93PRzxW2hSbii9MMUNan4YIECgkWtyYEpTUh+lDsKTNSg6f+ZmRcZ/PYNk4lJpYp
         O/SRJv5WWaPzGuK7v1BlzICNZcIaxqYEHeaVCkVsZ4kg1mDIrILf64sO+n1MxQ6keobf
         PdeGCeKxapT1IGsBOdvA2T4/7T49YOMGgsKctKYmW+21KfFaR4iVARYHA1Ddp7KxjbDx
         GJkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947085; x=1798551885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=pqnnhj5Plq0Ve0WrL2SU3lMqUsKMZhIZlyg+0ZHNrQwAA2FGg/V5TLBrBq9/vUhFuL
         yLfIBHnmjBpvdW2GIkOOssejAmOAdg/afgX8jdPe27c7SKNcE9GzqWxZ43DYaWeeQvqm
         FlbnfhiCoB1K5V2mcqHQDmzHkBDuM7w6T724ELEV2muuVBo4cywJPZnUTv83oyOqrmb+
         hWSFo+kYW0DB8qvdWVhz6jnmysOyAkhEKPBNO8b1HJZJix7HLh7csfhxwgfm2TdPcxGW
         eMU8l8mvcF9yvThPBT+87NaidnD0IOXt37W0Je780MoaYWJbet7SYHNHja903rRgurIi
         Ag9A==
X-Forwarded-Encrypted: i=1; AL+hErFnhKdXVOlkYTx4KXIxKGqrt8lVH58liV+Wxv2a/sGM8oJI8XVpr3nVcuHYXZZbifVFvuic2XmwN3hs@vger.kernel.org
X-Gm-Message-State: AB4q+uEm1CLfkKVXWvfIArIvKCDpgfwah65uQaSvxi/0Sk9EprSgMAs5
	63G4r9wR2e46gUdS21I/aXPqZJqsyRCCuCzx+wiVt2HWiaCox1i9cRdK
X-Gm-Gg: AZFdTZfxROTs9CyLSRiJX8+f78AbwVl2ATKqzf+46fK/VAYwWKk179Sf4waw/ByBl5m
	zwVpplGfQMTd4pb/fI7a0y0N8fK6hMx9w57LVJmtKytkT5PvnBaWBipuI2IYYsX/n3HV3ozcD+s
	YGF18vhEoYW729n9poUQi43GWuxUG/w47NOtM5bLz5uhJWiKXuTpaMLzEt9q6yJ2cOPBQgCOXar
	35TpGuoPzzrXbZxpBj4g6PKcCitb1zFt2asOzs02XUMdhDZ1G9QvC8p9WlZitoYFUOfoRh36nrk
	TpShB6IDNuuguf0x7M+iOhlVjSV+o6AttxWh5ts4VNV7eoZ8MTWTxYJ5oZDcDsz6aTLRzgVVLNN
	bKcHdvkJaTRE+HCJeHiEYMkAh9F/m1g8RosMLIPd/rOrzgi5GEnapuMld8M9vHdgk94TdFkpvxD
	DJluaiXTqZS39RaKzCxouQaXSesNVXKkktZ+9Eu1r03JiiJx4Rsbb2SzHj7g2Re5h+ZFTV8TrJ/
	Mt+WB3658Z4HRILnSSAvlu9j7mrUjNetqe7saEU8QGLwJ8nhyEILolsmN//YMXfUuevpj9Fa30z
	gkFY0W3DstsgXm4jmQIzvY5Hpg30MpYI1T2UffMqjvqphwVTLYoP2liQHvnmqqjh9LuPOAq52wE
	PKAkV5a+AY8P++DtV2/oy
X-Received: by 2002:a05:6000:26ca:b0:4ef:a2fa:44ec with SMTP id ffacd0b85a97d-4f00e0e0c94mr4074012f8f.39.1797947085342;
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v13 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Tue, 22 Dec 2026 14:44:39 +0100
Message-Id: <20261222134443.120120-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

