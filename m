Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500223;
	b=Tl4Lb1TvgBhXPWFTQpXdjQm3t515WtA2mMBV2669J159gd8J+dq9xfwvyQjRh7WZeoKv
	 uu9xfTSeFY7BHos7btQBAMMXZeS7E7c6xsZbaJMsT+2y4UBDoQJ31TefSRp5p8UrJGpw4
	 snZ61K8jv55NdetDhV0ZP+lZjTs4jxPl2Os99XXv17nCGwIVKQJ0ddaZT9kDbi/4eM5GN
	 omIl0kYfTRCTFOK1QJN9FHhKPrTFgJW6HUtYjEWAiXusaLXrG5G57XOctfpMohdl2StuA
	 udl89qa5/pMPceeclipuPT5HKpmNussqduYvyIf1m1SKkSLkasApiQwnPCbRFkce8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MWHEk2a801/E133IVXPenGK7/wbF6xOZ5US1oVcL2b0=;
	b=MEtOqYimIU6ohU8tnH35Ag2kpaELJDgrg9p4mfnrEFD6uM9wQld6sP79L9cMrkjOQVFx
	 FfxSgCBK0xVBjaGCggbEAbu93kOnIekwLLVQzggoc9Rj1rGwNMFd/j7/ugXlgTam6iESu
	 ouhhrP1vM0on3VWZegpFUjpfSN9KY3On6FTv2Ss2CSEh8EGR59JP+qZtnpKaje9igtQB7
	 t7h5d9BlS1eD64z5lYLFUVG+NxH2ho+/mywXPeAqAnz0qyYa8srC/uaZyOKRLiM1nMuXk
	 sk9sgJqonilRwEasAVnPt85+vjg5FdMikIUP3H21sinCq6LiCNZaRclNO8FZtSLWx+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HekRiDS4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHsC5iHs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD315606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD315606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HekRiDS4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iHsC5iHs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cVCS3571630
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:37:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MWHEk2a801/E133IVXPenGK7/wbF6xOZ5US1oVcL2b0=; b=HekRiDS4qHg0QS0s
	ss0h9kYnm4Xbc2IlI1Ma8F3aa2U/pl9bcggzCy03CGo+kMzqMdnUBUOUsPNSgRgf
	la1PIucMnVqlwjN+noZC+D9DRqq1Fm0V7EMmkVuQwhx462Yw11dIoeaXPJ8BbjFi
	owBHp6f6jtxMWoIHsJFA866OtJGF0DmyIzRjYb9mEpMz3rAlkzgep7K5fY94MStC
	0sxF8pkVnaxRZ4YVIxscCRj9Y8NjXybkCWgr+sn25QjIz9P5d5GpYNb9kLK1SINP
	Diy3ddG2cNdNIR/rbbvxHZ28rLfY0JaNx61GiSRZqbA5M6wSJqnN1pmE5NXLZLq3
	FdTV8g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cb7ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:37:01 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b04f29e19so7061085a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500221; x=1798105021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MWHEk2a801/E133IVXPenGK7/wbF6xOZ5US1oVcL2b0=;
        b=iHsC5iHs9MDaRDODWddU9eLW5P1ejdNUFLpiR0I0iRrpC/34pDnZzMeSe1CqD6Fuua
         Xz2C3DW7ibMUECece48Kx7QhkC8DnDGl8kT86NFONtTEvG4BpetfCdfoQ8Hn07ilsT2H
         ZZhoV2u/ci0A0CRlIFwHzfKZ4PfGSPNNJ2IWpVg/tuDKxNEyOZbYo1HUomCkj2iaywdm
         sMO6dRwJ4LvOqnJnPjxdvxiFZD7iJCdMe764eQiH07wUbfx4FCV0XXzAqLp6FS4aQ7jq
         J9ePz5p5THNJ9j6/q0N0757+bdlvrqelZrwnTQ+4M4XgGfuyxX0/ApkH84BIhkdSgUfp
         QXFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500221; x=1798105021;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MWHEk2a801/E133IVXPenGK7/wbF6xOZ5US1oVcL2b0=;
        b=DgF+dXXl47H2I7fcwk+chE3Cplyqk6GTJkAKnKWITcbrBYNtR0+ryglqN2mXekiWfq
         D3ZHDO4RTXznmZTTnOKcBE433In9PugP1wh8aTkuI0N/NX+3+7Kzdo+/QhCsmSx9RBCE
         pRnwzlpsyFshLSiaN4bFY13iIueP1cwRYtILMij+xj650U3LmL/wzU/BHcrCprVIBpEp
         w8Ebo/avXucBaSUpssCieaqPVqkMH/L94un2m9fs7qdD34kf6gC6BbYAjB+fEksUDcXr
         smnKzoAWZ8GKd3vT9MdCIrcgraZul3OXeasOoZVx3dx7k9SjD3AlkeZngcDwZqmCS3hY
         SOYg==
