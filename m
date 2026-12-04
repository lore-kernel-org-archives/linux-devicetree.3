Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363446;
	b=SmfEWXty6xd5V097Tf8Pso9BhroylRiYo43HgyA+s4a+qlsZtW3b4MyDV+aXSQgEVExp
	 O+iEfWvxzGmTFZ5HCAH7OorUuc898AFjyvNiXNWaogMP2/c9dNSMM92T1YBNiTnofpGDW
	 9tyO4wlQ5Oyc58oKuzntwD1c29DAYgVb4wdpyd1bXpZnFWxd+bmaqI/VfhNCTy8wvPapo
	 RpNNJ4IA3wExG08vHGfKlnYsVsMWWI1O8EdPmXDsAadk8n8vDlBM7BWqQNG8QYkaorNND
	 KNLQuJR40HcNkCMBLB2MD9qrEAbu6e0rJTUuz5ZRae4G9h9UYBxBaGs9knjmd2dyKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
	b=RVzQVhmWGBRBzTMLyBuf302xhdBKbbJmp2lk3XdBm3unxmOby6M/BXIMQ/vf+GouX21l
	 +KG6gK9wySEPZmpPuw+mpSQasdjDK0RZSfz8cVXjKuTTmBuuKX/h5ueiVT2ICmLOApBcM
	 2TZUDKkwUEfjpLlonkcdfYD5wRcyJ+gnpBdHSeBFWd+zYxcJpt0nlxYC8W/2RGDyU4rbW
	 89SNCSjqz3rFXpamAlAxwtQZ2UugbIt+yIbaMod3xonrtFl5aV0aXZ2ekUE+puPGx5ld4
	 H0Hj+EHVJFFQ30AgeOi7skcJPSRm7Bf2mwPdoZiUWeR4NYN4inX1RYO6iPhSC7vK4aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjRgiSPH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JrZtye/U";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E6A606A333
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 05:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E6A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjRgiSPH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrZtye/U
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45KFG43656376
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 05:50:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=; b=pjRgiSPHUkvzI6+g
	cp5+h01OOyeL7x3fsbQlbWdIwTIOoYUzlsNecFdZ5izu/tTZML0omdt3YivY/rlF
	8e07EBh/q/sSQ8vebY2VICbDm8M2jnbvVwI9FirxFBBMOb2nsGMl0sswJMH9WDMJ
	kDl3epT6pp4qyP67UlBUMR9uTv4mmgb9vEOIS2lY9hiMqnyybUIcL3IMD6zfRER0
	XlVBUViljpUWmDkK0CbTA6huLzDjF+9n5Dx7cUcKiigV47gT2qca5a9DEUzfFbmN
	yEjZSAFdfw5YBF41PbGmpg7O5MJAmB7hLWTvGNuEeNYW5JOrFCRSgpcIzLOsnsSv
	g2Lw9w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w84cr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:50:44 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b0a7cbf164so662451a91.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 21:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363444; x=1796968244; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
        b=JrZtye/UwoI4hpweAfE5oyNa50bgbybocz5xUaahugwZYUF5+RwQ/v5wMcg0vrBjCz
         UXcxXKoTifes9Ti+YPBuRCRZJdulLRcNodkhPPpHDkwg7RHfI9IpWIfXaoHr8pnEsDHp
         fgnskjUn+YsOR0dHjD+jrf9qzcAk2g22aIMUgumQs35lXsO3eziE+WFjk/6f/ELpxKcY
         oZt0rqVAeerqWUlunyOAWOFkvmxTU0wBHtgBLi3yzM1EJcP755fJvLF4iNGIqvL38+OC
         JvvOj7tnHiukrBgLdyRG/jhNCXTIM2p9D3GiyDft8YRqN9m2gJ/VbB87EQlG7SRN0xvj
         GHGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363444; x=1796968244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
        b=OCoShGMy0nJqSYhfAROhlg18lYYHR8T2Y1FO2Y4i07b4A1IeWRekN22OE3uSdTdiGO
         H2fhGYEZo1mInLi3vPHxxhscwuspqd8peTqC1cDBXLJHh7zkHRRZQuyz2Gfm0E18rJhY
         dCniOIo4bnzt/iB+ZpJ70fLV+ff3ybfLiMm2Vf46qYDs+yxZ7XX9Ewe04BEPG1v1LjWz
         lVX4GXdngiB/swL9JgfFbARM8ZlXiGevFmuTk1f8dyrbmCQzimfpRXqIeCYQw1h64njQ
         2NwUUQg53Jf7jpzYAugYELt/PgaYWt/vs1QGGV+dE/iV5urdhIoslajZqixwM3lAzzwK
         t/CA==
