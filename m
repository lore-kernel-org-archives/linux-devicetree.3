Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630589;
	b=TRAEj19ohVe4QEYAXfISY8Wc87PyJ4XFXjUFrwh1zPaFMQvabasaRTMIi2rjrpG6Ptf3
	 S2PP06oNNV4oRtUIPp4PFyqKcwVNQ+eqX6RXBVj4NnQr7Sf+X4BTj/ToDqMCERpgFGefX
	 A1wsGJWHgp0q5P0fIXEDtRSS7ZBJhalqfx913e9emZLEVs6mv+pcCxrI1pkwwl5sc08XN
	 6+o4nqqMX2TKqzTzvYmKhBHanqpmNPywshJ9uhSMAhZqxnHt36akYlPnAaQmpk+ydeIDN
	 zxM/uXqweDfWrLHQRnAJqz7VZnSkxAMFqBLREQpCZbIILC+kT00egeTUK7+ZHhPo2kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
	b=Is4B9EGlE5bzLK/3vapF2Yz0Cn5ev29lq3kywlpxdh68g/vRjtB+MWyu76Zmf2tWaFBr
	 q0IB998HGRBctZo9phA3M4uyy6ruYLyB8kfkLae8t/c/UdDUD+yIA4nnzDKs5HRb/uIbQ
	 5VqfJReTWRr4AE+NgCl2jiGACiWychqQmyCU4z93Ab7PoCuwmgEAk+AbObarsVvl7OH6f
	 KWAGQaNNgU4/gYbvrY8EV4HdUFPUngli1ilmU/dfa5NzCJUpIcIjDxXbvMSfcIySieoQD
	 jyuftkAqa7u/mRqAJ3ukSx8L8rpjmxZ7ydDjueD5FU/Umwmm7eXri4JtAxMoW02hqVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IDu8KrVp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Udm50NT2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F0E606A338
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66F0E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IDu8KrVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Udm50NT2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jvgm1900745
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 08:03:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=; b=IDu8KrVpLMpGa9zn
	T9QnGwqbYwFzrcHJX18p3VM/ZDGx9/dcste7YQBsyaGbT7IjF/GgwtEWrC6S5Swh
	woEhw/y1CswkjV0qJLQ22babG1Q56hoEdfnGOm0flBY/2WSII1RdVWlQceVuczun
	usy+iHSKksbdQU2x+lJV8M9NcFchctXEyfrmAh38hmgrOgvuJ9VwXsH6oWYYZ0ck
	/YRMT0nVoePgSYxUErULVEXQWzfzoaAoKw+bcKeJh4cfJwtkODcqwDrJZ7oI4nG0
	bZef9lqyFMgn4QHsYoqj2cMgqbqvmz2B2lTtCG3O04v8RbmioMMCzeUpjCzMO/Ns
	DmLjlw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0rpcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 08:03:08 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so4586866a91.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630588; x=1797235388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
        b=Udm50NT2BV4R4y7qgh4stx5Qazr5lxgTc13RZ7Al+g91D2r2SoJFYd3xJPLI+Crblm
         Yo3Bfokss7Pr973cAbTtqhGyVrPWZuxFNMR3AcA1dmUpr/8cZGGdjJQho7ESLxPHlbJY
         tlwKWbsI/YX1v50SENnXy67bc2PD032lJOg+UqDrQ5JE7Q71cb7/caYN0MfwluH3T9U1
         rVVHBTm26cphMZraKllVxqUo1m/HZ3v2S9OX+KQ5v4JN1jWsBvE0/70Um/Ua7vO1T5fb
         KruDY+nSOrON3QnnOi/wZ/PO4pCACCp63r9BDslP2mF5dB6E/aNoIieIwnB1c2HT65NT
         ZseQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630588; x=1797235388;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
        b=hly7GsdEk2hQoFyKkiD7c0Ycg24Hq4rsifgyfGQR6a/8SueJncPV0+ejnM0saHD347
         xBhLXVcx2H+pGpoUaEJcBI5G79RLON+dwlcRyH2B44PcxyiXtosYRyzlhL7OinpC4uu2
         OW1MJH00FsAVSWiGjmiaCTDm2iuDcNtbFENeLuc+NEczTu0bzqurkU52TobF3nUeR1Vy
         E/5lQcBXrx2QY5i5k1TIlB8tYgNnKoBzYROWPgBvc1FzM+oG4JrTVSXPZ1EmE6MRf/yL
         Y/hVnWLWugl/OYu0ip2q5qaxxMBCboivFMKd59+M2x3wE2m+NIdiimmMh+KDbiPJDQAp
         cIDg==
