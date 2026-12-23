Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018313;
	b=CdkZRMEa3Mm+G2z2H1GWF39zlemoaxTQ1C7k7rZMBzrITe4CuOdngsDk8KFdqgrfkvvT
	 V84ejz+ruILqbrW6pM+S4iUHynl+HVGYNsg1VvdiBEvVdRuefV5D6cSB3nn4L5PPnEoyZ
	 +k0A5Q0XvdOHtMH1Taojb+vqGN2+Mw4KnvkXPYSsWUv3mn+48dNCGfnR2FqLpBGwyfMZ7
	 REL7qkX47wP8djs2AqxRIvC7lmPmMeuOkZL5RGcgmk84VYBmPskprpTk5w1A3fbEmgnsT
	 8bZgq3E0KxWLQ1HINAaFGMEeINBjoSZMsblCqz1sE0f2x4VZJLaQvDvtyXzmQHWTAEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Encoding:Message-ID:Date:MIME-Version:User-Agent:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding;
	bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
	b=S9yxJ6ukFhJp9qlWJYiPUsuuUyHlzqIwx4Sb0CKE1pGqLlQh43GWeY0UaX9g97uSBdv1
	 MJWBkkXmlYOEPNv75FXRuWsBGvyWu0GvNYj+piOOw04IEVs3wmgsEKneEICqxQUG7NhtH
	 VmmYTa2Lcn1NbpZRvng9va1yCPrsgnMYYsRPsIx4jSkvLxzee6rzDGQtinmjTFFSbXJii
	 mgHOUDhdFzskAqYPg4PYVpNN8oA4LdUte47MiZ9cq4lAc/cr7ChB0zkC9Q1WnN3tHvu4b
	 BLFJ7lNTKOmuJKTPxtQ90rr+zhT+pO4AVJi3LEunjuCls7gQUBsK3pxWOFHqmga+N9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If0thVIe;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27828606A687
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 09:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27828606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If0thVIe
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so993890f8f.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 01:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018311; x=1798623111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=If0thVIe/xHGlZSe0c3KdA9QABRmKDjN82qP2ylcZGAzZ608JRMP4fvkANWpStyyC/
         qkBkXJTvpzz0GTz0ZqG1oLz91hdtaf31nOyAOFpfcVFHrocyVLDbd46C1KvLUf7tdofT
         ptG1Cfa3QbNOEKAQ+IaZNoDfpNOtwPKGy9fGdG5PS4JwPsvkXQ7GcC/yO6TqePDUicD9
         H2akMjVI8WGU5piCFV+UAARXP0rnPRmoplcD+oTkA4tt74Yat+hJZaMO3x1jm+BN7CuF
         ApT2yDOCe6dlT7QJxUQVOTN6GVb3NZ6hWEbKPKFgfzUbMM3J/sPNojDBRP0f0h/2vcJH
         6JuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018311; x=1798623111;
        h=content-transfer-encoding:content-type:references:in-reply-to
         :subject:cc:to:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=WiJEikn+9kBjYNheC76nIMZxDtvi1NSKGlOq0DOvNcLXuooyZkDwpdJdWoQxKGp7no
         LJopIqIuIG/JCzfnf5PnATZCGdPxjQm5YfxKlzBpXfioI8fxiTWBPP+ZM0Tw1Rab/n3R
         J+t593BrfTW5ViEExio5iyZ38QaouWJxrBQhLFjVxfrv3YqntULz6ZIZK93cVRqC3e4n
         qq2ZGtMM8vylkBf+KDbBQ0/7QpKGQGcb1oyQoMgTluNxeOH2LjClu4nX66MnMzqhavvP
         k5DVi6vFY+Iy8w4hAhsPkC2VqhVI8bqfWe11hfAGuKcRx93E83jSFWAkNaa4McfVvRFy
         vVmQ==
X-Forwarded-Encrypted: i=1; AL+hErHj2vAsG63zRHuFYbX0UL/9cjJPm28zvePn8cZO67ZwNlXbhR8Q49/e5xzabm3uQHoQwsSE7DsjPE0k@vger.kernel.org
X-Gm-Message-State: AB4q+uE0SZRBLexXvl8fn7ZrmkCV2sFRp5ANPfGbqjOU63+NS7NnqiVl
	SFrS89mzH1Zt4tvwr4pl38tjp9Q8tl7b6qIvrGZGbdKbfKanyvxzUJrU
X-Gm-Gg: AZFdTZevBlmYe+27rma+nPhAlB4mM3e7DxB9deXSxYlvjNZe9Rgtr2Fbw8oC7N+lyzf
	MkH8zJJgxSgGxP9iFJXuUrORpf7yBDeA9mMvLZ0ObfN6S6JliYyKvDK82PtIX1gcEnqGctQ8fyz
	+7NgA67NQtOopWeUe4qPQxzskTk6ZOrv3MmMoI1m7WQ+zOZJzz9LPiHOzvin0LRzJ99vSS/LFPx
	R46RyLYjyiaIzKaNHDjindJ25TNPq1K6VkS+/vZPm+3hY4onPqg5KJGwYJkcx4Ih/et6ANTDhG2
	NNopADpoedcBqTPw4dALj0vxxaRrrEUE9k1t3Pwm9mOdkVdkEcMoYocWxjKdNN0CxNUWbU6hGz2
	zEoBk+brtUGCaJ0XWX5nJA6tVySFrPsP4lq7kwDcxEVoKPZxwVD2YySUxHayKPUfczHXKUVK8mo
	e8uwR+PV/t6fCtMJ/IaYXFJqsyveODiqzSGS+ds035CjacNO/IsK3sviuJe2a04K3pVYfUAHVdx
	cC5ov4VR5T51F5Mke4eIFZo8ek5lc9Kcy40RK4mts3TU0W0Jh37kbGfOwxT2uVwviJAp+WAKsgi
	6vQr8AbB1OSYUnsJ5yN7QqfDsJ7mdFh7AEcL5bIgh33EDlW6XCmdCY0qGakZYM81LDmMkUvVjph
	zj3Zcikr/Q+V8LbvkBYI1mkaXIJopmHomlttCffOXMjMQq3OhxTEXL/vI4X3Edf0o19oFduBlGO
	eYzG8qleR5KeqEnkZGfQIbCuqLq8+Cb4Qqb5r2EPP3R2qsq21RX05PlHi7faBQJMGFzRPUed3Hd
	PhI0JW3SnuFN96Sk23K
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr80846425e9.11.1798018311385;
        Wed, 23 Dec 2026 01:31:51 -0800 (PST)
Received: from ?IPV6:2a0c:5a82:c806:b800:c90e:9aeb:21de:585b? ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm349330115e9.5.2026.12.23.01.31.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:31:51 -0800 (PST)
X-Encoding: 8bit
Message-ID: <179801817593.382350.4520028262865133606@gmail.com>
Date: Wed, 23 Dec 2026 10:29:35 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
In-Reply-To: <179801817593.382350.17491054554636592651@gmail.com>
References: <179801817593.382350.17491054554636592651@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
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


