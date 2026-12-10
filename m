Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913581;
	b=ykdvbVhjEJVOJ3i6GqewBx4p1jp6RF7XPvpxpYNdGdFmSpj1nPNkggQu4/Yy3zG3+JFJ
	 BO1ou7Gy6lsG2Uyo0GF01qbataZFTtjd7LfXEjlm3tpGp+FTg+aiwgab54tMx2BFViqIv
	 HGwLQwUvErb1pW6dfdyoso/8TIUVDOuhu/gGh8sOsGRmmwwhmzS1WkSGtlbi9is+5LqJv
	 q98OenNXqsAwaIoiGIZ9n5MP47d15Da90c9dFq9Y3pszSkOu0f2ToslW+nfp8x8V5+a17
	 1PW1EMt5Ax07FySpEsLLhQ2mJX4uI0z6tqcp57EZmfxoG8fUWf6K0m7czdfg4157aoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=sgdDdAC0A/GmVety7PlppBzoJzwkpCXSoWBOVVrHDFA=;
	b=U6WVw8pYgQxz68uUI7njTmZQPC96oUmqKcvK0EVqwvsunD5dmPeyEpF0scUtsJkf++4G
	 mWj12qW6c9A9kZKqGx1zXyx8AcpcgG97vJC2WFivk1ZNr58cMK0ZA11vDBUImW880jm6O
	 yhrJx0pbwV8xwh3N5oY8Zw0jVmlsPYyG1j5FegFQ627T3Qr5WlCzZ5BwG9+lbeqvq5vY5
	 BpK8kU4M2yT5epeEtPEwqc3kmqiJTOUP8P2yb1OgsupHNj428NvGlYuc1WQzg4cEDn961
	 Dn68ZNgngkbbg+3/waL3/wBZ++4MbM9I2gK1cN9m8YYWpSCeviJQ05s20ZdGUmHI39Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vfH5UdY8;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8514E606A334
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8514E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vfH5UdY8
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso732956f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913580; x=1797518380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sgdDdAC0A/GmVety7PlppBzoJzwkpCXSoWBOVVrHDFA=;
        b=vfH5UdY8/tGv0E+AuEWRIDBX7XrEXt0hn1oYjDNZhp+P/WWrE4hfFoyh/kbE1H/T8n
         PrplTfKCfCxZt7CaXnSR8KissmIqHWHkrlyZ/+6YrqmWIYpYVHMTEx/h85nxhQQ+vMcA
         AtXGGIwPS40G1GNVj1nEqKOBC1k3N6WKdy6oqVLxc8cnfWO/rO2Vdgef57MTiPjfeM3d
         /Ro4Pd7+v5Xy9yanHGw8rYRgPNtIixIdxfMtd6+lRBbjXVar3+e6Po5CNl9Cs0PcKTHq
         Lf6n6UsA2LOeFmBVMGj4eYvEhupgDMUTAaEeW0c0dv8InslWlL/JdVDJ9eUhaMYQm28a
         IvNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913580; x=1797518380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgdDdAC0A/GmVety7PlppBzoJzwkpCXSoWBOVVrHDFA=;
        b=Znt+14eki875KVZpregRspuZlZZeOOZGIALU5zEbRg49/Otc3RIVujMBLfiOk1mVNn
         16D52C8SxWVDF8X1MQ1FCgYNLeyH61Ww0+IXXRwEq14dV7CCiEpDontPqcQ2i0Wzs2+U
         p1XDAqCu0DDtM5vM+5DjWZ/GG0LR8/PSYnAPjGG57O6AIjTMKQ400ZWTf0tXs/U+Oshh
         xa7uciKHOhpjlQvoFNX0oMpiYOG0hvlot6skcS/VGrQaumyYs6Joj3drbF4xdM6cLOPl
         N8nXWa3CnMRSOjJUFTh1K43eogU/YFAukKhTNOWHYEB9BlGl0OLRMLCnXZrza2Dja+s+
         Hlfw==
X-Forwarded-Encrypted: i=1; AL+hErEeYc3WptU4+Fvhj9syPyEen2KwUE+NQp1322VePGMxQS/bPwFVhfP2xV5nlWAOGUNGCkt1cKP7eXle@vger.kernel.org
X-Gm-Message-State: AB4q+uE7y9/lb0YRn6g580KNkNarzHhbUJbHXPLWEDJrxSwlWKPeu1Vw
	MzOnz0LBZgsOvrYokCfOigEtAVIxR8zEowhZIN141h9bGydg3Qfzid/E+hbpUoaWXAY=
