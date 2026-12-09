Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799854;
	b=GUTZKLpYSvDjIHK9/1l6psLX4H1W8Fn+NiAuWPr4IsUMaop9S41g/sLD/XXJRUbeZQgy
	 5gP9jsWdsK972XFpRimRiCWrFbAUXboquE3Lc+yBVJN6OO4SXrb1MKl2F7YQqH+PnSzu+
	 k+NqNubt1sUYK8tNTAcvEst0MNkCVenc8jozdGikd4ay/DXNMkVtzRklkRUHiNrOtNROR
	 JL7giutRyZ+J2v5fFTm5G6ZRI6NuJRVog7Zjnz7AKX5G5VsfpyyATCujDIgcpnUXtgfHU
	 SvGSLRH052Y3YciCZn+Y0LuNs73ktxFwz3zJG9Wt6bF3XzGM7K4DlotxtBHsbMPXyKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
	b=Z9D46k7PaQRgXCk/4elYTVdmiyEd3879Voz74sXDl4cBHnPQcOMctMh4nZuezjYCKH5K
	 cbmnQhonquanGR0zaru2Ep7nONrvMzgtonjq2AQfVFrQwj+vIwIhFN6BA7szbbHfaBV+N
	 5qQRCJPEoC+Vx7Qq8EL46CXnnR1FG1dljcE+Piw5o6a/HfYZeCAYJpDHl1W83ZwzhfMHe
	 AxncAK1Sm8NN1OZvbDrYW1llrnyXERZeX/bf4uZut47sswH4dY5kWCg2gMpP34k3sie/U
	 1fXXgbFuOxLblkL5xrOQdGCT8trAGQ37vp1UXiN4Bqv3oNqTjfKW3EyWVlUIWRFAUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVXc0fG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJovHQpM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74103606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74103606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVXc0fG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJovHQpM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xKNK1092285
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 07:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=; b=koVXc0fGGwk4OokK
	MAcnD5oOT6OHzWs1kj0jWmrQbHDgkiFqnyCjcckdfNw33lIdzOB+CiVDXHQGs9wy
	g2SDqXyKsFa1F+yf/b8X+l/qiTwt0FZpjVZ4wcCsqb6nz6VRwgyyMjXikOA6OXyG
	dhbm5/tV0GuzwELyXVDazyO0nMotcNzS8M481uXMua7FQ2sCS0Z7GRjAe26UlhQK
	Rw/1EOmX0+CxLlnFslpXMyt4aGaRKMV34KweomDNeMpwSBcmSjbs2louywT1Vzh0
	A5Ghyyi70VkAZ8w/4MW9C2MClyaVmrHgllkOj2LcbpgxG8AIm5+wBHINm/diB+J+
	FcrKHw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcgxy8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 07:04:13 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso542687c88.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799852; x=1797404652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=KJovHQpMDBdDjckIZahb+afvKGI7PgUcsJVLhsrToWKAIMNzGt9nkrgkFmWSqzetyP
         XJlJx9+RHWiuYRr7ZWjrVtfUNjHbAoBuqOYNO4nd7Ej2BXvtf8Eiojdsk1aQa5dj5VLN
         yfUugxsYbxm0bH4KGeHjSEnvtxjTOadY3a/DIdkxDHznVUkOHD0rNTrVe+8Ky2PXujXQ
         /4yeewpAwpXh218eesZn+qv7qCf5VLVGSxXP6uPXv6M55gaSfbYamjkihgTiAiTyq9ve
         KNy5X14sl1wo3xkNvXCGAysELtKJfEGa3n/v7oOLGWxxYyu6JPplCKghDwInkzABQwwR
         R2oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799852; x=1797404652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=Yk1TtiQyad7g0fcgCtVmSBsCndStRULO3nnUwwcU4rb0vcXejtNSR/u67x2JHkw/Lh
         LTh/u43Xp255AemIMxulZtvmZVtc8eHvP57Gs+prin2SJZV4Xf6dVq1gyIPcJAUlmMj+
         dJN/zIH2aJEIAcTJZVoavR8RbFsFU753zauPKlxcFFU3R4sh/wxDGAMLloHbKCs+vhGP
         SlNkag/Lu2Bp/cyje9zPdqaNsODlB/m2bRyb5PVgGydhfmv+jsjkMey4cVVQtyEn3GrW
         HMJ4Udc1D6ye1DMgT1E+wjVIdM9A/8JthV7J7wFPerz7FEfr3H82SZYrN5k5KqiblGth
         SgRw==
