Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199322;
	b=pgsp2apb42N/Jq4YfcGQNaP+3nFaJTH8vxDt50t1PlYu7U6CuYsV7uG+RonccGegWP1A
	 FY3YyUgRjOcr0R+Ulf/jm6SrkwvnwEyxjlOO5jpumZ80pkhJ9zl9TFej8WMX1MSM29w8f
	 mF5uXC0IFOucvjs47n/+Ykg3dre5zdsPtLB+Xn1HdqgCusufBRhzeIMuv/tIyRIq4PaqG
	 5jm6yT/xFRR0FF/AxUtccISPr0kjbJHR4fgCeAMKo4WLpw0Fu09mvu+uecCquOXkd6rUX
	 ngKp518xUu6xtK6wzW+jpfQU8IscurlpzREovpbwl7OMx7Dw+Y2PFF3CgreA8OLid4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
	b=nWg6ibWiHXeStld1gmMjZMcGXabcoXQpw82XTWzRzrJEfaXeCdViCWP3dwtThCJyaDGd
	 vK5nspKCrwes7+pE8AVOk52yLatJmapZikGnAzlFvQoIArdZ10ULsYTQaE8CpTjQ7U0M5
	 aJqIK8ngG9O0+VZlhKK/wjMd89bda0ttC4kz0poRgL5uipb7XKpGrv4D3NegnPHUz8QHe
	 RjRId6cm5y8co7RkmOVWGWRA2Pw9/0Gt8mAuDoTwTsZ5qr9yJxOhdi5KnVKMpN8hvQJJq
	 w/OSVGqUt7/fqBxHorPXaa2DPAqwjhr8HGWisIA9xGdWLc6DgF1/KUa4IDXYHCEVK4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nw6pers2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWBaT+Ol;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECA3606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nw6pers2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DWBaT+Ol
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26os8P267548
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 08:15:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=; b=nw6pers2fbBRmJ69
	LtV5HfX9miH6nmHWum5yPGRJoeSLC6swPsyqcpqd1To46AzWIFvPTaZlVCMetW82
	Xr4dTgNLcKT5iwoQnoF5YNNhq25xE5gi6b0dGgglxnbfABvaElXNYckHtLG8XgBI
	0yPA7+nJ32FTXnkthijdwaN2EowdIX/2HM87gU5Y2ejkYRW8jpVT7DVqlBsE7kki
	0Rfbgs24n+gJzb22p111pNHHQfr/Jt6wm3Yfj/zB0WD5veL7RnQaBtxdv7CLG/pl
	MnEWl0Gp/XSCsu6X5wbS5RrMqUJAvwsnsOhjzTF6c1IsE+9lD803jAeci0ifuWYM
	t7nsAw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax2wp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:15:20 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so6627399c88.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199320; x=1796804120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=DWBaT+OlWL+XaHIBB1i3RbnPC8+oZyQNKnv1IayAT6spOFMYfmDPXzYcjnfm6/heAn
         Z4Ri1CH1uCNgdWr0H9Dx4Dp40uiPupLQ2ypKiAOky0sYuQujd94pjn4OzerbnzDaYeQj
         MuB7HBqLLKseaaZdFtkWvpDC6OmwKoSo7AtdpR5TlxkelkKNdDslkaoalQe2d5UkPXeR
         MRjSTuoWaqG6wYU0UCDNMSBQpDXkpb4ZjYLkS45ajQk9Do+qbchCbsW7DkLIFS87thG+
         vxV8RdxHuvqaeRh+OGE9VfovHT6CxgToEVoD6q6UvYP7jutub97qGgdMKVnxFq+YXoPm
         NoUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199320; x=1796804120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=wYlN539XSKgDrKxMqkKje4p5/PFLUmuqlTSLoL7MGbqK/S5Cys3luHS4JeCmHH6ZEu
         6U+ktJsbzmD5NBoCEfSXqm5t/8Skrpj1trPAeybUSvXMSNYn7p/eTr5y3zDw3OSazoHW
         Ya14pnm8ZBg8EhVf5Ln2Kkkl14I+kLcLz7ZtFKHKIOUxVFh0Pz6QVfQKxvVpmSNhldQp
         rsywY7ZSIbvEL9gEtjGAnlXAHQ8Dee7KiKGMDLSX1fHVu4bRBDbBa4iGiM2D1fntqViZ
         kdwKweze7tidDFX8BDnOm/eaKZ0et/M2FBgjrYfVjCuhAFxODBnkwG3qIYsT0ZXZQqFb
         JRmg==
