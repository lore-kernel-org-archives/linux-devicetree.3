Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000279;
	b=X6+CT1/DeQFcKNellXRyXOG0HB8P07PwbL1uW3JaWVW+ANjlrUuQeZud6WjCpzTRsvWl
	 LeYIP76AZUcvBHJs28lbLU3Nkk3gEZBPB4k9lVS4W4kVrSBTcAQbMKTBLssbP0BkgAouZ
	 GeeENqh237xiwyUSi2v7BkIWxF3BHFhANtloHccu0KNG+0unpW+Zdb0rAIMk1CDMTFR8p
	 AzsYhaS9XOlXTGEfc+xNxHmuOh35I2BWHJI/GRsG0L5AjlwMqAC8cmTiSVgu3WrQbT64U
	 JIaEEu57cxf4RTHtrsCz794hZqPd9NWo1evw8XzECf7WeBs95NfbCjeKbW/zI1o4fxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
	b=09ugcrhbp8iCB5h0vnCSArSlyp20ZKxCf1AsejBYtP0NcqGMa3uYB+dp0qodaNegin/m
	 HbSif+nuPrWaGBREXOR7ljJg51BXplxEX/y1AbxBrEzYqZQFx9272r3RmqDzHwxFiKmsS
	 AsTn64F7emdE1KZzr+LpaBGGyBVYjRh+wiFdRziHvCbxZASBytNDS+n+AVAEfd68gX+5I
	 yOyLYBuWDiwQsNGQhT43K+j5UAtloNU6nOqKD27NlLedpQoRT4YwCuhfzx0dBWQZ7cbMe
	 jzQJrpDv9tvQbSEVYyihUxfWjjkhSEflPECtVIPLPBONED6EoiAn2KGo9sASrjl5E8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB21606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPfSBEzw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGjwVSzp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUCk3513016
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=; b=LPfSBEzwypEAVY9a
	N8M7J1g0FDaxEmn0YpUoItSxkjaVCSKcWyg6JZLDumqCr4+ShmUZ8+YKTgmMThzq
	Ea2Vk2Egg+ShH470Ex37LeKtrjXvrr0l7OIZdYYnGDOLT0huVu3jhYD35+7bb6G9
	H+eJ9cBqvK08UkRerwYMgJk8O4NCjqj3l9cadesmGdV+4/48WNubKOcEK7Awa97P
	uTtzu6XJw0+Kks5NpPq2DtLJAnYGUFq8LWiTnhbtpskL343VCP9Coksyf7Bh02jb
	itiZbSJrUFl4IC9dwOEUXb+kSYOey5hLSP3fzWLYU39iG1zgQooQz4rst7AQ+NwM
	PZ4NMA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbpk6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:44:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so3717091cf.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:44:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000277; x=1797605077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=UGjwVSzpH7x3nXbQvknuqm70F2vU8F7VlHNI2aAJqmriiRfjM1RR5neuVMucM9tVZe
         0OxfW5SGSb2Eh1y4jtPqOnaW2rAI0v1SncoSi0EETMGLctRnsf4mTIMdDIBi26Y0hfCv
         6GOH0L6Z8in76Vjirgidyr0E+NOE1WtABzyAq2roBX2tq+vg0DQWUjn2RnMgPR69JroG
         XN6XN1jNZNl0n8E5Uc0rc1qKmRnh0bL4uEM0kQ8611s7WDtejgHSPXSGx5/p7TscAccv
         /tF1SFanxtjO61ngB5V8XMfsiURDnqb+sfD00w/c/uksAKXcQhJs/jXPrvVwTrAQT1LL
         PeRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000277; x=1797605077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ge0pmxBYTSgNAiOk4K3nbWlHkkiK+d5QKkedBiPaBt8=;
        b=UdzFGMSAKzDDInkThGFz/Fdtlt8jsN3NiFtuB42FyISbWNOSTlO8jhNeI/gpON1V0z
         W+sLl9K5QWo31gotZhGAPh7M7ZCJ+iBb+HMsgQIsccI7QW8Hxr3Fzy76C7dfvxjW+tN9
         SUuy6yfr+eq9JKbWJQ5kXdcoZ6dKHJxJRY/mhz3e1q+L09vJwu/WVkvX1amE/nFQu+33
         d4uXHaS8kJ2kGmKNRYAdzcb20YPY4GVVwwYlPRBgwO3K5/O9+cm1rfOGc3UVmMXEzGAy
         nBJwD4tM8lPB3MrPXIQx4N0xdZGhS+3vip0CLZbyMOnCOvm9jOdiXjV/tanBAyicjUOH
         ZFDg==
