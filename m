Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032265;
	b=aDxtqm6KhecuFZ6bySx1IR/4QRXCfqNIlJR4iJvyOUBF4vtDw/MuBQ2m+JQMhG3O2C1v
	 eEGBxMi79WGQ5ILBqW/fcMZK4fzjme4/CmxNcfGj/St9waeeVcQC8v+bYLRBm4GJiKbFm
	 A5fnyscGOi6lMhDb5Hnplijvef4T6h/ubtmU2KIgezMQVJ6VFjdgonNH7lqVhaHFOw4Q3
	 lsuhgeHbJWAT+H6V6Bu+40bOfXDhS+i2L5/gHwYnCfo1up1OniR5S5jjhg8xSO0LtR6yf
	 N85uBNLwcBqqjLa5pH1Kb7D4BKQlnQJXFNXPhd8aI2vHVFlGRWwHW0MuQPlKH7sFUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032265;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
	b=naVgq6Mmv8LhMBHIGfyGlNdk09J/zBGVII/okK6XCUZFl4v06O97WDwU6RXeBEi4gAuX
	 RTlKuLam5VSFNkYQh/b4FwN/Sh/zKpjVrX3IIiDolsGXx0QzqoQB8okvRUMYgd42Vvek7
	 O+kVicIMgkMfG/gtSldLeo/7uEX4FrpjIe25uR0Kq/cyUJ91XnaSmWzPYvhuvLudwps1+
	 3Ps3Y/ZL4xuFLcJNhphGMP1VIY3qHgFWlHQJr8JNBhnrwbF+dix78DBOeamfSc73it/4u
	 Nk9dPJyaTMOaYuqkMCyL8J0f/wGfJNhCI/vRKdjIkTtDYRtzjWci7d8lP/FSCxTAy6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S7D/aj+K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz+HAJ9X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FD5606A6A9
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FD5606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7D/aj+K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz+HAJ9X
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V49U2004181
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=; b=S7D/aj+Ku0Gq3k7m
	Deg4iaKnkSFX3kkVPjvDsrtd8cj7lWUoYtPYaLTF6sn4EFcmKv10t3Waj2WYkhx+
	IdTwXF+Nqm8ebjQd7LEjFe+hd3w0pEB1N5ToTfmmLKvdvv1W60+aMg2zLqcMmG9d
	Pnh0sZd8VforM6n5TVatgJLKhYKLQGIoSBViwhsETOl1lp+BlrsQ6laOt24SGZ0X
	1OTv2T4SN6lMKCnb8W7W0ev024TTqE2Xkx+41BWj60lWWwewsVk298MR5aTEflRk
	oOdTwU3leeCjQnGFNl5vnL3uihnnyan1rbqDeTdVwHGnYVN8lEM36VyaxYgSwOrG
	eaf9Lw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gqbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:51:03 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55b9c41fc3cso28666241cf.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032263; x=1796637063; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=Pz+HAJ9XaWHzM8B/v9S8S17cboC27/PEpH+VDHP7aHhd0fFF7w4u2tLq3cJnwtCNX8
         id0nI/kEK+qAbmRbw/+voEl9su4CHSuLLPOqcr6CKvpasYTBjQc9uM6SrmlDle9dieDT
         9giQM+ql27qeMmjh2ysXJpOdbncvjOjtDMXxiIIFPj/4UtCB0mjBR2h2qx9ZkGPPVDfL
         +ry2jbGvll21UQ/9OxdVLkT+fLgGcYC5H9bo1vcBPTf6LChKi0nEy+TVrDKZA9B1QNDT
         INSEK3363Pzi1F9Bs/xcILvrYhaJxRZ+jrD/cW7q7IsPI5xkw/eHnZ4wAQKN02lsPRmz
         dSPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032263; x=1796637063;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=pPXYIEbskxBAC5A65wJJCzE5O3Jn3KA5lxkgLJxxhzPMsFq+hh7lvVa7rEqPWVyo1n
         L4ZdCtkPcNL19Pp2H/4OvfbjG4HIJJ91j6uisXrahCTvqNJkRV/hIgJdTNofBk1Zfn+9
         +PWN1twfoSkfao4cmgxsXCPgF32OiDL3Q195IcjrgX0HfDXZVsqPm2LDgwOZMYrTFaNk
         jgBU6VehWJTSlJ2bQY2DjJgXSKrcCDpiNFliG9pIMNR/WeABR1NFiNInjf34pD/SE8uz
         SvnCysuQPXvXQkQ4uAKRjo68dvc77105xAHgW9g9CnHuCg68zrmDwjL90bzq9qeT+hXj
         voMA==
