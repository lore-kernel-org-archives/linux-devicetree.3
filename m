Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720620;
	b=NdI43V19huWPLNEXdkZzuBj/UdmBqbJRn73iRG7qFUEEbYj/KnGIRpA5ZGpiQDyrziBy
	 oYex6U7fuH5Eq1PsODp6s5x0i+p5M7uLjl16wmcAK4yxAbdGSzgCUMHiInojWVHmayyzv
	 d0ptcsdATagUcdVOaG9b8XSGc8xTtxTHMEZmqBgyGBBlOSupjS+BJCDf767nWTOC9fqQa
	 rEHj2VXOuIgbEUualmE9awG3abvAody0GcBPTGkEO/XPdjEeiIxDSAK0Qje1FyRopbah2
	 DagJyvTeVCXNVR4pOvZvy3HAD5ZL9QMB5zNGDLUM5D9kZTK4cO9nnoWSQQvWTeGqTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=;
	b=QdGWs9aeYDEyL2BakUM77tDAnqxv7ROXRf1YrWnxlFJkRslOjur7QhckwwSBM5x1lbUa
	 2JqHlV9+jHlcuKjPt2IPuiZTBG9/5nGUP1QGzuEcjqqo8X3nV9Jjn4CpIDaZI2uWCaHbG
	 r3l5s1Kq/AT7BEgZ97oUxp4v5AudkNBDVYwkx6X1nurxUaBwrmV2T3mqGoMbDuo+lVxi5
	 /1w0Qy1I9+qyrEL4ebHouqwA9X6uMQKyIerhc2hBsLlntk7hQcQalah1mqt+ICXa4nFVg
	 vd69zWsma7TyDGM0tVLsdgezwlmaeF+9/P5pXbYFE17gvvEYQN7rLnuCsfrKtCKfjIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4r3wBMl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cq+B6725;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7470606A68C
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 09:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7470606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4r3wBMl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cq+B6725
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87op8X2448564
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 09:03:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=; b=e4r3wBMlhbizPaEB
	jXs9HlAkHttm1aKige8WnfsYN2T013HFew8dCxMoXU6p7PATiMPag8Oit7mOtkLM
	RJeHBm2W5Li3Gos9kzFag1Kj0ezi/9oKsrhUKE/i9/bX13HhQyWCm6q+ja70cZEi
	SD9Zay4W8Y8oZ38dVZb3PeEuefdSJq6SMz25Wqpe/jvx3AgP8DLxyd58qpldloMC
	NW2wbM5wZUml2TrfxlfokR0JR7uY5twyPg3NITgEEKKHMIidf/T8HJS/HLacUn3D
	ESxNhc733QZKl2Wa5+lCU+j7xLj1ZnJqb7J8HV9K85WWQXbiKJ3gX2wtf/vomZnn
	FNveqA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv689h3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:03:39 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so1795705b3a.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 01:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720618; x=1797325418; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=;
        b=Cq+B6725a2p5ky6kz5WwW18MNBIHfXiSEFetcc6u6LkAJPFNZD4PRwvRMG3Oc4NEnI
         h6NFjzsj+WtN65HCnPPDwmRYFk73bwQJs9lz1vpAKlnxP6hnYrxRkuVAMpvbnyEaMXlZ
         UKl6q9/67JH4jtvSTNv+2regiN9FtswnVNxs9hhex4NDIfYxaG5fp9sX+2JWCOBmqi78
         BtptcFNnPLHlC8wRRwmr1V4ph9z8c6Y612WkLrW90K2mXYF1GZ/vr0lUJz4T4EqRltn+
         HV+2RXcJlGpPR0zjGTP4PLWBrTLlr5w7UL3itymhIbAzhubjo64YF8x4Vw1Q2fp2eKzc
         Ar8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720618; x=1797325418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=;
        b=rH9QwiOHIlrOBAZ57epmCc+9Dqpsd6k94K03R2scxE97dbFSzpKFfEsDeqoIHllv8V
         SBA+51DIJQG/45oaqOCCttuYWHwyjK5rY7r/VIGMwrT8QkLn+5gADv54d95CCMRk3dNf
         nV8/nd+mlTbiI9pfuq8Bl8LNGsdBCFEM1FEvqM9jC8cUyD3tSDwfLuAV7xe83tKeO3yc
         3CCt4AddGgxj86WZOvytW7B6Lh+mtUXpUOCpQSy0V6U1egNcD+ZyJEQ6waAZpD86EHVW
         BgKxK2FbPyxwD+cInTl3ZHJOoa0u5izkdDiCEzoxNSAd3pFkHUofmd+AAH68HvwEh45B
         xdTw==
