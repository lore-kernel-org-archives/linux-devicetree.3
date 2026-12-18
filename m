Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591128;
	b=IpvHusYtP//lub/gjBOsITC7I6mhj96PwudCEe+P5sZtpkn0XG0jm4crLx4FWwdeUALo
	 hLiICX+z61sJVFZwyCMy57ceSoRsRK0huuY9lurbUkjc35VcTGffVsPT8N++YdHSpmQtp
	 C+wFYVfEDyMpXnOSPSZHmxyPDNaxA6X71b6f7SMmC0ngF90KdkgmL1u6c3AHCO/pmQbjl
	 DwMdNJJCdJhqm7i6mOUHRnxmOR2/UOe+4/kbiIqArTprQdkPn7qTmZm+8Sq5XWp/Xv3b2
	 LDc4t10CfikMu3ZqY/kPDX3Cw08/wm5R6hpo1esukupLaRyU2LQkkOiSwriBfIYRPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=;
	b=DMTMjxE6brNpehzB9TnL1ti6LfovSdRLs9ZYb+u5xl5dMIhbSg1nxfQG3lo1wzCmJgxc
	 Ju5BvkdoWw53yPadjEOQZJezHDTlNPIqLJTdQEuTVQISgaXJ9DslxvbOrUF5AeSr7p6bE
	 7V6rJNxyKRJAugBJQEHy6Dusj5yR2n1IlJ/dScK4B3eEKwtRjaMUywdLkoCMytsGoxkEb
	 0rx4oedc6IM3fXt/fuNOOJOFEOkf/lqsidQoPT0h1RzeKlIk0BIw3kwHquTxj0QIlpqLC
	 TVPNJ48KyAo4wImliDyovoO6WINkerjT1x7F+aXMF2vSA4vNdbC5942UiUH30CkDL/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NN7rt87G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AF2VwTBG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8EF606A68F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8EF606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NN7rt87G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AF2VwTBG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q9Hn2015425
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=; b=NN7rt87GLy1l0P8v
	6jpb5uC9HzQZVLVQh2RUppNoY9UBcXNlMpgv2ZLVGi33oGo5qLc0+ls7GDsbWD/c
	ZHfNolugi4O7HRMzwW4p1xg2fRwBbE+Gn7BjIRDsYEnq9txyIT5aef+qSLcsLFzo
	CbYwWV2ZWpe2P6IXzW/7UjtHJ+KDU1wrR3N+UXhrx8mnI4nGUlhcfbW8OAQYr2mD
	T3n7LES9qoR+Wo03xTGmMqnkncVW8TDpUtw59bAfQQYqgUlHDwpLz6jFtEyscvT6
	UrKgrr40/4TFjuBBp+Me0RFI+r/hASXGjnZXZ04wrXNNDNGW/edwKQTHCLvhxd7r
	0N0Iig==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab9t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so2162134b3a.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591125; x=1798195925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=;
        b=AF2VwTBGQz6E20uSWVtW3tLsg/6gCPGdDvUkbNBd76MZH3qHi8FVB/bb2jz2iQsTPa
         gLweBv7zRFZ3Mzhn3edTl5cFsmbO0AHLTxLFcg2W/AhdrYkHirT5UNczNu9F7kkybHa/
         LSFtz4w5SQ7h3+f4Oz9+nO6G9wupaATlRcetLO9E3OlIxx86J6iZf3rT2GC9lNtk8GoX
         4NM4qm9bIH7klhhIrGng4S2Y7tJzhsi7NcbdsS7ygPvuloc8umTB8fcEN3tTQ5HG6qRh
         QuPLfnGsu+JVyiXFIk/iI5iPYUQJsJw8FSJr0/K3ZeIo18VKTsQC2pZ9U5ZDdCS2h+XN
         xOOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591125; x=1798195925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=;
        b=iYYX9aWHFqcHnCmIAkir2G81fY5+FIBqHtQ0npWO4UHLMUlXtQgRADF8JzG/cDg9/W
         NLLmZKwxtlQDnObtGvJwwPQsBuvxZWbGRsRLiC34k+7OByDqxtRvsZ//h8rtTTLQ3BgG
         RGFrgZL8zZm9AjcEbFHRIo2/bnFtVkbOx4gW3polghRUZybGPW0l04rRgfiMZ6GA4Igx
         Mzb1ToNue6+WJweCk0bbuCJ9IB2nQ6Rk5IsL2giwCNzpRFG390M1kI2EgVvObavMOEp5
         AELQsJy7wNufM04CiTMH84duLIt+6GFRXWWNn1I9R+S+GGfDanGshoIYLtoBUY+Im2Jm
         Ic3A==
