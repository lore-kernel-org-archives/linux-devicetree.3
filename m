Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189428;
	b=Iq8Gptt/ZykGSoFG6L/695zcRMhpICXU06CrWnHOPpDNjiM6lZOyzFYTIZ5iC5f/vqXu
	 L4OwE6HCxtm3Wtmx4WvpFUq8MvNg8YBJ8MK1KZCX9ZWkpfGcfKNGiG/o7RXKXuUjBh/vs
	 wihds2izXpLDsLiJu9N6vypuBEgPRTdAvYfwb8clqOPBS5l+cLKAAgpt2wLcAtjJWzust
	 s/ShSMmVeYCdQx/LRA+C33fCXTrATGF+F/V0ktHmqRzWS9z8T8rlo6A9nHFMLaU4Undsq
	 tXrX7rpJvDuf5F/59kS6Bg00VQnGum/dinqapZBq8TuD1CwsmIsklAozDJiuT+20pUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=UeRRdKQkXrAfNbMal9HvF/HfWqVpK8yomvuYlBWMEAk=;
	b=V8qnJ2PGiSp7LBIUKEc+iQvRxk0Dt06A2pZCFCUrI/OuKXivrLdT/Iuyb1H8X4pGzb7G
	 5gPj37UZcyy10INIm/HRxMQR14oHQYi9bldQE9XEscyN3fSXmmX7SDkquztO2SozaoJ0R
	 UQeoDPvJqP1et5vsSrxjHidkVPOMTOXF8DX4ZYdd4YgweBDbdiWgMmQ/v4axDedCvf0XC
	 GaAWB2hvyzBTXX5pLJZzqOFZ9myG09p3L3gTYDCN2AefDUhsdrv5bSRZ3aHcfa/UgBCAE
	 Mzkb/URSqBMgwxHILmSltqWxFbtTOFcOuJHGrWYkJf8Ih6ZljPMt6IR8gHPcgVgmIuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTMRZvGq;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65003606A33C
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65003606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTMRZvGq
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874781f6easo198837eec.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189426; x=1797794226; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeRRdKQkXrAfNbMal9HvF/HfWqVpK8yomvuYlBWMEAk=;
        b=lTMRZvGqe/pEBlZPaKPTmhRbWbwZSv1gI2eTfGC4h93D0Zf/ZO3OGMOkQcnnyzuXxL
         ruBiVr0bwFn4SUIbLb9G7Z+EdVWg0/syYQiIrEIkQ4yDqV2iCNPqJzohyiOi/eof7iSm
         139rPNfgO40WcENnVQs8zBZPXBIfDQrqYFdKBFelbjUkV2XH1Z5PjkQz/h2thcmP0xfO
         4OGPIZtt1ezE/GoDQDNvYaTnBsBmwNfeakSEvmPgvsJAn5T12/dDnNDfH0uzlE5HIY2Y
         WygHoRXkWUP3qYRHXn/FAOslYiPObvwTFqOtIs65KQRI+VJoqGSBBhieUrW9w6LhUEbr
         pj8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189426; x=1797794226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeRRdKQkXrAfNbMal9HvF/HfWqVpK8yomvuYlBWMEAk=;
        b=j2TZPT1PgY+ad81ogPMkT0Eb5/I5By/f4Ibx3wXwiVUE95UXNHeMahTtZfFRzTm2JV
         t5P0AVM7cqZ2MyI/poAZ1ytYVFYdKcgRuVmiClW/003174S3saXBFsj22HF/B0ZIHifZ
         xjfpIvXNfWs/R/F/ZbUa/MhIlPFt4Xe0rQp0xn75hg1McfE2WY+VdRfQQYgkpMLjepF7
         V3Jp64FvrDcHK582Ho3rG1kxP47b3onLOligwkdCMwcUdNcg4So4w6MiWMPdSt0Uyz1V
         ERK30ddTn1a1kVRZxs9aOV1sYxll/95ygb2mznDw/rEbIEuHmZatsJGwsn0tfan7acMv
         JMIw==
X-Gm-Message-State: AB4q+uEJxd9/2oNJOXOSXBoTGr6eH62mbABplE8BDG5Zji2yB2l2qgw3
	WaXDmAIYpnwK9DmLrBVkPlIcr2EPctlf1QK+IFMqdNwzr8lzW5u7EoTN
