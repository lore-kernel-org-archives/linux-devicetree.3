Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589494;
	b=1k9W7Nqvr5QQa4v5twHoJShbEV+cn0ampa2EIu/RbidhJ1ni7CSpNnpnEekquTr4ZYet
	 6EqHp3xkd04PYbTwn4arlgqGlpmNgJAoTYtTGDCC945rRL0QzpBC0gZu9n6BtS83Wv+0i
	 WVPpfrXC+LRR0zSobOW79iTtLk7AuLBiHC86396TEgoLlgYJdMOIq7IuMk4QFJCunUDyl
	 fHXgR2gqQWgEUnci7AnvwFVNDIlj2gz1yO8SR4qV74dHwxvRah1C/tHPFS1Usj02pRLo4
	 amsvH5dWHYvD32EFfMQOlOBhlX0AT+RagLkB5pHDm2ZAy3zwiB8STcKyePhQrPPLIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ez21/ejAn393ghj4d7ElZAf4QFJbYd7h2Qoi0CG694E=;
	b=i3ZrWz1Sk+u//jSBjsmf16YM6XDN4dx4p5r4B74IunFqryt1f6Fk2aMbxiLRH4O6VP0/
	 3Ua3WbzGUveeBqfczDDwqIBtznnx2t82rORZaNzaVw0x4VlI2v9bYLdjwgm3bqfM2AlTb
	 B/iFAjAjBsFPud22xr39EjcuFhSeCxTN8Y/aPBLf60l9Z4R2+KmYIG5OQPR06vdmUPOq5
	 xSFMQxlrg9PrTSjwCjoqtMa9Uv1rFlRzW/dOzmfcl7uUQgpFQzXFGmPyF+BUTV093hUI4
	 wWFc3uHmnhfXNkVM2g3eJFeS1HO7huYuDwY9TOZefI249cp7Dg5lXoPE1oL4ru5FAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FrT+XsLt;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A3D606A680
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A3D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FrT+XsLt
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso829516f8f.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589492; x=1798194292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ez21/ejAn393ghj4d7ElZAf4QFJbYd7h2Qoi0CG694E=;
        b=FrT+XsLtj5COYQkV9SH5JI4+tIFYdeS2y/ynh6jsUWNGylMX9CN0U3E2ZN5LZSnkcB
         stqbocdT7gBwp6FVjtWfMFITtdjDqwG5LR+edT0WuVSTh6V/uHkeJJPbwqv3IN7o/qBR
         IRFeY9TL7keAr162poZhO5fF5asKo1fEVIUnx/IWvhfV1CVaoyqatuCZjE6efAPLz/1j
         9uIHAVyuSI/f0FDg7iIbyPptbB10RSK/qQIZkdhH9qblpHlyLMr9AvrwXeivdkyWyqg8
         BTLnN+jOHKV55UPG4CSRIAJYI2WSFsaHozDLXY0I33b+/t+aamDJ54KVqoVPK7UU/hfU
         LA2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589492; x=1798194292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ez21/ejAn393ghj4d7ElZAf4QFJbYd7h2Qoi0CG694E=;
        b=P2v7CbVY/pSNkgvHvaFbnaZovGLYf6xxk6H+CpvbHau6f/FSs8xdsHAADUakTbCECQ
         nKbA4/rwbIm316vEN1OMm0ld+LCfmm6SgulCl8CeO+PPJ9R0i3TRkwMwfAmnyprh9oVi
         2jQLfQOUFgic/s9zJOI48ffpa4L8fa3nZ5JDRTUXb5PgxG2hl6LPqeMrltou/b+q8EXM
         GMnlNhTPTV3Tx0u+gBfUbbJ71kHSJhYbyGe3GstMOLYEkVTtnsG4yvbaKqzGd9HUsth5
         QPOD3aQCFekr2VQ0QWyGVugjYpq9hSMaYF3zGmvzdu/ksTfLkicF9VFnYJOugWuPYM2R
         aLNA==
X-Forwarded-Encrypted: i=1; AL+hErGsfpoUijFUO/3GVUVNXZPuTe9jiO9I+24OPjeGMT6VuSQTcnn3HPgh/fnJBjHSApR5BTwSvvCOs8+U@vger.kernel.org
X-Gm-Message-State: AB4q+uE55ux5Wgd7cKzqN8xeFEzocncfPwUvAGW9/K5jVCm8yA4SqrMu
	cmgqYhhRHHFyLeO3LX8B3SRwSDBXDZWRl0OFWkJ5r3rfj7rkSTaUWLga39FKklccrAA=
