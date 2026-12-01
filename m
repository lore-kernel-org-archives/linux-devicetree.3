Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107846;
	b=Ay58YUd/wRBhrMUyPORtrab7KpTa6rCgtWllUBIrRQMNWXPvyLGOCBWdK1h+WsaqHxy+
	 oOjXLpZG73Y5WxFXn56Y9b3LBcYFGR+ocA2fPA03V5acR5V9j+ZCH/LwmMYArgnzZgWjN
	 dtbTSgMYEwTXDWqBhMgUVYOaMyKtXnczzspX1zVTCtcLzSnDoWY1KAp/qpF2xWrdcnOZr
	 O5glOyHcR6/GSagjx45OcD6teo09WsRrcbe7u36UDuSJVpWMYs54zF2QBlpRaeYDqIS2b
	 ElTSzIpRodMUe9vcR9/YgbDZ1BDBpnT3So4VGgbgmwLVfiyIav7i2+TKNqxWoWGpfSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
	b=XPk+JlvV3LWbrhgMjcOkAumype6IazVbn+OhMB1gb5l3iJFrmh7gatG5jOypz9dDY50z
	 PRPNPy3mjZoBAcZpDYb4fuhrO6uVQ5NyFKsc5de+hDJh0NiIIBrmyPOSfPHRW959BlqkW
	 OrZ8kDTxbz/1vBMhIYIPT5EO4NT2qNWyrsAYwSkid8roEkP22jptAK4Deb7WG2qz0YNhF
	 ayam9lcjgzefB66ErTIQ0vAigggF7uzDUDfcS/RPy3Dks2OqgMTa7i2M8mOyPR3oQ6AGV
	 813eHaL8Mn+7NsAZG5wIbq0MHbtffZw3FXv2kWLLXvebAApozw7YujTdF4KWLOqA/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dYyWi3OL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPwWf2tS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6769D606A68E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 06:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6769D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dYyWi3OL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPwWf2tS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xarY4156783
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 06:50:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=; b=dYyWi3OLaIiQLSnG
	see8JdFHM4SxgJM583FwVwUYeNUizTLc0iy1YSI5pEzv3cs+23o5Hq/4NuoFfe0v
	Axk4Kt3RRF+9I7aXyphlGZtJjY0guaOHwTjn9PGeEVcBPOLe0rz83O4Ua1592/ud
	TZtcmP+pKImfSplls03CtUSMnJXFAz3qYodIj2XkGBbqL5oUk/go5Lx6HhTJwx/5
	SI6fDjAY0jNHWuGngX7r0fmLJXdQi1pNzzb0z9EUM/ckzoMcuZctZYZ+XVFMvrvU
	u7/4BDoRSvDBzvxaIJ13F9HKpWVf75aCuxS+Kx2KMXN1x5dwCVXChGWQsfua3U9D
	g1VMkw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts0kac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 06:50:45 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3442778a91.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 22:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796107845; x=1796712645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
        b=DPwWf2tSRfTFDw5ZUEPNsq3OI5sId4wWO643L0aRN/VdZ1+idHw/nqpFybTGAX61ns
         cbG5nrgJ1TkUuCs2rYKD6MLSRzcWCTdUQ8O1g2xWba2UTKahZ41uA6lmjYkots+t9BXQ
         u6RcZzT4rvqbw4Tz9PSXhBddPPJWQyQ95Nw81Nnh3cXIxE6eo88yVj7W6QgVG4rT51j+
         ZFkauyTs5lKrrWLCoXQAnNYXjQyN0cg+STdYesIm6qLlXtXt1hQXpXP8HkiJh1YP3Gxx
         O/qpOqvPoow4DnJtOdnYry0ymdUMG1fJX3CfpojF/rBESNTJ1xerNKWPjCzf1Fkdw824
         L+gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107845; x=1796712645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ndW1Maouzs4xkMEiQhTGQMQJxUjJWrOvxBonugdIxU=;
        b=W7GX65LMRzgCmtAhHUkkidVe2r/pfMWaUNNuyim49FQIkTFJsI7ezHe1uOhOV2qhok
         FW0PSWqGHuLFVo0tZHlXQLfGXND0YSPdgEMV1LsWRtLkmYZtR5HoztP//Kru/L0nGY03
         6rtX2/YrtGzVTlU+gJP30E83zkO3yUdD+bMMGRbyu9Dv1T5YK0g2NZZzgHZDnuCcr6Sd
         VtM/6mEGeMuDnN4c2gQeTpPaPVxYYC8uuS/0zcGLACItDT33sTliNwPgi0uaCBOP3o/G
         f6YJYkJEaB5Af9KJKDQV/3xJhCfBg9nxiUlph7f0utAeLU+1k3Fakzr/Y8P2zC0/qIdw
         xq/g==
X-Forwarded-Encrypted: i=1; AL+hErEyjewRlXsYBdfyE0UAw8dXKaeaQHE29Jbip9GSfCunFy9wVXd7zVxYWYlVfE3K9iyy3s1GYYm7O5cp@vger.kernel.org
X-Gm-Message-State: APuU4Z+ik1vMx0gB0gQN0BkCh03VkWei5eS4n3J4Y362LkaUQojYKMuc
	MLDSPS3GBT25HdPzylUBbKL7cRo8+mSsheQCli5AaIjHTSS12nSFtfXNwqm3Nridpqh2cDFC3us
	jBJ7nO1HxYRNW8KUG3OuBLofPjsPBki6kEuNZUT7D3R0vIjlyDW2jM0HdanuBI+A0