X-Forwarded-Encrypted: i=1; AL+hErHyKv2Zx6QhYW78wD+3fYzUcEX6p8H6FI9qnHCXNmfJ6Jetto038beFNW+nyJPE6XId7fNiQOZDuMvw@vger.kernel.org
X-Gm-Message-State: APuU4Z/jzpM1rUpaZXq57ZMbxYbnm6qFMZBwl7jhRk1/NWWMczLy6J+w
	aOGW+ElNRXOjW7f/KJBDgHvvpUNqnr2wupeFqQ41yigkEcjHWamKOo2S4yMX4uylBeR+jxMiOG0
	C4Cv/eyej1OigQuKq2JUArCj8OsSl0tJjiTRuIVn2NDt9nUDEvFeQT8yYLiFEJ65e
X-Gm-Gg: AZFdTZeHcjeeOaA9XQohh3oZGeosxjaWOfos7D3mqNe9DhT2zGupmooZCfQDMMAlCrX
	zoqCvhXZ6FMMvEFKzsmc++8kR9MXRkpDKrqeUi6U2y1zb4GDQHVe9xCMGftDh+9FaN8O79rL/DA
	3YAQigFvDkqBtZEeZNCj4Fqn+rPsBzWK0RA+FfCWpjEV4zfGpXG0deR8HsqWcAURfkBkZRkGNYu
	EKi2iBSJE6cJYSJy9nDwyB2pWLlIetUkpgCxLIrCOxkKWiwHx2XpIrSV3WAaYmKqCxAsOB84h0q
	RVzD6a+K7IWttvnlNkLO39rHQjp5MAVEGT2DX2Mp/2S0xB4+1GO/nvjy9XVShGH3GfqoSY1WQUA
	Qmsap0AyTRp0sbMppgzptOoA8ne0SFOQIe5TJ7CeLhQoPlK71wfyczTygHqxNRbkKPeqAk1g=
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734817285a.0.1796032262986;
        Mon, 30 Nov 2026 01:51:02 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734813685a.0.1796032262456;
        Mon, 30 Nov 2026 01:51:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:01 -0800 (PST)
Message-ID: <59dff1a4-672d-4c5d-be0e-e92ab5ee653e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:59 +0100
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
Subject: Re: [PATCH RESEND v4 13/20] arm64: dts: qcom: sm8550: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: d5AffVSfSQ5hNmhEmV4Hn8v26pe3BrdV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX/9kiFxTfi1aM
 kHfWljBXcAGm0US3fLMLdsUTouF2NTKbh+WmfmXSAFEY1IRvwkF2Iqphjs1swTGoAXJW5BC5wlZ
 J1wXb2Q3qr+KxQ3mLOHyRtYkHsXDyqg=
X-Proofpoint-GUID: d5AffVSfSQ5hNmhEmV4Hn8v26pe3BrdV
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d4707 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=hxsashYKOrg_e0hSxz8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1JI9Q/ILl8cm
 bdpFvMRKcZ9JiV2HBhtGa2slM865YsUqq6ljwNgjUSVr5OXyh6BM0hsV7BYPGTq/7ysq9MvAFIa
 4meA/JHWfdQLesxA6/72+zAqH5c1GHnqUmPQltZrIGM6qAHZX60IFoC68CprQwTaR8i5U8yCnQ1
 KA8xlnba5drIDi4CWhlEXemOlyDdCCB0CViAll44xascWW/xOMUIYBJruhRWVjd0lUK21diB/Tc
 6QQ+0kqFYP99lVEhynmHwhyE7CV/BAv2NkDCE55xluSIcbDYssw7iW5Wg+Si+0Gk9NvM2QrtUzc
 pFGoUGUFL4kqgUjhpUwCWA+hdwcrh+N95Dfda3mnpVT1r3PLiSkzA0kgKTuHxO4zf1lLj9JW8Ce
 LbJnR8ixSxeh0Sle56uXlzV+e1wNDDBI6hBc/1HKB2ENgApfPmq5hK4u0ZzHZEiyYD7ZIoHXYgs
 +vxLXqpmW1m/YkZFCwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
