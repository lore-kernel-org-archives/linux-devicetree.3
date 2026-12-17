Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499303;
	b=vsin7yjVrARASb7bHks9wPurfeGSF5wEizhfOOtyW8UptHT9fXy6PY1qjQC+ztxfXY5C
	 aBNx2OipslUw/c9giJhYI1sClkgpl3Rm7GsbaXmNalMr5d3lgzLvYXel5lWRENXZ9QUPU
	 IRllDLLNy638X83XAcqlX6foG2iiy4p87vjkVTTzw+TFNQARUy7hG8G1yZOUjlLwKIK3l
	 d9NM9+Rxbcp8CFCMDM/Bcm7t8G/D7JYDuX0RN4m1jpbwc2H+fTXvo7FSEgMlApWYN7pav
	 y/Dm4jAr1UR2PVhpFJNNQecN971cYQGGRqSpizfD4LSJNW+l7fAuf3Xb4SVO4juwf6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=p1zZDVd6YTRANVhDdV7ds7TH5mSOA5YdtDuLBJTOfog=;
	b=DXMNCFsMnz2VtoeA+IgRHR0uYjvgpVooQdYJuEM++B6wo+FhcjqlLErl4SDWQGxkZxQ4
	 lL3rR7j8nAFCQOQD8s1T3vTarxdtK0wSCJlpkeSxXl0VMHNHuDW/8xnyKuikCfNBZOq4q
	 jDUy/OMG1khCYgM8zo2QlTS5Fb5zNrU3UdAxKWCcLQI7olCzBO6DctFOfLPFUzW6kII4v
	 VoiLyi/YI8W2SM2XDTz6ZeDULE/LdOhee1QjvbCTMTRRB3zyfW/j/2kQaLiAlcCqBHzP7
	 M73jkYh9bQu7Nr/lUjZmVJowboNu0v10pURpS8ZFwFcZBHV/g5FrD8mxtVLtXJ/qF0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="TBLhJ/kS";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB855606A337
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB855606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TBLhJ/kS
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c566b9e2899so102097166b.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499301; x=1798104101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p1zZDVd6YTRANVhDdV7ds7TH5mSOA5YdtDuLBJTOfog=;
        b=TBLhJ/kS/fVFWkVL9EuGyULvq395D7QcQubtCS/PoIUbL4Yt45Lr6fGDsFbfG0xg6p
         GWtwP7LbaTjBcqIRMtnnCVUqbL2yL0FwomKKyHmpGxS+xrhqjSpm1RXpOs27a558VJEt
         z37vsPyIL9SUCF9fAMrLFXVOIKE4M4r2YmCxoqSCjlq+aAcCH4W2pCwflUMh735eJQ+U
         nj6E4qkBLyK4QT42sud7QEiNL7VKDFfwJI+xKJ6oylwb9H1AKxpd/QfI2p64K2br7F9f
         b7tAc4aTD7kPD1gsp9S8U2CmX2T0fth+kIaJ9PKGmIoLev6wmT73uUSDJSJJFuPpfPNS
         heFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499301; x=1798104101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1zZDVd6YTRANVhDdV7ds7TH5mSOA5YdtDuLBJTOfog=;
        b=UYowbg+ykkQM54ZyGlvdxqTvOWyGznXc+8GyUpF0zK8ngprknuzsiNg9MM0K1p8KvX
         xIBAMkTdZ+bwaqj4Ycg6gQnsKkCy5lsOSckqyStH7/jrkiI+lJUKhfkMgyLn1mGgh29s
         1U64jAZyML4w80xQk0yg9bdzjxgOyWUPoz37sbPehshL+oUxE+qpj1zaqrDP5NqtCR0M
         TYrL8tk0GL09DXhDLjGcsdYPJeszQWW6KbUI7SEHvqR+V/Zbcib6mPpCp9RW3V+UjnBH
         pjwEhu1BCghOH1v/pC2PQi2gexEQbX9442B7g6HmK2Qh47QQ19V17zCPAF7E+tvFL4Mm
         FdoA==
X-Forwarded-Encrypted: i=1; AL+hErFS3faV9viWvpzN2Fjy7cY7nzyxUjJhZUCTJryU5PTzOlV8BXxJJqJISO5r03jNrJ+q7K7k3v4Se5rg@vger.kernel.org
X-Gm-Message-State: AB4q+uHmNbAOGmW3jn14jiNYRgeWr5V5b05T+yYeTxqd5aC5FWLrOeKV
	1tDThnR2tznoe1CCn+ountGuBSHazRc45H0h5dSQ8ZyD+YZLi5GU+7r5/CYd7CQmGLc=
