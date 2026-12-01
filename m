Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128758;
	b=QUe7KH2il7NkCUmKMdFdSIBdieGP+zIShtKMhuKYh5LcMS5wfyVNAucL4ntFlKnFRLCW
	 8Pf9GWwaoxUNT+9vEK0Ga3v3VJbIoyPVKU89nP/xVEMzefdEJQR3SE79fbuZ/MxhjGnUa
	 P/CZ1ubhzOTNU4f0SpNGjVLPba0w3sWOQFjr18tn0++YahJICfdD9ttsGWWRpcDMfNOTj
	 SZrbBr/VONJF9mfeO+aQ+74wqvPKjflklvtZ2xY8F68q0/+v6ZasFrcenCLSsx70gQPLd
	 n9cZVcX12j8IYZMs1eMWuGGyErWV5NVQFFLLh9IVzLTj+AocGa0ZNqRZDEy0W8QFBzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=QgFgyx0RAyi6F0GJRU4hRzqegvIRoM4gKA49HGf1tip+Gc3Gh9b1Jq6VC1JXKrPlq/ij
	 nWSQNzZ7ZebdrrNcMvr8A9DIL2JmddSjC/eMoIQeARhj83E2ACqV5VBtnM1fX3oy9Zqhl
	 C0ZQANxPI2QttVWq42aGIBVHwXAFgVa1AXHAE9zDqsBItBKc1xCM81YNN80qw8bpciP8G
	 3/HFC/4ynzkwobQWFIK3IZCc9N9x+6EaOkVAg0wGBwbvH+6FUp8lacZrYbUiQVzBK+BAy
	 JwuxaMgr3B7MV2N03QzCCWH37m6NA1PO0w78m2Zio7Hws5XDCIcNfgi7Yy4uUH0vW5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YA/6I52X";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A7B606A333
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A7B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YA/6I52X
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c336eab8so9088285eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128757; x=1796733557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=YA/6I52XVVO5+599DKWqnBs4wHY0k3WNKK5gZ5SzEI0dbxEBgqNa9P5ehMNBKgUmk4
         YU5qcz3OUi2eTP4xsJufRTkQONvTrozAh1GGSObUGAP7T4ZSpQYl5EYKtLnV7PjDNhVd
         KoIFz+ppErDKjuEmlbuZMPF6/A9QAWhZMBWqh6u5bxPMPJa01eMe5+aqNp3czV1IJaCl
         L2t3W90WnNcE/BnJT6rzrK3vRxpRJKf/Pnb5OQPNX1kyHRbFDcs+182152CxSP3osksH
         oVI3djjQxxBGzea8fn94fxMwBBfyKA34aR4Q/b9cRiI/RYcVz92KzMp12fbN1N+jlIaR
         NiDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128757; x=1796733557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=PcPp/V9fvgcpe1kBxNwYn7nMMWpgUWAoHEgfBlVZhQY4TXqGdtSooyNMDMlHVNFfZa
         cINbJ6acChfj/uuYXwfB4uhdFso5JAql3cfhHdp3gKaM32YbKHXYiVqliHHv8KmzUotI
         FJAdtArQ+eQ8DlLY+Z1+p0C2B7YKhjREdIDYk0yE3MVzSZcMdjxYqcWdgXFAQgbESVtZ
         YXLyYaiBF3M34vMD1pI1oXiELDPzhdF89SqJ5Vi7Spg+I6BVZ22rC4atZjp6Oj0ShIoz
         LQQJ1XJ0cSOUUX7nAXwygrXOqGNHLEqoFwMRZOZzxgs5VpdM3vpIKIfqY2Xsbq584bxT
         6LXg==
X-Forwarded-Encrypted: i=1; AL+hErGMZ4ngVPeTotj6lW+p/4HSRMlJIxrxhtcRUuaF82JZhzMyFGBM+xGNiT2dU/PeFmNvdy8dtMChoIpv@vger.kernel.org
X-Gm-Message-State: APuU4Z/Syqe8Nx1LGsFEqNwHdOitXvNKtZnZ6T7Czcy9jDFovcOLbLyf
	Mb8xTqGouLKG1ZL9Jll8HcrjDXJf926PJCwLA+gmGiQPef2BG1X5QRgl
X-Gm-Gg: AZFdTZdV5uoM5f77Nj+Npj8W2EdQMLmhd9QA3/i9Vt0N7OgGcZYE/Ame8+/WJ5688Ey
	kmE+GM2AGObjxGcPDlfIrTtSNYxgbMweiZmpf02MmshQLyVBS8u6pvzdf+bsKiTjeeIuvlkY+3N
	vQnFKj2CJOJVLLGKxBpaV7A6xiljzIoXIslZwn8RPt3fEG/4FyPNPIZ75UuhJkqDNsb13pnssCB
	vIdyJCzykccbpKQQV8lPmceFquaC8tsmVl6YOPU0qk3CxXL9cYBOL1YFhMF+IFjZQ4bM8W/Emx8
	QR02eTBCL60RibP9gXce2UIuv5zE27EbDNU1OlnI7qfP+WSVMsSe7YezKABTQeqd/kK9b1fAeB4
	mc13oz1X7y6t/JpPbxhUUmx3p/0dISStA6zJsyj75pGL4t5D2Vgfdb1fRf88QeWtxmbAp3EHeuW
	8gZ0J4+395Zn/wKZ/GjYX246uyVxLSC25ET7vCM/soc3wN29IohtUJTMIwdpGf/M5lMVlEB3hia
	9Rt5xJVAywQ7SRTBhf0AVptfiL7J93AKmMOle2yuWpTpPDVPG8k3D3ricjBECbgf3w1ihxx+dTv
	31W1r++DzllIS5aoOPTJf3El7TvBGTOFQWz38Zg+JN2wEVGa37cQrSuNwb8VPb7wwzVwyFIcT+Z
	sV0rG/9rygqlGNezV0fLUzLiGaRHrMQ==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr51595725eec.5.1796128757410;
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:58 +0000
Subject: [PATCH v16 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261201-sm7250-v16-6-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=OdlB+ki3JZh9p8l4+3XYi2gVvHD9/4Or97gxxjXTcSLOtqOKYTJyBlcbPVtpVGjfQ5VPRc9gB
 bHKJpKUD3QlB409FSbAmUGQjL2OmmOJyxQN/7amZOAawvxE0ab8HasS
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

