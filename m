Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857383;
	b=2cmGAXaRJjm6YxNLURM7RNW359ZQPIDFUvL0AZu2cAcdzP5pcAGZjZL3xVmcY4FSYe1h
	 xeZ27/p2ON+PZ+k9QOs07e21I7xIeF7upfcz/ue5KfNmnte7o5MUJESavgoNkfsXnBgIG
	 3XeW/CQtj5Di8zhSHpGrt4r2XJJEV6OLjEI8KM83uHosliTLnQwn4D7eI+gb8hQHBVoDW
	 /g0utu+bUrJfNZWF1KSlwSugmLpn+SS0wZEQtxpAwpLVAAZ+Lj+VWphwe2e7e+m58+GHa
	 ezpdNV1RxAoe8Dgi5gQHU8QF4JqvrGBTXvanAMtWNcEQ2AdwomsIgP0tX7JRlC6yPNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=;
	b=PYCGduCQB060FG55ZD5CvMplaupQCp8PCTL6D4CPXBXdoK9E9Qe/kJznMuIgE4mHzy5F
	 Ap3UvDpmEua4d2oRc5zXIwqEYYc5Xn/5VWwDo4VefQ86oxiR9bBPWFEVV3Nbg+5XYldC/
	 8O4gbi24yrbJAAxOvk35TzcYpxiX25kpOSUUhU+4ibRPTRwWiPQjr/AStj9pN1LBK0Xab
	 622iROJPkmE1bCOMMw8dqWi08OmXmMUrfq+OFFEY9DxFQVDRTu2A8Z0oKyYOycG2tdIJF
	 QOJvZtxOheze1YpyL1uW+zdNV6sLVLqnZ8Vmdd/4lYJnIH2o4D5maVxNjCBZ7T7t8MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Boh5QTz7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YpXaUjtQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9D7606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9D7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Boh5QTz7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YpXaUjtQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVA9r3295021
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=; b=Boh5QTz7RDwlFeLQ
	citeTzQDmInJakhaeyCJiMX/mPhyP5VfZXF23XtZhguELqmcf06/FwYK2yimAIRl
	433wFR6Q79r6aXvsEinv/zXDn8ro3iCjT4OKbz9AVopBl4IyxRQ2512TjgVMM95n
	nj+n1qh8tjC7FJGD7sevi3kFQkdHZV0pVCMfg2r6lBbli/e9GzgFdmqwvYh8pYBA
	dFEqwKLjqwfJTEBm7ThQ2UPlypM75xTKQgJmcsaYXfbg4qq3Ag4/tOtb1OzswwHq
	d0kTocXoRk0570RufCPG4h3TOW0gJxU0j5am9RjaJEvpNUw3eomlbLm5j8YcZK+Z
	Z9xfNA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qs8nx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:49:41 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53657d237ddso7570611cf.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 04:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797857381; x=1798462181; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=;
        b=YpXaUjtQ9KqZy6xYaAv0xRp35kpdlLBA/TiMyHPO818tsQ/o+eIn+CXWEbB//rAimR
         o0d7yMZ0hV7r6jo4RinVHtPaQu6UmWrSwOwXjzc5i/+WTSkVgciTrmpqDsYTIyzzbL/G
         cBU9ygYooy6cpqScp1imjaCcBvnYtE0ASF2grZf0ZDa4M/vvLYBndMdg9/bIEO94GzMV
         e3xzQmPyOKJeK71HyNHGOdbdrWzaZAplDjgyxXb4uBQuv5SuyChW6AhpBOmyYj5bS3U7
         g29UYslSKZ4Pm9HWclVt53SpSz4n13EsJRgTnTgbVdHBp5aEr3QaH1/f8I3AY8ZpoGcQ
         +BWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857381; x=1798462181;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=;
        b=nf73qapoXuWAI8tUjUuk05uvLy2Uqk/nZ9sIhRJ/ANBgVALmu8tJ2Hc+C9wORFXvSD
         aH/fcYzEXEY3GeEq5CurA5+gKpy6CR1tNEIdSgrvp0W1zNwaPSy7BxKViaFNI/nqq+mE
         Q97nD9FbNhUHM0Guq9mWijOb5R6h89Ayow4POxtGj7m26qYeJVJDbI8rEckN6mMT/SBm
         os3Wb9UN9oEOok26A8iNZR4+nuQ2akAuyHSKnsfZ3xNxBa/hT9mjLlPz8doJq6/xOnXo
         dCgLD+GjT7+FDYx8KPRxVoSOnrnPq2gQpQ0cgU8q3D1EsOJcVqhtrXEbPif2SzkwdQtb
         JQrg==
