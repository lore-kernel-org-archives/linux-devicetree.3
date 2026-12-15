Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341654;
	b=Etg9kZyKjjdCOsorrYGNaSRUoWc69oObXDMih82/GZpRiB4k7Vx3/bixxhYMGEsBDZJm
	 WcceAWcdgUjhmxVcY8VccwxwX9F/ndVd8YGAVJ9iWO43rVLVriQc2fqSV/2r9yj50znk2
	 BOZZQhy0uAvZjnny/ycudlTOEoPA7uBjT+heSZkocJffp9MtC/E79lhc46zKMW1SW6lWl
	 DbW0T+6BC53OP46XtfjBdvhPehVzzirI76s8Epht8PpA22OE9ESflvVjxKF9Seibhl6C8
	 EUlCeyqOfId1VQHVc9Fuju6qDa9ZulVFoxvK6if7Gu2MK2/yOyRH3che4mGigv3S5pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
	b=eoqFWVT645qyDLi7A0Td4aB4goS0Zd80m6hqNRt1aWJguHHVAp+kioCCpQjbd5wmFG1R
	 brW/lFv8r/vS0QvlQD02msC8gAaiFNlVcDY+Xs/4G99iHV0rEAK1XJj2U+94D4yxvJ6Tu
	 vWVAiUaoqe7OA+6r7EZaoOloAAeKgAN99ZoYBwBd2JMv+uOkthljdAr0KZp131HaNCyig
	 0mnsnbjyHU70KeQQwsaWKs+HFQjW6rJjBaiCyT2o6icisOHui5WoekQiS+14zMIYGPPFW
	 AOq3X4BcBPixvthxFJevySUAtd6cXLRBZRHCs6smHIj+LzMmBrN5QHf3xjEZc0wcN8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VHuFH9Th;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjYDgB1d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74D2606A327
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E74D2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VHuFH9Th;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjYDgB1d
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1SI5351319
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=; b=VHuFH9Thh+4KVMf7
	rBzVCHzuzeZ6DZ2hBmY0FruSXnVF/VIrvajymV6iL3F9whMDK8su28OnVN1Ej6On
	ZFHOm4VhYzuEAacWyeBz6AimvpXtYC2KWxUIcog02mnr52THwWLEu95FnDFmIW48
	2/llqNG9SqNCvD6r6tzu3qNZ+VKGpAHe88JMc1J93ToAP+C9GcEWKWxSP2bOW6bW
	uCOSp1ghlFNoIEWea7N4vpj1m14g8haWoXMaQOGvl7D7i1SMuh8byO/Lt7iOG6xu
	1pk7HfNoeOZ/D06xws+K8KXISARa3LMM4h38T8jMU87bCnMNLud2MjCRjZD4eQse
	XEoF2g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gukpx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:34:12 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso813889b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341652; x=1797946452; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
        b=SjYDgB1dDgXx5qXrMh6A4H+bp2KQaCubJWAWWBfLANPhGsaIvkp4HK4VXVEJSadUKL
         2PZq/AfSB0qH9nJ1+NsAcRkg/wlAoJ3e5wXzG4XfOel4B0cmMJrJps7O+XJzTEsCPpMX
         fLqtgz5+qBFBNxl7JP37wxTOKavTJUaUBmg9QTRVDcxil3BSOIvvZEDSZclegU9h3GfZ
         6m3flgUtPZAkxdvN0caaci6z+Nfa1MPFlhFl2AXkGLpARlS8miOOTbQoNMOM3uru+Mn3
         idAXDJm7lH9XWoRAcLnd1H2ftMs4/2rnm6JoFIMd0Ac2sK3Ugrb1mZXmGxNZuDEFeo7m
         QD8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341652; x=1797946452;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEYxq2CaaEuqPGrqDoNukZoa9bi/2nXRRBD/futfBbU=;
        b=mUg47pxuhhmE9xOsDAP8WoyRQp+pCU+TLStfMngOty90Spvimgn/hpQNWdNaEqXADg
         SBJ41aAQFjMMwHNF8s7Crj6/RnHeG1/OtRfKZSRzs7mROU3Agt8L4/hX55506gftlX9k
         CzieSfYIPKWESZ2rKMxN6TZs7j7EmZrgz4cNObeBRHCK2sO/JknUKFEvRkB1/owtO0Fy
         vm4r8fpnGEila63MX8E8OTQZSSC7meIdZdrqh9/6Qot4CuQaqZ9DMVsBW0ze2p440wD2
         H+nELxP3BDs7m9RaP+0iG9qQwMUa/+nP9TqqFQQKKoOrLGCRDZNeNv4OXlaZGKOb6kcT
         ZIcw==