X-Forwarded-Encrypted: i=1; AL+hErHrx8XjPFiHo0g/L3hWYVCfQoBckMln8Zg1PwizOC1tnpWxOAi7wge+PMhNxhPBzIW2/iMm8YyM0nsn@vger.kernel.org
X-Gm-Message-State: APuU4Z9bhNuZbvNazTmYIpI5OLliLhC2e6aNNVwn0ytO0tHJb8ZR3hFo
	iNy529foTWdiTPy9LPRSKXQfSzl9ob/Dr5RKvl6KpCfgWqqB6rBz57I6TJrJ5plSW3M9rpqNlP1
	LHLBh4bvfVsx0tqrtmfETHmH4IISviBalGrXB8+IDLskUUUqdxfoNRS2AdAJgTmKh
X-Gm-Gg: AZFdTZeI/iJfbgfwtV5HlycIWwpQV8zHu77zeFhUt9nb1vFVDzt3pVVQ4xGIOn2qzMC
	+aHY++XHrIAkiLSG+kr5dYdu3SkfD1ZEPH1/9xtBQ0iJvz4HE7ujM+fxDz4vl5eOeKPBgyHdxTT
	m4DPsa9cSOIajLhY49XhzmzozZF09ZN8kuzYVWH41luvXZvxhkjvbPoCzYnfS8bY+a/Hm8XqLQd
	DpCkLsGOXso8GzLWn+K6ZhweAaxQH3k3LsLNaYInm24BFMG9A979Sr5z4oc4tmLFsxOE6u5twCs
	4/tnkqR8e7BU1JmNnZx5PwfCGT7klsdDInqwiAYwkOsX72mzML9do6Z1U7NqpHbKK6cUYtiK0q0
	ATyZqkI/cDw1B8vE2wKoyfs1iBjp5ad73Z7+GbNADI7Xzh1wkX9ynEdC21rCm9G5mQVtux4NtGl
	fKfSQ4Pq6k+Q==
X-Received: by 2002:a05:701a:cccd:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b5568234c2mr38548438c88.1.1796199319758;
        Wed, 02 Dec 2026 00:15:19 -0800 (PST)
X-Received: by 2002:a05:701a:cccd:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b5568234c2mr38548405c88.1.1796199319139;
        Wed, 02 Dec 2026 00:15:19 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:18 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:44:59 +0530
Subject: [PATCH v2 2/3] arm64: dts: qcom: hamoa: Add opp-level for UFS gear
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
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-2-e2fe4cbce19d@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX2itpJGgxla/V
 z+EQ5f8kVyXK3yEv+KpVt6xe3B8lL29MfbgTbEoicyZJ+Wgs85HQNrcBzUVjfp9PQz089k0lRPR
 EEy356kVTWnr0GvRyEcIdAGIAkWe/po=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fd398 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: evF5gmgvVoNaF37DqQqxyzLIUiQQM1Cx
X-Proofpoint-ORIG-GUID: evF5gmgvVoNaF37DqQqxyzLIUiQQM1Cx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXwUgGkSYrr6Fl
 7P8IFI3i3OGeu9GLkFGjTpKA2Odxcn5o1y4Uowy7xyxzNCBoa5gsEU0/W5T10J6JsF9MLAGiFQ8
 g5acIftliNcifhzl2/UJqqzzgxn9LcHD03jhd3wuYrfioCewRikkczVNFq2vCLb3YvyQsWgDpGG
 1PYPyKjypY795SjqTeQd3dvk3AG/bZv38ohzZiPygBnW7zHxBsN5LP9mViAhBgVv0f8hkMPD4qZ
 u4JeyvfaGG62/ESJa9X3qh/TuAMzT7w8Io7yIlcqbfBz/MUPf/29wa2wIN2r95h49JWcT7Lp89n
 gvtRcVR0n32nUVoIBMQgEudVE0L2qW5M/qwY2EmQKt9M64cQjz8xLZ0i/i9PORX07lZG9UCYdra
 dx6D8XoWRKeWg6PMew4rbj6UyWMg9vqyia7PvLQY0D+PcFXpnLa/5Xa+cgp/laNki/OFlzpqjYE
 ZxBIDh5igZxHEd63bHQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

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