X-Forwarded-Encrypted: i=1; AL+hErEflkwIJWdIBfVui7OZcH97yVeCF2WwKpzImaumjyFB7Ts1bwrzvNf9Ok8aLs2msaVSVFYW1Y57cyBY@vger.kernel.org
X-Gm-Message-State: APuU4Z/rB60XCQAacW2F/0y3tj/Kb1tGa/vBazMB33prT9wkBvtefjXu
	pbqroK8hdZeeqZWoKZOomR1V5kfuXFAzONcIWefonVGn+bIoCjTQp+i1Eu54U8xUBnHo79qQriT
	v6o7EOI3Q+YDrIJboeAxPgopYwYyXbRIUS9k9ZjYM7ZeNE8/kKtSZT5kA1I4brR+O
X-Gm-Gg: AZFdTZcDZagcipGJ8LOFo8konaWo+ChclXS7Sid0tb34fCaoYBbRXaTCKtQ8ruTvVrX
	tDspjfo/9edCIemED683WvaKVjzKHQrR/Qhr22bJyKCABfXAgXctf1pc/Dyw4u4CDRD+lftFBCs
	gLLecOB68/LeDIuhdlYImwXXl/WuJJC0sH+YKzoJAkamrmZi4mxxUehAsDITkm0wzjX7SpCFeTK
	zXnosdi+NN9gSsOVrIaHdGYxfd3cUaIgUrTk3SFYqhM3+MKKSEmc5ALKNwV27B/98IMHQ/X9hGQ
	SEdl7n2h8zGg8UPXXQvtg8EaaH6c7n+zqsSZ/qLhlf/JahFndYU9E5zCb9+JHCrEfy7Yq9U2DCn
	vW9PCzbST3/GYEdj+XprtgD1sZZpoVMnJcvIyYDdpUtj3UhbYQQ8nzaPH0kgDh0R5YCd2
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr847396a91.53.1796363443534;
        Thu, 03 Dec 2026 21:50:43 -0800 (PST)
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr847361a91.53.1796363443119;
        Thu, 03 Dec 2026 21:50:43 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:42 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:02 +0530
Subject: [PATCH v6 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261204-pm8010_i2c_support-v6-1-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=1149;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=KZ9fG+H1Q7DY9ESZBQ4IQWSPZb00DXIlq+MsGsgkCzI=;
 b=+1h9NTi72WbM55TRSblLR2fKL0ADhTWpRgoMxgyq3uXMMnoYU7/fzIg0ITbPaiOAVEJxCbI2z
 jrCPJ3sZDVdCMJ+exS0pi0ZKmAqY5+C9QNdhi/rUwdzIRvfkW/1EGm5
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX5ZGYyQyyhWG8
 QIeE/DbYcvnW6P1Nb6UX/2zNUxFKut035Z1hekCPpBlk1ImEnvN0ol1vF3Yw7Qrv32UNyNbSUof
 4FoH4e4pYVa85vnDmQBYalw2FHQp6yQxNopbMjZydEWW7SZ+I7YMvsLf9q0oJXd+ifDhb+XIFZT
 +1V1385kpm87QyXTR7zp3fbYbDhfZOjJiw9eX92bqj2xD7kf3l+TrDLtfRGSL38JM/eddJwVM7H
 icPGic+Nh19HnitGOlQFfAA4syq000K9rPl2grmDJT6FYSlS5f45nzCAlolDxvd9leBR0ZDORhs
 es9EODjKfb+0ObKGbkXaPuyU5YDHvLceRS/lL/USk3md+s/M556lwnKhPmcErjIrA7BDUcGeIwW
 Le8ZXuXyGOGWD9dD0rWTyHUY7iaWmYH/OUVeKdRh/rAKQQfJVua2On1dhjJuPxkVK6IvhNQ/c+b
 KtQJz8187VGqtAB3V1A==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b1254b5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXxYDE08pm6hEh
 xM7sq8tABn3FNl6UELOVg8P/6qbWxNtyrHcrA7UM7RJkCckaaEk5qdH7xTlxNjcLf6JFd4dslhD
 ANDZFFCK1tUW14w+nq53NfbElCdRgD8=
X-Proofpoint-GUID: 3cWvb42qjPa0dO0pCyGnaRI6z1dxBz_6
X-Proofpoint-ORIG-GUID: 3cWvb42qjPa0dO0pCyGnaRI6z1dxBz_6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

