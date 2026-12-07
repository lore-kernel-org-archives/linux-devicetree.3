Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620704;
	b=xGpDiuxGLwLovCiXojU4mgDQcoaS2YP9qLPlPYXtlH8H6G5Ju4kjtxohguB5kIs1epzR
	 Xx4wTTKWb6hEgBHPAR1M63DRMO9f7PkuTp9clzkXP5q8kylPt251bLt6eYH1AgY/258O9
	 GmvBA92UwRdXmWg08/Kt7iHwSV6h8LXQJYUiXOC2U7gM98OdHTnPQ0NTrmYR7vdFfJ7ol
	 Xjhl3xEFmFuHUDfyA7ApW4HMI1lq09J7xhrGwYhy59x2FFaJ6u/CQXGuf2elMI8md5FS9
	 S+wk7IegQDZWKfiZ7E9ii9WJAiGpBvWBIJJ5ge1WcdA0i9FDUlLPSpBkVoyYYPHe4ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Afqdk1axBV6XYH+cU6eHWGtvkvJ3DiKP/bRiVvPYgsY=;
	b=G34MnWstmpyQ/pejie8igxZ18LDmOGskTReJOUqEnOU62ZcCUixGnsiHzeDxrU4HQqiW
	 pibdp6mcBkRqUsG+HEAF2kPVjBuc5+HfwMcVr+YcPf77fH++psGNWW1rX+w7UcZLq90HH
	 tSyTgpoya+/J0uq6jBqSKuo3q1BAUWKm2iuSgtnbt/GBoMiI2ZPsd42cMYsuCA10SmC5G
	 FnoH7PDn3hec0Qt6QmYgZ5aSs80CfyvuqZ+r9XqqyHNMhIAsyy4HwJNs1+HkGz2akMY+H
	 Tvh/01pL/aWdOP5Mo0wzBXbWGAW81aWBqG4itE78ywyXLKShOar3iXipkjcck/9uKYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c23ko0Ev;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb84842O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CB5606A33A
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 05:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CB5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c23ko0Ev;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eb84842O
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746MtD3400091
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 05:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Afqdk1axBV6XYH+cU6eHWGtvkvJ3DiKP/bRiVvPYgsY=; b=c23ko0Ev6+77g7vu
	Xn4y2U6RjqIPlbdBldN+aJtlsu32V1xVNeIjEjAC8f6a5+Zi12h7QmRQKyH0MmFC
	P3FD6tqpd5cNMtLsxAQIYT+tLepvrauHdsvC8/W/LRaxbmLiE3YxCKu1urCA5R5f
	uYBGNNjpiYXEYsAXqBrypXSSJVaMZRQ6lPKL223mpN07PqiI3oOCLaposjLMw6Dc
	/7T/OFDxd526fj0s+w/AH9FsfbFZEAieyzGquMavFd5yX5LsuoYciZHBcwPIf3pr
	Zpj2TE46yfaZA/ptSl4ilO+M/vSLEp+65rM9L6yw6oRIrtPZtj4Bi+GpfwsvKGwW
	/I5Bnw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh5pc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 05:18:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso2538599a91.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 21:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796620701; x=1797225501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Afqdk1axBV6XYH+cU6eHWGtvkvJ3DiKP/bRiVvPYgsY=;
        b=eb84842Ooks61nn7ASniLefM3qlmtzocap3Du2KfjhD3afUsb2Y5KIRTf6MQtlFFCE
         y4m1m1zgOlty/ldPxXM05osqxiyJKTurkqeDIdKS84Ui8Ebkz/+0Jb98W9iaygH5kU39
         8taf1Z+dPkDr7MfuQbuP2fqFBWZoHRAmci/nu1XfVq7DDxwF5uosM25aM2c+At++Wqeq
         QEzCbsE68rtyAtiVLCpJaSiY6UdXOAFiy6qAj2GEVXf5tR58Ir9abankujW0sjuo5pvn
         HokReicsnHNnZYaEcinCjADjE9XriOeWiwHtCDUajG9vZ7qQkmGPnHZ/OBaH06ZkGZ3a
         d79g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620701; x=1797225501;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Afqdk1axBV6XYH+cU6eHWGtvkvJ3DiKP/bRiVvPYgsY=;
        b=g6EXwrMhYl0eGkiLZUEdDLQsPGV8+uFMJthGm1nBXGUZ8ukIRDAcxKWDJoyH7nUH/3
         tJOQnX6VwYk7EmEHsBHP8mcSuudboq+jClIABjbw60cyt5uApQhN3BHbFe+XS4eK7ziS
         I5zK3vKm2MW/QWCFOrohnK3jxEfarIMPvA0DgvXtvCL6MLNGuiGV9V2zwPw780sDS0Me
         wxuTTQnna0Rqls3uI/R+UaccfduekFvHHCNzatbD9izwsNkl+ChyVay39lZ0VyUlDc6e
         SQ3bsrHPfWlrzYyUJQUFVa4+9qTbN9WxazYY8l6gavlFO9ErW9xJWfdIw0TJEDT69FLM
         XfKQ==
