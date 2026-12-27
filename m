Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360308;
	b=FVAI57lWrpMnCnYayEt/mpQd+ViP7aJW5yjKyXC3vSKSbOAtpyGrMjbWREyiwphbvJL1
	 ZrwpZEycWT3e/e3qz7D2m7GwrmAWXW5SwlSKgSfb6zw3CxJAgeOIWiC8my5KPtXnUSf8L
	 9toxQbBfD9HRrASIpPuJsF7cgQ5uj8kGfN7pnPDnokKJ1VYJoYxKw6DHa6+MNYbe9aUQ7
	 TK23VeXW8LNsl3nn7zioy5PxXpSwT7mqWQCqTXz3nbkUpW0Gm1Nn7oP2QqmHup/H9w/LS
	 cks7pePBew4IDVP4AFtg3LCVk2NDJqTMTKFAKhKyU9A0nTPKhbcZEpqWqEgVnLnRdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
	b=Gzu/rV0ZBofLOqUSAF0ZO5sy7EkFNIUdvr8GB5GWmlvT5JmI88DiuQYVZHmO4VN8Zqmd
	 FmZRXcrNlH6027zagvzufl82iGzzOs4Bi8bA1ZeqoURAbWK3GobyyqFOmaYVuIVHw3MlT
	 JKd3Dbae9s7diS5zRh/7nUBHYX5RBXeiAfLRDAoJbYbrQlzgpfR54S5PbaKoPzrFZ/Ifo
	 apiSJFAJeSxZGCdWHCAYH6X74EDO/GDs39gFLVG0xJDtYzC5OQzBwb+Yu28s1VYTdelRr
	 EL45+xzlfntgJ+xnAQ6bX91Wg+6hbpRDR28XB9+teprUbbwGoJ8bgx9CWkWW3gUP51g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY4avGlV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIC30htv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55900606A334
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55900606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY4avGlV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bIC30htv
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7ut8t3291654
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=; b=gY4avGlVamyRAL+7
	L+J7dHEKBGeU1uIxnoano7km2wabhgSG+JdE5u5C3kWJNvqPRa3DFQLCCqx1uNws
	6mTitlksqeUOfXu17jzL3H41983MfZp96riu8RfvO+tW5AEjo9UgmFEsWtwYXNhW
	oHnw2bdqAvFUX5SrnIygXBlhna/M2Ntg9Vv3fnB1az7j2ezLfKxBUq8i1jI8F7bR
	dOGX/F2IAE7uvGlZKnLVtwJJY1P2FUqGYzmLxwn5vIWlOTBSwMxUh6J4TcDMI/aB
	JBaxWPXwFoQknkRXNM/CIp2nmrZj/E5gsPoIvnizr/BUvKiE0j7LbaplhJMSUZUS
	2f0keA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7j4we-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b562a8eso491346585a.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360307; x=1798965107; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=bIC30htvdlCR+Y5m3mGj40y1pp9CkQqxJ4DjiBHbBHTp77JV5yJduJfSUmB9vE+Law
         OfotN/aHvGGuT6IBKckv6S9JBvDTZ/Z7AED4haqvfPspRf+4EvCoQFcCBaR5f1d55h+c
         +6wuofOFLY4H287iIgQJnX1iDzAAM9VxTgG60g/UY/59EIU8CmUvsw+vUyTaV0r3yXu/
         A4DxLFL1qeRXNexJeSPP2/Mm/TAQnPLCGcYHlUs0KVR0otUPUrsevzrp/jJFpA3pTjgP
         u3zDOhNczhjNzgaP3x7TLLm1MKM/5VbZrZn9ZdKZ10e0rCuogd7E8ThVg3c2IbJ4z95O
         modw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360307; x=1798965107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=P+Hv3NQrYvC0+OtWrVuZM79QGARzPIHAgio+cH9PG1m6A0mK/yTNdaaBZ6hx5QlXev
         90wntzl97fEzJlPFogL/8+G90FirjY7KK3owl0bhoHf58WPloZmTqreLPhJXCuRW287l
         EGrzNTrGX77p1JNS0aw5yhYORXxyLu9SKYazkCc0DMYYGHi+fZ1W4bE47Lz1cci+lWBo
         EGAaZWI19f4aryi6TJKNnzR3QQsMc3ztJaODsZXZGUVazTEU6JcyRSwlYN8espPCpGSm
         /ClgsDylG+yHGtEfXiawj1yP+miuTpK97CLly2iG1y0zil+4vZ08T9Xt6BbIZ7rRYsVN
         x2SA==
X-Forwarded-Encrypted: i=1; AL+hErFZSCm/ycE0P4UJ8nGuGZLzYvZKCl2im3DLlK0pELhwyKBfzPgGv/lfcHPBk+nOd/wqzMKhN/C07Hkh@vger.kernel.org
X-Gm-Message-State: AB4q+uELmPqIC7OvlOp0bn9imN5PMh4u+3jS9glBIp8wVqKmKRQz/f5o
	CF4q67vAYIDqk0ythcfus2F5gjDjeln9LZ7okGMZIdpR5lsNFCzF9DU59Lkk12GcNryoQTNqp4e
	rElJgJZTKqEzxZJ2zGTqVWPjRdpqYGeBs5GWnysm1sdRl0TcFNyb6FcF57IaFOa0d