X-Gm-Gg: AZFdTZdvqeCVkSfe8eTy59TsqtlSHXQzxA0kzMkm5BIsXsrIW/or+bQDTwbmL7du9oD
	EHHHG2QjiE40ShtOixcudDCb3HsijB2vg07tjmwRmOdx5eMkJw4OgE5O6qcl1kKxz3ASCi6akn1
	ED1cN6cQzr+eE6ezBWVtvZyrrdKqATkgLsYjDBi+p4gjBdc2622V96sG+DLbzR4A/aY5mFgH5bs
	q33uS/NoOZP0ts/FE9cSraQjFqk4UFj0IkMrZyM1DEDasm3WQ/JNR+1l8XzQZv5M+QMpaVfvDdu
	5Go4xy7N163j2BL9ypUGeErFGfaFryO22CvFps7fm2xDik7wTc5Qow6rXB6C6sUwsQpiWZbinYt
	Wjn5Pzr90okWWGa1agPCbpRmAVUcY+2F2jvn/8sn4YBxpM1rg+TMmoKBXV4t/v9d2RWJHhmwbAL
	ZqcL/RA8GreQd1Lw+9SZUTvOGaYvWxXp/ydsoxs/2nMY9pDlBdxUk+1YPHt18myFlrCvjY8lToR
	zS04wUqRF6F+6ioQs5/yvJciQoQyLpV+Jw3+DbjLha0oU2gca3SRV2uz9Vf5UvS4CBqarabWp80
	iVNmBFwiWHlytENvIggeSd2V6wKVcrxQcBXjtbw2XfWvsDfMY4YeZLDZWbVWCraASGnyQ10=
X-Received: by 2002:a05:6000:4a0f:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4ed71577e74mr2643759f8f.40.1797589492231;
        Fri, 18 Dec 2026 02:24:52 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:51 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:24:46 +0100
Subject: [PATCH 2/5] arm64: dts: qcom: sm8650: add the I2S2 LPI pinctrl
 definition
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
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-2-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1103;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=yBaZSZONABFxeMAGAwsTcP33qjdaaOXAc2qWut61iDU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnw6beJ9aBzhnGjI7rq6xdsyryvuWwg91KcDjrF
 qK6jXJ2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ8AAKCRB33NvayMhJ0T6VEA
 DAfde4+4J0LfJFPoUduM0lUSqWU62/nR6lWQaUrOXbYiTOJwTPDKzPaTOOICcOA+dh0vR/ANuCJix7
 QYcfhl46L66vjtjomGprYbOtUVsvaCGRFY5JHwjs3MLMCyrISM3Y5w8Tk9IAiCWHreTclEtqtE22/M
 hCcIHMTX61JGqiH245cPhc9yEDyBAoxVsvn6bJzNXZyh/lQvNFbW0ZNi3gW4arsK6SStNqJtQbrIpB
 02h9Gf/eHcnuPZwtQw+3CEe84d/PCV8qdmI7vvfSXcQWOzagSduWj9AtG2Q8+sVSC5UJmqAfSzxesc
 qUtyHI/SHcFroirUsFQGKNr/gY3RbIv8RN+c5KRxn4l6XDHUHbxNFs4Dh+91irfvzqnisqiF06bhO9
 6X58zH5vMKE0HFrbhpnXO3m74qo5BpCpRso+hG6x0AXQ/2EPS84kdtshplUmMMdRXi4q8jPW4Sb90T
 LT39TmEnbI+E1SgJv4JknKe0XOH4QI9BLDBoN/kIQ8AfF+pmT2wPudeqRVNzefc+Mtbhk0frS66rsh
 cwYLdUn7BLMENjr4Ux6D93WVFyInvaiPGceZ2dLpYoAJ8pozYjJOOnSW4N/o01IXyZvDn6AoEtNclN
 foQyoO2R6Rnuhl5qo+PMwsqEjtg1jpssDrnCITHpE8HTV12lto52Mqmhab6Q==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The LPI I2S2 pins are used on the Valve Deckard headset to play sound.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 316c942de785..ad4d2d3cf482 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5019,6 +5019,31 @@ data-pins {
 					bias-bus-hold;
 				};
 			};
+
+			i2s2_active: i2s2-active-state {
+				clk-pins {
+					pins = "gpio10";
+					function = "i2s2_clk";
+					drive-strength = <8>;
+					bias-disable;
+					output-high;
+				};
+
+				ws-pins {
+					pins = "gpio11";
+					function = "i2s2_ws";
+					drive-strength = <8>;
+					output-high;
+				};
+
+				data-pins {
+					pins = "gpio15", "gpio16";
+					function = "i2s2_data";
+					drive-strength = <8>;
+					bias-disable;
+					output-high;
+				};
+			};
 		};
 
 		lpass_lpiaon_noc: interconnect@7400000 {

-- 
2.34.1