X-Forwarded-Encrypted: i=1; AL+hErEnR2LkibLKDZRX6yM3HNzpWlFbEEocURH1LZnVje6G87rTKsVFCr0M0Ju9g1bgb6jNXaebECSWU7aR@vger.kernel.org
X-Gm-Message-State: APuU4Z8gzZEJzMBY2RDHrVOR4Rg3yfp3sJG3z86NMtuvR5RKXGS8w7ML
	9xRIc8O4Eyd1N5hkkx8RoGDDpZOGvUr8jfzz2L74kylrEq7qrDiEfPvADqY/r1rsio4ZS0zXuce
	oyC64/GvcORVIS1P1tRs+9++6n1HipdcAwUbCjupyaSurbayJjPGFtDH8dWEHqUST
X-Gm-Gg: AZFdTZdPCrIIDN2995iBPYB1uBik9jkRKCb6JWsefyx2H9WQ2eVYY/xSPb+jQf8qZAC
	RJ8HGDBEmzwp6Pm2+NPiT6JX8vGWNQ9szBU1jrNzGu5/Pe3HW6TK7Bywke5ODYJMrjke3ltDasp
	o9GjWZScj674jisu5Ngp6Y2Y5/yr2xN9DJiVxWR2TUHy7sozCuB1Xjvq+PPBbYvQaM8lHN1925L
	KBqZojYfFCNLhXlYxTu26AE3L4YHI5uZko7BZ6cHGcg18h8NuocidJUTNlI4qO6wb/zK3cm3JE+
	R1otO4ekGrC9LOhhDMRycS2wi9dPdKM6QLAEfuQ+s1yqbKq0YTQgOJ3fFZJq/zLGT3QR9bWcgzu
	OPNzRfNDl+OlxklJEdQsu/Li04uMatXI3eBymftEA8xUX8Gdak8sv3oOZMOd8dJ30r4BssAqiIT
	0zoyfWWPicRg==
X-Received: by 2002:a05:7023:a5b:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5fe84a71fmr1376599c88.21.1796799852276;
        Tue, 08 Dec 2026 23:04:12 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5fe84a71fmr1376583c88.21.1796799851812;
        Tue, 08 Dec 2026 23:04:11 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:11 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:44 +0530
Subject: [PATCH v3 2/3] arm64: dts: qcom: hamoa: Add opp-level for UFS gear
 speed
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-2-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: FFVZ4mZ_q3bwP1mELS8BwSMmeGnHgtIm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX2/pHQcQ/oaZl
 4PPlGxMLNnFcb+lEuh/T/MKvjOvfSqaQWYNHn7DH1sagUbFTIc+nid8tbcP1vCuqi/pW8QFyOu8
 aFrWxRkpf3Nksf1RsTDf2J9QfjNe+GY=
X-Proofpoint-GUID: FFVZ4mZ_q3bwP1mELS8BwSMmeGnHgtIm
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18fd6d cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXw8px8bgn3SHl
 a11lOvnk0Rflu/f9CHzT/vaq8dfMRMH1ujU9w6/um70NjqelJx/MStNeZ8ZRpZSl6QtLfB2O2IF
 aR32xT688QDf9W6UZUMpUOuzps29QfQ8oqQ3uT8Mvrv8bNxxWmQwP2/3EXBnzigCPqr70DucuUf
 wOrRXJZkDdqCWO9vIf5VX71GhQx4OgVtwTiFWUyHZgovnRLDsDju5/G00R6nUy8Jz9J2TCPO3DR
 mAvBQ2q9wVqqUp/itDDHacdj40bIBDvewsWWdMACj06E3klDFBJCeHje3XSlfmzZtlqAlfxrt0H
 d0uHNl0McS+1ABp16Cttseo+MFsan26SU83g5ulff+70/K47BZEUEXI5I0usNsCooUy07ddbpXx
 lwLlMlCByDuDHgWmR5OAgxK8gRinWduCFYxLPfTx45UcEffNhgroQxuspElEEv90hVqrUuX5kdW
 +eXNo0vdPFHMfogPu2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 75MHz, G3 at 150MHz, G5 at 300MHz).

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..71c8a428de51 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -3946,6 +3946,7 @@ opp-75000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <1>; /* HS-G1 */
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -3958,6 +3959,7 @@ opp-150000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <3>; /* HS-G3 */
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -3970,6 +3972,7 @@ opp-300000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <5>; /* HS-G5 */
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

