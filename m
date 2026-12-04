Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399607;
	b=Hj7DNlQqHnRWeCt+il2kbqgZVbKuJYwidhFGOcfj9PkmC0Xq/PS7e18WIR66663tcDch
	 ukQG1DL08lz/K0PjCPBxdGEeqA8okpGDaN4sIuf2DvQD/XlZeCvvgVokumHj9q657LKga
	 NrBFfA01z68wnOmyjlizgcdfhvBjza1X+LvmMhgz7sKrN5NZrKy57XCBf6jaq1YpXMz6o
	 5Hy2QtB2PA0iHcu+w+8X+Lfrf8jS354dJ7A8evCTBecToPsRAT5H7tH7lc9xeht8DkVFA
	 Tjw2YsqTtCRnc5pvVVEwftKF9/PwCQjif5GVGrMIOS6qf1FBSIozG2f/cov8pCcD++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dT5O1aTP7y+UEk5Txhdx2U0R/E/+SkNIQi3fwJ0KY4U=;
	b=HIZOcENEizNAtut20W9GN9Mk6IwbtFvKJuXtSF/r1kVG2wS997RG17vlxKco0vPQoo9b
	 Xsn178Jnxf5ssQCrGfD0U3eFDc0ZaV98LAPPYbQ1ALcJpO+PZbYu+KKRkJ67ruT0k3Hje
	 eVwvc39/ts8TIDrc+Y1KaW7pN3S12jWmUXUkXd+MV0LTq1diRULkSsTgqFXspad1S88ts
	 T3++czylwcWFjpyqs3JPU3Cwoc9KEe8WW5zxZCr83IQ539jImPjDftcS7zQAH43IonP+5
	 2rKrrQB1cdZiZ8y0Vswq+4D5J9fSAcBqqATx/eVhVpTDNuSC93MDa6Uof28jLJdMf9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qbSwhqMp;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A04606A339
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A04606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qbSwhqMp
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so667635f8f.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399605; x=1797004405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dT5O1aTP7y+UEk5Txhdx2U0R/E/+SkNIQi3fwJ0KY4U=;
        b=qbSwhqMpf0c2JbSmI2s2j2DblOF9FlPqsm3T6ZJC7/QIE7zFd6C4nhUpdvEOxD2OCM
         zvd7ZR+DsDmh9zVpmiSYXq76nuOxVME2FoNt9zo5YA0Xd7ihWS/Ztwjooz2GjFp9KyNW
         uuu36kaFbmgYzBxT158ChyBntZuCbcUx96Xo9RHn4ik1RzBDa8y1eVmUwflPzR4GJmGc
         sGVx7dhNdqzDltwf5WY066ueaLDouvsQBRK2t3CguUktUt7PQfLdufuIhCGAy02E+JkB
         2zh8MOuCf+G7ctUPsNR2e5fVqppTzRHjmlkR8KG/qPenUJx8nH6EUZgvUF+JjpqYTfUo
         JM/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399605; x=1797004405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dT5O1aTP7y+UEk5Txhdx2U0R/E/+SkNIQi3fwJ0KY4U=;
        b=LhU+xZieOFPkv10g9GShOq8/Eh1w4Fy7uUzfp1RyBmbdTGXMMSt5mUeW+dUS90qiia
         Q3UhWpEfuXTCYG8Paud0cguJBtdBOHoAGHtt+fHn3Lr2SBKjZYnnULQ9RKHitz8ijvEs
         rd3lehu50BptE+yvcoXvtklUUw8o+/bSWQTNkMM56oc7bSBPUyvu0IZT4HK8vIYWMKL9
         cudBqWKFPZ69MrBRU5+WsVCRnITekmADuWCCF+/sQ8Daq6pYmAIAZdFQn3buxQjl3Jkb
         TaTd3dGFaN6ZxGbe4L2LwYjUBS6oX4oalt/lxsV6ZETptoo7RvFMoQJbt2cfbJ/2dBrd
         GwKg==
X-Forwarded-Encrypted: i=1; AL+hErHmePdkJEEfxegEJdc9g0ECZE7Uqm2+IY0i/0JoVGpnEzCluOvV6PLIAhLs6Dpqa8mz3npXyP/+zEEk@vger.kernel.org
X-Gm-Message-State: AB4q+uESmI8e/th4uFR3/5B1J/3Tg/tAjM5PM7FvasCAHcJvAzzY8qc6
	rvlhp4+VBecEZuvIQ3AgBbUKAsGS3xRnZOxMJv3h41NbG0CTUpVGebiiNrdTOth9ylBcDV3Ol9h
	r3oR3