X-Forwarded-Encrypted: i=1; AL+hErFZyIjXEOLyypFK2dGogf1hIBOTmA7Z9vj1dk348H2DW7LkrU1QMqqX7J7uoHRgE1t9/1rky5/yF/7n@vger.kernel.org
X-Gm-Message-State: AB4q+uH4P00nVOl2hPXEH/eMBP7VClGd4en/SxY9bCSIY+Rtw5+uxPbK
	G7nA7EvBtoZZmrlku5opUDhtv6WfK22peJoZCkhfRwC975N44cL0ZOUV3pdCyhNm/aMKVfqWiRX
	9B4WbHACel46kcYAxX+n7sJyO0PBsK30oM88XaUrZC/JOWOrde0vBiXV0QRrRz77E
X-Gm-Gg: AZFdTZf5js/YeHnZnBxuxsjHQF9YFz50igkvyUaymywrjrwE4tGLtNZvW+7RdijzHs9
	brmUCdydUkXHVx+b2aivUu4GCFmtpxJVBUDdMai6iYkcq2hZaVooXrbrfsitrvPMZpO0tb/40V+
	v3JVScVn1lljFblQlzEtnHtlMhlsEwdlUMLyCYbzAbfneAjruat96c4VWJYMOGDsR1H0vUSDV1z
	usK1vldVG9GE67qws5Zc6WXo6mV+OqYIlx2LY0dC+elQopWD0fyp84GoXGBnuPD3qlq5Q/+wGCQ
	DPBhsOS3In1p+yCbbRuEIoBgRcLoD4SMaX9cSoRLILdzQddbA6gaOQkf8tKgHWDN916cYJxhoPA
	n+eN5AlhDlMTpl0+deAfssIcH9KVIL1VnHqP3cqhCOnZeei6LrR/Rsh4zrbivjnG+psqMruC/Er
	+eo0lRTgZTZ5fnYbiv53qCag77GbIQfvLWHw==
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b5e067ebfamr8873802a91.36.1796630587778;
        Mon, 07 Dec 2026 00:03:07 -0800 (PST)
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b5e067ebfamr8873781a91.36.1796630587221;
        Mon, 07 Dec 2026 00:03:07 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm21764002a91.15.2026.12.07.00.03.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:03:06 -0800 (PST)
Message-ID: <36af6e5e-05c8-4d4b-a605-4f24e0b44326@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:03:01 +0100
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
Subject: Re: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253335@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253335@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX7uNFlaONUiYo
 DsySgkmHlVAfQq/rbD5oNuWi02vm05qBBSURawS6fHYeWS2EIyOe/rSTvjZYOoA4ykEwQA9MYAB
 7y3Ilnbi15JUOA/8y00JoNI+tBJECbGsQ7tv3L9XbdY/bJcSLuPX8wvMO140AqTQSoLmKzs3XqT
 zXPLv7Va7Xl1k2hShzU848IEWFIKuP7f+nzXEucuFtfBbYvtWxGF4xkWq/9ImeRV0pfIsM+Qz1t
 nExH6gFprIslRxGr5tOxOSDxVk4QnURnO1d/FBW9AQSAN6Ks6e7aFaR8TtNedNOot97CTl1PQox
 f+fxLJ+/rhLoqYOKC+g+BV5MspSqwlpd6Uy3Wgx3wlQq+Q321Dfs6pB3TMI5mWp0129qZmo4Ngm
 rZBaNKAiAFd5m7L0fFO3NK3+4RfWeMF+3VJMcSaRk+jWadKwqrsLb4nQ7mw3KBs5CQidaGqMyns
 rkdNlJ/8uvvKzoGajtg==
X-Proofpoint-ORIG-GUID: h1r7O6jGcUfIeDhFqEoE5SGkxfPJyN-S
X-Proofpoint-GUID: h1r7O6jGcUfIeDhFqEoE5SGkxfPJyN-S
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16683c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EgrYWVfEfLk4fcDcKN0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX/BEXJUZ8C19D
 lZRzGBMdstOrbmxQdZYeefVMVwfS/ZT1PE78ZxyqONDn8hUSrEUmqqMTw+kvdjSYekjtwvZh8L0
 JPAA+jixeTZfekRY1uO5W1hap2mlqOU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070021

On 07/12/2026 06:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: display/msm: non-canonical property order in HDMI
>   binding

ack

> - [Low] dt-bindings: display/msm: incomplete HDMI graph and style issues
>   in example

ack

> - [Low] dt-bindings: display/msm: commit message omits HDMI PHY and
>   OPP/PD changes

PHY is not part of TX.


Best regards,
Krzysztof