X-Forwarded-Encrypted: i=1; AL+hErGl7e6M4Ufd/jyzR0CWW89sXUjHl2paDUnJUXmpU39ysrEm4HxLyi0MSYT/fgUshM08RL+6oJV4swWz@vger.kernel.org
X-Gm-Message-State: AB4q+uGfVoM1ezo3gBVIo0DMxkr5flOWHMNmfzt9JbGZffZ3UCnM4qEc
	cPAaL7KYlyneVVDwodLiTcqfvXWHZNouc3Zp75ZsReMLjjTXlmnA04h97tDn4KUxzT1F1w4o9VH
	kb2EemTgqrvFWWjnZC2TuzVt5ImPjXv0iM4hbhWUh/7mOqG1786eP7JqE/uxc8BmT
X-Gm-Gg: AZFdTZeVcxe8Wf1WY7T+uF6x4g2ftZ9pv2CgiLE1vChL98dfh1UHX90y/uFtbHkOlP2
	XBpCOpJSkq/Uq2WTvPEBCEv8LG19Fi+XPxJWSE0dXr4PGTo+R4hFjECeU4kTOaQaaDWgtvpAZRS
	pWy9ZYVcNb5EuVpisMjvHq0yIXxDDzneXsC5Pvl7youyM6X6Wz6tHPqzxvw6CRd0bzgoI0VQJLZ
	rAe8ybN1oh3yFEDS+zoo4E4NWkY4BUprHrJeBj1O0nNKnHUfSf67yjc0yLiZu/stOEn3TQ7HcKG
	gohxaCkzksxhNNhr7HaUGObfg7KyTlonBA3J+CNxmL81ut7Yjwpz6jcYcILwUlfJw/lHEd75cq+
	XByxACtM8qtj9IFLbinr+Yc0Lx7PHmWGDK+eiCyKd6iXF24qeXaz8/CQ1CyB4FihnpiXQI+LocF
	QwFyVaQA==
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr261126485a.4.1797500220973;
        Thu, 17 Dec 2026 01:37:00 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr261122985a.4.1797500220360;
        Thu, 17 Dec 2026 01:37:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8005cb5d7sm2745150a12.0.2026.12.17.01.36.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:36:59 -0800 (PST)
Message-ID: <5c178c15-7750-4eb3-ab85-03ce64f336b5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:36:57 +0100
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
Subject: Re: [PATCH RESEND v3 1/6] arm64: dts: qcom: sm8250-hdk: Enable the
 sdhc_2 port
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-2-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-2-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 791gPQa1Uczg7MsL7sM_NxS5m7ZLT3PM
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23ad3d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=RNzfAUJFcb-kQggf_VkA:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX/GXenyl2t70k
 fRfwNUeAw0HDOChxgFoBz+9xhSEVLFghl1LRydrxXKpuWzNb49RauW7oJRi5vZMl6+8VvNPzqzX
 ToMYNU6mRN0Vi3IlkZcZWvMkO68W8nk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX+4HyMNJHXoxT
 +6/d1URnY473hzUsRJG4Sj6eJhKQy6yd12zmSol7G/lMZZTgMNNGVuLHMuNH+hZ0+OR3heVapGv
 w9BKyRI3PlTHCyP2UIy4dSkA6VLH64DitOHweiJRIEKM7zwHo5kmqdduAK/MWM6Wd6/oKbLuBdu
 pxw2ZSKDJpcZ43FLgxF8xfEGF5SsMFeEvLhhSWazyYeui5t34dDtmRotlWSf9D3/wIeSkisVH3O
 PPM8wCy6FAil+YZv8RH80fuukvQNZ/MJ4ZtgK9xkm5tu9oq5xPoYvcU7HuvBgBE56HdYHQyBh0P
 Kc5clg9JFgyZS116hewjt29d4kp7Gw/A+yICNMLW9+F7XiLJ7AEt88kn7j3Ol9trE/ecChu5G3Y
 8Ty3YBFkI//JqvxCdOHWZFXfDjMoULdGBvP8uEsS50c+lK4AxVZuvqRBTfdQvvuxxK3h9tZ/3CJ
 G7bMcMcMQt0J4k7vuQw==
X-Proofpoint-ORIG-GUID: 791gPQa1Uczg7MsL7sM_NxS5m7ZLT3PM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has an on-board SD/UFS card slot,
> but the SDHCI port hasn't been enabled in the dts,
> so we can't use it after booting.
> 
> Enable the dts node of SDHCI for the on-board SD card slot.
> Add the pinctrl node of the SD card pins.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
