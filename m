Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536752;
	b=Fp57xog9/sXZdH5MdjtLUtywDBhOV81cTpYQ4zDYbzi119j4m7c+R5i83DrQKOyvXoPJ
	 a0ZdOTPH+KIsGuJ2utryTNxttbhyJw6A+1M832M5H0EEgODD9A31D0gNNdwBDilkBvil2
	 ZoHy1R7OTzO5KkvWJfYZ/+5s9sx1juwUYgrpHjtB1BlSZpwXTsjkOKeWfjOVJONFgJdEN
	 HIEKBNZzBiMhXv6YvxqAqcX6S8NqIWSxqxGtLDmwAH0/5n9Ws7GVMXkbCB3rGuQGFaOjh
	 6Fu3Ul9VRMHsZV8vQiiwhv/HqzaSLFlRfpEuxCWlm7wAYSCWpz7vt9B7S1TzwqiD9sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
	b=SJVXBsqJY9bVU+G0ckaCxgDAS8tUtHTvmFPgc2WsexKfsHP8yJBM904pvPDRsi4nNUtx
	 1qlJUSuln7nV36YOtnlJEO3Iqq6pFt+j5zyIo3VtFGCnSLiEPXMvwGN3Bi25RfPpirvzh
	 uXJhiAIPaDF7i++Md0LwLwJF7qAhSjJKcIBRrKpxUr6RE8/kYTaAmu1vraREDujjvUPJ3
	 qtVZkGR6ZJx4JG7QyGEuB+mcRxrHVKE2hG8Lg9nOg3aPBWuSqiZMgQ7YOdjBw9e6R+rC5
	 /b3tJLRbIT+cF7bNI+uUrMzQpe2s3UQZsMSMFZS/tkOJCNRvAeHl4FtMqJ55IH6FplA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XG8IzPU9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dx+Qh5co;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3D9606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB3D9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XG8IzPU9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dx+Qh5co
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJahxr224422
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=; b=XG8IzPU9ev5DQfCt
	iD/OrGC9ePSTeGopC7irIX+WNx80qsDuX639cEFNeV0B18WFYphBAQl586pPKFkw
	icXQWKO8U27rtiHti3NPidvFIDrfFxpXprGq8IeVUNfZG8B8u4ECmBSJ6ovEIk3a
	IJvIpvmydMS++2jYhJDPsOH2oAAk6Au1a8S2hT0bzU+RSrdTlk4hRW6o0SBp5M/o
	Pw5ppPShZ/q8YDVaIeFwUMw4/8w+UCbm4RZZDiTmp0NY8C3CjSkLXG+KxqMtLNMc
	LfjCnVedrQXyq1xN6Oy3inHBMmzPcqTjazv6W164Refb5ZgekF/aZYCjwohC4Ncc
	ZihGWQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69b2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:45:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e82c0d587so183771585a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536749; x=1798141549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=dx+Qh5covZYNObEphC4OCC/AcsRXWrhCcMyqBLrsOMeYeE2zRKi0ldeg+gnwW/vBpV
         MJWnWhefcUK+IrJkrRMiaWtXTyfhTKkkWwPEjkhnhSKFaZsVj2xYvIuly8m1qM0ly3+3
         SpSdnJ0Jv9Ho5oyarfuLSLPJ8aFlYOKtFzHMuNky7q200uZxI32wKipA851BpHnvFOg2
         mH7cIZmXhRbmm4oPmJpi0ByysXgZMZO5JnvCL2dv4spa3avyLH0ugEXU9KOB1ESLXVCw
         nOGGtFrjdYgF55z67LQtB5w4LJraKjt6+XhzQ5z3JizqGBMZNf3Cq1HAU/ko4hK4zUq9
         S8JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536749; x=1798141549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUuGC6Nw1iNagTWKoo+DaFh1abvGQ3G4+8Ne9bXV9io=;
        b=gpah8P6S0L2YfLj+lIAf8ZHODWI2FeglF8U3F7kLiWbNv83P6lt8evXX2WrH7wyjh2
         WsVS8EEpoU21ey1wfUN6gZqg3lfIu2nKdmG94KZTUCG3svOo8kVzKepQOmlAa+PltiZ9
         rPUKpGkh8sKPC8ExaqhEune5amnC7BMZfwliazx57nXOdbpXNkSO6nSBZU1FTHR0a/IE
         icl6O49f+xM4Ui2lP9bM3NN3pLc21LARI09tAcUwwiMZ24eKa2zy9vZRAlUts8l2olXc
         95c++8t49g5yegCZvB6XDs/GlrkHHK5uyeWLWjkvwcwxoiqxx1Q5YI+qip6sA3QNFoKL
         H6+Q==
X-Forwarded-Encrypted: i=1; AL+hErHhOQ1LkGQk9cwrnv48qvcdRjI42NGQAuVQUwU289ClFNW/JEQQ9vedKOYf3V71mtn7SFAp/lWx2WGU@vger.kernel.org
X-Gm-Message-State: AB4q+uHFGq9m9X8DXsy1naK4Q4b3QtBy5OVuZSNeWyPhEXwGU9Tyyugp
	syKnhRBJKtYSNmT5Gyvsz2f5vxF4lZ3Boq4JyjgaIP8UwrE4qiz3xX7Eg/XcH5HO5uq6upsP5Ra
	48TzQgtW+aJ14yQqhCvDk9zzt0KPUgw38LwuJZrTiQ81vFSYtaAEJGVcVL0u1tNL5
