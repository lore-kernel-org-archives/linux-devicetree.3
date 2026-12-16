Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429814;
	b=kuYT1i0zkUk8SJRdsv2S75DvtjoH/L9GM7Z6iX1UzcQEskuRt8CJXSYOnS/CeVRLUF0r
	 Fbl4yOFhxEfkoNzHIfB2qkjw/0A991zYYo/k+eY+XH/bbqOeQ6rsgr8jgFdHxldScgp4j
	 lfk5mRwcFbl1MTol9VxxsF3+FxTltP+mPOsUaSHk5DeGE4DavE78J4vTL8PNzadFPTdYP
	 aNyA15cfNmENFxbuc9jXP1/NKuSAnCfwHlhnzwLJ8cHCuistb+1ITAF8aTIed0oBJfjH+
	 UtuSU0qyay2MKKGpixjztG1YWy+vgZikI2NQrVrOZEit1rtQObgeePOtCp+hgDQpsxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=;
	b=ZeBhqtRLf/zJ9EHHHtpUNLtT8kB+WAh9n0ONiLpofUh6D+wx3zo6TPFlUzdrYQ8N/XEE
	 yFa1yufKG/WV7yXItrscuMfgp4VHhIZpHKmnUIhFu8Y4ENvdG/3ijU4WqAA6Vcshn5ZmZ
	 9qi936y05Gp+MhfOS5VDbuvG99KLsTqMyPRXDprt/duJ0FLUw8wsPswJR/awrjTUGgwUa
	 VPN0SJVweqh13q79Pd8ZlUPf5ApQ5mil13SOgqsC42ONDNLe6Yfl/3Sv1zZnBU2X0/vPl
	 YEAEe6ECB1Z175Puz4b5lBg1lXEvvWCqw6B2b1eRmH+rSpG0pbdWlhjthX1LLBj1XTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5qupazR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrNO17IT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BA3606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BA3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5qupazR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrNO17IT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb2jP1449652
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:03:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=; b=m5qupazRtWAC7WbB
	AMCfdpmgTHR5cYL0Hb3Wn2fBWd9zLjegdJ4vaCAnqn4UukDDLOzaZ6/NiW+bOWNd
	ePi1xg8uHj8BrSWLj2GTGlJnGfeKAMnbJV1BEenFRWPrpw5oAjKE2OsS01L139/b
	TBziKi35b2X9DHzvrt/P9m4n1dXxLXfZDWkv+z+DSmqM/j15kjs/kHNrLAFk5iMt
	/nLrRF9mMP1bbuSysEIQSAlsgQNzkyfICZ7aS46CETos+D0cki3sJUWMlJx3y/O4
	i1K4OZPYsPdQoVVPE/ofHbd0DZXKp7bNcOkmr8ZFa7IRC5toPqwWDRXcgDIyPwMn
	j16AAA==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70q7g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:03:32 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862bfe16ce1so354850a34.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429812; x=1798034612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=;
        b=IrNO17ITuLsk1P+mgwFxkHiGxes4xO516cWhawR5DhF89GKYybIp7GkFxE5yiuKTg0
         aIAOS495dFWbgc6OwKj4gUHYLoAMOHiab500rgzZjQKphdCWyk6OUluAmCl8lWQW6UVO
         EjZ83R7PMKG3YHxaFXh+lRtPEBr2xbVd/UmVpcn2BOjpW5IhFBLFgSt32ryrtz64bqa2
         fEg8QtWlGZkvtP69uoYN3apVuUHfxhaBXWoynTZ5knBf3eaIdO4LQyBULzcw8eUKV9nb
         JY02ZZ6ao7KNsBe7dVOvCWonUJNlDM5P1NCYX60En3RNLV7bk1CmcXUZMY2FbOp4CsCn
         VtpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429812; x=1798034612;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3fhKej0o3UIaihdyzVnnEpQ0XFnfjq+0K2xCU+Gomg=;
        b=az6Uc0Y3vbVeF76uxVUCyxQQqfETFHjCTl+55UJK5f2yguJM3n0Vbd4Ph04r2XMuor
         Vf42zY5RYIsK44SklRXwvHqYHuz7Wvcp6+wj1d5Xq0zyKrutvp/s/vqgyAagiVBnddAy
         SsSYuhAS/l74a18p7ynzIEbmcSK+/EUzz5lM40LkBhq7Fv2zJ7hxWZVoBD9A8ltEUmNt
         UQa4qZCji//X6BOIoaXmBOd/bM916bLMOmfL1wlEqbXzmfMf7HMSfgJiI8x1XngO78OJ
         g6B4ZlWKiK3XYbyiXXrEw3j+j4kvhHBQrQlqDiIySDRTLmLGBJ5huftg62zfr3rlkIUq
         ruRw==
X-Forwarded-Encrypted: i=1; AL+hErFfx5SB6e+ImSfu/BSPOJEwF++oIkA1ZyfEzzkBTp8QZcoTg0bxb58nGz+2MpvzrIMv1sHsDeleKSkm@vger.kernel.org
X-Gm-Message-State: AB4q+uF2+9IsWUseUCvI/mrn/A1ZiEUsP1XHTcPifTM6z4g7hhWuHmeL
	Em6azy6u7Srs/rGwCsvBD7nLGwxy885gn7bt+UTxhBi6/nr0iXtMjvfYyDG3gR4RYZOEzDrH65f
	xW6Chc9UHzHxZZtk/WvONQe3FHcd28KJcQ99EhqCOFfHS3/ggeAG0j6RfCzHuVg1z
