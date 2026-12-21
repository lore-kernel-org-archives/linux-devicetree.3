Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860159;
	b=Mn8VGy6EBPhVdb5OzIEaWu6xloM8nAk5svIUncvMzVv+Uor3oiX8di3yvy86gvyHHnC5
	 FjZk2/vKl/3vpDV48SOSBb8WITUVLBZs5tIxbxpi4+pCTcIQ26NkHQSCntb/Zt1zG4FBt
	 O3XRPQ0ckiY7UCyueph1z0WU3n9s49tA1Jh4yPipYh8zBoG9ijqHR761ErfEMd+FJEeLi
	 56BN3ogbhGvO8iDo6RDYBVLflXCA3L5CpNvTl502d0nr3v6lbjN0DYJqHj4w3NBt/XYZV
	 ljWGu9tImvQ67DuRT4QAkqE0in/1opcp4WSoSHh7TQO0zPwyUYQTcSz66o6Lg6of+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
	b=KCCW6iUhoIj1Yx1GUMWA/cOmIeWoZ6P2mJj66U8AIx9A9Tb7iFkuf5DO/fyox0pfipVn
	 thhnAZ5DfyAMsiUqMGEqt7+2+WfXfnCviT9DMdaeBt0ORyumUueKy2J28NebfmmjkIAXf
	 OWPyPV1zs0Arw6bfLCtrc+uGG/CeWTfan2hPuGs0SlKZ6khoOZJFqfPWE0SHAUSPhesYu
	 yiOgYtii/VdQUc7zkz3tk2Uk41XMHj9v5+mgyBM5ulszuxSUOT/vhhAgyL8XUSIZhpx2e
	 9LvUoii7IkHf5tZZxCwwrOJ4rlVHHkKjRL39M44IGlMsbwOZhfuDy0h9VsXCN5hvuLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5l5s33Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keBbIUxN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18378606A683
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18378606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5l5s33Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keBbIUxN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVI3k3295742
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=; b=R5l5s33Q1+XK8G6P
	cnA9EaU1PXHsKUNZSjmd2g3FLyvv/r0xXnyBgpmb7N/JgV4LWgkTxu6LYO/jrxKD
	f9ZYRpdNiE7vZuCvs6MmL5eytjc5CRXDj0unUstLOco7xvyfQkdJi3IzNysgdqMu
	Yuu8pyK0YcHI+i1qzKpc7FApefyA+2qX9r0JtBcPuh/dbQScZc2GMiBZzhliuUlX
	eDh6ShbLuu6lUg5O9G+/m9y6DTmHy/XBcE3VHspJFp79phPsqSxDVE7mv2LU/6So
	ja0L1ezNP10Gb8O1odXB1v+mH2nggcdugjRMqumZ00lLRqq1zQH7zdBI5nRM5z2l
	rl2Rlw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qsd9j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:35:56 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1dba327ecso45419e0c.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860156; x=1798464956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=keBbIUxNxZCHeE47A7YCKj5AIQuIeXnliXzisOLpZBPPRY1kPOM1eVKjt4eBvt8ytm
         upP6jxvBIX08LkSJsfQ91+zMR46ukIF9dN025qKUI7YdapLzzhaADb9PxGynzy4ci5oA
         auQ99Fp2BkgIAuJVPjkBQdWU/cnJHag+vmSC5344t7EzGRS9yY5yrY6k3/6E4QVYI73c
         P1oz45jSqSLuFQEQfxVV3+yxxlqotOWyU3DO4KnH8NiL+iTJymyRERH/aheaKf70a+sL
         HK6VNQ8J0w40VgdJw2EDkahi71lMwIIEC2ZljWYkmhI+pV0jCsjWAuApOjfPVX59V4QM
         KTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860156; x=1798464956;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hs22sbewkst5lNb2HmohJZpyzmvPNtf2bFytABnyiIY=;
        b=f2/7eHz2wmLxVREeBZQUQlBiWGzFz+UKuetbZfo6wzFFx3Rsy84yqNsm1zzg3n6UUh
         cz80gf7TvG/uNkdoC3HQIo4fHvnl6xZ9fCZWsPTxYsFsAbaKWIsWbhAaAiYvMlgdWg/p
         vmK2ZSzOTjBX6+wOL5+MVhqyuNrmhJZCQHowt/ozsY5fQeHv7FXhPrp+xW1I/M2v24/J
         toyswkkfBSDaUh6OzW2EJzq/GdiyrERU5B2cpK3X55xyyWLIOur3ibqrsRAzVn61V84t
         i3r8V7xLeERwZ1Mik81wVOk6a091SfKoilwJ12VvPxjsUPcpCW9DkH4zWMNLH2Gqo8wg
         YY0Q==
