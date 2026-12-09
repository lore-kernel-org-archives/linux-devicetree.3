Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828109;
	b=sxGlf44+aVqDEtsoN0Uj2NyUK7LkkCKz1t9FquOCzONGW1S0oJ6Zw6peAm3k9srZQQHp
	 g9tVnLLnK2CZjLowceMLn+SuckqlMU/RZrhKwV+96YZs5wwi2JsCCFotEIqmKJMTrdl/g
	 QDPZYLcRqNEqDwX7hySqTJ+ueuSbAB+b3qRE7L3fxn/E6IKczGxsG5H4c5Rv1jtBFoDo2
	 9CIpOiwh3FoUiF+BfxuwQpLvkV39HakRHXgwEdzFsDy1Bkm/kZ7eoFVeFKy0xiL9Iil9q
	 Ui/7rST1jYCmHqSSpKTORnm+2Fg9njXIKbL8Wizkn9PhwfMG3bewNcApDLnO4Nm46QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828109;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=;
	b=zcH7eSINx9YvxbG2D2xer7nR7d6FYALooD3dpe7GRaV4HS56J290XEdBCo8fNTGRkSXR
	 9VF2E2UIcqSF3Lxh8tI+Dl42G8VhSoLekrUUfvwXgglXJGCBUkxoNd9DQPegHdiiPpaQ5
	 immJe58VCKf8/DYJ3DC7K3y6+oMIj/ZIIGs4DFCVdwaXJKOs+5+MGKgCw+xYgsDwoWaIN
	 Oj4Uc6cA9tzhe9x5zOkGwtCJvY3ypOoSRpNgxgebEgFRO8DmlQaabhjA3H0f3s4z6d1HD
	 gjlesd88Gl8/OTa5XpBk4yG6+5Jt5v3bI5MlDup1rc6+GMJw7DJoTrqxqn47m6mYiiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ERRw7DZr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcmuTaHH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD618606AB83
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD618606AB83
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ERRw7DZr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcmuTaHH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRxq3665739
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 14:55:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=; b=ERRw7DZrIWuuSJNR
	UgY0e9Vi36M3a0MvOGryI6JueCNk4ME1Uks8zKN1loXJlD268ZiQuDLIQ4sDegHC
	8xnl1DtDBXmhKqSPNERNx4UnAJYcMwAGlJZfiR9kLhPvHb9a34EXWs6QmpVZkQO3
	f0YAUbksyghkWCwtlUH2EmUElygecuy6sOYR92vEdZTFEtk1SXvgbTfC02fiu+kS
	2Pxytt9dMQjpVMWDGAzSWPFWexITjlzvM6KN0pslNRR7Qp4x7i8SMbZRtNzITsvg
	N4h/JfWPGd9Q4KW5wef8BkVYla4UPf6ASpG4knj1NNM3aZzh4m29aY70YT9lj/qW
	gaKodQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab5kb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:55:07 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f0120adf7bso37697e0c.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828106; x=1797432906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=;
        b=gcmuTaHHyzvLCuWIqtXk5t/9kojRRKdgvhUXquBkp3TMkGBBaCEubybtTn6HxA2Wan
         jJFqKSb8vCCB50OosPZzofyehUZRnTR4fy/rXS/lwhfywXrvU9MHY9VNnwHlLAhIqgON
         JbHzkEMilWb6xzQb+ljrSCEpVn/Z3a7keJ5/SA8RV2NBf2B1dFJdBrX/YSGemlrkqXsV
         MEqx2NQZXIbT/dAzxBw1EpVKxPJwGX4TDhMYslCzJVRj0O0eH5aPgK0ukZh0NPgkO4aX
         c4W0pHkcSTVqDeo+btVBPAxvGhC6HbcPX5byRI5h1pSJWoT+D59fQrPhflm0FD4wNFDt
         mUNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828106; x=1797432906;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kn9ItMNntkT0Bz8yYyXgUJ7j03cmWf9J7HW2x8IqTsU=;
        b=Bm1PF2vP/pMKbXEe1PapddAqfdvDsPAVIdYFO/HzGO95kU4gXl2crIfuS1QP/B21ad
         9No2wwuX9SDU7EEByAFHl158lM+QRZr9EHEbfs7uG2EZcuw8PILPP/xW22u6lhdaqkPO
         Aa5fFTALGEW9ZlijHOarBwpyY2DAEu3yM11ugb74/p4iMJTrjPM/dXRr3BsyrSmTR9pJ
         LSbqycsgmiQmQ9R7/ZSWhOZOtehtOd8eRriOm/68Ibeq86Kw9a2G9bzjVBfKsGvCpcrH
         FJzFBQTr5MrWDB3zrwkTUhwRX39Qj6wujFQ8pw6h5HYA64yMTnn4dTht2c332R9B48hb
         kN3w==
