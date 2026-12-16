Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428755;
	b=rigvzRRKROwA4D2O7UItvIDwahkYN4Wkn2/rSjwQNa9SRsAVbxHybyqGu3fSN/tiXuCu
	 V9b7+Qigy2olwZdemM+/wYKn5S7ON7KJifBZdDsA6roa/jl8rDhFjV5//JErnbcMUMShQ
	 9B16huqqiKLG50npr1b6WDR17qhyhOZTqRruSBGV8WVlf7ULSdlUNIyPXs9Q35vTeCUoT
	 8PDLNM5o3YxpnDWphLSYIUtB73NnOJM7sywea+YhRmWPjDfxMGvxtEU21ALU+r4qQYW12
	 VqvVrEJ0E1cCtH1tV4GyZzul22b9wnB73YsWB3sBMGbW66tiYf9iKVmqRNmMNN38zAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=;
	b=h7vff7P+tYO3AUpyU824axkODbWUjUQ8053+nNXrlh6pjv+OS13+ZeS8D6nIkSkFVj7f
	 /riaHo9fl30ReSHCOneUGtLbQV3FdqpegHOgC+KsnjiCDKEFe/ALIfShJQxltbYcmvTJ2
	 VT9lazIxpjcfR9+3OFovmW3+N9fxX7Giimeqxh2SZlm6TkQx4HnQGL6YV0eKjEUw6dSKP
	 m1yIR7zzuhdmGJucGiJ0oauxSSe68jysqE5UFjLp2Ybdp4Ym/AryrWuuvI6U50hYVKAtn
	 tceZ2XQpA9PGH4r42vCqrLOg1u5a3t+rWn3SdZmX+ZzQcU3XtHNjOqdx9PkV52Us2Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFsyJiP6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqJqJgdY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA04606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA04606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFsyJiP6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqJqJgdY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbXL6259549
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:45:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=; b=SFsyJiP6tjRBPy5Z
	xzVakoVrtoj7CTOsR5/MSzrDIMaYGXH3P2CLBaoiSijYdtW7AiaJF97yHJx57sXD
	E35eZE+BzGl84TviSajvHbs1/EzjvT0kcn3QEk+KYdekP7jJkWSJjceMIB0tC+Dn
	NQ4xn8N7U532cM5JO/CO9EVof+Cbdnb/6Iat3PCz5yho4L20DjYC3qe/+cBoS4fb
	B8EOrT2Uf6G/VMUBXOYgRmc7UH/53GK4zEpeIPS02j4NVc+cdvrQT40VSroS0UPx
	KV09tAB0tuxkWyWq3Y5I2b7vFtfqZbReQ5voOcVG2DtoCnzKjMvJvimWsdqHFHPl
	3vPmXA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0h0j0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:45:53 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce12199112dso120154a12.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428751; x=1798033551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=;
        b=cqJqJgdY6vQd2ZiBJF0Xc5VPmmx4m6uKieT01tKSGdd7rnLEi5h4ruadUtQAHD7DLh
         Q8KU54D6A+BKGuS1RG+TxHazSpH3p9dyj3X8xQoRlpKtFdbazSMmZfcRoLUVzy19pyDs
         QD31UmqFF48gXG5NJ4Kskb31YuplTsoH9/32uucCOAPtvZWkIARxz20UOxt/O2laBNCz
         2zWEDve3kNLz2YVnKaoxMCMIIbDH8VA8LcsVybwo7GFkYj4LxTado1OaaNlGrfUepSwI
         Ok1PZw3YkSuK8rnvmQWoI3a2+iadzci8FVoWLa5IfWgw/deTIT22uW7cEHMvRt9Jh8Er
         o8/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428751; x=1798033551;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=;
        b=BoRJDUiddjbgTvMGHD35d+0KKS3At+u4PBYRRVAa/OUOVLwRU3P+8RfAKFDxQr0oB4
         Y9AeCHvhnpeQzmZEuRsLMGG1+HB1cvp5Zt9vChuAxh+CpzyqI9JtcBHur4olRhSesAak
         kasC7hHq9F3hL/x0vpKKVc6E5l1itIiMTjbPa8t+0HWboLqg1f2ks8Ty2lHSl0qcUTP+
         wdai7qKbfSxJCAKteu6QB4EawRrg9loJLNHuM0ooPfV1OahFW1u/tpfGRJ0T6/XGLzSY
         hxuEiUNKP0kVIqrEd8BVUa3KfGvPgE2mg2RNms5a9Sx9svIo00T581ZKZreYpzpi3/kA
         yrxQ==
X-Forwarded-Encrypted: i=1; AL+hErFTqfC4E/WBq5By7E02pi/5RRRWxSrCEYtGlLYwiDBsYkMwCbb53K3qygCLAQJD39QgplTLJY96xcqT@vger.kernel.org
X-Gm-Message-State: AB4q+uGi+igy+fGcNoAvHPufkPNJuMB1p/fK9KMH9hdITtNgoBaPyqRj
	7IB6Pje+hicGo5jzLZJeBkARqkEClQI/RAjjn09H2lyb4P+J0rOKmxVAGDuPUN6qH0ThWsSqMqu
	iZ/KuuUwnS3Eud+ZpV09l4w9R7U3AHDpRZXlMPAYkGj37llBMSpJUPUzIlO9rbblN