X-Forwarded-Encrypted: i=1; AL+hErHPz5zHyMDOR3Qownj7vGnKMWDljTGAR6MovDUHck4q41cnX+Akag8C+QTnbrxlJQaaMW1Ba/kI0jv3@vger.kernel.org
X-Gm-Message-State: AB4q+uFRiTyYAlhgVvk4rX/nff5ZGyOMhXy3yWgtDeBSN7mHiUnaIoTL
	vY0a6gmaPiSXrcOAI/nO+DeVOs6QFndv0OJlpHN5Srh9MYfpDyVZxnpkMuOJg+tBnuy/B8YGEqS
	G434DMsvL2KSFB5S0EPGXcgwyBJZxo1KOg1HxqkFc8khEE4cra2SeEIbJiv2jqyUz
X-Gm-Gg: AZFdTZeyWbYm37duR1Ez0AN/KgE+du40qqrzgGz+AcispWOtuRdEEDIyL2aSJyyjmGh
	e8J0sfk8kErhi2YAftwmlpaXX0oU0cOdwdYVCZriSaRcy75y9H1bqfSQ56mjFO0nS0Y5SSFtJv8
	Hqnu2WbgQG55zXGRA0c/sUx2uZdEjmE2zLqb2hfBe+Wumr4ZMa2q5on1hYjB+BIGGjK+SxV3xzv
	2Wd//fDpkvIf9MhGu1RYBGzgHZFW7bXqqmp22HGb8Mi3LwWG8JJ1XvGpwn8NHfVPItBAGDlBrLW
	TjOew3CKnPoS5zlTC5Y6KJcf9cGEg+UF6rzMA0UlYwSYPjjH4prcyYZwdHKwjL7sYjKMu8LsWRm
	FrTl2GxOexBh7RN87rgxUZo+yaI8v2BiRliUpSr14q7PPmzC2EnWT3clMg2ER/8HTrQpFXydGL4
	vM1/jseA==
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748115e0c.4.1797860156398;
        Mon, 21 Dec 2026 05:35:56 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f1d89af037mr1748091e0c.4.1797860155965;
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm174252866b.52.2026.12.21.05.35.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:35:55 -0800 (PST)
Message-ID: <ca0d95b6-19db-4d4f-8a3b-dbb17b68496e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:35:50 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
 Add DT overlay
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BLFKPOWLSoS9w7WV76FGgkKrnAz9pG7E
X-Proofpoint-ORIG-GUID: BLFKPOWLSoS9w7WV76FGgkKrnAz9pG7E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfXyHcMpg2ye3fw
 PI6cKhG9O0z4U0ELQ6XZUjaIx4RlII237KpHT+KlIh6XhfKzUOiJN4eMPkOc1Sz5nnrY2sAn8Pq
 Fi2RrT2QefeXo05n/b+1KU/nYaNRaIc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfXyHS/IOo8SPBQ
 yLqf8N9vIqXYCp0gLjEz9luAHCn4RhoSpQ76jBi9L3DlYbkq3rZYxFzEvVTqRgTsKdnHzalx163
 FFlLwJDxS396N8ZvidYasmz0caHd1gL4pHNpnzrotOIENR1KBYcsTesaFbLwJPK5pQWwyVXDRP0
 CbAkecI5gLe+8e+2GnadqmBvclWZpOKloZNIHQgLmtjaz1pYJuUWH/m89SJj25L/IvyHs68pFKC
 YVKW6WqKO1W0ag0W2XjOA0mhgviXiU3dXgbJr7trXAngW5dCaJaYHt/E43rcjB7IBsOdsB4O2fZ
 fp1ZYJBbam16Hu8CYveo3q9oVjM/MDDYPwtqkMDRpEBplxkc7HSMYZGM0xiU76pa+6DiGLQNvct
 uG9LhdG3F/h7J9HFkinHayIT+grCo17lRBAwdA6BXS+Vtzt0D7I/QmVS9bLOL0eZ1KadyB5PMLF
 E/Z9B5SUXsvFZ6e/zAA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b292b3d cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=fNMmvbdrdlD2suN_VgQA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On 12/18/26 7:40 AM, Nihal Kumar Gupta wrote:
> Monaco Arduino Monza board does not include a camera sensor in its
> default hardware configuration. Introducing a device tree overlay
> to support optional integration of the IMX577 sensor via CSIPHY0.
> 
> The IMX577 module provides the sensor clock from its on-board oscillator.
> 
> Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