X-Forwarded-Encrypted: i=1; AL+hErG2YXG7HPFcHWuGQqPZNNR0mBG6CVPYBpmBOKzwn858rRGHmAo65mWF+syJkrzWmKVhAKUXFSG8DDxM@vger.kernel.org
X-Gm-Message-State: AB4q+uFq8g9Fyyk7crVgiPuKog2DLABCHT4QIypoT0ZylAcNo6Au89ca
	NQQmKB7WxdG3xjj41R49Vd3GkOWHjRiMSNvyO9BJjqEhhN5gaE9Di/t5fk+ko6bXznicU9qGYdk
	WnxVMnMMsssvwkLGeqKo/x3FOflCy5zpak+LNoUwYy6aD9ZQewQghnrk441Gbx3+8
X-Gm-Gg: AZFdTZfRTC+a1y/QVOB5M/yoRXKqdB9FKHwqPDFdQx7uODm9/JrzFXXc33ox1WpvXS+
	KpQELWDrgCaQZ8gDiNdRrY99Cg7cUFNDpcEVZYYIWEnc5THfn+roS9tMA5ARDdUQktHOp9v7YYc
	hlea3eeNz4aLR6/vSx/YVBuxBCFqJesTBFBLxSnniPnEDCTwvsrKIIKjQ2uHcE2s6HsJuxGh7rk
	XvnemMwk+GJYh8NS89pyZj51TRK1ygoHwXOYaJQynpUEKciiilZrf3RPCNwRpkev3YUTeCREFHX
	KXCQzKCxOJJlSu2dSV6TBomitDTfhaMeY3ZkHnF5l5zvNdF1GbW5OV4PMUQ/lvzc21rd/XvY1JV
	2DmiYPjS/IfHgCrxmWvhSG2Zo8Lr5VPRDfQhvajiJWzZ/37czYW5X3krKaeDTrKYKjgziXckoU9
	U4rjjessBKt3miACY=
X-Received: by 2002:a05:6a00:804:b0:88c:e59e:e168 with SMTP id d2e1a72fcca58-8f22c5e0a42mr1566100b3a.52.1797591125413;
        Fri, 18 Dec 2026 02:52:05 -0800 (PST)
X-Received: by 2002:a05:6a00:804:b0:88c:e59e:e168 with SMTP id d2e1a72fcca58-8f22c5e0a42mr1566070b3a.52.1797591124849;
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:18 +0530
Subject: [PATCH 6/8] arm64: dts: qcom: sm8550: Add MMNoC interconnects to
 camcc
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-6-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251056 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX3EeC07K0DSJ2
 DFOvJV1GNMYDFsGtZk5ksaMYqMxwFhEqlZBz+jNq7DfjdF7PQ4pVHaJOmoh5GtQk6iwxd4QO6vw
 juSO/mIOTFD3Q5BMuJvq+QglRPFFncU=
X-Proofpoint-GUID: jpv3eiLHcMu3cGarU7xJN_Pe6pdno54H
X-Proofpoint-ORIG-GUID: jpv3eiLHcMu3cGarU7xJN_Pe6pdno54H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXz+O3MaMBTy3V
 V4lh7TvzAGHGNIlBAzcds1ZjlAWUvrDZK02234YZOYW68KjBefOFztDSkcpHrsACCR3o9rIwuMn
 a5NN6EjrZUIk4vWemRZHC0eMAzw1HS7QDiHe3nRrsmilzVYCD/2Mmfv5wsQQAuGRFVCz822ZJRz
 v0JVTfAFV2U1cOdIEByixRO/EMLtzFckApXxJ4Vp7GT76vCO0lAVSB0cYjasK8cEnQyyiXmGg4F
 nv0lxdQDP26OH5dV+XOLPeVIroNdo+hTOlC44K/mDP+yyo6YLMm8FYna3ovFoe/6EP6JpSg3Tpb
 PCoq4iYdJvNySNUNiC5w75yJvkRjk0zN+HG4kk8lFEBrb9qw8nrvThx6G9oZEJXkoE7uCgv/jsO
 izdc1CKHv72fo8PWGRLW86H9ULle8LCmNy13LBjKDESBupgXBMfwEIZX+c/L8nyDrJy9VHoMdK3
 +cfkFUs6OIIGr8sPlYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 9f842ed5ea2cedea207bf8a70dfc62b78be80611..9a064843df3d3b8650905205ed3012bdaff656c9 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -4092,6 +4092,8 @@ camcc: clock-controller@ade0000 {
 					<&rpmhpd RPMHPD_MXC>;
 			required-opps = <&rpmhpd_opp_low_svs>,
 					<&rpmhpd_opp_low_svs>;
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

