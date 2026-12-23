Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012766;
	b=ZFHWyaG49U0A6vF3wWEyzM2Ccv10thttnV/fWxAy63s+/hrhbi91GlcuRzOWxP53fYJ0
	 bzTRTwEuuzYTrIg1Gj98Im8utD6kW44Drj64jODEhBpe2Q1Urt4FHeA3saNJegNbFoMT3
	 XVkufNnRMf2u3rOeYa+dNC8hA2PA/5sLAop7xrMtPavTjHCSQcfSVsXBCI3oTT8ob1fhp
	 nJ++euT56O1kYkFiSwAU/JuBQ2egTL1Aua/p6ZavtbRrv8/IpZ0J/vQwLfKd8yAjf+HnD
	 bnJn+j8MOvUenyOkfuSG1LwmuutQLr//UXFTZbrkEWFiQVOLBbSPtaoMJjhMs0KJ2GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
	b=DynMEbdUk7SABTxXEOIGQGSVVZfqX/c8Nlsb9GRzHrLp83STctRqpLK9He6zzcjjfOnx
	 rsGR6gw+y5ryzmg7hW5/xTEwLAtzOetJcqcEvAUHKjR4FSW9V3GeJo+1YzSnR2UAm8lfA
	 iBS2pTp5v6VvzAtV4JV9hrZr9DAA2PWgYxTaxEg0LrZvy8IgFMjvxoxjH1/6mAJUVmGps
	 tVb5+qPS0p46xPUDkMU23uM6L6Pcn1WU6EIG/jH/d2SoesnTFnt8jYfCT7+DDmoRDuHOG
	 wF/FGD87f9u85p4cKPfolN0nTE1cXS1nq9EkQbnm63eES+5vF4g71YK51HOa4Oiu0kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0f+oBR0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67773606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 07:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67773606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0f+oBR0
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2637695a12.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 23:59:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012765; cv=none;
        d=google.com; s=arc-20260327;
        b=F5+ZR7cJV99BmqBcVDQ3Y8lVjnYMDfg9oEAVsB9qStkurBwYnzHVK8Ua18OiiGtuoB
         Lv4w/pCJVsRWo9OoVSDoBrUyooOyZOuHUZRMWh2Fp56xau/sgznFg9XU5IkECQh5tzJc
         mkuCeYp92t5kSh9fFs+9lMN4KV9Q8GIMdFFiFt5VaH3AUVabOesbRP3R2eIGLevxDns7
         HlSZppx/eIjYG2tTQG3qF9BysRGG/UUnqfkeTMe1xooR8eJ56CVV/vhg1hLaXqmtA7QS
         EFDqLfC9KuqLHgm0srQR8F9/ZhMrljmHwkj49OosqWYWK6N+dGCTb90vMPLuzJHEZZMu
         uxag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        fh=NrALDG8mUb+8BLLMz+a4+buSToQ3D9uSYJbLsc3HhPo=;
        b=sHBvraOvlR6EoZjb4os7VyCSwMA5ktlR/Fc+fpZmdFMdN2WYKeFswt6drNiq1Zi6e3
         +Mr8fZoDERZs0fJnOwEPlPReXTmgzVl66bIy27olcd+yfilKyDyGqiKTaHnd07j4JRqW
         RtfbjlO3R7Jzuf5Iui80f/o6iwrzws/jyyV2dZ79A9xA3NVwdPxvRTqKh0DcOHjbWp6x
         nrYJ64ohVGJmUU5G5GBBWZ8BTPVQX1UntKR1XYKMv41f1+YHckNPoxVCJxBa6t5a/D44
         Q6Z5L4iK7XClxGCTF8bN+9KU+9q5PoGel1G/sCURp4OfI1lEzaWyRawGUwkcE+K5/0bH
         Q7Iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012765; x=1798617565; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=J0f+oBR0LoiUMQf6sQTtC4sGh2U7fPx2PdzmRRaVXbK/sKtYvxOGFDydIKkW+x/LVZ
         pFjK1kkGbaTl7ca/pCIK1gRkhssYAlqa1YOEt633R9HXAD7pNuGEAjFyw0tquzKsbq/1
         T+Wyq0FF2bOC8sgvcZbIAbGnQL2aHPMBtO9Wb330N/ZO6DW+QZGjPoVNi/BcbCOuN/bp
         GPtqwWTdh8qSulZQX7ygwlIWGhQECM7JqaKEwrviL11ARr7lvjZ7wPkuCwKFGg81qEhe
         GL2sAFyT4AHF+URIojaESKoqtqJiwPgj5zYJCC4sPgvA3z8ioxfz9WuFu/ZTaRP+l21m
         ps9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012765; x=1798617565;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=h9dAOoS6PEfwnc7Tyhqbvlmj/ZSDTZHt3/rkjDhTWUq7M2IQHhlZqC5/bfVZynrioc
         RzVi1uUDaVnrF750V1FfsxFAtwQLTnxf9DtA7C8PYm3MBezSV1ipSCN8Q64y/o37UnXV
         Lpz4/5jey4NkCodUuCedl9FTpE1IObbFX2IfxoS3CU9LgTVgYnGCjHNxdJO7GQIxpED4
         zoOM9fqUEWKt7Sx4P5O+JDwv9tbQLtWNnvVyX8RqXzyP7fKrHabj4ppCGnT6sUySCQIt
         9Up+sNStDtPeXwwpTL3cyV9iEcLns5Gxgut8BrnLYsLLgO68/an2vaPP/Rye/YCh48Ra
         4vGQ==
