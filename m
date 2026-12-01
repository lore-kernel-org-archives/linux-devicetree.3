Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133182;
	b=NX2UfzZJVGNIwBiElF0EJ6zcxvPiSkZB4yFK/RE1+7A5/OaOfla+pKyO59DZrjBzdGT0
	 tUxq5pk5AYxZXfe6X0JrMzJ5RHBQYI7rj+txex3opwl5Lw9U+RE0D8feQM461GOoXWHqN
	 NsMFfuIW01YTu1VqZvniSv3h8VSUvwI6WA7LjuDqefdp9WWo6YJTM1srvXO+5ZOgCdrT/
	 wi59tgyZL/CHDMFnl7Vz9cizIqhudv5UaD4/H1eqyZecLtRj+1kpwPN/0C9YWngnGsFXR
	 pBFbwtY/q1uUuJHzBVhMj22Tw824vu9aKHtPU1ghg0bv0Oinwsx9uJYxojunpxoOz2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
	b=XjK1j4pcRmEwSKv8QpeqIygA3gewzpRFN2ckrVHPa0YlonGJwVPl9OB7oz8oyQDwGSM7
	 rbq706dKJQCU+7EyU1X9ikyy1NS5Td1JZJSP2r66nRmvf3jCsPYg86sTRjABR+tUXvISI
	 bztmowp1iNo14N8C6kadHTCcNHXAAW6ljW4RX5LS8qBF3iwlUuZZyXzrEGaETLmVpggU1
	 2qFuSCt6aBHFs7zdV8YSRYHS3tEo+gMgOd0uSrruSQFzEtLTU/9y4I2qpkHf09Lcs5sUu
	 s6OISj1/aArWBopuYVnCXmi4lcCERWdO+jlJws4g5chD3PTccAvUkKTiDc3aC3uktpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED2A606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED2A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5488346c88.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133181; x=1796737981; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=C3chDMFV/P6jlSXyTabypuBi/bZZKuQsUYsEUOGmThmZ/cIPtI/G2Pz2F3dJTlhf9g
         YQx3qYGA6+Cprgv0ScrZFwKvvNPRAKLlJusSYWxOIqs0nzRydQXyMDKcASOTN3rBSy3t
         O4g7XEPV1gS7B8INx5hS6ZKtyrqlfhwfayykwJaiQibJROJJtwqB7/pCBYCpqW2kZBQn
         Sql3gWbdLKgMlut/MMfDuXSXdimoyL36atU9G5Zuua9jmlKui4d5gxWT9ovZg9lBHX8C
         PpB0chyQludkopU78bt7JccT/MZ9boemMwa2sNKXjpT/pvKnp1X5R73UDdiW+Fhnx2n+
         yOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133181; x=1796737981;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=N26uq5tgwhKqEjcsgMx2yVZ7DUub8ANYIYzr4fLxEf+sKldhgW7uF2Z6LhUaCGU3jD
         Q+MGQFF4mAthuf6WsqYE8FNvPKQepM5exO57S5you2UEQFa3kM1y6AMYqE3R3bImSC5n
         Nb7nO5ib8wXYHAf8pXa/irEpx5D/BsIpIcVb/xXKJdZIvUSNYrrN7H5V9kK0LZvxU/3f
         rS6lIHHaqKP2SbhWesfByz0gLlpoWpoWB8mQKxuNgjSFi3LlZ3jFMUsmeTezPa+WxbzH
         LfkQfSfZiYiCvUt8jJYYyx3gEVD1JPTvrnAn+NApeIIquwamZrOHpUGNx8bzUNNBlrUZ
         5jOA==
X-Forwarded-Encrypted: i=1; AL+hErHJ3tn02B5SQeqV2n0Cua1UInRO2GKN8LArlyTc1GC/tvK6P8VFdjtdyCwXO1l+osGOSGLR3XW1tEGY@vger.kernel.org
X-Gm-Message-State: APuU4Z+WOCoGJWBhxr+IIMZaBntwd25xgBjF9BGDidMHy+2rgc0lM/Y6
	+PmjR9siVsvlrqVQdCWrmQqwNl4Cdh1+x/bEeOUVn08QOZPEx7rTZW+W
X-Gm-Gg: AZFdTZcEem459zbKkXe+13DLJq8gr25rY16r/s3xFTmBfEzEehSmNthvWbjzmkk4Vde
	hO5SM4wEVHAkIyXTTisZRWqVRPJtXxHxi4WotAMAVIoblRHkKdHemPnZFN80Dcok6qTqSVRcJli
	FbCR+PRj1e3vZk/GK2jG1m65fCf9dtwsTNM1t5hzhlnMXWpApngoJaIQnkYNJa/PHftLR+mORB5
	Z1z0Rub083yDCKptd2KV99tM+nTKpURvy2uW3JlZ2gEOhFzP0ovZUV1cXBkv9Az60ZDqc1duzNo
	qyLkRv0uff92g1URNfvmOx78dJQUjal02E/kAiyhl7fIyDMDshQM2Q+ZdIIECFYWQGILkjXwaKa
	mWBnl7Xge0/HTpYCT2QaFEikvusTFMwDwX2j7VSGZ2gyVB9OneHnODbDBVL/IxmM7bchS7GxkDD
	obCQ9pKW5yveE0tLeWsF+owSyg9dbjmIhmrSXvoaB+Qrr+CyKkUTT7WMfkYdMzrhXm1SeaMZT8a
	WtNyp0J1ULJiP5BxJJ0lk+1EHbX7OHCob/OZUqRlfqDnL96rzEW+TAeB9BaKQZDltch1Sfpu3c1
	mMVcqcJASzUnnMmV23LRBJvD1Ji/OChdFO9Gdar3I9CYoHJ2Req6fkBTVbAwB3V+jTOlyMGceyu
	djxq7Hm8=
X-Received: by 2002:a05:7301:6486:b0:378:1191:43ca with SMTP id 5a478bee46e88-3863f1355b2mr30511742eec.18.1796133181302;
        Tue, 01 Dec 2026 05:53:01 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:53:00 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:43 +0000
Subject: [PATCH v17 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
 cpufreq hardware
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
Message-Id: <20261201-sm7250-v17-7-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1157;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tYOW7ZwAVWXKL25nNQ4vkjon/atY4Dhfdawj8MhM0Nc=;
 b=HKVKfpT/FLB37AazMyR79NVkTIIsf8DO2Vx0OVhRNExc0HVnCb3Yt5xi0iBXf0cEq0rrqIS8z
 weL83F6JitNDIimRM5huLPR4Ffq0NueSsDUdfPqWCsYUz5sOG4SWw+y
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index 98eb36bff..f8cdb652f 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -29,6 +29,7 @@ properties:
               - qcom,sdm845-cpufreq-hw
               - qcom,sm6115-cpufreq-hw
               - qcom,sm6350-cpufreq-hw
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
           - const: qcom,cpufreq-hw
 
@@ -201,6 +202,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
     then:
       properties:

-- 
2.43.0

