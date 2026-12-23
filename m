Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004582;
	b=p30H79YN83mcBN4DIjKCPVpgawslIlqj3isnfkIWhqK4/8kkCSs08LIInlZ5poWvUl64
	 12C+Zm3dBWPwiHojnoCid65O1hVhatwgaeUwv6RuSOqLBnMmOtqkWiDJu+lDg508k2k+L
	 5pjMS+8XC9ibnP+3oklsDpr4Bx0eAoiEzTVYV7ueUuNcRljFjRIeAXQ2B9peV7f3XFBiX
	 gbPMtXHgUU/mEBi/dar/Rm2CTHRY1lRUlXrhsTSUFReLsGeVeBGUjyIJ2cVH0T/tzWK7+
	 nP+N+vfZdQ/1KhSfYLB7amKdTGTEmlIw585a3wnoVjZCTkrqTxYABnmuCKhPKmN5TMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0d0zEsA+nr5ixCxOuFxqeNKK1ktQ6s91o2lviyRXl38=;
	b=ORhaTyqeUztteNEptxL8lBBmcSVY6J+apQyKf5h292DxOXXSxZ+GZ5X3/Qn1XB3DyapG
	 TRu/n8r4HiT6j1sC2KLcA6RPxOD10I6wNCV0wBJmjL3e3CkKItqyAxryto7XGFm3vCbSW
	 Y0r48lEYMqD89oaVJUBsCPjwrFDfP3GvpQPSxYpfj7YJjL6dMG4rSERfOw1hPufFh81H0
	 +RXY8Omtv8NpP6jiz0W/0feFuD52kRGr5wUtqkcOZYyeXxNL1VWf7wj656L8Mj1M7n8iV
	 aA1x5ouM0GweW9B114SCgk1wA1Z30k9JWAM6h1u4CD/oUDMKrcmcYHTc50ZP8BZMvbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DMK6Rh8K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QSLvggHI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4E4606A334
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DMK6Rh8K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QSLvggHI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41dFw507362
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0d0zEsA+nr5ixCxOuFxqeNKK1ktQ6s91o2lviyRXl38=; b=DMK6Rh8KW/2t3ywF
	EERDS40vXWWT7q3eQ5kRyOWfgkyXMZvzx/wDOaNngjWb8F2cjRI6JyKFzSxyIRKN
	fd+T+huS7y0KyZmdU8AtJmt8K6Wje3hSzphcB9ODlX8YsafWgWetds1pwmiTF2nW
	oqEAgEjV012Ze4qVDkVcEFgLQIRaZguNICKlKen7fvU9U5O/I9XSUcLIj3E5yfoF
	HPvBWQAEM2pQm3Wd/xZV4JEoGcGucYQJ8qtD/9jQK4diSO+7KIb2MauXJBdMZR7m
	B8UA6Nm0tjTRUqecXyUlMon0iQZ3z37zRLeD9OM4tiVYRd/18qfJ29YYicJoQzXx
	Kc7lZg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc43rh9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 05:43:00 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38acecf9349so3984585eec.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 21:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004580; x=1798609380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0d0zEsA+nr5ixCxOuFxqeNKK1ktQ6s91o2lviyRXl38=;
        b=QSLvggHIzukRuTYKoY5MT4Hmsjv8fQPE5ifbhOlOrtso1NIymI7poUN/O6AVVcUKA9
         /J/wrI8celDWRzCXTe55yHtKtuJGSODR+khJ3XW1JrXh/sHVuVB0EGW+nQwXJdIB8qyg
         K9byTvIiYbCNvvW32X3GK0gRHc00W8ZWNbQ5+8neZkfNwJNeazaUtaLNc6S3RZJ6fYre
         VrB3BkkeSkulcpo5HrUWHOvB8iHFbuWyZzaNpMRiXpJrYMwRRpHEiZ47aIdwh72NBF/M
         23bB50ZAS5vh6hrgww7abDRAIhgVcPXGVG220g05hIkZoDvwp/DRpiFx407r9QlldSFT
         tXiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004580; x=1798609380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0d0zEsA+nr5ixCxOuFxqeNKK1ktQ6s91o2lviyRXl38=;
        b=obfuYD12y9Kv4RJPITzl/a28Jjuc23HeQP43900Wz0aoQkuU5H9zMpBnF22T+nHGMr
         rT+3ThE8rE34VI0uXfyOAkudLBkYm3o6fS2mk/pqbNqr/2kVKwEYcbervx2Mn5rVua6B
         NdvRYVZ5N0jLN00GB/qQKGpDNZwlA6+ln8iA5tWW4UneNTnQJqBLEYV052icsUzeq1ek
         /7UyXJPEI6hju81LxyV5Pj1GBcuHhuhS9MRC37BK6cTcIsJeGalxRuVpnujvw7g8J6B/
         O8oh5O1OBLl2RzoygFC1yeptst+RBWGh0xAju5vbydxqyAlJD/cJhs1KcPRCzykgnV7+
         itfg==