X-Forwarded-Encrypted: i=1; AL+hErGm5o1Jsh6uG66gRO38An/SwFBEhmhP4dXJ1f9JNbbLRiCjrUjOq/gDHcMCDMd5xS/mBTIKq25g7lCW@vger.kernel.org
X-Gm-Message-State: AB4q+uF49uKp/oe7GQ5Dlpytte3iHDznC5kOnT5NARMvXhovc+hljoCo
	3LIOxkc76mVlg4bP3HRVSNwEDNM/oQ74RSb2Xl+U4dzGD9ib7Gl8mwjWAVb86IJe50735mD/hBb
	H7HZm/Mzqpihh5bAq2u2TjWnBCrllmh4+Aol5Ax8uAbe7zkZIJI6Qjm8yHRLruELt
X-Gm-Gg: AZFdTZdKDiRVVvpz6mwffw70WouO2CGT053xX/bwRx80XA12jLmXhAbw92pFfzkEfeS
	q8nMW2LDWU7NXsaK2WvBxEqCYsSk4nmloZrsKPvTZez9D0XE6eluiUprl0kZbWeXsIiKICliwwt
	2NtiYbmd3HHqrWyifjKQGjt5AHbyagiJTxlsEp09j5yE9IZPf64wSjkc2HeCh4+4CP2jIfbuveX
	K+MFpmN2oLl3vEIT4QhNfr+5rrg3qKEk2DdGAzkIerQMwiDvGXrdpwdHSgUnCCD/201hhMyvOQU
	5arpEs2msO4RwB8TVBSWEScEx93EsvEqIwTpDWnd20t642hBw9KfIcKdR83L6BvsKefpxKsIH7w
	5blIxvU5xIe+ueYIfkAICEYwvaevZrKnBRYrkSVuMWMi0zqqjpON65qoHfNGXvcaU3q/l1YKkd+
	L139uD
X-Received: by 2002:a17:90b:39b0:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b5e06004bbmr8452601a91.11.1796620700608;
        Sun, 06 Dec 2026 21:18:20 -0800 (PST)
X-Received: by 2002:a17:90b:39b0:b0:3b4:fea3:180 with SMTP id 98e67ed59e1d1-3b5e06004bbmr8452576a91.11.1796620700138;
        Sun, 06 Dec 2026 21:18:20 -0800 (PST)
Received: from [10.206.101.98] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660719esm6688004a91.1.2026.12.06.21.18.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 21:18:19 -0800 (PST)
Message-ID: <0b0f0c01-4436-44c1-b0cb-bb6a93ce76c9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:48:14 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: eliza-mtp: Add WCD9390 USB-SS mux
 for DP alt mode
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261112-eliza-wcd-mux-fix-v2-1-ce7eedf47bb3@oss.qualcomm.com>
 <8105d2d6-df33-4e93-b882-2b6ce210d678@kernel.org>