X-Gm-Gg: AZFdTZemYVuxX+V3vyfI75QSRrj1dxEsRbnvOzFH8xHxX2aq7mniXSph7TXpsfg8bB4
	q1rXq4z0sOblftXKRVbd33y/U2trnp+iDupl9UN7o18zOWdjgz2X7sji4yeA/lf+U8pMKBPxx7H
	GzQsJGny9cjPjippkLGK+tgO+qLyeKGVra3eOiG0/1JQXyTw99sJfmlm+rFDOtHo50YBs4VQcPC
	Ts/9u6r9oDn6/bEtdV0rGl3Kr3IvtKOjj8ZfP+uWIS3BUczs7yd2UoQK/h/GkHFSopEVMYD6L9B
	FvJxlR3JH1zQGdC4LjMd2AjL3lJd74QImXLzT0oNQUO2KxAkbJr2J2LDq/J1bYGfmuobZvqzrLj
	kLrOTJeu2h1kIc/jMjxmc94UpLzY66vloKTVhETfeIa+2C/1TIN+zr1u/AHgxEFSaStabyR9Dvv
	ReaU3XjQ==
X-Received: by 2002:a05:6830:a8f:b0:863:940c:bf16 with SMTP id 46e09a7af769-8661968b72dmr4117265a34.3.1797429811952;
        Wed, 16 Dec 2026 06:03:31 -0800 (PST)
X-Received: by 2002:a05:6830:a8f:b0:863:940c:bf16 with SMTP id 46e09a7af769-8661968b72dmr4117204a34.3.1797429811492;
        Wed, 16 Dec 2026 06:03:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4f3sm1228363e87.72.2026.12.16.06.03.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:03:29 -0800 (PST)
Message-ID: <52913a5b-7cdd-4b1c-9483-eeb5bacf8ad1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:03:24 +0100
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
Subject: Re: [PATCH v3 1/2] arm64: dts: qcom: nord-ride-embedded: Add PMIC ADC
 thermistor channels
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261111040021.3636059-1-shengchao.guo@oss.qualcomm.com>
 <20261111040021.3636059-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111040021.3636059-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX1UDThWi7OWxB
 TkweRrc1p8BEx1Gkb0BP+XcS2slshtuKIvAfviT0iXR6oRDYiFG8o/S4njkIwV4XDqjjEnYWUAJ
 XqPuKr+K6Zh+OUaic8cWhUwmF8t7Xk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXytAMDMDPQTs0
 Ba3YQDYWpr4ZKgqL8wqJeSmkBIdyzPXtB9eidoj7ayduuxAqZKrDdKFepbGQQ0E8ORknwIi0hX/
 5kt02HEQuSDoibQJ7CR03vMgyLCz29djcMGYJsjSkBsbnWYflHI/cmaFeX3ZCI8+yhkD3bBNN/C
 T2s6AusP/LDmpO8JC+KQ+sMwe6+w0Ps5b4tSXar+xy9p2d2/nWiY1OjaRKofOvBgH+Wgv0oSuaz
 at1RgzcR4reqf1v3sEXCo5NWH+PnzbzHT759g9plPavtJCRZDRWaP7QqCXMYEr+3mrAem4Ase1q
 1vLqi0kWLLLAuEO7wbIBwI6WUOWe8Yp+KFYi0KCdODy8FCBFLN9sn/hRRknSIKoPnB5wEM7Tjx4
 eLS+LzcLsXhfDBXMG0FP6sdco1DdBM0vDO3+LBLJh+SNjDkY92IzmrTxTWjbngG/StLEUc6IYtK
 DkIhIS4BY3AVUvxwBOg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b229a34 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=fKwmaL3FaiHol4-xMRIA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: 2ew5fWqVSPkz0p2tnBebKEOCpy0bXH-I
X-Proofpoint-GUID: 2ew5fWqVSPkz0p2tnBebKEOCpy0bXH-I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On 11/11/26 5:00 AM, Shawn Guo wrote:
> From: Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>
> 
> The PMAU0102 (Kai_MV) ADC5 Gen3 controllers only expose the
> REF_GND/1P25VREF/DIE_TEMP calibration channels, so no board thermistor
> feeds the thermal framework.
> 
> On Nord Ride, three Kai AMUX pins are wired to thermistors: Kai
> instance E's AMUX1 (SDRAM3 THERM) and Kai instance I's AMUX1/AMUX2
> (SDRAM1 THERM, UFS THERM). The remaining Kai AMUX pins monitor voltage
> rails.
> 
> Mark all Kai ADCs as thermal sensor providers in the PMIC dtsi, as it
> is a PMIC capability, and describe the thermistor channels with
> qcom,adc-tm and their thermal zones in the board DT, since the wiring
> is board specific.
> 
> Signed-off-by: Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