X-Forwarded-Encrypted: i=1; AL+hErHStaGCr5/wx7GvxzKZqKkAIosrCpm6gPnUCuyRDE6XD0/wJ8r/B8Jwu6Z+Rh2PQ9BLDqv6dhdBhBXH@vger.kernel.org
X-Gm-Message-State: AB4q+uFbYNDGqeu3RcFjejoO9RuCG27b136jHnf3dhWgOWnlN1g1Syhj
	AdFZ7KGbXal+k3aJHJyRVPP4fyK0cTDooddZTPYxRgafGRqtu5GTJ+Ikw3h75wmXtH212SgIbxd
	RT943Z6LDyMPD5FpXhkuwpcWa8hcnKeEqErEBkV8net0IVAaDi+kLdo5t0pttOBaE
X-Gm-Gg: AZFdTZfZyyTC9CI9Ui2wBT0Obvew2HOOHhs9n5QhDcfvErmXnEOrczyzHv1RxvgF4da
	gzZQh3qV+gDrravYbndU/wbmMIHOGG1O3Q+mO6rM5cQoHdpM3sQGSHP6i9vs/NmI4XYolKRKpsz
	BJGsOvT2fNuKQyulHPsNmdBMHNYCqz1tVIx+YpkwACZPNqPZgG2tQIT/MEFu+i5YqbHpwOfFdx+
	cJgzL4XqYPbitlZw7h7NQEtkHK/ko/+y6xmnHQt0+OqwNTJ2gRO5mHxDlvG5fAGXbwqK81O0gHT
	RWQSK5OA1RCkVN5+8joCqEbuMwcVEyJ4kwRfyCbHgYl8M7a2OJD49PmXnTwMOgS6rBwMKVCngFP
	LXDNaRgSFPB3fpMXajZ6YgQlrRUtCjXAgeeiwiSVOKyGBvwcEyZ0SD1Lm4OwxWwWgKv4SaADFdz
	SI7Le4V+7xBMVzvUf6y2o=
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr6416640eec.7.1798004579543;
        Tue, 22 Dec 2026 21:42:59 -0800 (PST)
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr6416583eec.7.1798004578909;
        Tue, 22 Dec 2026 21:42:58 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:42:58 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:46 +0530
Subject: [PATCH 01/22] arm64: dts: qcom: kodiak: Add interconnect paths for
 PCIe controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-1-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=1690;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=woerLvSkCf3yZtmkF4rd7NUZCmimvwnmhwkyVu7qRC8=;
 b=C1sRGPkiGSEZnCfbzm35xS23tQm33+bAWjoso+VETUX3s9yFn74J+boHI4Er1sOihK0A7PcIo
 +aHLL5vA5NwDlwO7rHeLVfVE2Doab02XsooQkFinys4kYGExzEwuiVb
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: oVspkaFNLz7L_vT8IrK5VtE8Va4N5Z6M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX4R8qhrDuxVhG
 ZHRsZBCnF1SSphfFLgzM/mAHDJRE+qbXoywbNZ8a7ThoMtHRNSp9LixtknTSZigAKV6ghMRKqSS
 QwZcbMFi+IjGUI3Q0F1LWAbRX4jytuJ0EupEMZWEsVB06UqKUUN5q5cFoGD0Cz2B+iOXl1D/b3K
 f+wZvbm8y9kGDhLl5tXdeW32vT60aFGNxOKQov97RY6KkfZC9wTAXU+zLDMdHxpe2+BDfyGeok5
 w9T/aSFi/VtCKTiLpzOCA4mfZz0bJcPZ7G5xlOi8ggn9gV6pZlDOpjsaTX2xOKQcQPcWPcU81HA
 65HblwRZZABdG0jmC2HshhzZWZ0EAIHsukopx/Tbq15ujOaKQd0I3pwvVHck4Au7AHgTYLmAznd
 uwuxlXzjOCTWfy8Go8y/bFVvJkCHL3XocV6ZPgELTAJsndTCh26Cpb1cJs4tMWX9gIXxyOw9xPb
 PWnp8ucHfIAayNveq1g==
X-Proofpoint-ORIG-GUID: oVspkaFNLz7L_vT8IrK5VtE8Va4N5Z6M
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b5f64 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
 a=sZ60UimZ3rn70fEZ:21 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX99CoEIPCHjpy
 22fAp2ds9IRt5miXGC481+Pb/jFxOupigXcyAJHkKBRTuuIZDFK0FvK2vNaRzeMp44aj6kqre+j
 frOItnenwa6yBnuwssXLWJNB3Tf87fI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add the pcie-mem and cpu-pcie interconnect paths for the PCIe
controllers on Kodiak to describe the bandwidth paths between the
controllers, memory and the CPU.

These paths allow the PCIe driver to vote for interconnect bandwidth
based on the negotiated link speed and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 057d7e62b2dd..47c8bdba6648 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -2298,6 +2298,13 @@ pcie0: pcie@1c00000 {
 			iommu-map = <0x0   &apps_smmu 0x1c00 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1c01 0x0 0x1>;
 
+			interconnects = <&aggre1_noc MASTER_PCIE_0 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc3 SLAVE_PCIE_0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_0_BCR>;
 			reset-names = "pci";
 
@@ -2427,6 +2434,13 @@ pcie1: pcie@1c08000 {
 			assigned-clocks = <&gcc GCC_PCIE_1_AUX_CLK>;
 			assigned-clock-rates = <19200000>;
 
+			interconnects = <&aggre1_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc3 SLAVE_PCIE_1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_1_BCR>;
 			reset-names = "pci";
 

-- 
2.34.1