X-Forwarded-Encrypted: i=1; AL+hErEPMu9g7GOMBo0mL9uVxhOUjUkorpiiWRlTv8bamVTPn2rjJPbLoRTsQV6X+gqFe9ip35NBOv+/2CCj@vger.kernel.org
X-Gm-Message-State: APuU4Z9buK/1OT54SZF1bGmssNmUDpKKJhLNZiLJ4obLrVll2+esd+7I
	pnPfPRb/stPy3xB1iXWR6fnVEM5cwKbl8/oXIkyB1UpjThmOAoXdXp6MuUBA2sWNFncabByMRt1
	0Xm9Ub4oiOK2ZcE/g0ESxPF4cYoTfY2y5IBD66iL9DKRtlP3dKH4WLWAJVX+CycLP
X-Gm-Gg: AZFdTZfMi1SgvHVJQV7FvtEk27DHVb14++QXh14Qt1HYYAOl2+Ej2Vu0Z2ZWluGrFNG
	AjkDCRwl04dZPrBF4mZuZ2HVcCYlaF8zJBgWxFxtC00eAsPOdG+DCIwgb3aaXQc9Z6U5ERmRhP2
	IENQ9bNJplLXESFHS6o6cIZDzo7zed4DrI845L5i8prl46Ec9ZF7RLP6EmI+Cl7Zg3s+7yec5DQ
	KvnH7581I3GIX254YZsiek+sU+h6qw1Cc6owFuYm6vbu+D3deDaIDuBn50UFnk7cw6RvulMAUg6
	RbQ/TWGLJMnmTFs09YyFI6NpQ1FZffoacVKBnw+TwlrEzdalZhvcIle/jCy+17zmAKxd/TiSIjC
	StnvUGyOPw+/JXJfRF9mpXvOkT9owQxrHJnTVeE0+GM9AQug7KqGW5/31nMLTu+BKvA11GCs=
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185510185a.4.1797000277564;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
X-Received: by 2002:a05:620a:a7d0:10b0:94a:cde9:b9a9 with SMTP id af79cd13be357-94aef35cb05mr185504985a.4.1797000277035;
        Fri, 11 Dec 2026 06:44:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm586265e87.13.2026.12.11.06.44.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:44:36 -0800 (PST)
Message-ID: <8146e28a-ca5d-4709-a938-c27cdefd7ae2@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:44:32 +0100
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
Subject: Re: [PATCH v3 03/12] regulator: qcom_usb_vbus: Add support for
 pmi8998
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-3-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rp5tmWH_hH5BKs0MXvSOFvClRhWPlnPH
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0c56 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=rMP0T62nS4Xgn1Rp0PcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: rp5tmWH_hH5BKs0MXvSOFvClRhWPlnPH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfXx7AF8qbw8grk
 3CJLTkIlyPkbxW/D3HvANdQvWJHG2laDNRXiU44jJ3bF69JmVZ/IK4vpFqC85MVuXT26E5hq26A
 zxWbKdhCUhn34kNP5I5mLt3AhOgRtgqmDmiI7ut4VLTpbJoq/HPf7YJt1X4lVe39hRf3iWzvBzS
 wZ3BL/n2EBGKhpTQ9olHIg4QVO7yU+gB8Jw8H9+/Rp4oZa6XyjfiiHfBKMMEnlHN14h1Q2NCY/n
 MNnCEagIezym/bgwGKtrCcuchUFUeT5ulzPjEGJtI/MuVRj10GGcc7js0yXuee/8/LEzc+SFcrk
 vtK0SBvRdo+p3WNMBnimq50Cj1zzjN2nA2Bi+Znrmyx2RCRosg1S2/ZVerMv0FiK9wamg7vSlRc
 53qF/wfritCl4xHmhYdbSZnM0V7kHy7bxS8XYo6VVx/XwD4A2M6fdj9jM+3KOgv8vx80Kvg6nZR
 a5nWKfICXuvT2fC7gwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX3JkWQrjDoqpz
 8JxvxHLJxt+BCZkZbWMHWWASIpn1sHn9AhOJwN0ql7XUhe6cyCrQdMNMYGh4ft5BeO0Dg14op0L
 FudRKThbvmj/AQe1UbpMJUYo4C+xgY8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The PMI8998 uses different register layout, but due to the limited
> functionality of the qcom_usb_vbus driver, the basic registers are the
> same as the PM8150B, thus reuse these. Table of currents differentiate
> in steps and maximum 2A current. For more advanced features it'll differ.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
