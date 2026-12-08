Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706920;
	b=k8oFKtdCwIyGtCJsSPGJcXnRX8WQt0OApc9Sd/75PV6vnmJlbLKRHP7RpYF+E790VoTe
	 aE2iDzG9dl/TSByHDif6x9iY+IzN2xva3iYp1Gkc1UMZqdxgx2yJwlSjjWjg+BQl29bHa
	 x5nvkktLaQZAdBCmSnihEb1G5FV3D39l4ItOE/ATG7ejVaz6zn9Q0+otSe6igygRNlds6
	 p6DfLTSCh1Ii6wOlmlDQSUM6w/OA4oZw0RTThKtVOwsIjUXzM75qy9r+YfyLOk9AMNIeI
	 msF1/rkwfJ1oM79kGZLYTOh4JxmtrY3Ht7yeAJM6WiTfZlBSgK9gpjexhBs8zj5g2cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=;
	b=bR6LAZGLX7UIVgWU/9yeL81tzQIc7SYDYSQq650wogG3MtndPbcBcNcI/ET9hvywbQp1
	 TrulfpjM6rc6+AapvpKsE3rvuQ5+5xGSRPBH+O7nRlQMRJ3tAomLh4irk2LgHF7js599s
	 bCP2f9hdyMtEw76VHbCHmsMGSKIlsnsus0G6aAbSsmDmOpY3i8fgisB6xz83VHuqykpF1
	 csnsqZjT/zLtRL+378c/FadgJQQAi6P0byKJbG+97JI3OYh1xxdHj9qrdbUnjspwgztgF
	 vSqf8TFJDzInUij6+wzWofDglvNsrCcKk2tj2mgtJl7o8HRe5y9eazDzw73iLhDDuCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pO8d7jSR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnfOGBDn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86EF606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 05:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86EF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pO8d7jSR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnfOGBDn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDSpj563912
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 05:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=; b=pO8d7jSRHAqaQ6ij
	uKtavI+IEC1CbsOD3ccvqDFUaWgOPt8JKm9nt6J5ivxrWp//KlrNVGZj2UST5mvp
	HVQfNM+tPIkMXJz+cHL7h77ctNL+An8dphoDvO2iAV1Dn1VvpCdA2jVgtzXTRl5j
	wwqWweIGASjIv40vjh+/k5TdeKjlPxefMiD9snTDbcw9y9bYtPo5rZRPfOZZCWAV
	aXFCr1CXXHJYQJpY0OZyA5Zj3lSSerYjYaTjjgZm9dM+zGuiY6PDld0rikFsbtCJ
	vVI6rHKiZvrQcaMkWLBwmkGZfKLL9Q3Aep7yb5vxs1L0nPXgPc69eA/gtbwdMQUW
	MXoy+g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaym61x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:15:18 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso566421b3a.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 21:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796706918; x=1797311718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=;
        b=gnfOGBDnu6VGIJZN+qPMsCA+OTfkd245gYxv7+p2QXxQdvhph8av7OxHtn/VBOoRVc
         H1XgBGn7ydyBMz0RTBp3ql3TsAUiVSC75yJCPS01BIyVtWUGaaqhHRduLLkxG1/qqQTm
         xiZvd1L6JZfn18Cyq5qVsnB0HkRvEn5JgpYa/A79aSV+DcXlpCTAtLhIkrbzAvpXv//B
         5E+L/t+W7nX8S5am0kyMRyKFjFnasJ38/x1EzBWVqb4GmRQBjFw4jMHizvtsSem1KxfO
         +kQG3wAUaDAbkBH0WdzDpprWNmkRgmEMKOzJTiIh0fCMd2aAYy5hRJmX8b0CGWUG8MCf
         +hZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706918; x=1797311718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqhgCD7gxuBHqCo9YXVOLj5g6KKFLiBFW2ljVWO8ptE=;
        b=m6+VEtjFWk0ldSBKFHmhOl7g7MYYtJiqg8pmwErc6mptb6GKYPPwDjt1+WpQ1krHk+
         oVi5lA1VByo0+Qt8i4WSubF1gdzw+MdqLn5/D8KPIDbQjFU8qeiTUSh/2wjsDV3bcB5g
         Jnu6jjU/1PKpAGaFZQjMcAOqU86TZoiGL/M07i6mOY4m3mlQRP8skHUTVuzlO3xP5iJg
         K1mxoDVNAs6yx0GaHVSglBe5H9a/AtbvrKCJSWgfeF9fKNA3sb54nBFqGymGEfBd9GZ1
         zqCnjWf3xV3Jq+xqaq31Z8+Wl/6NOZn7hjvMxsNuaEJP8Gw0bRkZ1Yt1iTYvwjlFW+A9
         E/OA==
X-Forwarded-Encrypted: i=1; AL+hErFRI1U8jY3/pm94S5dqvugWcnD0E7eiS8YlVtht/jIM9b9ts2ZpTGIjcIoROlV4LdkQlIVUZlQnrRgq@vger.kernel.org
X-Gm-Message-State: AB4q+uHbdN+Wqzxv1DjHM8AaOyR1CCjjxSFZlD335/dGwWZJZ43bUUbf
	VzdH76vjyviMN605sw9XNk6nBs4vfmz1bc+umhzVsLaWDClDNWKSD75McvxEr2rKa2Zkk/DNfgi
	POiTy661W5oRMGv7u9+hLkFThyXSZ/XMGVwOFHRzePb7LYfgL2/SGKfnNPZ6i44jE