X-Forwarded-Encrypted: i=1; AL+hErGVQ21izWpKh8TC8ZGgTV3pXdLIpBg1hrsyxofFC8HhqghJaxPjZzLeeLjoGtcztjpAsmL85et1Kb89@vger.kernel.org
X-Gm-Message-State: APuU4Z9YkFZSJXGb+rr8iVu+PDhk2AOnhNxiMUl6KuBnGNcIE7JZ6n0T
	DlM3YqxY9DheoUQCh4xynHuZwU0NF//yJkde7tAt809JCBiPk7WvfstRG9Q538kAtldVeVTdTAh
	8k+ceg/ZBK5ImkuI3GzuzdBtwL5u6/wedUJDXLRelEB+wgJS55e91xc4FhvCHUuUm
X-Gm-Gg: AZFdTZeaXZHQ4MnbLS8AIsW6HHF/tWfzO1Z4Wkf2B0Rdm0iRjioEP/PgiPhyCIsCH+G
	OHAiWDhdgDRtobxUBoZtbClFeYmZVwXcgatdwW4GllByXhxYQKhPQaDNNxPZPXsunbujeAh87Ox
	kibgwY173O9GNAv+//TwsgvkwmbtHeG8i6fCPjxvGi1MjumpeRy2FMwocY5nrRgjI6Qltyai3VC
	glwAfUpfTHvjrK/eliKQ9Tsod8aotuYY7fmpqBlZHDP+W+3v9GlsyDwle00yM7hPkvHSTPxVo5t
	o6a9jT4neuLvmAsFcYcuov4cL6aTps4OUozX2yhFQUMtd5dY4NyJFCnD2yLHjA97X6BLkZSd9gn
	FHiKOG5RsB2wwHPuQUg+0Fx4w7kjOsmqEKf9qNUU/oRfdF3EVZgIeaBD5urbXqpKiUOfjSbWWiw
	4vHhCD
X-Received: by 2002:a05:6a00:909b:b0:8a0:1889:9685 with SMTP id d2e1a72fcca58-8de2d32f87cmr12111912b3a.28.1796720618513;
        Tue, 08 Dec 2026 01:03:38 -0800 (PST)
X-Received: by 2002:a05:6a00:909b:b0:8a0:1889:9685 with SMTP id d2e1a72fcca58-8de2d32f87cmr12111898b3a.28.1796720618100;
        Tue, 08 Dec 2026 01:03:38 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:37 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:04 +0530
Subject: [PATCH v3 6/6] arm64: defconfig: Enable OV08X40 camera sensor
 driver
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
Message-Id: <20261208-glymur_camss_dts-v3-6-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=715;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=7ge/ovBe1gU8sW6NidDPfSeLDCnfsrffnmW3okdgrjY=;
 b=Kxvlh+fIofvheGVhi/qXjMM6t7SZbuBBKe1MnYFSMqLkTIfGvtwSGpN80O2koo0RuSpiGg4UH
 FEVmCAQpAueDNPWsr48+9fp0zIskgo6pneyApm24m49spOffuSkYKMR
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: -fAq-AquM8YX2aEA-B9Xj40IIzUduTzV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2ukBYmeTeDZp
 LSi5N9S9r6moCA7ol0xjSGUFNVBpHh/wfObI4cATV0FLgyyc6qzbDZhz5Qf4GexahfiDhQuxJUq
 4IjdE9T2PbNDwUOdLgOkaDJ40euAjzk=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17c7eb cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=WSFeanDOTqpEkpu4Xu4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2x+uWvh3ooXt
 TG7vfNfINjxAmF/ylZlGB2V5LaBuCd82TKaQTMlXnyBYnmxviQwnQRrEo+tp6RKgqMgc3HrvBa/
 evUFbG/3d4U4MmEk55bRNlmgB2wFU8tEt1sNkSg8ouwUmEJmTiHR2h6xcfsE3GhZ3PGjx+jIYsf
 vUhUx+HsWNl0eABt/aMoQi5DB6wPVeMFG9+B+xaxueCIBXhZG2S61uVRwJ2p9XXZ0YJmnNsKLUl
 hTdOwebOuEenxZXFjlF3JOOlJHTBdfbPpDxROXSVyG7SBmVa5ACTwNPRxm1aL8tajkRz3k/N4ij
 HPjuOok/Uv7D5Qs+3KZKNfyqbMxkvAampitc6jruW0n/xrxiv3IaS38FRS5NiEFvZuBTA3zTgio
 4XpvLxtxIcii9WorCalvULLQ2mIEVnCpkNHtgqleDrJ4gJxoHiJqYmvo+usSdryilViADrbgdhY
 kFITPMNiP3RpZlA1Wng==
X-Proofpoint-GUID: -fAq-AquM8YX2aEA-B9Xj40IIzUduTzV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030

Enable the OV08X40 driver, which is used as the camera sensor on the
Qualcomm Glymur CRD.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7fe4d9ebb380ba4273deb13519f61..ee66420c5753ff9968621918307c2517a14a7086 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -970,6 +970,7 @@ CONFIG_VIDEO_TI_J721E_CSI2RX=m
 CONFIG_VIDEO_HANTRO=m
 CONFIG_VIDEO_IMX219=m
 CONFIG_VIDEO_IMX412=m
+CONFIG_VIDEO_OV08X40=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m

-- 
2.34.1

