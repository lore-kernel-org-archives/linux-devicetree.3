Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205143;
	b=BOevdAaFmdj7WCmQxWpst/gOVx9V4HYqYSrXrkLAtSHsYLTvihDH8LMWmlDghVfJKwDL
	 DOch9qpuDmpr9JXL9bj5GUoE84MZ2o+7awwSf0r6UaFWLUPXX0hoMxACu5lnx7zF5bVtg
	 VNuluEpV1X2NbQfMl3W6cpsNIPjvzApYxabxJUsMOj6aaYhxAMUyZkcVziDFtDBIozvMa
	 FljDst6uWgWV0qLF+Xg3EcsmyYAgQiIuRcNW8tlZpYtVk0lw1n25d1ziADOEFzHmRxoan
	 0ERFU0GSOtPkE9FngIIErQSHEDFCp7V/5oG0OozL+eDZ9ROFLtpz4rxR7D9/05Z1bKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wo9/5LjLXNxwDiV6tWQqWXw+kYGGvmbuoJGqhT+Wrcg=;
	b=MFYE4KvsOyLl/HJTNi71amLkI/uPkB97ouP1FBxG9U8BaHg5D6yJQux5Nz+XlySksVun
	 UsJniQrVUrw0j75cGkNJ3jZlBQl+3pU/eIxN6PEf9DnbOm6931xd2RQ172Bsyk5PJDOM0
	 yEuKglssG3b9HxuAzz0joHE67JgP4kfKcENHX4p8hl+2Xg5BlS3L1L/4sSnCthoqZc/aW
	 cT6OPMDoBpOVsCm2EwAE3obcPaqBbnPkF5tjwnCwufq+rSk0pG3i7k60wO4w6FmfE41GX
	 RxAeziKfFV7FO1nB++fCYhldm8x0bu7K8HnfHHoRv2l/VICp1cFaCwLTohHx/+IrnwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ux06giPE;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4A2606A683
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4A2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ux06giPE
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so122427765e9.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796205141; x=1796809941; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wo9/5LjLXNxwDiV6tWQqWXw+kYGGvmbuoJGqhT+Wrcg=;
        b=ux06giPEThS1XwxUmle2f6BvdYMyxtA8rTASEJZofgOCdV6kPT0q4JRBa4Ech1irRx
         9VKKjH5Hpf3VRx9UfUlk4Jz9+kjVKNHeHMc5zDMCXzVfYPgYiaiWBggegAqSdjv+JbkF
         zgxBkSdoabUDtHWg57nC5e6KkcE9CYy/PRSges0n9bDVugiCVeZ17M7SLPjxjwUpouXj
         ICqJzma5Ayll+BBBsJac/5d7jrljn1sj6Zl0ZtW4URoD9iu6LAOGN4U+UY7j6hW69nkz
         9tDZWnT+nzA9WgjHkHFz4dZbLgTxajxncYih7MdwpN1vjR0AjxDQMBor2Uv9GnHkZSti
         evOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205141; x=1796809941;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wo9/5LjLXNxwDiV6tWQqWXw+kYGGvmbuoJGqhT+Wrcg=;
        b=1sc9e+g+NHqjmtvIRnGazljxmpMvmIijS5+Zs/ovzUQ6zSLzy5O+CRsDYTcNUkD6yk
         fmrDTOp9OhXm2lz7T+mUvSJ7QKv688RiauSuAScktO808C83jMGLzSX8TGrA8e5V9ZDY
         nUpNoY+Kb/kif0VCihYWt8/Wt4QFldWuJ/4tz/aJsYotfyI+Uyu4g3w78BEGMAI2CO4W
         k+UxsyUc3SEAEW8cfcOrPTVdGBfsXqy59+utmXDV5pBYXKrPE1qbplVaGzSNYhqB9uOI
         P1a7ZfKUSlloXiOU31ZcDj/Jr5YYw/eXnDmU5piR6o3O1k9BZvrFGZsVzhFaqJClcOfO
         2HvA==
X-Forwarded-Encrypted: i=1; AL+hErEnR3ENrwXGpDT1kVVo0QPiuYCxf32dKJYaNLYA+nAZfz/6dzgRyOiZh0wIKKtxKmH9qij8sWtvwSr0@vger.kernel.org
X-Gm-Message-State: APuU4Z/jNfjzIv2/U5AfBF9qwplgXquKBxSzi/4zwd3qRVr8GAdD44qs
	VpULSCacdnM7zY5MLKfcUq+t19KBkpqNSzY+uayijx/ggfzlcXpRQaExkR8nL10oRS8=
