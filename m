Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955842;
	b=U9Pq59uKv8teGgmcArmVeszoSJYVtAb5MUAhe5XrfiSdSz0weuf24xJl/hinBL1X3O+S
	 0SlcejeHPMu1PieRG1t8KH1y8vil9qSGXtL1i0Hvsarq0i64n6OKZiYKANkWr3QiNvgyD
	 Whotxd2Eoezf2due03h3kOdnld/aHu8RCQH4+NskSAI92HlQ1W9Eqj5Artqp4xLyQOO7p
	 lRhQD77G8d1NX1GV6/dnKIh0ahym2aWJPz4n8WtlzICGbkL9CHEEIYq5jXYctZYmu1kiR
	 iH5ZJlX8116azHMKQZ6HlcjxZqKB2oOjr/6gg+qaS59J+ouppR520nipUHp7i1Edx4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
	b=13RaowNRBHpudSD6rGM6fV/781HibyR2gGmBsjLbVhXA3TNV/Uo+8LGoVW3uLgGGsH/g
	 1wMCXA5BAkMJkZBPFilx3nrTrwNghRhm1i32dJH4lDpvxUaysJQu6+CQuFyLH31r4otlT
	 MLP+5LDkHAAAc1xaJL5IiYCfb1gW1bR3CPnRD42skSsq5P6VrRl2FMdXZPfa03hy4CB5G
	 CrLgCBIa48gPTMUM0Xkij4l6hXIFnR0doE4WIU0H3QVqi8nqMV1jawUNs0Uh8aOpr21dk
	 ZAgvcVrFy1xbRucESkpx7rwawNOYxN8AjaNu1h7B5W89DRtRAf1FnMW0Rj85Y4wGEjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Waqe8xge;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4073E606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4073E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Waqe8xge
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1068807c88.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 18:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955841; x=1797560641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=Waqe8xgeEnRCcTV+qmCYfVJEB9jCTQDVFY7uxaIsrgGbqcp/VtG/NiWL5AZtYZqtSX
         LHn5RmXPyOZBDuJKRW0WwYJur16Vrnx01nW2QoaLzMgYkmwMFpKtrrhUCwCKA8DcPP8I
         xD179bOXq87f4XcCCTR3vzbDwy2QoMkZsgCsWOdsz/iTgqshJJlDnODZaGOP5LzI6bUF
         3EygVXFPV0J4wOOF002Hl7fU4PkSgjkZd3aXqpKp7XUBH97NM56IGoLBatGR1CIMGSi3
         Vo2kmqOEUw6aBi0VrdgRuadMOkeqfQhJs6eMRIxYnW8KrkYg4gogRoASsV1IUxnmAA5b
         wTSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955841; x=1797560641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=IyPCborNO5rC01TP7Ni5XSOT76xf7/Jq2PpGB0/x7/gFvkkD0g9URIzXYCYNCyXf/E
         ZOaR3cwzi+gd/mIXk/Zx6ObEljyOoXwEluVQVEA12Zx+bGVkfHB34Xxt/yRIF0kgKG3j
         idn3v1G8ypiAUAYeC5TaUFAdjb8WAsIcfyyqZ4QajUsDCKvsD/cneTgFNrsWRWiuwIQa
         wtkleTjIygiAPtRjvN8fZspQxvm6KfJpVSfjqYwyTNeobSqkwBUgxar6VQVbQasr9Gtp
         Zj4LxJnz+Fqimr3Duw19wfrM7H2F3XAwFGZuJTlEHtTJXx359o84jdE+Vd5l3RcLhSMr
         HCig==
X-Forwarded-Encrypted: i=1; AL+hErHiwR5aUxBAVFxbd2hb5KnnYC03OMDT2DP1dSgFXYgq9TmYdWK8Cjr25etmjLb0/UGrE2m1z6aJYPxi@vger.kernel.org
X-Gm-Message-State: APuU4Z9dl6EBlAvASvAYBZQTe/Vd0hv2ISERAmBOe+pBC14JzcEWUr/X
	wHWX6lak35XtjBU4KjAwHlTmdoSo2qgdflHOrPZjKksFQJFbxCLCKW7h
X-Gm-Gg: AZFdTZfib4gz4Zr5Cmhzr9vQXSPfug0In6EPa1QQNojnvh0kG0rg08KQFIF92TDiqXw
	wpSMwFmprbBahTA3pQXTD992fF72iWO/rW0vG10Th4ah/mrFGTAysY1CkBHFBb6CZKK44VEHF56
	bjIXvvz24SJtQAkJO/82qETTG9wHBiD5EHYekEpCcnMv4r4cOLhhEu6AgJWK0xqzlj7cbzQcyt4
	+OT0rRuX/9d/nU6axVF6kQOjg/+AW/YIxCmi0ohVrTR9OUQLBT/Z3wHPaWUs2vEAhjU+6DHU87d
	MLLFhyaCApnFk7RZt5c88R1mD6rmypRZAwb8KuiL9iJRK4/UP7VapnfkSRA6Te5Dxu7IIiauIIm
	OUZmdarKH1HZutF/H5tlh/+BaSyb8PO4WdlZR/GF4ouGHIgIT+/jTVOA+vMkQfE8TWXcaFqwhnG
	c0K8A+ztQMaA1I9OJ527Ucuf0vSRjuM0QCYabW9FrmpupCX+RI4GlU/f+HsDVgb41gPaGH2C4uB
	azR4ReKpX/GZM3GBeWNR6owJHniAC4Dq7DJ1g8i3Ot1MgLmJ4RSKgrmBwQCAGNRkl12zT09Ln6Y
	XOVqpOenTRKXhEiJauAJMST7zVzdJt3b3sXRt1LQ8Ug8b3o=
X-Received: by 2002:a05:701b:4248:20b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b614dae8c8mr1305211c88.24.1796955841399;
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM provider
Date: Fri, 11 Dec 2026 07:52:26 +0530
Message-ID: <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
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

The AST2600 secure boot controller also provides access to its OTP data
region. Reference the NVMEM provider schema and use unevaluatedProperties
so common NVMEM properties are accepted while unknown properties remain
rejected. Cell offsets address OTP data rather than controller registers.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
Validation: dt-doc-validate and the selected dt_binding_check target passed.
The binding target used dtschema 2026.4 with a local diagnostic lookup fix
for trailing # in schema IDs. No validation rules were disabled. Two
unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
The valid example passed, and an unknown-property negative control failed
as expected.

 .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
index b8c5cac..d8e19c2 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
@@ -13,7 +13,12 @@ maintainers:
 
 description: |
   The ASPEED SoCs have a register bank for interacting with the secure boot
-  controller.
+  controller. The controller also provides access to the OTP data region
+  through NVMEM. NVMEM cell offsets are byte offsets within the OTP data
+  region, not offsets within the controller register bank.
+
+allOf:
+  - $ref: /schemas/nvmem/nvmem.yaml#
 
 properties:
   compatible:
@@ -27,11 +32,12 @@ required:
   - compatible
   - reg
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
     sbc: secure-boot-controller@1e6f2000 {
             compatible = "aspeed,ast2600-sbc";
             reg = <0x1e6f2000 0x1000>;
+            read-only;
     };
-- 
2.47.3

