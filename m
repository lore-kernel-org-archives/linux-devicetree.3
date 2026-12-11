Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007696;
	b=PGv8MatEUmBbqsZ3udS7hio4GZXm4tuwE6AgM2Et4USP5XBGns6nAMCOhcU7Nbpi4BPt
	 64IWD4Z5SISeQSsJu0Rjja0FWvODD2kBJM0x38kGeawvvOx2mco03xNEjgM4YOWt+3QQA
	 59CgeX+khzxPBXRmVkGJJKfPOrNbPObW/757GrJJMdRMegei6s1mwsGuBxgQy3QHKdHw1
	 k6t+4s5W/2ucppZ7O8+8Gpj/tFCeqnd7Bhgur4qQlsmCJGTa0NlKmTh741gArbnKpYSVn
	 r0Mo38toXEIR1SjnK7sU/s5KkoquCC6yR0K6JD7CVhFX2bDOLuPINZuYZ3smyHLWNZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
	b=XN+EgqE6lAG/vVjSFVKg7rN92GcBLmEmOiYCiFwn2oMjTgS93KuqCx/PGkc6F+PMqKf6
	 qFc1gOBXcx9zdwdgCVA4w0q+6A0vWyVv/oPiREbFGIlKL4lptI9plqgR1csjd47luzZd7
	 8KD/dOHNgwNzEJQ+Y2aDRjKa2L5+ukJ1fZsszlu5VCLsxnCda5XamoIOf6XHz2fESSDQ2
	 eLrnmYg9h/9MmgMDLyvSh9LqYZL/Bcca6quS9dTgQiY5dlYILvJh1mmll187BbC+kQDnb
	 YQWxajRPHHIbkzz6MhJ6dHHo9JGYSDZniJlWzU5rWMF3XXlORqAkKUiXj+sK4WJdfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCA7606A33B
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCA7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSSz1ESZ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1433896a12.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007694; x=1797612494; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=JSSz1ESZgbopAHCZRWKL93KY65urSDgkOrjzhXjWV70erpfL8BC7SP4qyBdiYHjcfi
         2IjGMv6KH/7a89ggwMLO7EVbcm2Whoc3G2aNbQ6O8hlio2n1RsX8VDk6ehnr9VdI+Rxp
         qmzCXIFwGck+cz4AMjVTc4Znx9Gl3FlXhimy2izvWYVA6Llkf76Q8lif2uaxi+LeNCi7
         7fVuHivCUJbfRJv18sueWJN+tv/Oqb63S9FfZIwO4lpzHRayMkhIO7Vp0opIykfaYQX/
         Cbwe6w3soDSAm+v8q4U1YzL/uhCsnmqPdRDnJSxS9rDh4G0ncmVzFF3DRnCdMqMPOH5W
         ie0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007694; x=1797612494;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sOimunsUyanhaE3IdMCKtfUz1LXmL/yDry/3GEYSBk=;
        b=vlzqL2sRGxWhp8sWqElcZ2wffbIKIBNA2MCJmrx58l0cNhC50sUhpMq+La4P9ZJK9R
         gppRrd4rd2nuttJy9Twu62q28j9X2xOJ9RDcefktNIukkuKS+DZD8VvQVgfw7d+5pMzN
         MoZWgCdDL1ZvUrYz55Svm2m8sjM5VhVkQcQeo4ih8sA1fYzC4EKk180sqSQ15leKpqgj
         M14eaQp1q446cj/gMGdq2UxFp2C0XehrWDrO/bDjQRaYUkgcicz+G4UpE1NPrdzJBvr8
         ya/R2RLFKINFEoVHD+WognU1/yLcvu5pB9A2yHlG/J2uG4aNOiJb9J12awK3yG63kjs8
         kbdw==
X-Forwarded-Encrypted: i=1; AL+hErF/ZKU+SC27pyew1lC2qGLinMJo/iQKiImZ3lKcNETrdZiPkHAEbK94CPPxi1vns3IAqXYpbj0Nx65P@vger.kernel.org
X-Gm-Message-State: AB4q+uH/V5Cm+BVe0g3vJtutRMXsQD8ez7vxS6lpWUp3p5I5oAnidWng
	B5TM+MzOXHq14oliqlfgZOPh9/PffnXjLonhcPcOd4zAfB+OClzPiQoi
X-Gm-Gg: AZFdTZdH8dil+OY/Wh26eernvHuZe3LKTiPq9ke25Kzl6oCmzsPfF5NyJSwOspKPw56
	AkZd9t/eAMF6aC4h+bUWeU6I036IMK2tVf1gJmWasKi5C6HLVg4WHO+ul/S5xyDI+8kAElexpMf
	StE/BBEB3nteMusr7eDpByR8mMfHUZVOjibpLDbZMUltVqDwrGk+WhaFLVPGAhTraTcN37lBqkw
	5HQFN5h6+9xKUh93PGiVoyx+7KJWbTq3ZbBGrRwmIj8ZpuGiK9ftkhc8Kf2qIMspBdwd76uAIXb
	rHJSbIdTrTjaJhtiCuOySuYiih4/ofksnZ4CC/Wf+5OA2P80XvZMeqfBoyKJeKUKtnUyKIRFYks
	O/+UnXWEG34qb0tUPQ4P78d8gDu2aOccQ5oqhMMTP4zHnqYizp4A4J1iokGRGMe6s+FfhR4FcNw
	t5yLxfh+fC2xLrPGRrIiLImolv9s95sX6UfUi6UQYHfDzrpSfzca1Jty2AVRIrnFZ1R77thJRzc
	RL8aBYIHRUxgXbpDXBco8McIRmbDq1WO6/vYundJDjIlEL3MsmxXgB3OwCAP6AdUlNlK7pYu4g+
	PS2MIplatikZN1YqT3eSEWbJOS1NpBhsMm+a9Fu2VehdXxvsgqgTaTsc5XmU+V9a
X-Received: by 2002:a05:6402:2808:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6c168d61654mr2325922a12.5.1797007694550;
        Fri, 11 Dec 2026 08:48:14 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:13 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:00 +0200
Subject: [PATCH v4 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-3-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Add CDSP protection domain for SC7180.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943..bd050b02afa9 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -486,6 +486,7 @@ static const struct qcom_pdm_domain_data *sc7180_domains[] = {
 	&adsp_audio_pd,
 	&adsp_root_pd_pdr,
 	&adsp_sensor_pd,
+	&cdsp_root_pd,
 	&mpss_root_pd_gps_pdr,
 	&mpss_wlan_pd,
 	NULL,

-- 
2.56.1