X-Forwarded-Encrypted: i=1; AL+hErFz2igdvD+hyatlOTzPPicuiorjQ6jhfJ2ImQNZt5IxnG6q5x+vg44vi14fUuoKsItFcZbHcLv3+VLT@vger.kernel.org
X-Gm-Message-State: AB4q+uHgn7Hs8DW7RkAd4X16gQ/1uPekPgMLFhMMCMOfasMl55OrDMyy
	ptXeXWDHibFISqEazgx9XfdIFymwSYXzaPbxJEHXAUavYQ5qhRdIEoYjn6ko3kUa87rM++YtW3e
	z9Nzu6T06AUOa5qdoO+qWlouGlOgF32AyZFCIGz34f9NzXMDFKzES3BCqgfRkCOzY
X-Gm-Gg: AZFdTZdAWiNqd50titmNHnOnZ+rQFtDRYCtCAc7KYusuV+CJgz8oHr0eb5Sxr4yTWXD
	SEsi9DHzFUQRpq92azrsi3F5d8N1KmA+Lj2yh+a14RqjaQXfSzA3VF2qflLHVgOCbLPUkwxWuKS
	OjjtS7UvDE68R0v0bIPVb8CcjONthiduqbE+bIj5s7hZ6MUAQ78NnMPZJ6SyOMe/ivR/ocyi1Wt
	faW7OyzjvalnaCINnbFlvmlMBVkejo2OsDX5Gr8VW5XNWT0K+g3Ba1kZtthgd4sFgQr8c4ErVCg
	EAim8zmhQukg6uoWv39v4DbUCFF8OxvApnYnUT1CTq+uNB4G37CLp72EFxou/43yQxcNhXpELt0
	StFoxKToRvNbyiT14cobhKxhtliG1Yv82CzxA3O2VsiyVCMrvdw7luWglN/ONKhbdJGFiqw==
X-Received: by 2002:a05:6122:a5cd:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f056694e8fmr691638e0c.5.1796828106119;
        Wed, 09 Dec 2026 06:55:06 -0800 (PST)
X-Received: by 2002:a05:6122:a5cd:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f056694e8fmr691601e0c.5.1796828105592;
        Wed, 09 Dec 2026 06:55:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c52d36sm86163966b.61.2026.12.09.06.55.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:55:04 -0800 (PST)
Message-ID: <89f7eba2-4f4d-4f8c-a83d-c8eea8634282@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:55:02 +0100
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
Subject: Re: [PATCH v1 1/2] arm64: dts: qcom: lemans-evk-qep170: Add PCIe
 switch iommu-map overlay