Content-Language: en-US
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
In-Reply-To: <8105d2d6-df33-4e93-b882-2b6ce210d678@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX5WksQWE+cv2D
 tEf92w28aYysZnkiTBw18L7r0rxer4eUeF8fWR5qSCXi5Wr0jtZwfnX8cJ7EVakpulv7ibezFcU
 f0+ZcYP/9u0x0fUE/Ldqv/pZHfEXN96A6h6YBFQgzWuN8j+LYQb0z2WbKnznODhM5gAva+ij9SJ
 RV4z/iLBlpD9bNod2+jcVvggiRVKlV2NWmm7nPQyKaYWXGZ10MPd6amrzzmSvaYyXhjV7h3XgH7
 Yf+o0+bKEEz+TMMTY9AB68Ws4AGDgur/NizxxS83ne1pnp7HWRYH0H1zXUDbRem5V1VZ5r5V5qp
 UNRpKpv1W6E0816Pz9UFqn06vOq01N6L3zSzyiVyhRxzatGH/WtKdfj8WKtV9UDL2sKpCm4CLn1
 cUdSDTEhCxNT291XSoqBIw4y+A1hvi45VTsxm4GR/YZU5gVUTwUBuEcSYv1MA4tJjDUop+IQ/sz
 LUXp4HVS2O//nG1uHXA==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b16419d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=tXzYU7Qj_R8c76flJmIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: LCI6Obyk4_b7O3tGHdi67wloPG3VXMVH
X-Proofpoint-GUID: LCI6Obyk4_b7O3tGHdi67wloPG3VXMVH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX9wP+2JkLktUD
 zMOFV433sSfFvAquB8I11BQ4Er3cdkpnvgoaJTcO3XP6DHKfnWndAibBSjlMcQ/WoHb3xnICeve
 IF3dUgEX5FxP4b7571k0CCLdZEKPq6s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011


On 05-12-2026 08:36 pm, Krzysztof Kozlowski wrote:
> On 12/11/2026 11:18, Balaji Kalkonda wrote:
>> The WCD9390 USB-SS mux routes the AUX/SBU lines between the USB-C
>> connector and the DP PHY, but eliza-mtp lacks the devicetree node for
>> it. Without a physical path for AUX, every DPCD probe times out and
>> the display never comes up:
>>
>>   msm_dpu ae01000.display-controller: [drm:drm_dp_dpcd_probe [drm_display_helper]] dpu_dp_aux: 0x00102 AUX -> (ret=-110)
>>   msm_dpu ae01000.display-controller: [drm:msm_dp_bridge_hpd_notify [msm]] type=10 link hpd_link_status=0x0, status=2
>>   [drm:msm_dp_bridge_detect [msm]] failed to read caps
>>   [drm:msm_dp_bridge_detect [msm]] aux not connected
>>
>> Add the wcd_usbss typec-mux node on i2c3, along with its supply and
>> reset line, and wire its SBU endpoint to a new port on the pmic-glink
>> connector. This gives the AUX/SBU signals a physical path from the
>> USB-C connector through the mux to the DP PHY.
>>
>> Fixes: 193fd5f1aadf ("arm64: dts: qcom: eliza-mtp: Enable DisplayPort on USB")
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> v1 which was reviewed DID NOT have a Fixes tag. Why did you add it after
> review?

Hi Krzysztof,
While reviewing eliza-mtp, I noticed that the DisplayPort node was already enabled, so I initially assumed DP support had been fully enabled. However, DP was not functional on hardware, and I observed repeated AUX timeout and "aux not connected" errors.

Further investigation showed that the WCD9390 USB-SS mux node was missing from the DTS. After adding the mux and the required connections, DisplayPort came up successfully. Based on that finding, I submitted this fix upstream.

The Fixes tag was intended to reference the commit that enabled DP over USB-C, but I inadvertently omitted it from v1 and added it in v2.

Hi @jorn,
If you would prefer not to have the Fixes tag, I can send a v3 with it removed.

Thanks,
Balaji

>
> Best regards,
> Krzysztof