X-Gm-Gg: AZFdTZckuWJlqduCYsFV/zUiJpm3+jfsNiUhE6oJuWwz5xeQeoED/swpSAg6Cb0M6qa
	J8lQ7S9+gXN11hvGQqx81cEj82dIio7p9qR5iwJrzfHgYw5QlgYtBSve4idS4xHBABswdlMxdBG
	8Wl6Bfb9tZXEbzKoEiNFym0hSd1wF9p/j/iZ1ucKDt2Iavy3/6ZpQrrUYe6NBhlOibAuZcPbeB1
	xS5ejTdN51dNuoMC6dFXe2DgWskm+Blx9kzU8Auu62YnziwxBgCAIbN/HebSbx6ZWp9Fi8nfcl5
	RC148DvlLeuLezaD01WQmrj/K6C22dU56BQBorNSjCdJiqLTIdq7ZtYPcENLPkgxyRpp+ECGzyk
	ayPulvbmyOR1ZuWrdCFq+ExOTZogZRweNKfEx0PzWOCENG0CGqHB/JBbWE5lgntvXa8fi1cdSAz
	hbhelA2JeAWdGQm7tpUzMf9pIP0TJA+khY0uWByxQKK0G8vfZQoXogxF98pa301aCFFCq/rQQrM
	ef0SxHictTgu1IK71QJFDm8ACkrU6apas83aebbZUDUZsCyrza0AF4fKCYaxJdk6lcmW5OUtHBL
	XZQtVSzrKiRnBoSGosI7cIsCMok1Bbk9Im1PQ7Ainy7h2ry8fA==
X-Received: by 2002:a05:6000:1446:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4e1b8c484fcmr6121190f8f.7.1796913579724;
        Thu, 10 Dec 2026 06:39:39 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:39 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:28 +0100
Subject: [PATCH 05/14] ASoC: dt-bindings: qcom,lpass-tx-macro: restore the
 sc7280 clocks constraint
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-5-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1314;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Sm49S5TAARw9C6q/KfUY94ftHla13VCwiCzE40Rb8Rg=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmidLqxEDjwp2cRwxKugoxqP/ooNgQtl8vfEdnB
 9TB3dLSJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5ogAKCRB33NvayMhJ0TdQD/
 48xKgtbYM/1RlyiLyiPxZ5zjq+IFfIBCzf0fOwgcXR1WLrZYnuoM7eGLcufIujxNGjCl8gOu9MMHFz
 P9qFalcLJJHK7NMOUx+8P39SIeU2fFyqPuGLDSsSJUgWTx342NMxTNjg8zpED0h13kBtDqEvlttflw
 tkvbu2CF9ye3Pg6QclRMCQFLScSGhUSL3ESulTxNaTisweIPB+5yTVeHjZqnSb022tHsBOXYkZ/9i/
 0rmI75XSgAgO5k76Pxi+wrMwIPNy9hm7CpiG1RVgGQ5icj0fO4gGueM4BIIvQjfVnJjSWxN/pWzOwr
 7uYPh2B8kWM1YQqpMi0AvkHMJD4MWeR61u4zSiyfl2Zrq8qMQzGfuR0SJHEYcrnKVMM85uMl7kfAV7
 SGPpgc8mTw5Exz9AzRWSB8oGQimKn6wVUfb/PCH+4qOsY3+M1UUZJpi/LcbRejo5BmI4RdSn1iiWM1
 DLgTSn2e+Pwt+L4dlP69W55Z/E9BYd3DxclWNHee8bt4ks9OGrrNcadIut19Vd5S1lB1YB9YHx1K0A
 tVzrimd1SYF6I5TFltaFvcgaVf8xepJlMvsxpYqUBGapBi1o2jbpE+VB/pVYqjwIY5dgjgakZh7g+g
 ANCCigqMQE4Coa5QCchias2ibl3VlZMMIjKVYs9UZ9rl+g6WJP6TC4hY7mNA==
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
index 093343f96f67..2590d4f6109b 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -78,6 +78,9 @@ allOf:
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

