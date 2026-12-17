Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498898;
	b=DxmGEMM8tPKkDJ7uA9bJSEz1BsXYRf88BBzc4N8+v+tEkLN8ii+Nt5/sKcsZMxe7v7VU
	 q4q0KOAFTaD5cTdcHqzpTS3WwmXBtpWYQadWhTmfb/i2PHI1alY+KZEckuK+aBrYPz6Q+
	 I8nCG3T4y03gExV9ChIvI461OscctNA9tjDhABzMYy0nUbqgG5+AS2jjqFdtU/H4Wkj5Y
	 7VMzZVJdGnPTdyRVUZgu/fpTrhcYNsVwmOw1U99nkgbeNnUr2LytXO4zlUUYL/ZYQI376
	 9ma8s3PCC/2myxsA3NUlJ4phw9Xyu7/yBlp44pMkmjxxdAs87fo44yDqB+RBggI1+OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5SswvhFl3a4twGhYCU2gMb4lTOlWp8fqo+jjwiTt8Wg=;
	b=HHdGoW0X46TgSYDWMEeNx9+QQ5s6xw4ffZ0BlGLv8K7N7wq3yCD08qZl3HQ8KsUHwQX/
	 D+j9IgjuC2s3RlxoFr8EBdfov9YsVmuJX30nWgH/8ByFNnjTqQapsJb6nwhVoHltB5TgM
	 rbYVKVVJs9evKC3Lvp2V5uL3wPbmCfPgr4uyjzHpKnxHOPvqbdFad2U7A6AX1yaCDxOJA
	 Y5YKRZ+MRSfpo7w8v+U7cSKeVrbxAhQDc1R0rs+vAPGaMJS0h9L3bl1bN8c8Pbc5PSMSH
	 a1QxrDXPiiWlT7fkOQx31SRKQQJ8hW0NZnBqMx/V1ydj5rZs5Rj6rQ/psSn23keeacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6Jp8PZr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJCbnRgw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F34606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6Jp8PZr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJCbnRgw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cT3u508762
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5SswvhFl3a4twGhYCU2gMb4lTOlWp8fqo+jjwiTt8Wg=; b=g6Jp8PZrQQfTeaGi
	F3dQieTkotiyov8iQf2fkWq/hxVcNfDUFzIpNR8k/cyzGqwCSvY4H1qq3uaDIt4h
	+DPeyKBUmLl4oiNNvuo4losMQyjuAbj9P6nufCHICYu6JMGNK/EusD6tvGzIor2L
	z2nbxORHOI333k7aAIDXFL0K934ZeNeiZrjB3P26smhYJi2/Ae/txv24CnzVyaM2
	0/D3sMGUgnhsWTlwUm2CTwwmzmp2R+MQQGA0GliAY7qX/1TKRE6c6dlIRMoHffjr
	kqkKLpacaqQWroLZlRuhDMx3aVKR5aO9FcQc3Hkdi94fZVaays8sd94n11ZQBZqU
	VPQcLA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2vey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:14:56 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso437860b3a.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498896; x=1798103696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SswvhFl3a4twGhYCU2gMb4lTOlWp8fqo+jjwiTt8Wg=;
        b=IJCbnRgwsfA5x+XpN2HnLBpXezGwDvgnB5eou6NsrlqHyAtS+pOvW+CXf3vy+xP+Fp
         90zf4AyXANxp2wXsJN1Ak47/PJ5I/B5dHipSJ/zeDwWI6ChUcJ9EB5w500Av5ECaKW5f
         v/cMruKqJemsgLRXBmbn1+KYnGsSkEeuisHYEdl8o0g3wFAFUHi8O9wYsCssGxyQ0d6Y
         2TF2GwlTI3mPulpP6OvDS/RlL6vdC7G1xO1Xw5UVMFHjKqwiaCdoupwj4oS36M9QiM7y
         kpj74q7ObzAoXrjuKC5nQB4qt1BOS1Dx3XuDl1r8PAJ22mrEj43e6WBzvtRXkhRDSNl7
         L6NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498896; x=1798103696;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5SswvhFl3a4twGhYCU2gMb4lTOlWp8fqo+jjwiTt8Wg=;
        b=CXEm8z16LaifUw7BSOt+mzUJ542UlyS9CC1YwnUmqsUYR1nL12znApEyXM3fQFXLWH
         z2fv6LsGN22J0pltfhNQtHlTYyjXMWkC671BHWrV6vjfAaY+nDJan5tYy83mJQwWLIig
         aWg5r5QXKs5kKkWpvVCkQORmyXGTt4HEq9ERLkMvApUVklb6p+VIm2BzT3hT85nOHFd9
         qLmXzvDHdyp9EnFvRFhFY0zZ8IE+lMwVeQhjbJDyYXA9rTJesPhKhy2ERSoqT5tnn8Ck
         ngzpIx1/pkSxa+ke7oRft3IKqPX2I/riCZWdFY4fqzIPTtidQeSrKZAJRz5kl3Mb6jtu
         HQ5g==