X-Gm-Gg: AZFdTZefyWYayVzYjdRqHHeVNVGiLiCOdw5NqFJLN1msgI1Y4D3qJMj3Xy8BFfB+HT7
	Ldz5+lesCrfi4bHplkZtQ5tmyk+7I8NVdiCmL+7niFx63mAYY5DDONxu66urrbkfprBau2z+LNo
	VWkIYj8vxj212F0LkmcwaHbh5sLBI9Tqlkr8QgcWY3DDZ7KkF9P9yzxt4EcOcFYus/cYWdYm/7j
	VEd8R5GmXR/Iy0PkUiX1il51hiijTbLoe2ozLiSwnh2kpbfFivICPLx4ivA6oafJ95N4heAoLU8
	gcXT1BfOhf+0TNEEhOSqmMBBvnRGDum9v+f5u9O9egaO/yQx8OOjopcAYiCOU057gCdces+wsXn
	TUQQRrLl2DkkkYbo2qdSbVUepRdgXg/X9U+DrVjZsE9JQzNh3AJ9+vumL1gASmqz+ioDL++6eS4
	nwQkYJlA==
X-Received: by 2002:a17:90b:4990:b0:3b0:b03b:699f with SMTP id 98e67ed59e1d1-3b5e053af5cmr12061680a91.1.1796706917604;
        Mon, 07 Dec 2026 21:15:17 -0800 (PST)
X-Received: by 2002:a17:90b:4990:b0:3b0:b03b:699f with SMTP id 98e67ed59e1d1-3b5e053af5cmr12061665a91.1.1796706917168;
        Mon, 07 Dec 2026 21:15:17 -0800 (PST)
Received: from [172.20.12.82] ([12.228.221.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm2163655a91.11.2026.12.07.21.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:15:16 -0800 (PST)
Message-ID: <442a3e1f-b651-469c-b6b0-a57fc71249cf@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 21:15:08 -0800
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
Subject: Re: [PATCH v1 0/2] Add initial Maili SoC support
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yijie Yang <yijie.yang@oss.qualcomm.com>
References: <20260819054203.61385-1-prasad.kumpatla@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20260819054203.61385-1-prasad.kumpatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX4PllPlnwHUK3
 uFkBnSdJvx2IR/OfO1ioyV8AjTZX4JZ8+HGAJJ7C6eMJEhTG3GIxc80tolWOFfAw61uLJYXdimh
 vgn7YOR2demZ92fjBHRwF1gVmHvItPK487fQgReeuCm8a4N6uRLms6Nt4um1HSO/gVZE6pTOpg+
 BXM2M76UTk/NXUqFWeLyv304/Bwe17YIbCJLX1m/aAFR9eUouSzFwggUXGu7sVSicEH83z3RsEh
 eHq1smhUluepZKn126L9aXvj7J02XOSwN2KVY+PyDMclDrm7nyoJSXcZGGHO6s2p594aDSPBi/h
 AqWF2G+i1uRYz3yn39B75x7p71oMu7XoRvFHWsPR5D7pKVnfaDn7R5ZcAAbVl2crpI34J25S1HL
 EaJZPWLi3Y4xWXKGY+whuGbUq5+hf0bq0jUV/QEqaQeKRT3hUz23oqLORcy1yISWXw6mp6zIQLK
 kxmLFZiXw8GYf+TJF6A==
X-Proofpoint-GUID: H9cr_GTYatA15EthhNawD1LJ2cxfkyyf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX/kqVv009StsP
 g9kK/7YPIl5ozqifKiWouT0cy0xB3g7R0OYHUI3XAhCtF4Oni2o8WIhHujg/prbivQhXtEJxQI8
 zn6P0RTMRac3CCb8fvNETAqCU54/V2o=
X-Proofpoint-ORIG-GUID: H9cr_GTYatA15EthhNawD1LJ2cxfkyyf
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b179266 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=5lcXmBE+XRzl3x2Tzj9zCA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=N1ZEImUcKIJEgNbPYRYA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080020


On 8/19/2026 11:12 AM, Prasad Kumpatla wrote:
> This series introduces the Maili SoC compatible string in the DT
> bindings and adds the corresponding pd-mapper support required for the
> platform.
>
> Prasad Kumpatla (1):
>    soc: qcom: pd-mapper: Add support for Maili SoC
>
> Yijie Yang (1):
>    dt-bindings: arm: qcom: Add Maili SoC compatible


Hi,

The dependent Maili DT bindings have now been merged, and this series applies cleanly on top of linux-next.
Could you please consider picking up this series, or let me know if a resend is needed?

Thanks,
Prasad

>
>   Documentation/devicetree/bindings/arm/qcom.yaml | 3 +++
>   drivers/soc/qcom/qcom_pd_mapper.c               | 1 +
>   2 files changed, 4 insertions(+)
>