X-Forwarded-Encrypted: i=1; AL+hErHeSkX7MBKHiuvo7jYfUJcP4KQmcuQMTN29lmju1nHRA1AlWyc1Y0ORV1oHd5Psz9d3hed0ALuSstWq@vger.kernel.org
X-Gm-Message-State: AB4q+uETHj2bKEgHhE97Ttu3dPs6MN1N2VEX7k9pYAZIHIELssR7TyTt
	tjX5DzeiXBpbi+AQ98AVvL1HdIDdIprvkyWXjUsRA8LVMvigiodpZSUsGfGqoC3UXVPK1FiNTDL
	cnhVCHzty301xLf5Kof6i0aJCT4dG4XD9/IMZVCyptWRn542Yto6+ZiKkA+HphkfA
X-Gm-Gg: AZFdTZdiGKuI5k5DL6gNAiSRFMIMlRXeQnf5G8ARPvoSbDyWHk3ZUgn7q7Fks9XtdBg
	uR5AI+HqXIsHB4V/nwECxbE52jlC1QXK4YmdXl4cumWcgbrtw4WoCNw3P1rhJ3heiNsq0oW81Jy
	JH0QE6acq/gnDtZtJlC+HvlyNiqOHOsdKMlRrk0ECV5P3pFT1tuEmRvgyYaGyKx33u1s068uvoI
	NZJItoMTqGXqEm5hqvimAQ8IcJ5xO5nPp+bbfYm/3911EkoeIGrmBn98Z9EVdQ+l3bUcS7u++Ln
	NPGY7wmNsKYm00OCwpHKJKJ1sLoV7/MVlnoHyOA+rjyDnVX12nMubVTC6QCpXIz+zH2dRuRckGN
	B60slN6vvk+uKxKsEezo6JE96Vh/56AhOi/V+vhdrKTh7275/JL90T/ChH6AGTJ7wceP3JEhZZs
	R6q3TjDA==
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr128038371cf.0.1797857380779;
        Mon, 21 Dec 2026 04:49:40 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr128038011cf.0.1797857380085;
        Mon, 21 Dec 2026 04:49:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4a6sm173538166b.14.2026.12.21.04.49.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:49:39 -0800 (PST)
Message-ID: <0802662c-92d2-46e7-b3ab-81a76d0479bf@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:49:37 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234:
 Enable Iris
To: takanashi-tetsuya <isenasakujp@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
 <20261219223238.1640076-4-isenasakujp@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219223238.1640076-4-isenasakujp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: duGqzoAT8dT18ULbwT74MA2qCnOlYmfs
X-Proofpoint-ORIG-GUID: duGqzoAT8dT18ULbwT74MA2qCnOlYmfs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5jbg626Rs0C+
 g2RuZBAMzlNLEdjIYyiZp4bdBkjYSqPG2aMhobAwanrBL5FVG+cziIue+qliWxSu29geF+irmgY
 4970NFjUyY+/2S0LxLv6cqBKQeA3l7M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5XRPF50OVmZY
 5iSJQYTJOKsYtQoD2Inr9trN6JWhF+I96y7Ik4TRn4PUuN0YhVYmNi7IoF1mL2pPtL2PgNK6NOY
 MaPQ+JcO1InpPnlxmjVnO0GItMg2TfM0ZJbNHsX6SoEh1vx7peNR/YFdGD/0F+UMFBf8IENCcFl
 ZPNuM73+i2oaqsusAMoVn82/AEY/BCxHP5CYVh4erBGAJ79UQknHBH4Mc58o84ELgvg8JRWASaj
 TXQ066Ib6NZRTz1BK647FyA5YHEfiRRyLl4umVSW4d9RusxTPOPv3oU+yZgVArEul/dNj1lefv5
 WEmXXuLCq/ujASJxJeUI0kb25uOl4sflav81kp3FWpOtUvYy/vPkBj44esdvnl7D7IxIj2noey4
 TJYKJbGOeS7aOnbEIBi+UVTyp6kekSaoGzIHDZAunlJw8NAzb5njQ3BBknP4LgjN6eKWT7TYH3T
 fqlim1XJySe+g7WzSXA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b292065 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=bsogVcIeFkDkBoqyzkYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/19/26 11:32 PM, takanashi-tetsuya wrote:
> Enable the Iris video codec and specify the Sony firmware image for
> the Xperia 1 V. The firmware uses the existing 7 MiB video carveout
> at 0x9bb00000, so the SM8550 memory layout needs no changes.
> 
> OpenAI Codex helped port the DTS changes and draft this message.
> 
> Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
