Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424005;
	b=runURxFMAqyRkoinotRzIBP0yxYpLz4PzO5rWun94cWrXKjfpP3tfDiGZBTf1uyb3bWT
	 oXvr9UZGpspFJ3or67mMXEppWip62cFDrRDJldaN3K+hBxvFqBlizW4YVMnM1sNqX7Za2
	 hKdsHNTdyBrKv+x9g7KJMb2ZqUG1/HQsqanEpkXeMn6xwiol5azWKYhmyc0YyxEdULOK2
	 tBdepOLrB+zb/UsEaK5kZG1L/QPwNh9jCZw4YEMhahLtFosvKQCyb8jO4bbf1GdI7gVAh
	 o+APmTAVFfSEZA6K8giB3DFdlDuKsUH7+KtiaIFXgGbTqVOIoFC66shZyJx+5EDAocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
	b=w7JxT8LWmC0YZ7Gx0sCKcJaY1FLfyhzyXU/OCJ5qVGvkI324UC42mdT0Li5VJPIqHn5I
	 7dl+5IyS7/UnztPiiZ28ojgX708wVSbjH2Jbp7iE9Br9DMXJUxMh8MipMpX2WzmwQRH31
	 EblD4Om86OheWQgbKiZWxqW0OGMMcIatxovuZqAfF+fUy1XzrRDwXnUGzJFxXLry4sbQ5
	 4wbK47oYv9znrqY/Ng2wD7t+7pm7P3hImeEwaBZ8y9hx4cqmzLyXTHm98sfcSRax8GbVu
	 DVNSYihT2fAjmnrzRHdAGkKksHArbcEfEhk40Rtl/7gB0UBU9N9kQXL2nv4odSrmiXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF8q1Rhp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZSX3Ui+3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F13606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F13606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF8q1Rhp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZSX3Ui+3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbX3J1405712
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=; b=WF8q1RhpbbaRKRaP
	BbC+3+86W5dgydmuvP93//f77cXY/Q6EBDwD88cuqyrWm02RkDBQ0Cvy44D6XVhg
	saCzjKp2NtnI8Zo6OXohzxXSJH5FdiixUpydmSUKkViNtxWuGaum97ZFz6PVEiOy
	fcYRZuPavKskf+yIJYNwXg+TRp19nHxAYMey/hi1bg0CkTzaCYMDhwVAjI+PY+oZ
	dUEbie2DQCwdbZjXl2JQkHyh/ZiATS+hmujtDWAodYI2nbWb1vPjZSPaphSuYK9P
	fC/vsgUjBz2isPUbgEjBT9OPRyQdWl4QU1a1zmJMjg5DS94TbYPx/b2UuMOMrkza
	td5khg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bpjp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so2135230a91.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424003; x=1798028803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
        b=ZSX3Ui+3sn0EkRIL1qmc71PkQSip/Nl240PkO+ETVUxY5j/y9ODYhyU+xXvJ/rG3G+
         1ifOGEEHQXWtv7oUi+CJvtHTYjkQw2WC+z+arsa9ZXt7q1g+W9zidnCJV12VtNFd3J17
         dg+oLiS0eg60WWoHMXtW9yrOkt4i8UVOk+fciWfNdR4uoW8j7yEDmalz/eVvnzy8pAzj
         trsmwrmvU/bKEHOAAveGhiA59AP4SzeMN+8TrGgbAXK7m4JUHHqaraF6vAM4cAKTeWob
         lqS2GfkFlo75X8cLc+OEfZtoVc9lIAa4L6e0c22vEdLWkBprgYvP9/hHlw68JijvR2wF
         ZQcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424003; x=1798028803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
        b=tq1tdFsEsonR71Xg8t+hAhx/oB4NO8CDuWyT2JoibyM3spcT8kwP4J7Vsxa4WgCegO
         yPnNymM6Rmk5x9ge32cpor/ZuACbZXJwMyvhT2Li6d1rtPdFOT9Zy+Ir56wuEhCas0RT
         qtTbWWYE6Edk6WNFE7a+RLh+VmhNEFEvdtt8txNYCzz4o53wr4SbpyfJtkDGVjA+lK2+
         dZiVTSbXGfS0vU78ss+VaaCxv0b8spe9j2gq9Y1nmMZCWMBPGduMnigF7ZsiV/jIspG4
         RiojSNa1DUnDrBmF7OKRjHczvcrNdrJuCnYJUKPQ8YX3GFX/5ITYfV7apbGaB7wCuVtX
         qFnQ==