X-Gm-Gg: AZFdTZc1uWWmUjbK8EKRuu2qeivBfwiSvcRDdPnh79BaehVMfiT7lE+Rfp+kmGdGtmu
	oImFCbr4KqMrcPFNSUt789bHxfe81aAu/LY7pKnqZNHk7SZcbTT2Qg4uKuVKO6mW8PPjioqiG/P
	ZkM7GkxIMVVCYWFisRzbV3iNGaX0eSgXzYIl5ST341U+VAlc1VwYBLKXpUx2yerDvLf0lrjCZFz
	OmfV02vj63Mb9wpmzvEA/vKaQN9CHUoJIA17CL3R5mxXyYNHMWKKuYxh4L17gIMG/L+nqV6rnSC
	nbh5sPzZmxcuq6drA09lvne4yo/pKfcNh86/GZBH2tLBGUtfm5wGt9t5RwczagXfKySb9rmJ4H6
	KrwQLIFixEo7QZ9Su5PHtxo7ntjoT/X5Daw0HKtiPyKnHnTr5n0tJF8kUh2oA2xby8cBFCaKlHy
	jEfcE=
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr15021669a91.37.1796107844716;
        Mon, 30 Nov 2026 22:50:44 -0800 (PST)
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr15021652a91.37.1796107844239;
        Mon, 30 Nov 2026 22:50:44 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm13700920a91.2.2026.11.30.22.50.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 22:50:43 -0800 (PST)
Message-ID: <51a4304d-2280-4fa3-a811-91ec46001148@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:20:35 +0530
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
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
 <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX9uVhrSII5UCo
 hvW5nnFVQEVYfaVOcYBP36YK+2qJ0+hKWf0MqAiVvgN76Jdjj1NSI1CxbUXTxGVaY0GBdP+4QRX
 ZXkVFODZemHjko4NcB9YwvE3kdkHgrqG59U+SG2s+4YffG/ZymjTgPdNf+j507IQ1tYFpAAqain
 BMdUzF51XER1epn+muNcIBHDD0otvxc3f0zmAuLASvi0jFUG+BXCXLnHBDu18pR8mbgSiA/jWl8
 z9x2abY7Ve7kk/xlX1px/nPNx6PZVICKtWbEiwxTghnEa707sfOPD+xUx5M0xpCench2LBnURWg
 SjoY8F7AaW9MizhCPtd0MTJsZszOuJCfJ2C5OUbakyyO3AkYE7z7lzv+vhsf2CofSZxtIZCiSEN
 yeELjUXMGj4rN+Bh/hF1GFkqNbgketwYHpjS6q7Bi9JCC7OFy7LfM50+1eo2WEDGkCZE0VxJAgk
 ablUpOx2wq13unF9+aw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX9n+wK4r8bqTO
 /yhIlW8e9oEoUFxT9VuyO/F+CxjIeAnAH1czWPc6uYxi6TjLN5FAjgCwGrQSGoyb3add2u2ZYQM
 q8/jv1vvoRpzwkp/A+ZAK8VJI1Ddwho=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e6e45 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Q2NR5oYpVGZ9Ku3_tyoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: GGlrOYLoCNziz42H2QT0vSfc4_IxfiD-
X-Proofpoint-GUID: GGlrOYLoCNziz42H2QT0vSfc4_IxfiD-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026

On 30-11-2026 18:57, Ulf Hansson wrote:
> On Thu, Nov 12, 2026 at 11:39 PM Abhinaba Rakshit
> <abhinaba.rakshit@oss.qualcomm.com> wrote:
>>
>> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Engine)
>> using the OPP framework. During ICE device probe, the driver now attempts to
>> parse an optional OPP table from the ICE-specific device tree node for
>> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
>> and is invoked by UFS host controller driver in response to clock scaling
>> requests, ensuring coordination between ICE and host controller.
> 
> Okay, so I had a closer look at this and I think a better way forward
> is to start by adding support for runtime PM for ICE. Then we can add
> OPP support for ICE on top.
> 
> To implement runtime PM support for ICE, I suggest during the probe of
> the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
> hook up a device link from the consumer (sdhci-msm) to the supplier
> (ice). In this way, there is no need for the explicit calls to
> qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
> will be handled through the runtime PM core.

I am working on enabling runtime PM in ice[1] and we can review/discuss
the implementation there. Btw, without opp table too the ice clocks are
left default on after ice probe.

I think adding link should avoid making explicit qcom_ice_resume/suspend
calls from sdhci-msm/ufs-qcom driver which seems valuable suggestion but
there's an issue identified where program_key calls arrive before
qcom_ice_enable happens in ufs-qcom/sdhci-msm. Let me check if using
devlink help in fixing that too. I am going to post v3 for storage
drivers fixes and will incorporate this suggestion too.

[1]
https://lore.kernel.org/all/20261022-qcom_ice_pm_enable-v1-3-f7a84086c651@oss.qualcomm.com/

-- 
Regards
Kuldeep