X-Forwarded-Encrypted: i=1; AL+hErHcn9QAJhXR0VTGR+TT6m+hgz0FaE7N9c73K3Q/z/l4m74JdvBVM+xhG2VaS5zw+4vLMtJvdTXWU75/@vger.kernel.org
X-Gm-Message-State: AB4q+uFVyHZzR7EYnNaeHElCKalB6FRxbdxJSjNOL6P9cVAabH0vkqxM
	YcGSiyEJx+5QvmqeGdDXYJ7yxPMc4+VrfnXBwu0qrRznpquX5hvmaQWzCWOCHTNyegcx4+XvArJ
	ltoPIaYj2HQnwG5YcYrqULWOnCeKwdVU=
X-Gm-Gg: AZFdTZfm+NmIk6EhQRl6y6EJWs/jUev1rtqfqK49ykHTabAO4OMV/9gSfoHJzNSiUqo
	IznAQZ7W0mvKMrHdGTB0W1V0+jEsnp0xVrtntGG82rOqhQdhsrnL4ahzMtNwaeIWsxr/9ObopcY
	7DVU94/I8uXyzJ/OpYMeIyH5BjkeO9cgSrIPEP54e1prMKGOc8V4yho0W60YblOWOYOE3v25qqc
	w6D+T+3oAIFiXh/l7KAXz5jGHwUF3eZMVFPqoVuNgie0Iwtgkrsa4qSbTPr+bx0/csYki87OGON
	Ug26bL3qjdnIEDE/xZocbxJZrnpOeGGy3Rk0Qv2fe7Y+fjfGBsezTiyQiZpBNB4fwhMYdBo4LBF
	qq9ETiRThJh6nAY+u1Fe+uomyS43hYiHEjljA7Z5IeTvwtMo3XEl0dzReKo6Gq+k9Z/N2+MOvLs
	t8OntNo6qgBxXqJ4P6q38bZQwW/NWwB4zGF+M9AoY5wYz8WzW3u/au0YhbRTtHpm89gf2zhJGH3
	ckee2ly9mvn7gwhKb9m3uJJoDWn/q1ADNuwAZ7cTGtpVy4lmHe8EOdobFGrAUVXp5+vCYi3MLc3
	qVJyZQ==
X-Received: by 2002:a17:906:9c93:b0:c51:34ae:dd7 with SMTP id
 a640c23a62f3a-c59e12c0d32mr401373066b.17.1798012764801; Tue, 22 Dec 2026
 23:59:24 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:59:23 +0900
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
References: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:59:23 +0900
X-Gm-Features: Aa3M54rop9fwlkYiw2uarICdM1sozkjB0anuRTGFdDXbocYXnqPCgwgXDqkWbeo
Message-ID: <CAKtGcbmKm4DYM48uySXtKws_LEYzSQsgRoDYZ6VGrCj6aBff+g@mail.gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c..6e17c48 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - oneplus,salami-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink
-- 
2.56.1
