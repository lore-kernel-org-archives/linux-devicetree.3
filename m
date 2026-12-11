Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012848;
	b=dhKow2tIW+KKAMywYDdHbMg3fOLK53DFo+5zWEAmTDWlu2qXHOF5fTKk8/jaTbsQhi18
	 wThrZxMoNYsweqybAm8H+CkVFJx2sgdZksgy6ZxHPnq1OdjuKfYZGFXTgR7Ov5+9dASZP
	 fFVYurx1lZBZYD9L8DXcuxwVYZFluNz25miuylJJwnQKcnHKS1KyaNLyvyaWc1SzTqRa1
	 DfV7KOdz8GciMoA/pviqkBMIOyoDB76IdIwAhhO8AwYmqWiZekcKrXq+kswzOuIAuKP4j
	 wV6mjGtDFQuE926IbiU2h48oryV0+GKfEp8ecbFGB9YUaUd7UDSWBZvM16VMHmw/evA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=FiokDAhmX+ApPx7wI1tK3Q2IMQBWwk1pu1yq/GpZeXOlTy6kYzec9baJsL/i7Q0vuYb5
	 wEXSz2Cn4VqR4IQA80eeimjkQdN/9T5XAyuqB7p12o5PdMIO6fEUsxV98KFWvOZGgM0DU
	 XFKvfzjUuyi9ZyQ9mZVtstsLxzgtgwDsChpj6/qY2vNr2WondcOwcI4u1x4kvEbKpUx3q
	 WeTYDTRxs9twAUrKd2G1YJAwnUzoVX8uJiCtWO7J24V5TDwkpQSIPUGjvpvb8r6MEhNdd
	 zl/3yqe3pTZOdhXIi3MiqVrLeDu4es47RYuDVxDzWe0uA9kRocl/nBbWXLY3pNDGfgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqwbL2K0;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D774660A260A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 18:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D774660A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqwbL2K0
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-843cf077f10so1387084a34.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012847; x=1797617647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=AqwbL2K0Ucpg/WV/fORzuu7dioHMns8UVkEq6/o0R9y30rtz9xLf+jOGXSEVAEOtLG
         rwiVUC+IDZvgB39UpwtYBDzWZfSTv4vkVz5v8F8HpA9NFrdCSrY95U1/ebrvc8pwhm0m
         v3QgFPg/Mvm+oiaSQ+t84GHkVp+UjiMvhY34WH472Uy13+3Q1PyH/2bEb+QLjRDp3iWB
         JqQL8wCbW9t2EYbjwq1DT7US4oiym/B1X9fwdGDSwijZeQZEx8HS/fXACoCNsR+6mjbL
         +zzJ4UpldYJwhw45DtvEDwy1TbIO17Plk1uL8ROmlWZDGLwPf1JPX4TLtAwiBsS9DRjk
         zrZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012847; x=1797617647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=fGMrp+ylHl11bqVXdOZyNnJkdWBrsZwBAjmN3QlivP+R63caTZ5H3hAT6Y8kaddAQn
         emjvRJ2xW+1LqlnMJ79nH172AfFn0Rmbmv+ZXgvdTZmmCPrqSWvxSCjIWaZGPEwesRGb
         6LGl1aYyMnrOCBo6qxepDgi0RoW4d55uHjz30efCGAJPobByf5k/SElZHHNbscL7xZ5Q
         EDUNia28UibEpYjQyli/jAelqorjFTI0q5xV6TYjd0AcSYUlM+jl15F99b5MiKL2HAaB
         MEGyK7XiaJ+fbhniIEil4pv+0DmLRL0o+USgcqdyWB2OJgcugI+UbrbP8UDArzgeW3ef
         98Qg==
X-Forwarded-Encrypted: i=1; AL+hErE/huPplzOcPw7/i6FDia6ZkIs5Uu2jqAuCNMHo85/WaKK2xjS4soX5aZfVxuXtt8HSxlliL8VyB5/k@vger.kernel.org
X-Gm-Message-State: APuU4Z+DuIz6aovvjV9+jo+uIT1j3b0nKgcKuAa8tRB/M/nVOxfTusQL
	S26nxd+kzn1Lk3d8dpHzOxuGBbo85+WyYaN2J8x//8JVGkNMiPKt+yr8
X-Gm-Gg: AZFdTZdlbLLt2PY9DzlBJ8aTqdllqiAc1ZUUI5+RfTu8Tc6Hmwo4rQYG6k3Np0/bB0k
	m5CNSXjUGNxMEwgAAicI8mVonfmu6ypJsBI8jYt6rgwzLyL/jgO+6YpsQa7sxuTo5Ut5FJe3HJx
	Cb7CLIRVsvMvigxou0ENTRwZG3Ov1SOKYCck9n6Wa3EIHmuO8qihNGKMrj6xIlO9uzC+W6PC+05
	DfLttnQDikqtfEwabDGnSBqWDez9bWejf543pce8VLHKMe7bCG/aeKtsj53gDc54COwjxlponVs
	9GQonChuiI3QoSy08nEGSp3MUGebAJ7xURHc8r8fl8AYuyFN+PHBW6mHn4zHYQktFhlYRqITh3m
	getBsg2s6Gl1KyDwdmWrNP0H/aJw3W8dfAZV4xBP0o3sb6VwMEBYcnfn/UwqMp0aN5N8CutHNhS
	u1Gm9Pk21c4gGKppeeZUbwJd5U4G2SmPC7s11Qr7D5Q53+tjp9ohEozgEJatxjvrYU0iCmeDpOe
	m0la9Wg0lOz+jD5FI+RxjdUNHDizgy5LVCTe+pKW+ysAOYklexMf045nW7uSseueOtXixX7R0FQ
	QHxVeq9l9cw+r4bc49VBVM4FWpDacoz1ugQby1OwkZjtfNGqvTN8dL6+huLQQSin7ewhCOCD5le
	5lADiYoBfH5LYVgKl1wTkmChbhuUEAw1sSIvlkY3DJzbMH2qqLaAzPinn1nNtXZ7Bes8lgrRIjr
	dDGfluBZbgyK0gK+R48cTa5XhEMxYuBRch6kQVRX7/wiRPkmvBPjJ3CTyDD/UUx6ya36lSTV6mE
	oc=
X-Received: by 2002:a05:6830:3813:b0:863:6af3:7c32 with SMTP id 46e09a7af769-8645bfa8667mr3877034a34.29.1797012846779;
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:58 -0700
Subject: [PATCH v12 07/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-7-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