X-Gm-Gg: AZFdTZduj8HYs8crP0qtiEiuQXcBg87NYrWdyFfyQhr0VNjrtQnlo2uYTr10/gnHQIs
	Badd8mV0tZkZuqegkwKxKhRCP3dlzHlw9OSoKQatAnqaaZFA2Yr2wnqz0GdWAbYiMtGqu6b36T+
	ZKppItKNHfF8aHp6/aDQV5Th5WA2bsluuHOnd7YDF0Ey/TP94nhO8d69jpk4GqdbWJWQlUwm8ZG
	jY7bJ2khbN0xDS0UWsot0HVdpM2G5XHpwCTcVdLKFbhU7/Nf3h/3H1F5qqB+WKaN81vLpdDPy0G
	YSMTrH8WdTvNir8u0Yql/JS3BhlpLcLzVidaPdioM/E3YT2Y0CuFGzkO44Pzs3CX/xoNZLmXGjw
	L6I/eGPshp75eeLFd/cNDGywb41VOcXHjv7RUwErVq1MRUDrqvXlAp7C26j7IVz45A8eHSBk7RY
	kyXW07gFfRdHtr/OsePh9EwTgZe7CLdFWnNAFe+dUxCXKHh9RjBSBsGYSRC5tZA+FiGDp+EgYj
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095073385a.1.1798360306624;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095069685a.1.1798360306117;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:20 +0200
Subject: [PATCH v3 2/5] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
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
Message-Id: <20261227-sdm845-slpi-v3-2-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2574;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=YWgcI0nghwSxkPGO/3G40g1FH3XJ13FMFoGL9/Qtujw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzes1BK6t4dXYOXZmNE2rz5E3NwEMCV4fhP3
 efVHfJHQ/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3gAKCRCLPIo+Aiko
 1dWhCACF53fWqTAFoU7+EyCuDBAFIq0aMVn0kuSZPaOqvIikEI22tVAN/NWdffw1uYoCBtTOrAn
 1F2oK75I2JSftbCuF7eGkWakry9YyW4WQGFLO1Q7TLJ2UsNZkQynFRj7tX4y9IGsH9CkR6j8/Se
 sLLffVNnSU/GSMrduEseUIC3QHAb2S4VVluFf0sxbyeVV0Em8YhGpgkxh1pnqTavOyQfK0etI4N
 23JrfM8Y+rsxIR1lM2nz3TZnrj6XDkWw57MjRnjT5cKVSY7lzl5QBD0CSp0KRHsxv3/E6D6O1YO
 JeAfqjIwemEnVb0u6liZZw5CLOV6Zmpy2JmrToOa4gMD68PI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: kkVxyKSVo7wANNJZth0vxpbkvuLz6HVj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX4PUn0K7PVpOT
 yXyePQ5ZuQTf0P28/G7b6dFlio7bysvFEyULFao9Wx35rBYDu3ZttOtj51yI3M6esJJgZUWv8YF
 7ttFvdmlE2eRAqXr6P92WZwQYdmSKJhaNZoeXAHbnkY+zrsi4JpFz/FAMRhvhBF2yCpxzh/O217
 RI4nZMtvcBqHoUYrvL0RIr9Oxun546iBhdf3/g1+foNFaLMuAl24kreZqTlnLwacEWs4g26Vy/s
 CWYtx/xcWxaKr/smg4o9iugjwucqwUozfH6nkw0QzRCOmVI2nfXC3t1E4EdBkA+oRYdwMyfInEq
 T/RXnxwe6o59sFW1BNHElBn/3pdCskuaEf3MNH8uTiQZRDuUZHYAlBlM/Ci4AFoeBTD84aBDLWK
 rb58vvrPkg9jalgVzdCjtxyFtnVyJGXZo0CWcN2vPJDJoPGcWk8Ulx5w0wvr1qcEV6DRFr3qMm3
 KLfRDTjZX2bS5E76naw==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b30ccf3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=JfUZoNbBAleZG-fsya8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: kkVxyKSVo7wANNJZth0vxpbkvuLz6HVj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX+0rxJqZEqEcm
 M0MWdmJe70VN53WLU7AaQ7tH+yzCxX5kTssejwKV7sR/XjHYlMIzVpowopbLQnzHsKeU+vmFTVN
 fO2CC4DNDt5qfcQcyPWhnZhapGy0WQQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

The fastrpc driver uses the reserved pool only for session 0, so drop
it together with the VMIDs it was shared with, instead of handing 16 MiB
to the remote VMs for nothing.

This depends on the SMMU driver offsetting the SLPI stream IOVAs.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
SDM845 and SM8150"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..564211174bfd 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -898,14 +898,6 @@ mdata_mem: mpss-metadata {
 			size = <0 0x4000>;
 			no-map;
 		};
-
-		fastrpc_mem: fastrpc {
-			compatible = "shared-dma-pool";
-			alloc-ranges = <0x0 0x00000000 0x0 0xffffffff>;
-			alignment = <0x0 0x400000>;
-			size = <0x0 0x1000000>;
-			reusable;
-		};
 	};
 
 	adsp_pas: remoteproc-adsp {
@@ -3519,15 +3511,25 @@ fastrpc {
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "sdsp";
 					qcom,non-secure-domain;
-					qcom,vmids = <QCOM_SCM_VMID_HLOS QCOM_SCM_VMID_MSS_MSA
-						      QCOM_SCM_VMID_SSC_Q6 QCOM_SCM_VMID_ADSP_Q6>;
-					memory-region = <&fastrpc_mem>;
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3

