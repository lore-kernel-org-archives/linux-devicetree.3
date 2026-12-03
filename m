Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309627;
	b=eX7+0z8irCG9ks/nQl40vXRxmBHR5IH//eudWAkUkTHzJTwURIoe8u2SW6IJIMz5Zb6E
	 FGjMb/cfRvauARJr1mYldP95f9AiD0XhmOweFEYTPs4gVo7JHfDQY29uLRSi/PyXGsYhk
	 0SqLw290ImIVApydn0NFegeOF+s4xjfCFGpzifnE44zvlmqvi0JljsY5RmzaGsUuUm9/l
	 35+/Sk1eKE3izELFjWILI9BLe+maWr4WiapcFlibR9MWvHBKMdsAaUYUUnYMfLpabPppV
	 Ai7e18lvAWIbt4+Q9b0BKhGSFIAMbj83FVYiel6dnopfGxDPOiMCYG6UYYk/tRPH0iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
	b=NOicTZw9xmVXvHixnk4bZZ17yMUYYKQaHVjITNbzP1XwguTJ01Hh1yNheWa8oSj4Zs7z
	 csC9Knn48FMqvYV18xxyNOkCANTebtHglkG+P6yvhPPiPfVvdn355rcvbPBsV3q7ZcfQv
	 D0CUYlzBtJL7z07h95q+9c64b3UAsrOaS+o4n6z/v9vzWHo5MP2OiDWmJKSchDBnvMX8K
	 A9j7GFxGIET4pkbEg/ISAqAccnnk3c3jpasct1MWmGIWxvbpCgyVACfl1hTEowGcnuQ3V
	 5KHe7uhpzZ8NPTM2ZyVCLkbRPkDsM2r03kQyUp+g6CTRf8timJlLr2BN/2QPuL619cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eRSRWByl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNP+MoFy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5CA606A337
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5CA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eRSRWByl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNP+MoFy
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EY5xH362523
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=; b=eRSRWBylViU+QOC2
	puFEJEuqVW0z3G99xXr1Ora8rv8q6ruNsIKA79E5gsBIWb4AFGeWufSxTGuznuta
	XrMkP2WJOn/TCdkjnQbZdNTKDQoeLA3IfpH6j/4uKAHGRhHqdxuAym/vs90vHRFC
	sMLf7XHP/quxSB6uL31VQfkiFYg3n/6GGw1WKFpT43l7d6mNwkYUmZV5wONVZskp
	u8A6PprD9KIxucd3CxpLnB56SVSotCFaXpHDLdKxO0zzsP+6YNGy8uqbJ9S9qGU5
	rdMqaB/c/z+shsKt3z6AFkAHGPKSoNSkLaqE/ftfvr5G/DSGZc6H9zWZnzjsGpVJ
	k0JX3w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395j354-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:53:45 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso24099535ad.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309625; x=1796914425; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
        b=LNP+MoFyw3gWnz3eM9aRsCaWycZAPCT8Pde8kRUeDBQAjJ3tYqiWBy0vG/k4uYZ7TK
         /Wc3d3gRIAytI/uMycN54Hb1soIQaLxXpYU7hF+UMhX3QshLDUeF95zlgbb66wH1NatO
         +HoHSnHFB1Xc525oGz13Y/zAgdl5Glte3kBVdvDpToRz05ruxU7iPcHBK7CY8h7UB9Nc
         xYXfuqYuSyXnN3h8sY+QTsvDy4V/+1ZINCUGUrlBcRlylmP4tA3FjBPWLPojRQAd2GGQ
         3ZcAVUOiYVyZ9KqpZbTPm2Ks1ELT5QicF8iHFadM81UDr/sXbO/eZ6PIn/braOqSnrZh
         rzOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309625; x=1796914425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
        b=T2KaAQPxrJz7KWDxpyRQUReTF3WL0ye8DIkfX5DzzlMdQzSlmHltxs8SqPGrfV4kPU
         165jjq0MAen+Wqlb8WjtpUUu4SUtNY1jZqLErZYX0Mec28g91iCF8+es51QoESbPdh80
         Y8KMnaRUC7MjFrtyu7WxiG1tSfw2hxWj3wKIle1WHZZcc9ZHYHuWaJ1fVdsP5LoKpZXQ
         KtRHJfdWsxlEwoeQPffIFAj6X16VhmeG74sUCO2shcm4ngAdf+SW0zP4zDJJJF+Rh2Qi
         2SfZUzll7ogv3roHwTCYCXJpZBbL//6P6ilSEDpxIl3UIUz0XcJ15Xi3T6EnPKYR8ivs
         qfww==