X-Gm-Gg: AZFdTZcrlfO427Q9tdQMuDVtrRWNDKsFSWfGCyB1j2ZP7IPalAPr4NFD8jYcfeAWarI
	iAyPq2COKPr2rivvzXvd6h/Vl1QVVRHWTPVe33m7TnY8iLPIdlIuHrtqxgphkcGKCLQG3Ehq63J
	K628YlR5ZJB4qGnK+0vyahxvrqYfn0iLdoMCVDI/I2jfLQWcAhwmwKvC/UxXU7ADUiKNadjN1A+
	pT6DYr/x2w32TwPDjlIDSM+Ovmr/jR45zvTrKVtbt4YOrr+BnozNSFNS4Vd5nvJ9B7nryJf2PTY
	6ewNAJMMlo/nNGPG64AdvFLPqUomAaJ34pstczf/6rBIcDCiyV1oCqQxmYTiRc/MknwlG/2acDz
	WO95vRwAipq7E60i2irogKdDfmzCFyLlLQ1W2cmKdJbwvyjIciyEHDGG2alyt7zNoBVrZ+Q3pL7
	nxsws7f4lsosYncwz8imcTgSuPT2IQYvVyVYQUBKy0VD4a7AvOuJtyo8qwxcdcbzsliKnmEshq
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418822185a.43.1797536749142;
        Thu, 17 Dec 2026 11:45:49 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:17d5:97d with SMTP id af79cd13be357-94f120f4587mr418816885a.43.1797536748557;
        Thu, 17 Dec 2026 11:45:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:33 +0200
Subject: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1198;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ym/dcc+rWMp58cOVAKedM0VthWj0XtcQ4l6dOgRtkqQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvfCFsqhL2/yO79qV0bdHhCecUHUWKrjp+Wp
 JK7V3UyobiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73wAKCRCLPIo+Aiko
 1aTGCACmU8h6fJy5iYMeyEm9mUKjHZ2FdztKSCxte0lVUMelTnhRPOh/V3CBUB6oxh3+WdL/+Gc
 T9wJ4WyUgYxRDfNpYwKDqnxD56nA46fwfQz43y1uP9tUDJIUcAloMcLs1Daxt9BtZ5A4Z/GGNyZ
 OmYVJlMGBjR4XowCaya7IIwiEV3yaEqlAzlF17S5b/YfJ7hLQutQiS/ga7zH5RT37jlZ2dGvyN7
 7BFkl+5DzQirLxFq/raG4JyMh/31bvAosS8Qf2Om/7HPgnsiPZG+as2Slgfn/ecRusfvaCaMBZY
 FKFohAdfdedFxagorvcZT9OFVEsmRJgGmVJaQb5MYZ662aND
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX/D9ZVBYJL5yK
 IifhFEw1lf8t0gBQbEu3h1VuaIhGCHUdDEPqSTiKXFmqKwjtjxjAC0A+ebR50J0Ox/bLjE95Ji0
 FMwtA8FxOmUEA9+uxgH3znZ/79NVW+HyjZxvqllEsxhZyCEdp+hZCJqaWYr1NsFhr70BBez3LLB
 IR0uHhbxjb6i6RBwJA9sjhWhSPYM6JeQbAyCXPBFq0q1dO6d+NXS3wF2WsDz97oLLdLoNdFq28E
 PRZjuRr8ww6PkTlV6A6tb/g2ioNIGvl2ve8VgSUrNLMY3w0S7Px5DYyRrDRc2XeOop0ugb1sBw4
 +WB3vUlvzWy8pEUy38gPHcpd7WQ/UVaZUnidTeujrtaRhOP8/10yhvf6DDzyFiOaHVU4JxUMKBV
 2NeemrH/csOE+bYOmyypwLlZRLP8QeSpemS71jLA4FVx627tJfBE1rzJqD68JnaVrWsovoFkceM
 sp+5JeMBfVPYbYrd40w==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b243bed cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=6Vas1cs1LZNST9M3KfcA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXzIdcR3ljef0b
 4TeEhdwvaWkIDD5lkvoNY++t+yPDcM5wRDSJz1pqfOGMIXJHc0yjZTbTuDqYbDRyiBhpkViZz76
 P4lRiKxWgST6Z4cqBT/ajVwkoK9dG6M=
X-Proofpoint-ORIG-GUID: nbJDTX3Z_m6ca7sklJgOMFMuWocvivzZ
X-Proofpoint-GUID: nbJDTX3Z_m6ca7sklJgOMFMuWocvivzZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

Enable the SLPI on Primus. It needs a memory carveout, but the firmware
is relocatable and the Windows packages only ask for a 20 MiB region
with 1 MiB alignment, so place it in the free space after the GPU
region.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..d6c09e351d4a 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
 			no-map;
 		};
 
+		slpi_mem: slpi-region@98c00000 {
+			reg = <0x0 0x98c00000 0x0 0x1400000>;
+			no-map;
+		};
+
 		reserved-region@9a500000 {
 			reg = <0x0 0x9a500000 0x0 0x600000>;
 			no-map;
@@ -644,6 +649,13 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&remoteproc_slpi {
+	memory-region = <&slpi_mem>;
+	firmware-name = "qcom/sc8180x/qcslpi8180.mbn";
+
+	status = "okay";
+};
+
 &uart12 {
 	compatible = "qcom,geni-debug-uart";
 	status = "okay";

-- 
2.47.3