To: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261205072807.4076019-1-abhishek.sudugu@oss.qualcomm.com>
 <20261205072807.4076019-2-abhishek.sudugu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205072807.4076019-2-abhishek.sudugu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196bcb cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=v1EiV17kevOyZdCgNZsA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: zYh4jwYIsVaF5LZBkB2Wddj0w9pojtp8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX30duyEQvJuU7
 rulIoYCZ4gmiCcpKuGntsSVfJ7p/UqADs1b0Rb/fl+CYYRBX+ITcVs+HGzn1klCvaiKok8kmtk2
 zSZI1dVJSNA1R9Md5ZANPR8m20xE3bMjcOYWZBNxTrMzjqBK4veH3wNpb4TAR5MucToSMKuwLbS
 Pk57qOMpWvNBkWTV7vS5XUznTBqdOwefL1KwZdy0zZ6SJODsYfgfV0EE8DEqlB35mHc7eDhTVqO
 elqKyI3ilgcFyKPVXLoyWZtnUX4ynkWqMBkDWfEMzuhv/yzaJbiL+BBaIoLXZM0OCNsHQ0NphIR
 0h9YXNSYC0dqIZPoO6YqbkrZIy6oKra8BBFhz+UriQzU/IQfx+M3v46SXtdboKDo3erD36ERiDe
 sfd8zQPZMEC7HMPz3nAJDgW55LBuQvMHAQ1HjBA8HBpylwUCtm3EbN4dH75+o1Kgrv50AGEAB15
 vF+uW+4hB2quHmmp5nw==
X-Proofpoint-GUID: zYh4jwYIsVaF5LZBkB2Wddj0w9pojtp8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX4bxDXJypg8Cv
 hMirvBusCC9OxLzlP+zladYeKDqTSqTrMCkrqZSfQVF+N2avbgirHZAy2d/iXNDPZQyK15dPwd8
 Bs5kGnyHvxYI7wRyTtHtQvo2WL0JQp8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On 12/5/26 8:28 AM, Abhishek Reddy Sudugu wrote:
> The QPE170 is an IO expander add-on board that connects to the
> Lemans EVK via the PCIe1 interface. It integrates a PCIe switch
> with the following downstream ports:
> 
>   - 1st DSP is routed to a PCIe Gen4 x4 expansion slot.
>   - 2nd DSP is routed to PCIe Gen3 x4/SATA 3.3 x4 lanes.
>   - 3rd DSP is routed to an NVMe M.2 slot.
>   - 4th DSP is connected to the on-chip xHCI USB controller,
>     which drives USB 3.2 Gen2 Type-A and Type-C ports.
>   - 5th DSP is connected to the on-chip AHCI SATA controller,
>     which drives the SATA 3.3 ports.
> 
> Add an overlay to configure the iommu-map for all devices visible
> through the switch, assigning each a unique SMMU stream ID
> (0x0080-0x008b) to enforce DMA isolation per device.
> 
> Signed-off-by: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
> ---

[...]

> +&pcie1 {
> +	iommu-map = <0x0 &pcie_smmu 0x0080 0x0 0x1>,
> +		    <0x100 &pcie_smmu 0x0081 0x0 0x1>,
> +		    <0x200 &pcie_smmu 0x0082 0x0 0x1>,
> +		    <0x220 &pcie_smmu 0x0083 0x0 0x1>,
> +		    <0x240 &pcie_smmu 0x0084 0x0 0x1>,
> +		    <0x260 &pcie_smmu 0x0085 0x0 0x1>,
> +		    <0x268 &pcie_smmu 0x0086 0x0 0x1>,
> +		    <0x300 &pcie_smmu 0x0087 0x0 0x1>,
> +		    <0x400 &pcie_smmu 0x0088 0x0 0x1>,
> +		    <0x500 &pcie_smmu 0x0089 0x0 0x1>,
> +		    <0x600 &pcie_smmu 0x008a 0x0 0x1>,
> +		    <0x700 &pcie_smmu 0x008b 0x0 0x1>;

I don't think it'd hurt to just keep these in lemans-evk with
a comment like

/* Optional QEP170 PCIe switch */

above it

worst case scenario these go unused and best case we get less
software mess..

Konrad