X-Forwarded-Encrypted: i=1; AL+hErEWY1YN1LvL1ZdYljOCR+0oQlucIPPDNuvJgFrPoU2YwShexb+mDSJXqMm0vqBzUf2Mrbfvy/AgNs96@vger.kernel.org
X-Gm-Message-State: APuU4Z/mga0WJXLx3ijGJTbrY2VB0+WmGrfEVWNP9/Aavip5XaY1azaK
	weV8rDqMk8tkr/CF8sEtK1C9I7ekxH1/Y764W6QQu2UBL/ZhWWiFsn7GzAlTfPJ1Bo/s1C6SOQE
	7B46qYTkUXWAKHN61TW8g6Mm4GWoEOvoniaRcWnfmV/+EFmee4lJPxa3qFiWMDZGM
X-Gm-Gg: AZFdTZft/dJkV0u7mJV2ESiPJVMD4JHSlftanyPVmLHtWn/aX5x+5VePGOJtGOBctt9
	n5E7gtkAns4WTNdCGrRLwq35eUMKvLPW7HFEfYFnC647Eo0L/VfAOoP88kfpsYGz9KK0Lig9I2q
	Sy4jXolv0pLq0jmDWw1n8zeY2eoIyf4iKdj9NQc5XjJoqg0HSTun+kpvHId0WdRBaSD5B76b57K
	ZG2XWQMUOuXKV4a+mKDBb/U3fLgWBuZI1AKCpF0C1RAySHyURdh2zwc88mhh7/53mT48oHuNfKT
	Sv3WYj8dCUE7NAZ2VnHOkAFb9y0Og1S1tF2qIhcnSFcyl4EwmBS2YxqTKekgWdpk6SLdF126C3q
	0KUCWryawJ0ikeL0rhUucJixyzzgZ2Y1BpqA28VfhxQkdsGjKCaxi39V2b48qf+t0rHnPI/W44N
	hv15EjTkl+LA==
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr435806205ad.71.1796309625248;
        Thu, 03 Dec 2026 06:53:45 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr435805845ad.71.1796309624695;
        Thu, 03 Dec 2026 06:53:44 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:44 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 20:23:25 +0530
Subject: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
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
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11827a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=GLNDWE5X_zZ5THuBk68A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX4jqx4p1j0LuY
 Swk2NBbH6lUlWV9/Y9EYgBAiFRyIFR78R3WyVaMAqZO0etdNXrWJNgo9DUheOb0xlq6Mm3Lo9YX
 Y79vyymScCd7yLDLO/COg+3/v8IwputL01uG431LDHDs/DnCwtdCjbgbcdMRauKymd1CPYiTnN/
 STEywldgyquzmltVusyQoWYJSsLHPV81GXizkC8whU9Rd7VC2XsFy6bvUGau8iJ0E3OCelGvVy4
 +vFQLOnvdAf2pYQlPD27h5TQ+5Vi9cJzd47mEYXBRFcGbZNwR+BanDp6SVXLVkknRTx4v057FUE
 mxubK5EfRb77+cwp/abSfuDmHVcOFMX5c+O8Ma33gPvk8a6ShUXc/zt/3TXfsyLqofeo7SoF/vO
 3E8lFNrMguKJqKRh8jO0l0JEwUeBizy7C+cmcuZh1gvMMpgqeLdeQmg3ac3P4Oj0oPx0zDlUVcF
 5vPmJ2Gc0hZEgpAoYng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX9iSylsWgRsGE
 GqUhuh3y/re9YyoIjHz3KH2wr3GzKlh92XDiVX0sFmEN98FNpMSolu+utoehlFBWTM8RH30CEpA
 kub9ZQRSOEray2fdCI9xXB/Ejban9Hc=
X-Proofpoint-ORIG-GUID: FjVBfI-o7oFxL1d4UJM5IqLGvWdIbV98
X-Proofpoint-GUID: FjVBfI-o7oFxL1d4UJM5IqLGvWdIbV98
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030059

ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
describe the firmware streams of these remote processors as well, just
like the ADSP, CDSPs and SoCCP already covered by the overlay.

Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
apps_smmu_0.

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
index 50c5057f6683..cd6a1531b2f2 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
+++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
@@ -10,6 +10,14 @@ &remoteproc_adsp {
 	iommus = <&apps_smmu_0 0x09e0 0x0>;
 };
 
+&remoteproc_adsp1 {
+	iommus = <&apps_smmu_0 0x0a08 0x0>;
+};
+
+&remoteproc_adsp2 {
+	iommus = <&apps_smmu_0 0x0a30 0x0>;
+};
+
 &remoteproc_cdsp0 {
 	iommus = <&apps_smmu_2 0x0360 0x0>;
 };

-- 
2.43.0