X-Gm-Gg: AZFdTZcXhK+ThIDcEke3tvLHieTe9B9QuXpGTjSWrdi0gfxaklWsiMiCXctPY0ZAvd7
	Zn81dim87oDKn0iWUG7NqeqiGnhdt4kj5xN/PcwgiJWOgpnVWIdnqTX4rXAtm2ALkL2FbSB7dko
	W4TIP37AOrH+n4kUAby4oU+H9ExQJfR5HhDD9FNOvLO4hjSF3aqZyFBOXSMDanH36hcQKdD+dAv
	Z0abgafdql2Txi9XvSFZEN8k71NoKr6cVYtmLGlpIVY0Dr5nHtjDX7c1ZukhArojrB8ijJYBGUE
	ajQEt/TDpBR2v7kgJM3EdA2DHTb8Pykn3m7ylk37CE55AW/s4Lk3mTgjZCfsaoPxsAqtutysIJV
	LZffNJEkL4FtObjcwEMlgPy7fEtY7iay9KFe7VUzB00dUJqhLTViej8GiQuLwqWUy9rErX94Aab
	IvuOj2Bepy6U3tpAH3KwNK/rmsbkQ7gfy60y0Or5/ib5I1k30LvcYtTyzgtWgu4q8RTdACizt0b
	g4=
X-Received: by 2002:a05:6a00:9508:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8f08797f068mr3474135b3a.0.1797428751040;
        Wed, 16 Dec 2026 05:45:51 -0800 (PST)
X-Received: by 2002:a05:6a00:9508:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8f08797f068mr3474098b3a.0.1797428750281;
        Wed, 16 Dec 2026 05:45:50 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm5503391b3a.19.2026.12.16.05.45.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:45:49 -0800 (PST)
Message-ID: <b431b9ee-0fb5-40bd-ae9f-63842d735323@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:15:45 +0530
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
Subject: Re: [PATCH 7/7] arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride
 board support
To: Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
 <7b753c8e-e976-40bf-9930-c56cef86bbcf@oss.qualcomm.com>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <7b753c8e-e976-40bf-9930-c56cef86bbcf@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -47aKXTX_aF8xrafK_Q7ZtxY6GvRK-BV
X-Proofpoint-GUID: -47aKXTX_aF8xrafK_Q7ZtxY6GvRK-BV
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b229611 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=jciliVjvmKmholW9YRsA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX52FV/T0a4wsp
 lzxooTHvPjqGjveMsj24pdYfsU73Oi7se9iilzZ2B493Rt3I82hnyVO1iXB8O3aTmwegfV5GWbm
 S4meUZk5xCTd+yctGaYefG/DfExB3Jo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX6WyaPWXXxa9t
 irqwvx71agv23H1/sZ8Tlzu0sCd4Ddx/KWRSS3uHFDhi9OuaODElKmVHl8CUzHcDP16cGF1Dy1G
 RYw7sKBUmDDShMmlpJ0t1S7RFxJZxbaydVBqxgbRkfc5otWpqP1mXYn7LDRZzNNnF4BpFm1Kr3h
 RElQzaGNgGZpBO/RlFKjdGyOap6pxsmi+HyGPYuQJ0g12AkbnKmEQkYSvBU78UV4TZK9O4k8QzT
 +ZuSQyILUn+8LtA4L/ltUnAcYZnc++KiJwJ9yYLLNv7fr4B+y34fvRRo2jVsekRkQm3TchJm+aY
 44HT8kcNo5adHeGa7D8yLmFLe4/L5of3bVr//VMlSVzXlUBZ9OLL/BdK4ustR0dbzVBgyI2a++L
 9Hv6alsRClsONBrFXscm/pnHVvBREvEfGhy0QXwdKvOkJggx1MoEI9zqBH4UlAbKT7lBNzEFkDg
 e+4/6ff9uDKTduL6jZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 4:26 PM, Pankaj Patil wrote:
> On 12/16/2026 1:19 PM, Ninad Naik wrote:
>> Add initial device tree support for the Monaco SA7255P Ride board. Enable
>> UFS storage, UART7 as the serial console, I2C, SPI and UART interfaces,
>> thermal zones for PMM8654AU sensors, and SCMI protocol nodes.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/Makefile                |   1 +
>>  arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts | 223 +++++++++++++++++++++++
>>  2 files changed, 224 insertions(+)
>>
> 
> [...]
> 
>> +&gpll0_board_clk {
>> +	clock-frequency = <300000000>;
>> +};
>> +
>> +&i2c15 {
>> +	clock-frequency = <400000>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +&qupv3_id_0 {
>> +	status = "okay";
>> +};
>> +
>> +&qupv3_id_1 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi3 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi9 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi10 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi11 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi15 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi23 {
>> +	status = "okay";
>> +};
>> +
>> +&spi10 {
>> +	status = "okay";
>> +};
>> +
>> +&uart2 {
>> +	status = "okay";
>> +};
>> +
>> +&uart7 {
>> +	status = "okay";
>> +};
>> +
>> +&uart12 {
>> +	status = "okay";
>> +};
>> +
>> +&ufs_mem_hc {
>> +	status = "okay";
>> +};
>>
> 
> Most of these nodes don't have the status as disabled in the dtsi, this
> makes status="okay" redundant since it's "okay" by default.
> Please update the list accordingly
> 
All of them are disabled by default, the QUP wrappers, the serial
engines and the UFS controller have status = "disabled" in
monaco.dtsi, and the SCMI nodes have it in monaco-gearvm.dtsi. So each
of these overrides is needed.

If you meant a particular node, please let me know.

Thanks,
Ninad

