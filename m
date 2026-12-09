Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851004;
	b=QrCmS9yenkWd5qiuI2X/mj9jPqe0TSS31SChpdB3oPxAz2dAl9EIbv0pD6++cjEfpMcp
	 IR6AH0S/uYB1k7Qp4JclXxqFCM001prwlEjSTV2x2+6gsKVoUh7dxDhqRtXJxuvGA1reJ
	 1o0veWLO8owrKEbF02Ke2H+7Xs1kMOj6IBIW2LH6EmdkeJZBN2xuKr7TkPyPxZ5ms05e1
	 gPmBJq06YtxQCpAyqv0be7fQTUQpvFMSlcjfdEFAi94CUcBpA1191vlIFQkwqfiFTocYd
	 6h7IrKZSI6Ul2A7R7EqSAies7jvW/w/2xzOiyLt7X3u2LTKcTvziO3pjm+ZyfZgp2Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=9ll0AW8qmwsp9OMUJHNiT//ahA6shUqOj/1fYY6p39Q=;
	b=pLc4yHFPeVo/PPdy5vuwBgJcI0jhV3QI06SUWpkgxVj+7rIsYQ42jQiLaQ6idCTz1MQV
	 nhTjKQzBFCa2CwIroiVUtKa58LETvdS4FWyDVE03zmTqUkXdoGN0OEhCx6kCBpLesK4ID
	 P2Gj83LzoUyHqz1GUeqK2+ZHFKRukJnVU0Kuoomw33L6lX+C09FAudzl1LOgdgXqVvIpi
	 ZByF2D9851gFTsEQKQ2WeKX8fLvVDVxQ7ng6rsrQD488vmo4EBzR6xPvnWi8LIqY0i4Nl
	 QZbEtUx1q6xGwxScFBQreS19+6RXV2BnecfRmeBHj47jMErmzEGmO5wq1HR4pyr8izw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weNtinOc;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6408606A32E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 21:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6408606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weNtinOc
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-384d59d1ee1so161456eec.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 13:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851003; x=1797455803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ll0AW8qmwsp9OMUJHNiT//ahA6shUqOj/1fYY6p39Q=;
        b=weNtinOcMDkOABX2bUP4dxRO2ZWlCm9MKp6/gHD6qqXFH0wPewnty7tVA0pPQmG1E9
         GrKqTcyMi1iB03HTFlE51leodiZ/xm4pbGkxtXi7kX2sSalR0ftP7gbEI2r/mvZco2vL
         c3ju2pm+1Jiskt0ZjWdyIGL8hus63mqIpDGsi5+s6PjBKx6LL7uXuEj4xU3rhZTSMe+G
         KGHucF0CuNC8zchORDIgcvp9+l2W+S6pzhXD+xUCnu0WtoEu2z2kHn8a5rleHxl7LtLw
         wRXJLwtZoynwMWp0dF9HOc8mxykVog1XyJLc0kFB7jdLVWuwMezjaxHbnrKiPMuF6BVD
         Z4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851003; x=1797455803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ll0AW8qmwsp9OMUJHNiT//ahA6shUqOj/1fYY6p39Q=;
        b=bj0kDJUgDJyK+aqpcmDdJPhsCNFxX1cY2RIJMsl5aSGrmKzuD5kj6W2yTD5hHh1NlZ
         95oo1j0Qxtoao0uU+iNJrRngL+Avfl7Gg1Dy6+dRF3cBYmuQCJUTmvuZ3T3WSrz8bgAR
         7HnZgvpLk2jlnCUFLuUtLOwiXWL0M14rzF16v2OCznQWwsm91eXb66guxt1SWPrdTfnx
         XII1hSucBdrCLMFMOI7dR9hqrXcJXq94j0fmVYKT4TFY+7lZjalr5jQpDUD6XS7xyOwG
         EgdyjUoL51K2o90cQBiYOe0N8/NeE2OO5JjH3hxYbNr59qnCWbTQPzA1+ezZSC2Gtpl/
         lheA==
X-Gm-Message-State: APuU4Z91NMjzctdU5WSFNYmXLGQDMxSlPXZMs5OhJTdg6IM9hyntvCzG
	CQGwsDpOAZSxyub9SwsBIYTXwSD0MnrPeEbn7UKVL9Ms7M5qMIZVHDeRcoUQTw==
X-Gm-Gg: AZFdTZcsTJ3vcZmm+Su5VLccrVm83+OpRqxpW7at+ggtKiDmFiajWMJVyFezL7dfuUL
	zYGAJJPxXp3ISspGIwMUAckHzkPPhssCDzI6Ew7Lt3bL/cNSd0EK2KbYNkYSalw1/gIEJhk5pjf
	jXsEDrsro1u20Mg9/Sn7mNtm69WzF/DUH+Q3rzZdx6A47v19Li7Ko08V6ebewRSLhu5DIqaJuSn
	EOT1n9/2oFRUBSascMQXdCoS6CkANRpkU/BJb/zAmADqFq3zF0UOrJwcZ8iMb1C4P82CR4ktr1G
	cAI3E6zSB9J7Zypz6KCwYcyIaB9sXmD1WUQRR0PWpzIIFD/UT+irSg6oN5RB5EBtMpo8b2+oMNA
	5LHFOYUcLbN5LFMlZdGgW+qYnPV/ovsY4hwrKwAhC8uqxvPNXhwSk4LUWmDz6molZWBxKBfJq15
	b1idte3Y1d3xAXHqMy2yS8OEUIQw3gE6hkZDRpVQzn39D5fKQr9G9LI5c95WrAmvDMtlNi0IE8W
	PVDhdWq3wgUC0a7OoQemHHNpd5acWI/7JHI8Koz9BTusp/oE4rC7ZA6uoRFL2w1lr4ASmnYWNGM
	2a6y3YDMEwcvkUDB15f//t9H//HDaaR19QLkMzRT8g==
X-Received: by 2002:a05:7022:b1dc:20b0:1b5:b37f:4934 with SMTP id a92af1059eb24-1b5fe6581f7mr4729137c88.0.1796851002262;
        Wed, 09 Dec 2026 13:16:42 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:41 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:10 +0530
Subject: [PATCH v2 3/8] dt-bindings: arm: omap: document missing AM33xx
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
Message-Id: <20261210-ti-omap-dts-fix-v2-3-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=2195;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=3ruLWFkSkCILflg+fD02Mr3r+n03eUUGiZ/z5I3kmG0=;
 b=OVp5BWcoklklxzjIzGZ8NQSgvWA3xHEB05KBERTQW4+NvjFXnVWTQw+w3tDtMU2SaRQDvxXOm
 wEaSoYMYtS7Dk0DHM1sYVhwN8tKq7A2brXqwTNoPaTeGvVT0tC7KrST
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several AM33xx devicetrees trigger dtbs_check warnings because their
compatibles are missing from omap.yaml.

Document the missing AM33xx compatibles (Bosch Guardian, Gumstix Pepper,
Moxa UC-2101, TCL SL50, BeagleBone Blue, AM335x EVM-SK, and VScom
OnRISC), and for boards based on the MYiR MYC-AM335X and Grinn ChiliSOM
modules.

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