X-Gm-Gg: AZFdTZe8Alh1JcpHIRKGAY3V2vvbwYlgs+SWTsx5oDBlQo66ekRXfHLZ6AlnueuRSzi
	doMZ3J1fi57AWYM4Pky5N8qgdBWdxs803fZ05VD24bBqas3J6j0n4dR4DhVWwU+sCh+IydemVfz
	tYAzipJDp/oz8fCAKoBJGX038/5MIR/c4iZIVzlVKk2FeHq1mBX109zDbqOPfBAt91rohp/+mJM
	I9RVKTVP+gO4VO5Tm4EUF1YjyThjFcwDLZsg7V16mdTlmPdL7DkQxHMJsvhAuem9a7UJC+Tcn9M
	fH6Fx6ir54y5cIe926L+halt9rpKVlTwGnEwdVNvQwYPO+Ol+EnhUASUCTD1wz9OtUworpBUvqH
	pgUr3+sOY4m55oFznLF2Ih/0bPtpza5CYy4mqHHuOTEGJmJdrT3FdI8xiGdOQbgGW2/tClN7e/1
	UKeJJ++TZoCd9EamWO3wyyXN5KU1g7l49osxwCyXzaN+xv7bjMA7bMPrBigKYztGKoFWhopDC9n
	aDDpxEkAgqCsgHy7RKz4+PWHfoH6jd3aKKQ3/6VzxMdiXLqQ+v1Cxp6duygh6t4UTxpcVk+CRun
	2HYyA3RbYDtKkoLK8LpirTPa/rhXsWMdZAGn7CmmvGXyYnmIIgT5FO54G2MOB/2mhc0PayA=
X-Received: by 2002:a17:906:c102:b0:c55:6817:dd2f with SMTP id a640c23a62f3a-c56a359fa7dmr81898766b.17.1797499301308;
        Thu, 17 Dec 2026 01:21:41 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:30 +0100
Subject: [PATCH v2 06/15] ASoC: dt-bindings: qcom,lpass-tx-macro: restore
 the sc7280 clocks constraint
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-6-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1314;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=HtYtDg7TTIL2VicHu6/eMH0F1AuBMuY3yfH91FZFL/k=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6maMYxRFjlEryehrNrdwqV1sPcROiUuW6y17HSE
 5hf33MqJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmgAKCRB33NvayMhJ0Vh9D/
 4x+MOR3Jv9KjQvtJkoRTkQfCcZN2f04K5z/JS742SBwydRbjMCkI4iyqoMr90hJOX/aLzL4vTvl9Sp
 LDwOnPsSltKkDJ3j2eSu3C33qXZFvm5Q8y+b8esHQO49g329U9AaCbdwuzY6c1k+rfc90dZ/TRq5Y2
 4hjS5sD16MYC0g/9ead55FRnySjr6Pmnyag2n/OaAiddLbex/b0wzlWbrs8o1n5y+IKCfhsLzC6K9b
 iP0x3gf458IiYrZdjdFw6Mun8+k46tH12yKMMhhP5+l6ZSc1lJLBY+tHd+lc4QHw9feQ4bPY7nn4gB
 X9FMyx0CZ3CGCLIqClFXdRNtNLlJynYHuVMihBGT3DSpNaIv5rT/oKry45/nL7D5U2epRv1ABxTDcU
 G8gPfJHF5Z4OBTYywcs6d0kXEI/9RWsf0t5scU7Smscnasj+Mo9W8GpCDorHIPfoaAROg8NkkLnTHm
 yRPI3rfD6kgeVI84zau2ZpgsyLioGSzcYrnpInOosI6sSC4yEPLaUogvkWXPn61dy39+WCnYxJTU87
 3KHm1DWOrCaTN7k6oEZU/xCngYBldgNnSkTKEySd287I+8FbXEyQGp/uOpS0IqxHCLi7uQjmVBMvq8
 ZAZpcd/oBwuKfDwfpeZ3EggzSiCouQS11yQzpvFky4W8FT4RVxFWRS4RZ30g==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The top-level clocks minItems was lowered to 2 for the ADSP bypass
platforms, but the qcom,sc7280-lpass-tx-macro branch has no clocks
constraint and inherits the relaxed top-level one, while it requires at
least the mclk, npl and fsgen clocks.

Restore the previous 3 to 5 clocks constraint for sc7280.

Fixes: b0f98a56506f ("ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not used")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250176@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 666741e5869e..f399173f4164 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -83,6 +83,9 @@ allOf:
             - qcom,sc7280-lpass-tx-macro
     then:
       properties:
+        clocks:
+          minItems: 3
+          maxItems: 5
         clock-names:
           oneOf:
             - items:   # for ADSP based platforms

-- 
2.34.1

