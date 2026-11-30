Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046420;
	b=2rptZ7yBgykyNY6jMSH4q90XuqeWUbaJLCRFk1952qzZzK3HqCi7qJAE9x97uiad3l+i
	 vQPYABIQwBqX+hKgoQLVBTtsM6RdpFCiiNAfZGB0HWjFv6vktFn/srjBeejJ7aiYEGNUL
	 ZAP681zuuJi2x+4bGf0lWTw8KaVMY6pgHeKBSpjBq0VY8QiBZV9Ko71yIxaHUdCh3E59I
	 cuny64bRkrRtuyevgx9JjdZER942Vr8VWZY0roLF3mugrYlYrQTbadYclimjFwCPQ02NK
	 GiSZ2ClU1/Hbrn9G6L/G811BYhrFeI4eEmchQNA8VYEnTbe+UvWBT+DtkvGFL3zFWBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
	b=ntOA1OIAlmXGuM4lGWe/Ie6J0FVPYHxkB1ITfNj1Xt3QhLeOdd7Zw8hWun3EPHh6tbNZ
	 BHcGsSGTSsGQiGYCugnm10uLRMmo97rBS+mKbKGEARK+iN922oE5ywXIDrGVfsBjQhXnB
	 +A3UGrXAyoiYQOhyZzOMx883wngMdliDW2+hghMRarBKcD9Twg4mi6KmTuKODpIHBowNG
	 6st7YtNkj4bsmHmnKk3MDhCM5AJpMKjG5cElOoECNDHLSL/wVeMGSWh35TnyGKzixil7E
	 d9Hk1u1FlLiQXE20kGFHHI66eRlkHF7UAlek6KEcJwd909603sDnls47UnX67trc8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC56606A68D
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC56606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d21051042so717232066b.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046418; x=1796651218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=05hhJVEfwBl4Qrrap2EMbqdlq8aEwepVNlq3yBoO2i9OgmclPUIiifyboiBkXj5fHT
         5JAW/ViaDa2VDZkUzvKJm2o3MgNLAYv280U5fes7aJacvn0ASX6i+IuOnnjejFIfMMv8
         3GabuSW72nW6GwxKPNOGBPcoKtoMdszFq7GcOSTOX7XPZUfZ9sZk9QFSGR0FsHmOdaeW
         9xB8YBqaHmXOdRvP4F01H7sLmxDWr1iW+lwTkMljtBewT8iVrH+tWREZ6FrxLbCR2iYW
         Xc5iiYBZdRNXKzxF+SAtWMv8Tl78+Van4zHd+sE0uO7ZuGNRaskfEjuKwIsvH+o29pcd
         vI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046418; x=1796651218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=sAJl7MCRRpcHGtbFy9USEcrMSdCxkNf1DU3Wn451Wt1EIhEkMCoywfWzp10ZCVT/1r
         AM0+oszPAeYrgxtq1NN/alAMBHQ5QPmGs/yXX78uJpqd08UoW/oJITWUwJKhNPEQqC5h
         LWxLT7iBAG1M8oSMD1/SkHlTDF/4+hDeGGjjkllkdKUN/tw81SMECwLQI+vYw9Xz58Jd
         fS/zXg4jVVo+2ExC7S4JsNNm4Yplm6/cVvD3loBH4VbxY/ZNrLxktf8wnfxJ8g+zUxhj
         rO4vbzgPLwHeBniuNUZOUAphpJxHYft/oThFqiVFbDk9X9mEUm3w0xu+r6i0tjBWrH+J
         0Nug==
X-Forwarded-Encrypted: i=1; AL+hErFzQZ1fvwkJTJdJiMr91cYZGjzePP2iCVFoitTOJAPvxpwIJL49FQ/0M/q/XJgLJZ5T2EqzslI9+0qE@vger.kernel.org
X-Gm-Message-State: APuU4Z8ERCK3d+FSXNRR7EOlM3WObiSkpXLweRtu1Wan+EeGzq8QCN5e
	SR/Xl/qGJmzgxM0kXWlipBCn3K58KSawxPCmOuH5v4clX/rbNmemyPkC
X-Gm-Gg: AZFdTZeHQfx+blcqerOzciHjVxRgEGkNnCzcSydQ73H8FnngvR8pY/d73ZzbSXQttXe
	F9DaeRDUYAgWJUNcExvCLgbvXvZ7ZHAeqr4FpwK3qVzCbb0IG4MHrnm7do6VrJ2dbL0g88xib8k
	8UwuuWx01gQbpFzndM7zru/qBsngS3H5THkDsBoxjj976IOfck4pSY1mgJwmonGtqgJTq7IkBDH
	lE6sLcL7wFkldF+k13H9gZAcG82ad90PKvD66hAI9INoXE18U+UOIKpOFZVk2Q066EHiThbPXSt
	qO7bs9CzFvv4UvaFvv5lcwPm6rrq4LcIikzbKnRgOh/6TLhQ5Tr21d8rZCeeE5ycmXsvtwiWJcg
	9JsE+TCwUrsLAK1WheNuQrHTqCUuyRY7RKNX7U7EvdT32q+PPnk9FmIfEagZ6xIlhKdoKrSVMFN
	E08XZ79SBcTgNrSLgt9lM98QdB8VPKD3OwSWishx+bAOUAfem1mJbxMQLTQELqpRAmUcJoNnHHi
	L1FBSBz0U7CrQj+zPd1x7hFBjsSN81aRAm/SVQc0JDs3AqnhsSbmDe/cDQILH9MZnxIjakBcTd7
	3ek1BBOUR5befS3FOnjxQ9T71oDv6pM/KPQidg==
X-Received: by 2002:a17:907:3f0d:b0:c52:11d5:d528 with SMTP id a640c23a62f3a-c5211d5d579mr200141966b.39.1796046418277;
        Mon, 30 Nov 2026 05:46:58 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:22 +0000
Subject: [PATCH v4 08/12] dt-bindings: firmware: qcom,scm: Document
 Halliday SCM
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
Message-Id: <20261130-halliday-dts-v4-8-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1106;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=OQO+LwEeY64jVYcmV4r5bBUUpcSQt6/n4JPVT4Z/sxw=;
 b=2dGOjP0yAnzCub1ul+PEcSVj/RAuvhsNHgVT/nZ7U3g4RAybqURd/nrxS9VgkdglP8rSiT6GB
 gmycYrHLYBMBIxoo0dLXlqAPcAvCVVHmbSKc/duSNRZ5ggmiyPJeRPs
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SCM on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..fb3da66443ed 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -25,6 +25,7 @@ properties:
           - qcom,scm-apq8084
           - qcom,scm-eliza
           - qcom,scm-glymur
+          - qcom,scm-halliday
           - qcom,scm-hawi
           - qcom,scm-ipq4019
           - qcom,scm-ipq5018
@@ -225,6 +226,7 @@ allOf:
             contains:
               enum:
                 - qcom,scm-eliza
+                - qcom,scm-halliday
                 - qcom,scm-hawi
                 - qcom,scm-kaanapali
                 - qcom,scm-maili

-- 
2.55.0