X-Forwarded-Encrypted: i=1; AL+hErGrM19fBhVfk+PFbjRqoyEqBvqtfOM1ogvKXxu2EoV73DHMs+JCpbjZCiMYuRResqOqqLyvohzLUwRj@vger.kernel.org
X-Gm-Message-State: AB4q+uGD9wRido0CzpVelTLhltih9Qcj+N05OgvGYYsMqK4PhP9nl3QZ
	hRadN5RPj1E4r2Pe1Owdh4d/vGVpa2pYgvgxsAsOzdn80VK+XiwLTSs8g/giW/tfewtJBdeAjra
	dBhs51+BJwq+lHxaYUitvZud3ry9iq0DDQr6L7uOKH+tQknnqR8e6xfO5tJnizAhR
X-Gm-Gg: AZFdTZd1AjSFQP/HWtIHmARC4aQVaT+RayvZvfjLIt+q43x20GQIlIEeDAc0pIP52hv
	BC/TIzP/hm+GiIAz9Bkm7BTxo63g2/acchx0cJVr0wkJf++LYLHewSCxqNu5O35BjcyODxCu8WP
	Ldy9EYAfPB3LqVWt9g5hRNebtokx0lkofT4El9MyE3Vyr78QHD9hW3sR/h7eGmL060Aqd/VDv5G
	D2MSH3Z4CXBl8bTRwb4DKFYiD3KdtKOsuKzfnR00Ujrv+8IvtNh2ZCMyEs31N2tfuzyVuswiU/g
	hSlWHC5dbo/G9xv+agp+pCcdNBJSviuv2OeFJ7xoWW8g2whdsB2IBTpmcHAJbxTzt0GjTpTo6PA
	+Yy1Tk92zzDlneM3Lc0Ss00DCB3KbhaRAaGuAWb5K9CQ00r2SzMbwvtv/ubL6MQ+fI7GB/46Iz8
	TEYvZTvg12GwRx4fH/J+LM/vb2FmW1LQHl/gezbgTimoR/+jwdGAsRZ9wm60ib5gy23nkySTLh/
	BrY
X-Received: by 2002:a05:6a00:13aa:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f20ee6ee20mr990028b3a.1.1797498895964;
        Thu, 17 Dec 2026 01:14:55 -0800 (PST)
X-Received: by 2002:a05:6a00:13aa:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f20ee6ee20mr990008b3a.1.1797498895446;
        Thu, 17 Dec 2026 01:14:55 -0800 (PST)
