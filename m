Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854072;
	b=3JnyxHhP0rFiofGQ1wuV59szGtLQJm17ozm9NyhLrt26DnKcpCxaZtK0GGpjPb1qw6IM
	 ZL2sRaUXVyB3wmOVVA1hxoFmG/BAOpIml8g2TMkxOkGU+cs3odrqS6ywRXi7rofwak/KT
	 IkgG9g7i6ZRy4CZ+pdErBdaVajiNpoixIP7YgBO//nYmNyQ7O+7sbQ+hkRvuQ//bCSHWl
	 ZANPIpj/KgqldeqFhyX9a4+Eoe9bNys7Qbx5ZeK3NvS0EhJ0dpUjHq9f30+hMIq2m9scQ
	 e/jkKMFMKpsR24ceGcjemHXOs8oixL35mpt/ARpaicinbI5oFDPM4PGHo+54am6KYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
	b=AMcSVPMNaJGmlThrhTVeerELe+0h7vHOaiAc5t0Fwqi7ihnjORohjTjbvtMV0RE+Ya7S
	 5DYRwcI0M2vs9U13vgOBPE6NTOGqlRt39d10FLGqrnxE06XgTCrPo9mEQwMXmHRsxEaCH
	 kdSc9x2+25Q20abyndGBy2v8ZOouJkDauaUeSpfXBhpa1qP3P0HtaV+S8w5LExMaybT5j
	 xfZDA+e90PvDASXOi5dc5VIjWPVniv94o5t0ZTCcOYPbSA1HbAakuqaaBfTmsDvIjU+0H
	 0OcF3fcZ8OvHIveFgdtwsX/Oo+nN2jN+KCbg3PXu9udl0PTwc5JGuhz19TEDwMqGxgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OH0/pTqV";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E4F606A32E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E4F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OH0/pTqV
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55435ba668so226754466b.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854070; x=1797458870; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
        b=OH0/pTqV9vLq23GRHvQoS/kBauwiGtaXWVDlJ735CqmVF+TLlatGYOk5sPvzgFRm3N
         udBJT5FRJ/I9YsNaEtD9SBFbEoIM3sr7W5lQ8KMSk/0r/LRQlDyLmsH+xhCivSxcf3oX
         RIK9sKggdDRGQRYef9NG2axfTwhleLBu4t6BDtbHG/AZGgrqXfVldwBBkdwjMbE35dun
         Ak78UGoR8zHgioFFZk1RY1nnzY6ewABlBeFLnMPiiSS4seYosn/Mww5GutHW0B2TZrcP
         F6H+kpzdBmT05VbrzSXsCHZjP28/QwjbNquZqPJ2fWpuHrVjiK1Df3X1O3hRh6hgy5pu
         IirA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854070; x=1797458870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
        b=bfO+aUO7M6vVx7MIymtgj3yftcGi00wviEfY/B7kLMDIUeO2GwP9xFDY2f9qRpWpoh
         79/RuKAOZ9x3nGG/6a/PVqGZ1Uk14CjYnEsShkIgo/2+JXMwUr6I4xVFHi6NpmDI7bbY
         6PnY5XOkml7ecrieE3vSvUHvolQ1z3THb0PRAA/Rdo1S9jTZFx0edoUXxlzXhp9qnIMm
         GUqEmLRHdkGcr8UsmPCKJquSny0MY6cVOrmCT+57bMiprye2TdlhTylitfipRE5JB7Zb
         FaMVz7azEj51/pHvkPfnw4KyMXbm2vd2QEVz67nIPpl++KaO3WQs3cNPW1LI8vjuqe0y
         9KXQ==
X-Forwarded-Encrypted: i=1; AL+hErGKCbBbjLsXwld+5jjet+cPdrXOE+jWLcvGJHh51O8GdpezT+xpWEY3+Es+z2jmerpgubnWblrE1naK@vger.kernel.org
X-Gm-Message-State: AB4q+uHD1Kd792UCi86ABIsW8mRVxlqfyeL1JVZBqJJyCf+VRDn8swWZ
	YfV3cBL69GCLWYHRZ75Ck8MrvB4Sf+wLtp2WweHqCAyaNC0YSB4cpPHs
X-Gm-Gg: AZFdTZe0CKE9XjMoqvXR7Cbm6+RDwrnROoMP7kjZdOVkzZ5/GGBucvOn2GSSKck62Lu
	nABhDrJuike8D+EBWAxP6vvq2r7/erszJmnEvmAdUtBRH5yH8+7UFKMZwxVoqehpgh1ATwTXSC1
	ZLi9arpgrp04qlP/OpAJt1JelasuPTVBZAU8dsvNpwravqAvTS6wLJgeSmBcAsUi46Xe+YgQbnw
	1WFZ+nKhD/ufBbwaf5kNlp+WTvlk5zJaX94yweX9VFcfXIakQYDu8ghpJcUgBkNkclfM3SYVtWJ
	Be66wepbqpFAYdHl0gv17wBWHA+PcvxcFE1f06/C+Y8Rh+v88nGyXYVQx3EeaPXFIyVT++y1w3C
	Cz6F8kpAV84Hz85YKwZLKH6VLkW6X6y7oBxpf9daX8hx0OdrJmKz2+xNlKURXBZmQ+Q909sDxfs
	0SEw52s48aHH5Tsdy34cihm1KZuBu4KHrCaekDlkFFwmtl3uplWmg++SXaZfQjYcejAznAGtr0l
	EYI7d/rOBTRzPcJiGONOcrXs2MeG+gqz4gJnCOwiCUJSzV7hevllk9V8xrSzB932FZ+FIEoQ5df
	pc6l47sttrjtBJ5/rSPfL9lK8wr1D5SWSBqu4MTPV/XEpkZDaL9SgutxY6WKfCrf
X-Received: by 2002:a17:907:d504:b0:c46:ca2b:84bd with SMTP id a640c23a62f3a-c55965bfa8fmr294550566b.30.1796854070364;
        Wed, 09 Dec 2026 14:07:50 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:50 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:40 +0200
Subject: [PATCH v3 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-5-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Document the SC7180 CDSP Peripheral Authentication Service which is
fully compatible with the one found in SM6350.

Along with that, allow the compatibles to only contain SM6350 CDSP (or
ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
as well.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 .../bindings/remoteproc/qcom,sm6350-pas.yaml          | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
index 42e02c64347a..63d55274006b 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
@@ -15,10 +15,14 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,sm6350-adsp-pas
-      - qcom,sm6350-cdsp-pas
-      - qcom,sm6350-mpss-pas
+    oneOf:
+      - enum:
+          - qcom,sm6350-adsp-pas
+          - qcom,sm6350-cdsp-pas
+          - qcom,sm6350-mpss-pas
+      - items:
+          - const: qcom,sc7180-cdsp-pas
+          - const: qcom,sm6350-cdsp-pas
 
   reg:
     maxItems: 1
@@ -83,9 +87,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-adsp-pas
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-adsp-pas
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         interrupts:

-- 
2.56.1

