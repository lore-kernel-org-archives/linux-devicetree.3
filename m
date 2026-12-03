Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307784;
	b=ig7Zj8gYDhnggMRvkhwswtj/6kzmMu70lBLG2oA9c/JgwqLGM26iIj4aREbbsjXHw6mA
	 LLbaZDO90NoML6bpx8aqF9x8KjL+kCfOHUvLOET9N1i+QBBCRPNMm8cFqa3FJdgR1pWRq
	 ZCApUgijuaULpbMDK+aNGTs9qZelNTVo6hYZnWR+5cNwYLqXoLpPktm3IedE0uEyhsKMt
	 tTA1UIU+FajMFDVagXKNrhzXethdqpXk9IUkJPrlLXQyYRQPF1DkLNrx0Yt1n/XNjKR0n
	 F1PgheeHW5845u/qHT4yx/ypDmxrXpeuz8HA/LLY+n/0DyTsBVSVxhdZ2I3q8GpGXLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AiInUK98euHI0juliact/vqV0wSScH6EncKITjP2QgY=;
	b=J5OboOH/3YCXh5ab5AtVln77rglokq9Q2HMJR2YIgVm+GJGQKNVyKbbQ/6JqI/LCKvEO
	 On7DM3/e1t/Czd8t9xs+ugvdKoBYGrwitA2u0zXQyG/jF5iUS32VeBomqDOaM5+TTaefq
	 1TUc/p1XIg1vLEjrwDGh5OQkQRmm+56X+stQavQJ9oOEVVNbu107z/B+NoQIzLAt019Y0
	 4S38PFyd+li1VMd2n3umr+iwyuWfJAZMEYN3JrP4xlJTIMgQDjhy8bE6D5sNFNEEP8Olv
	 eDs/dr14Hcf9xhXEspbW1NhxTilfgVacK4atcsCKNGDFARnR05CELSgIAglIFKNnuJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=coXzPp8f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDT2rT69;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8466606A68F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8466606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=coXzPp8f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDT2rT69
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAwW23699198
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:23:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AiInUK98euHI0juliact/vqV0wSScH6EncKITjP2QgY=; b=coXzPp8fnhhV/vHa
	diDSAWh1qPD90PsCGdbqACSz4KC7zXQc/lCnnBfQeRva60SN6A5r21dD5LaNXUbT
	yR/dvBBDOtKN4W3ZDwL0bv3qRj5GQdi1YdI+/alBEieQSzGe/APsY470sT6IkmH3
	vbt2mgm5O0jP80zBBqV/QKBmFucxQWMkySrInReUvqPoQcFvEWjxwJmMGgwg8X/z
	ewtLsfyNNgrvaKDHoo2Wvq5Wnt1a0aLD2jci2bnhQcRp1Gzl22KR7UJXwQxtyboX
	lSyWqpUdf9O4+Hh78zpwlo8L59gtLZvDXaV2jAL6Ml/Xejey+XPJxmTC4pQnLQdF
	vlewlw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq0hwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:23:02 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ece1a3bf7fso660302e0c.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796307782; x=1796912582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AiInUK98euHI0juliact/vqV0wSScH6EncKITjP2QgY=;
        b=UDT2rT69KnZ5wNMMwSlb4ra5ovB+Y83gdUrYUiLB7swZToi8dPeY7WXluIe6wSAtYJ
         YdzyhVkAPeuKYVWum961Yk4jJ52ZtZaYClP6DxiGw6lx9W3sb0IutvUxpRLI4kI8hI17
         6owjFaCVF2sNX22swXaFf7hK+JW0W55gD5V0uoNhGqH+B0o3t0Fr6FjDa1vdpEtBb7Bo
         DnnMdN9PW+P3FbY7dzLjFqaR/iFizPGKS7x7CbCboJ/f/zZ2ItlPN6NleNC5M12Gdpw/
         Z4qz011MMi1X0GAIdjHuMhI0GEV9v04FnCwTa4yIsCyCa+/vWPHsAlBv0CjIoegcNBTM
         CPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307782; x=1796912582;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AiInUK98euHI0juliact/vqV0wSScH6EncKITjP2QgY=;
        b=IzKrFfNlDKq+s6fcK/TaFly6PctvY7yTJzbyN2g9ejSzdRLhfqM4EQQHvEhfuILVYD
         rK1Z9NdihWyY1BKXptpZiFA6J44WHC7T+7dcM4rq52KYK9+IA66jabwBUGpyYe2+9RPt
         NVp35/N1RxPFPnRH6/RvCQhNaW1fsBtOJ9k542h3ycisEwdvh110n+qayYm+owyZwgTV
         q1kNelud+yGNijNWuxxX18x4xQOR4DAjPoigNmUYgdbNW+BZ285SbNj27Dvz9cIRs3bk
         9UD73H2EcmBt+2teDWkDw3cfTG7ngF3B4Tx6Ma5d/7b83F2wiG4UdnO1GVy0aMLHoVVQ
         KM9w==
X-Forwarded-Encrypted: i=1; AL+hErGLLlHeQUkbNPbmAp7ujSNANvAXU7PZl8f2UBT1Cnagfc+RkZzz7BYkjt0IvaAVwKhhDaVIb9nC/fEM@vger.kernel.org
X-Gm-Message-State: APuU4Z+r5MezvCPHpXT6vNPSz0NODJ6Q26gRvTpGebwW4cwVIZZ79/f1
	MkjshBCM8W8vzYPXnPRGlKI9Xq/P3nyRW6PMdxQJxm1NuKs1E7GuF/DSWTq7Z3URI+WUOqxvtsR
	t5JwKTM1K3295WVbVN276Vgq2s65zaFtES0Q/VaslTBIXIrUGLhqxh12fwH3s4HAR