X-Forwarded-Encrypted: i=1; AL+hErHUv8E4UhxXzJA3QOuhtnsoD+Ou5gWMAt7i31jKpBagR005DXsiAM5IbcJ/tXq4dPZTwQAAeOPghV4H@vger.kernel.org
X-Gm-Message-State: AB4q+uGEzgISeA63NchmrSLkPctNUZMcoYOJzdX24yS6o5bK+8JOynOD
	d83U66fhKI+yJWHZTrbg46KIpjC2Bh6qB3LnThRsZ2KkV8HH75oB10gv5M5Fbj453jXs1/fvpsL
	HVIqSmUwUFuiG7dsS4iO3PyerlzNBErmdYXR4HiHioMI+B+DwLhr6/inCS9woAYPn
X-Gm-Gg: AZFdTZcSg2aqUmpKo5Qb7ZiO3p285Wcq/aLCQxP4xvu7ZTS/zej0sjTEdJ40J9aibA5
	Q/fk8gcolxl301oyHgBei1MBE04QefdwxmfUvkMd1vmlckx4r/ugJsuuYGuQ4d4xSljmwk8mWg9
	LoW29XoalqSWZ55+eoAcE48/rdPrUIVdwWb8lV+owy2fH5GhgKmzhVJMuTj2jf0npLmXIjaMI5H
	K/4ogcUyqGPFhByr8qW4275u/VIShFdnjMBEDjGxBSJLThgszzPNgFhCr72/dhUR+5qGEMw/G3w
	Dn28F6K81lPM8SwnvkbIrEq4YNwCMv7Y/v7XsiG5M6rn+kXSFlkL5erEx0JqWM7SemsIxyfvP/4
	PPuzqsFmBVpOxlrGREne2Qh9+eZuveL+TJ/qJUgsf2bNwvaUj3pEcuNHKeX/sHHtSkgBqtbyoFA
	==
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id d2e1a72fcca58-8e9e9fed0e8mr7971437b3a.9.1797341652159;
        Tue, 15 Dec 2026 05:34:12 -0800 (PST)
X-Received: by 2002:a05:6a00:94f3:b0:8e4:6372:e239 with SMTP id d2e1a72fcca58-8e9e9fed0e8mr7971390b3a.9.1797341651623;
        Tue, 15 Dec 2026 05:34:11 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:11 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:36 +0530
Subject: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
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
Message-Id: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=987;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=2FkErxXNvLYmbnmG1xzvOM24ZvVQ0EZang6LSoisC1Q=;
 b=tCzeCKAWO9yCG4zHhtjVkIzQFDldbZHdEoLkrAbYSDH+KZleHpejhM9TbpANBAVxditsmAvfj
 GTCptJAbP6ICE07RJ/NsF+ir1+GfiVh7bd+sivvITW2SmDI6/Qr3PBR
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+1gQUDW/6EKP
 nWxdpMRdbyimd+a+iVmxeK5ObI2KPpXhUtzYDQTCyAY80B8Nnffm3lHd8kQol1E41GrOb2XkA7u
 SbAfgKIdW/ztUZQ4RWfgzQCzgj2cmJ8=
X-Proofpoint-ORIG-GUID: eHtb6DaXyrMMzNg_9LwjgvzC5VCpK0f1
X-Proofpoint-GUID: eHtb6DaXyrMMzNg_9LwjgvzC5VCpK0f1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX3XZGRAUi6sRb
 MVoVQbs3ANfUqfNRh+KTCJdBNt6HJgr0X7azQL1Wik7hu2/hNr2r8EtynvH5rZ3IGtrxmi138yR
 A565/4Et8NEYnCImDcNvIgC32D7rruIemiCpoDiASyCJM6N9elGLL3kwdGR8DqfVzwGxjZbxVJW
 8fUWMGa3cWxh+WvT8gF9HOkVx17D/kGBrQDByMWCQ9CrrQRULoYkPvcgEqSUKaEIq2Xm2i5P1ru
 E9q88h1qTk+0V/3C20x6TKAh8mJij8xT1WwwuC+JJzxuERuYUbRg2b/O5652O1CSkGQ5Yhp+G9B
 8NPu+s4jr4958ZQOmsibwLHsCM8VIj52FVm03v7l1Pj4QieujxJQXBkHb552OEXEbqGDNHTdjga
 tDf8t0ImTca38vXTWGrzOWqa07AS5LNGtu6vFs0k5TXjl1kb4ORg6mDceW1Inpt5HcuKEmQg/Iy
 qh8txHfPLD2f4E+s3dg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2141d4 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=yzhGY2rg-l12nYeGKzsA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
Kaanapali fallback compatible so the node is bound only by the
Hawi-specific driver descriptor.

Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..8d594920c14b 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3619,8 +3619,7 @@ tcsrcc: clock-controller@3b13040 {
 		};
 
 		gxclkctl: clock-controller@3d64000 {
-			compatible = "qcom,hawi-gxclkctl",
-				     "qcom,kaanapali-gxclkctl";
+			compatible = "qcom,hawi-gxclkctl";
 			reg = <0x0 0x03d64000 0x0 0x6000>;
 
 			power-domains = <&rpmhpd RPMHPD_GFX>,

-- 
2.55.0