Received: from [10.79.117.70] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm7627082b3a.57.2026.12.17.01.14.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:14:54 -0800 (PST)
Message-ID: <1b8500bb-2b98-4e34-a160-b1f5590fb636@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:44:49 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: nord: describe the PDP SCMI shmem as
 mmio-sram
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        sashiko-bot@kernel.org
References: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: JdVcfe5p2utITppocadyciuk57rFxsWh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX+2gLzPlxDujF
 GtZBMZplriE1T3CqEARzO2YxkW/pZ9pdVh4OWyZD7woAzBdz5x0SLNaVO6WhI11AKOegxmO/SSl
 +7wanex/GPP5cHT2hZfsPKeezg7wiI1xoPow6IuFU0LCLCu8IauFdhkbvNPwuTk1ZJiQ/9ErNsd
 HBEMkzkBpao7x8WeAhpRzGM1p1/v51pWSWYYnaRrZREqIllP1uPOUUcM4a8XgfVn51rBi8hRDwk
 fQnDDjWf9tXxbzAYSn1PlZm3WW0r+nvgWG0ryGkArIgcWlS4Wsu2E39Q5xjqYqoM2k6zT3t6wLC
 CmPcA8asVMxP4UCzt/+HRwhYybjQRzo4PTIMDH2PprkqkCi8opeAlldOw/fC0sft2LZAiB6CGBy
 0Xj9FeEVzTo4MW5hNtg6sjbSPwUnVJFXAPyLpvYrXYZAxf99mdysemKPncKDW22OwvFPMOFhkOh
 oC0HeVuF6T1v8iBhnzw==
X-Proofpoint-GUID: JdVcfe5p2utITppocadyciuk57rFxsWh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX0vYjSDL0m+pQ
 rTYLyJxJzetqorNg2DYSX1O5PkbewAdmPBxbgOpcz5V7XLkNMFhbV84qB5EP3BPINOcBl4PXMoJ
 EeKFjwN/hMXd96q/kvlqsUQAhwI+kZM=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23a810 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=WzK3YKdUtzPqde7hrbwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170036

On 12/16/2026 7:34 PM, Bartosz Golaszewski wrote:
> The kernel only reserves the range from the first entry of the reg
> property in a reserved memory node, so the second part of the PDP region
> ends up as System RAM.
> 
> The 0x80 byte shmem nodes also leave sub-page holes in the 0x87608000
> page that memblock still considers free while the linear map rounds them
> away.
> 
> Reserve the whole PDP region as a single no-map node and describe the
> SCMI shared memory channels as sections of an mmio-sram node.
> 
> Reported-by: sashiko-bot@kernel.org
> Closes: https://lore.kernel.org/all/sashiko-outbox-268742@kernel.org/
> Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 34 ++++++++++++++++++++--------------
>  1 file changed, 20 insertions(+), 14 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index ed6ef7bdc4961..7d72bf3688f65 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -669,20 +669,7 @@ resource_scheduler_mem: resource-scheduler-region@8759d000 {
>  		};
>  
>  		pdp_ns_mem: pdp-ns-mem-region@87600000 {
> -			reg = <0x0 0x87600000 0x0 0x8000>,
> -			      <0x0 0x87609000 0x0 0x1f7000>;
> -			no-map;
> -		};
> -
> -		pdp0_p2a: scmi-shmem@87608000 {
> -			compatible = "arm,scmi-shmem";
> -			reg = <0x0 0x87608000 0x0 0x80>;
> -			no-map;
> -		};
> -
> -		pdp0_a2p: scmi-shmem@87608180 {
> -			compatible = "arm,scmi-shmem";
> -			reg = <0x0 0x87608180 0x0 0x80>;
> +			reg = <0x0 0x87600000 0x0 0x200000>;
>  			no-map;
>  		};
>  
> @@ -3725,6 +3712,25 @@ llcc: system-cache-controller@21800000 {
>  				    "llcc_broadcast_base",
>  				    "llcc_broadcast_and_base";
>  		};
> +
> +		sram@87608000 {
> +			compatible = "mmio-sram";
> +			reg = <0x0 0x87608000 0x0 0x200>;
> +			ranges = <0x0 0x0 0x87608000 0x200>;
> +
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +
> +			pdp0_p2a: scmi-sram-section@0 {
> +				compatible = "arm,scmi-shmem";
> +				reg = <0x0 0x80>;
> +			};
> +
> +			pdp0_a2p: scmi-sram-section@180 {
> +				compatible = "arm,scmi-shmem";
> +				reg = <0x180 0x80>;
> +			};
> +		};
>  	};
>  
>  	arch_timer: timer {
> 
> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261216-nord-pdp-sram-d8d1963bf409
> 
> Best regards,
> --  
> Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> 
> 

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