X-Gm-Gg: AZFdTZdws4APU0eaAxhjp0W24WAoUE7Czd+zb4yI4UMyiwRgcEon1ziN5xjfuJyaFwV
	v4Wfz2PbCBfoGfMEEd0Vj+lV+ha3+CwI6vn1FB3ln2Pa3u+F/A/QG8Ti0Nr02/hycBMl5Ndumew
	JRER9hd0DPQFDXoFn9i5xgPFQjUBBgYQ/wQBfj99aRJh7IJU6hpCGwt/HyBiaNcThgdngZvNLFd
	KnzV/axSXitaNx+19+CpbguchKOshakbvjTeAYukAEya6+yfadN6r4WDfrRWJ9eA7MdZdiWs0x8
	nkEVcjxC93Sa3+eZIdAIC4tpeN4IlU2gS5m/xaKH5MjJlHka1HJnu2pHl5n2lNCeEZvRVN/3vM9
	yxVqaBd3ttcLGLofj6Jmk/fps37srEGHEW9stGMO5JlmIDvr5uDi8yc841U48YUdYvLKSqA==
X-Received: by 2002:a05:6122:5313:b0:5ce:bde0:9b53 with SMTP id 71dfb90a1353d-5f00f8d30eemr1460519e0c.3.1796307781919;
        Thu, 03 Dec 2026 06:23:01 -0800 (PST)
X-Received: by 2002:a05:6122:5313:b0:5ce:bde0:9b53 with SMTP id 71dfb90a1353d-5f00f8d30eemr1460451e0c.3.1796307781427;
        Thu, 03 Dec 2026 06:23:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9395sm814319966b.17.2026.12.03.06.22.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:23:00 -0800 (PST)
Message-ID: <61e1da81-beee-46ad-a022-c7be3b47fd13@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:22:58 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur: use polling mode for SCMI
 transfers
To: Jesse Casco <jesse.casco@gmail.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sudeep Holla <sudeep.holla@arm.com>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260808172211.137577-1-jesse.casco@gmail.com>
 <642652c2-af5d-446c-ac1a-8099639c2588@oss.qualcomm.com>
 <CAEaxeoQUZKnCQPG_W0B77gB2VfC__-t7ZxY0mkVsqm1Q9pk6hw@mail.gmail.com>
 <20261110200511.71673-1-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261110200511.71673-1-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX4hi4VN9/ttzS
 Z4GT5ttlENjub/ZXvLeeDz8DPNVIlX9GPnySLs7jhds0WQrBa3RxCZSoUiViTFRBNMFfzeW0Gy5
 BXTzt5HfskPTE6kEfMi13U97GrgwQeI=
X-Proofpoint-ORIG-GUID: WLeuy4M2M4NEdbtc5zx_tmdjz-7P7XQ-
X-Proofpoint-GUID: WLeuy4M2M4NEdbtc5zx_tmdjz-7P7XQ-
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b117b46 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=atFH2o6gbl13hqFjhR0A:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX2Tlc9F5iq0+O
 DjMhmaQyOZ1yRZc4UGlT/i6+c78M0WsvRXzNF1ZWNd6prG0otMR37VIXBrIlGeqI4MM0yim/2ug
 2F6FGsxKjAVfqeCiyAZJXbhv7mINsrpMVRcxj7YtI0YR2ucPsqk6Ggz8y79Eg1GRJZO1YbUdcF9
 yUbd9Nns+c/PuMh8G+d1M/eKj2tFHkA+BPQ9bTgntresqavq42S1BzgTHAAb5gIuZV14gDIG1jW
 HDNV1LiVxmgZVHZ+pLoFI9TQfjALScNTS20liPm85lxqXAFnfIxtkJlq8pK6JPMYBvkF0DiT0Ti
 DOutqItdnhIzRU/cGydfGL1DklKhH4Y/yTB/n1MqWkvEw5CbbVpxfbm0s2apAl+XiVqs0VpW7YR
 /c1OhzFIcbPmdbpBrLbwpA0cHHAiOuX31yFE2ETkxo0ublSQBwl64vmno6Z2UlfxydBA3PZdyyr
 /GFd+33Uj1kwTxLTL3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

On 11/10/26 9:05 PM, Jesse Casco wrote:
> Hi Konrad, Sibi,
> 
> I tracked down the timing issue on the ASUS Zenbook A16 (7.4-rc1 based,
> arm,no-completion-irq removed). It depends on whether PSCI cpuidle is
> already running when SCMI sends its first PERF (0x13) message:
> 
> - CPUCP_MBOX=y: first PERF message at 0.37 s, before cpuidle starts.
>   PERF works for the whole boot, cpuidle included.
> - CPUCP_MBOX=m (arm64 defconfig): first PERF message at 1.1-1.4 s,
>   after cpuidle starts. No PERF reply ever gets a doorbell, so
>   scmi-cpufreq and scmi-perf-domain fail with -110. BASE replies still
>   ring.
> - CPUCP_MBOX=m with cpuidle.off=1: PERF works.
> 
> In the failing case the firmware still writes the PERF replies (the
> same request through SCMI RAW message_poll returns status 0), but
> RX_MBOX_STAT never gets a bit, with EN=0x3 and MAP=~0, the same as in
> the working case. So it looks like the CPUCP decides at the first PERF
> exchange whether to ring for PERF, rather than a mailbox driver bug.
> 
> Please consider the DT patch withdrawn. Sibi, is this a known CPUCP
> firmware behavior? In the meantime I could send an arm64 defconfig
> change building QCOM_CPUCP_MBOX in, so defconfig kernels get cpufreq on
> this machine, if that's acceptable.

I think we should do that with the commit message sufficiently
documenting the reason

Konrad