X-Gm-Gg: AZFdTZcSEq/XYqjGMpiOXK+lJfaR0JVhyvTJ0Vx34pdPZQQMm1GT48vYJvx0/yWmajQ
	vusn2Tfl2ViY9K759F38PWG4TkwkN0HPXSsPiq3skxJIFIpD2NM2PSk5BnfAIfp8ihZ4MM60mRw
	hC6FXC/BGztuYQRg3to4nZ+SE0mBj+thpogcOFnMq60VeVO5yMfskYanOqneCgYIvhpAuIjfUx7
	RbCuqQxDKCNvpfSlwK/AqH1ahzg8Uh8eLfZG5CI+CajbFt+T28fbDx6RE5N/+EoRKAU79mej4tj
	qcx1WzLQ5N/syeXSFSYiQJqU6hyi/K7snPF038cS/wS7F5mFl//5ziCJacN3+AubbfD7vkGkDyM
	hOSey+txyU1979cGa6c5hDoYghPjKzC9PL4oqgE26f61OqGvwRabL4zri9Vre+gnLcHwJw4KH8r
	bBvYqXt2L8j1Wf5ME/K36Gh54WpzvQDz5ypJzj56NVIb7Uugc1oaGhCCA7LZWiJ1hxgffWJQBjf
	AIbOgo8AP/Dq1y00Doz0l+9tygdsnygYcdpiNVkEiWI9dMdOHh6vxpayh5PRnc5UDIlmpC3o9Pv
	7wBfgU2gSJjGiG39z446OquIV/J0xT+moyk9mS1yllJZPsRnAjrBbIIo3mvI7vtSnmcSIGA=
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1005444885e9.5.1796205140990;
        Wed, 02 Dec 2026 01:52:20 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1201505885e9.3.2026.12.02.01.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:52:20 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 02 Dec 2026 10:52:16 +0100
Subject: [PATCH 2/2] arm64: dts: qcom: sm8650-valve-deckard: enable iris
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
Message-Id: <20261202-topic-sm8650-el2-iris-v1-2-18a504583922@linaro.org>
References: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
In-Reply-To: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=797;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UoTOQ5a7kN0zU3AjHefgLGxAmngXC4Q76OQs1F95He4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD+pSQ7WdF/lHqmv10XlQZ+Puvj2zs0Dr4emmewsn
 TDV1wOKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/qUgAKCRB33NvayMhJ0asaEA
 CBrtXqcno4W2s2w9ISA8sbpFNjkPiXP7UEuQy/chj8naoagOdjCoIanO5LeNskuEHhI6wfLxM5v2OC
 XbTmyvID72lpQ5WPbfkVsHStvZ67JEhL+h7KZeaNNkM+OmalUjlmgiF7t6dQju2mfNtwoRVqk9ZO2o
 su0d+Aq4JJgmAUXX/QJ7rf2cI68RZ9YLw6s3jnRUczLvNdV85QNVVqdX8iIsVnjEScOPfecCCWsmF9
 NDF97a4CsPxRZPxqrzOORULTE5vI/r0wL9AJn1LPeLogjEDqMVs3w6/OOlRm13+tYokbpmsL7yk9fR
 vB1B/mfUr4aUuniQOcmVVuawC3HRnb2fIyBCp7ovt7K5REm7t7HS1JSVkjORoWJNh/rByj9cnM/sRP
 DGxyXGWKSz/2BNC8CEfx5kRbZIQZr71rBtW5ur4OSaO2eW9YQ/7RtL9DjseKRgvEHf7bAZ9yd+9gJe
 z7dHq0ubRcsMZagBg0IL6jLEigZmg4r/i+SOawACzu5yZp0IN9kgK2MnXbJaNBen569F3MkqzPdfRu
 G7+wp56Rvg6k5Xr7PwwnWazvqKzmZF8E079piO2oRSr5cmGaDbUavg9qfh+kOrz+i2fc3O6FFK0q80
 UW7V2srUqQ+8n0MOlHZ/gNgg6k1meLCoIcZzYsd9Ji34Q/idgzIGRzvxO2nA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Enable iris with the video firmware iommu to allow starting the
firmware from EL2.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 6e7a8606d179..24a32400dd8e 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -1004,6 +1004,14 @@ eeprom@50 {
 	};
 };
 
+&iris {
+	status = "okay";
+
+	video-firmware {
+		iommus = <&apps_smmu 0x1942 0x0000>;
+	};
+};
+
 &pcie0 {
 	wake-gpios = <&tlmm 96 GPIO_ACTIVE_HIGH>;
 	perst-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;

-- 
2.34.1