X-Gm-Gg: AZFdTZeuJrFo7/hushuZc8ujPDV8ONMnvVMnt0UDBn8ujV5iEOGFs5kjVdoY/KEI6y9
	9kW3rJczOAFga8aYbrfhW2kOvftDsFeRK+NrniWov2huYPMZJSs2j+mlyqeuTT/hhhZF3FLumv/
	PzgMUUzY0n036ZJ6GLngg3v1NcKQW6mJxt7vDjMRieQCNUnslAcItgs9KrrbAIwxfc8EaxdUYCH
	kdUWUA/j0rnQhDP29eDxleGNbehEMp7HEzFk2d7syZns9yEkNwVuofDclxnG4t6wMg9j3/tHDFQ
	KC9r3nFh0p+eafzmVM5skGxpikDZjf5xmrvn4dj++Ff1s/gE06ALYqLSMgFPkfTLGSRMO3eS7xh
	GnjbCz5jzcZuXRZl6qlmVzygWmAvbU1YOHaaAneh3g9ylzhF+ZbXNzYrwePHMmhY7FtSG3PYnq8
	IrwmkIfnk39gdNRx4snR1Z/U7CHyu5lK3j6xqFdI29u+Gofq1jy8KJExcc1joblSQPuhy7yn/lJ
	/6+iiL2j1RRuvC0+Jb+qgYGutS47KcGWdfs/INjrfPpkvMdJZ8VVOh5Sqdvj6kOeYTApPGuaQjT
	T8R5KCbIuHnQ6Wm2EjZzowM7Ao1bSjAWJkPrJgkKSkqNGyvSSQ==
X-Received: by 2002:a05:6000:490e:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4d1e7b82966mr5129538f8f.13.1796399605472;
        Fri, 04 Dec 2026 07:53:25 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:11 +0100
Subject: [PATCH v3 03/19] ASoC: dt-bindings: qcom,lpass: add Senary &
 Septenary MI2S ids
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
Message-Id: <20261204-topic-sm8650-el2-v3-3-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=835;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=S1jOKNPM6OuRwRE4KMhJTDw8tIGEj6mviJPAhQU3KOE=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHqobK2kmOTuVO7QNp3idWw0ciJvDVpiLoysQ05
 KavmxcaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6gAKCRB33NvayMhJ0VB1EA
 CuYOF05YKSzjfTGPkrwd1bYoroYA7HYihGxmRaybftlsHsM4irGkFkY97jklbB0e2Yl418VpMOB0Se
 DFiWzUFAPqwrz0PhnfkpRmMk4uQATYoRIpiDCx2mGaxhuGatg+lH8EUCrNGe+/4H1EO/jCChzT+FYU
 JUgXC6xaOnM0hJPCdRegx4xnbBUnuy5pOTZiBZgZY8Zk0hpU8u6/yl/pAb/Sdk6kk4SvXX1rnF3SuT
 rXXHa1uLKXIcISWe11JrWYRSXTy2KzAM/d3zubjszvIWfGwR1+Diy6eVqv1qtnwx6nUN+krsepL3cw
 SGOp6xKdLrjAFtEqoygLmlyDFZ58kzu4IBlt+TRYVy53OKubUG6XwH7kdfdbnnSFQTyLzDEjmNmQR/
 T+DPxj34N5r62IIeZzHtpHE45VEhCiCJ39FfbUr24dBealRA8I9uvIC8zHBWCq0vTZjhC707U+tOng
 EV8fSi+RFNDEaYL9+VPiYQIW0WryNI4wgN5GTirRks4uNETA2WmU8oGzrGKYdYBKKUp/+Tac2gFcHW
 /VsDvZm9EYWJE0vNIYv2WmVcfhR7RzFypJ8FDq/Xj9xEui1H29X3sffRAdd9ENimPx4zlRT+HaqPkR
 RXt8Dn0SOdv6zq3ZeH2scwyWndxkVmd1LQFDV0yAhMKgxNa1VjvjT//zL/Ig==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Some SoCs like SM8650 have Senary & Septenary MI2S interfaces, which can't
be referenced by the LPASS CPU DAI ids.

Add the MI2S_SENARY & MI2S_SEPTENARY DAI ids.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/dt-bindings/sound/qcom,lpass.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/sound/qcom,lpass.h b/include/dt-bindings/sound/qcom,lpass.h
index a9404c3b8884..22f5e1fcc8a6 100644
--- a/include/dt-bindings/sound/qcom,lpass.h
+++ b/include/dt-bindings/sound/qcom,lpass.h
@@ -41,6 +41,9 @@
 #define LPASS_CDC_DMA_VA_TX7 32
 #define LPASS_CDC_DMA_VA_TX8 33
 
+#define MI2S_SENARY	34
+#define MI2S_SEPTENARY	35
+
 #define LPASS_MCLK0	0
 
 #endif /* __DT_QCOM_LPASS_H */

-- 
2.34.1