X-Forwarded-Encrypted: i=1; AL+hErE1IolwawPMcSW1MN4ifW6ug2gVp4s1WfqHkeZ/A2tPEoNtxr3bnK9MRhefdGVMP8Tt59jWCPjbYZgV@vger.kernel.org
X-Gm-Message-State: AB4q+uEmNuXAsB5K3rb9ZbLAsRJhuBcAxvChc/8D38qtD5Y7nyFhMQRu
	WxyqLgZcuLDQztjqLGyoviUP6s/MmZ+/oZn0zANph9Yj2yoPkPAWktmyykqv8DelivtgrxuOvm2
	3UfMl/bCaU4RSGPsc4ynCgdDQZ9MDRo9vmnn048T89atwBMpwLymZQiaDPjn/7O4i
X-Gm-Gg: AZFdTZduMQixD35YZUGp4wPLsaRitaLrBudMNQET3kD4dSdw86pDiaQWhBjMA8gLuuK
	QjXJ15U0mzmy6P6Yo9CSoqlo0QbD/umpxPbuehFSenfDzG6ym5ikp1+PLSiuhwqSgrZL1hNlv/w
	YtqKj5/uO/+LJlCo05Ct9BUT4SzKvXdfhg/X5suDyU4T42QmH8WG/BXQ2TAo60/FqbTedOOqv3G
	Krt5EMwBpv/4Jf4ErKpH+7sHZi4u0BNdYbVYSmW4V9V4HgjC5XCcPaZfIk9cpPBlHNmJ16fdbvV
	LOzJNCCmRW4EHL3rgM81+G1YBiWYUq3SR3Sx7MW8LbGGEeSsh1YWzVIXYEY//zGbnDp8C7zZmzB
	nD7c9gkWJm8B6pW1Jp08aBkVgYZOO0hM6VFG7lKXLJcHPmfbqoi/POqgpcc9gZHvS5AzS2dfLUe
	o06Cej+SV7yJJAl80=
X-Received: by 2002:a17:90a:cf0a:b0:3b9:47eb:c158 with SMTP id 98e67ed59e1d1-3b947ebc250mr1638858a91.14.1797424003352;
        Wed, 16 Dec 2026 04:26:43 -0800 (PST)
X-Received: by 2002:a17:90a:cf0a:b0:3b9:47eb:c158 with SMTP id 98e67ed59e1d1-3b947ebc250mr1638834a91.14.1797424002876;
        Wed, 16 Dec 2026 04:26:42 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:42 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:44 +0530
Subject: [PATCH v3 09/10] arm64: dts: qcom: shikra: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-9-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX1fJwcrfbAZGR
 RyBfE4bzK78uNpPWeOt7lrcjX55zrC1TKWO6Uh1l/kJkZCmDfAb2Efj8xTOaTmOpaowPH07qZ/y
 ee9YyKKDwAk025H9rJT8hSukKbzZ9rY=
X-Proofpoint-GUID: xV5UCm4yzL5PQLYnssM9ryD5a8O7BaQX
X-Proofpoint-ORIG-GUID: xV5UCm4yzL5PQLYnssM9ryD5a8O7BaQX
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b228384 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=gfsEk818mMD8xhq9cSEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXxbLqrVx5SCw6
 V/TC9gwoFky57C3Nee2bXjc8TJJ5AN5O//IJkIORe8NVheT5ndWVwQk6Pkzrq6bh8NQ624TNBTk
 MxrfhWS4SuRT9ZpE8nvsxQjvOr6JdQ2EK9qykXsgcKaCYpPVWhY2PuFljQpg+aM87HcUdS2TZTS
 4iDN3V6tGxiNJNdWh9e6IoiHeNuMMxQiGo+XSFR3rwVpUSeJRlxlRmzqkU/BxQXlos0TEnV7vK9
 ndfcGDjQaAXkYVfkabJCRbBEZSp/uFSg69Q+DNmsxL7+YeKK+hMb7vdCi/Ws/EuEAkdCH8fR1zP
 hGVX5alNIXWHYn8wzxNA2aQtoVqGC6UVrL2RWCimdLM0fjDr/mEugtWZgWYgnBT5kMWmBU1q799
 qNptGp18IJHQ8Nlodi9n3ZTuacuvDYaSYj8mVH8iMtHBv21VXdnqKPZijM87v2tZrGWBXlFmG/U
 /4zf0KKAVVLF2J+T8Jg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Shikra
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..11c594ddb604 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2488,6 +2488,19 @@ compute-cb@6 {
 			};
 		};
 
+		ptp@4b00000 {
+			compatible = "qcom,shikra-tscss", "qcom,nord-tscss";
+			reg = <0x0 0x04b00000 0x0 0x2000>,
+			      <0x0 0x04b10000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+			clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+				 <&gcc GCC_TSCSS_CNTR_CLK>,
+				 <&gcc GCC_TSCSS_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSCSS_CNTR_CLK>;
+			assigned-clock-rates = <250000000>;
+		};
+
 		usb_2: usb@4c00000 {
 			compatible = "qcom,shikra-dwc3", "qcom,snps-dwc3";
 			reg = <0x0 0x04c00000 0x0 0xfc100>;

-- 
2.34.1