X-Gm-Gg: AZFdTZeILClzinaT9s6MgtANSgLo/ZhJ1ETMy/vdhENGwR1R1WkJqS1Zp9H8xw0P3Zc
	+P6ci14CoaNrndVzVNcF4DnWuTM4EpJ4u+cuItX1ahewOUT2y3Ttye+Hqdk8d3KoAJqr0QiR0G8
	CjEM1F5Qlm/yzBJ3z0/2Dq8aqJNGcz5TqS1NOVXTS3sJVROPaQKQeMNJ5Aer9S8J81wU9Nt2Pwm
	/eJ/IffM2WxJ9ZPKyjytxT6KFUYYM1EheKQry2LNvjIpXuXMxWIzNIZyfLsmEhzg3WoQ0hvP5rA
	nwThosueV17cEKUExt5nn97OXSIHQla2whnwMqX13CI06vqzuTNjphtA31ZMyg+WJFvO/6QwOny
	dlxL9w0WleOprOHsftYxmenAWxLSOHG4QRs3MLSCnDwLulTZg3ytzx+6ZR8KOMGGjFKA2+pw75x
	04mU05/IYE7O6mwytlgeW4vHNojpHyOBSC+Aj4T11XmBc8dRCqnCNfFXV6qoThKp8uN3B61Vk/J
	xfq7B2o4/NckCdxVdSA5GQJDINX9ZLVXCvFzhNM05oG2EDZ8GAml2Wn8deS0FnfKxTohpA5KxWT
	a/x7Y6Fsv7xMF/9Ga3JwpyAsImxS6TQhY55wnrd/pA==
X-Received: by 2002:a05:7301:4281:b0:389:9ecb:135c with SMTP id 5a478bee46e88-389f4550378mr7649307eec.0.1797189426348;
        Sun, 13 Dec 2026 11:17:06 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:05 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:44 +0530
Subject: [PATCH v3 3/9] dt-bindings: arm: omap: document missing AM33xx
 boards and SoMs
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
Message-Id: <20261214-ti-omap-dts-fix-v3-3-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=2268;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=gVmeb+HkgAakCJCksaynQNPhFlJbb9BuA5pJMNXn8Dg=;
 b=rEcNDGROStE7lI830p0stcIT+G72yT6oz118jHTHyzlRGjS45Hz+p24VZ1KiBvEjtWg5y07US
 it/IhEANsIbCtDZ+9j+9CweiTdA4ljIaQuG6irlY7GqvTvBFGeUDOjl
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several AM33xx devicetrees trigger dtbs_check warnings because their
compatibles are missing from omap.yaml.

Document the missing AM33xx compatibles (Bosch Guardian, Gumstix Pepper,
Moxa UC-2101, TCL SL50, BeagleBone Blue, AM335x EVM-SK, and VScom
OnRISC), and for boards based on the MYiR MYC-AM335X and Grinn ChiliSOM
modules.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index 80fb9c3a95df5..c97eb4953ed25 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -104,15 +104,22 @@ properties:
       - description: TI AM33 based platform
         items:
           - enum:
+              - bosch,am335x-guardian
               - compulab,cm-t335
               - eets,pdu001
+              - gumstix,am335x-pepper
+              - moxa,uc-2101
               - moxa,uc-8100-me-t
               - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
+              - tcl,am335x-sl50
               - ti,am335x-bone
+              - ti,am335x-bone-blue
               - ti,am335x-evm
+              - ti,am335x-evmsk
               - ti,am3359-icev2
+              - vscom,onrisc
           - const: ti,am33xx
 
       - description: Compulab board variants based on TI AM33
@@ -138,6 +145,20 @@ properties:
           - const: tq,tqma3359
           - const: ti,am33xx
 
+      - description: MYiR MYC-AM335X SoM based boards
+        items:
+          - enum:
+              - myir,myd-am335x
+          - const: myir,myc-am335x
+          - const: ti,am33xx
+
+      - description: Grinn ChiliSOM based boards
+        items:
+          - enum:
+              - grinn,am335x-chiliboard
+          - const: grinn,am335x-chilisom
+          - const: ti,am33xx
+
       - description: TI OMAP4430 SoC based platforms
         items:
           - enum:

-- 
2.56.1

