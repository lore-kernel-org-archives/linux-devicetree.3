Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119449;
	b=C4vNA2KYfy9GtsAFV/HLQTxZXvXS2byOxZxKztpBGIczGdESIYNlgHK9POR6azdUwGKE
	 vQlvrldAbRGFhRju7Rx58X81vsmmgha4PPoKzItb8UrePRsipR6TniqE8/rMphX9hByoO
	 KUKxNzB8Y6jgHFQo4h4dC2jXKn/5wrb9kwf8ynmEMsaEKnstry/3fCpRKTAvToiy2JfEH
	 PVOfz4m9KyFV0ttW5tvFZpX/Ejh+hYD7EPFlq1b/jxIjYeubpSMRpga2QYKugpkBcV/wU
	 VRWzlDhllg9zqZ0XiJFMkoaN9+6wfdxpD8bkKYwKfm8Onp1Nshpv72Z2zt8FaWe2Wfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=;
	b=5YfgoM21DvgD5TCXi33G6iiBg2KmRZ27sgN0CMfyyGtxQIVxw2AsA7TNlWpBSXxvAHEv
	 A1BiZNmUtYN48kB9JBF6/xDdPyqS9BRLKlzvItZas1Lje5hSajp+H9qs/TzJ/CFLRbxcQ
	 dorJrog3FMZCDIqEyizH3S2LCG9wIFyGrt5+1tbY6LESXLkRlb2nR48Rtrmo3qw/5XdVW
	 Ew5vHw85PL8wvONOzCrww4T0MiXIheLJCTMNxnn+V+7QQ2e5ATgO1O1oMD0N6tWgO5lGT
	 tUWypHB4TSfyHt6MSYqBX34zS45hfQkeK5tSdQbI3Jz33IhRoea5Wwh31JpUdgUl1Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jznl+SGN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXJ7CzD4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2BC606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jznl+SGN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BXJ7CzD4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18aIim851409
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 10:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=; b=jznl+SGNRnO7k2jS
	/N1FNpSytLAg18TCmfKAx/bOWh6sMJOealvBsAwH5Cvbd8Qy0v88Dj/GkvfZdoc5
	dkkOK7fB2ARwnNaWVcXySVbogh1dTKQOzw0ffbQbPYTV5ADc8D7i9MtxO03ZBEvt
	EIYqtzoFynGXm/ELGYYdqbwKRYUYYIBHnt6Ad8EwQ15mqnWPXo5LLh+o1CkD0inK
	aPZht1OGigUUgZopG+iaHg09MsisROKANBvtQ9UJhZXHajlva40tMTlyR+LeO8AY
	OSk/6yi4ue+vL+FOb8nWDa2CT4VuLIhfMIsr6AddkPN00g7Iq2BbXLgews7f85qP
	jo6x0Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg8cjd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:04:08 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04580de55so67150275ad.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119447; x=1796724247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=;
        b=BXJ7CzD40JqDnx2FQ6gsnnLiHyH+U3TdZ2Ef2Krd038MjX+3Uew+YqXhCjgMmMs4qu
         oVxP/Aq31Uioi3omGed8Y5wguoVVWDbF65terKw0Z5A7GPtNR9gueUS8YuRElUQLDncW
         w0tFbQeIZOv7p3/M2mnfkwvdNqt/8yulVTyBXSpdBO0uXPVduEZrX9AvoBOXN1ES47mQ
         44O2Z3Lu+ivYiLzxJXxw4By8MWCFbvTX/bqkCJ/B+5oVotAq6a1ZHfcgM/9FuHuabFMQ
         bA0EJph+es0PW021QDeRbjZ1td/nlZnRSTmkIt8F5ebmA/bHpHXZOTRqkiVy0OA07kyK
         exLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119447; x=1796724247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2PFcMK+oyq+zHdFhgF1VejHx2wTmtdAPSGO3vA6CGY=;
        b=L4AONPOl+e1p3KBgU5T3B7Wsrpt0PIqUlQHERmisivS8vB7VPB6cpAxWIKaQ/eekNw
         ekJpzifn6VL9gpIPXCYz/FflWmhVqoPn0pfIUb4wFqfqK2eQVes7yP7ccyw/L6RR44Nf
         45LkCFHho0Zvu1CNOR2AgpEeRf4iRodTvbts67yiE+KZ4ZM86YyMWzYtWsjutaCDVblC
         vthVAbIG01m/AUd8Q0YdQUCp+jOvcBZwJKWaRHbgIZLHOJKcj7LHjLyxSxVuj05/Pd7T
         G4f1gQOc1ErHrIzIJ5T3XhVdK1IDonJu0URpC1Bc2tRWbZ/MfY/qc9I4uYCiPC90moVS
         otrg==
X-Forwarded-Encrypted: i=1; AL+hErFsYFRSuq4+JpOKgYRyFxygwyLZr5Op0KPOZZ8vYm+qVQFyB+ooF3EMIVBJ0cqQaMcXU7/XlxO4A6EG@vger.kernel.org
X-Gm-Message-State: APuU4Z8B+yFYlxO3jzqlnwsmcJ9igLChyi3DO8BKj6IgwgSaBpDvtqna
	reJ8YEHKw8C//RdLuNHrD5Msvmu9eE2IF9S+7UyFebVJK1JzhVAsRDvNuGWsZdixMhu/4cj5LZR
	kXM0V4J1WoGB1xeXMxnQ2R94wpWuwQMOJQ84NhXtqQGzbdNAf1/saJRoRJYc8nqly
X-Gm-Gg: AZFdTZctE+azWGYwAnn+AfuawTMfZzwBpV1KGXXg3o8LtKYhr/1rMf7JgAkuOCdk9jO
	KWlH72kxzTcksYibWpw1WpCDhnK9vwICJg83kMjv9ERuKiZMjLfMukMuZRB0tRYUtQJg3jKEI8i
	FNLB/isV6o6u5jPwIx52Lzv8Fc+AywyyuQYM0z9/zfJVkZhzrlyK++NT4X6ID+BdEU+x9rVrdCS
	p0NhiA+UR14ikbquKGkTmH/nIDYFzSpQWASCdCiJaaeZxidntizDgYh5C1M/thLMwIhYiczkx1a
	h8dg2AxmWY1f6E93D8fPAgQSxGGMcCYDStnffhfK6ThF5HUndpF8XLyz2X37sDgRmR7Jqf3/hA5
	bBQAC3r7yiRhQRMYy80V4JXD9AR5zPs+Tjf0W8m0eeG0yidwqzlfUEaXifUwvix4+JwyEyTe3C8
	oy
X-Received: by 2002:a17:902:d2cf:b0:2dd:b6e7:ac1b with SMTP id d9443c01a7336-2f03ef3d3b0mr407997485ad.2.1796119447371;
        Tue, 01 Dec 2026 02:04:07 -0800 (PST)
X-Received: by 2002:a17:902:d2cf:b0:2dd:b6e7:ac1b with SMTP id d9443c01a7336-2f03ef3d3b0mr407997015ad.2.1796119446867;
        Tue, 01 Dec 2026 02:04:06 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04913a77csm173833795ad.34.2026.12.01.02.04.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:04:06 -0800 (PST)
Message-ID: <e6bf5680-24cf-450c-98e4-cc37f891e41d@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:34:01 +0530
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
Subject: Re: [PATCH RFC 1/3] arm64: dts: qcom: nord: Add remoteproc for
 ADSP1/2
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
 <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: sEpTmBtcpvEYETeBqVte0zv1B_pT7z7K
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0e9b98 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=jMnSl_CaGKSVjqL440gA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX2kPA+r4Buk61
 9WjCbAxjMJ19Lst/OSX54Aqn8Zc3RPmH7ndYWyUAiZIF4tkK/FJ/TXVaL5+DNE/y6UMwG/Pk6r1
 9MakBqAQ0MoZAbllsEOGOEe1AmIQqMM9+ZFkKruNVYwjMvvsXqIDXUrfcqnhKnIQBwVBiIR3eqV
 9ikNAyu4jk6AMcNJ6D+1K7avQ9DtrFQgXZ3DQNvk5zhM1V4UbClUrf303QH3QIfZbjTn1BYHMcC
 ARcCCGkFy2xZ2m2nL2N1GvSF/JjquqizwGNc4iDXqYl9jd0uzMSCIpMzVaGMpVptI4wmq8pB5Mo
 3oJD2Wh/l7OiXNn69FI0t0Khh4f1VaU4K5T0NdL4XHgPES8cJndlgcCPHIPvaPzggBApTJBMx7x
 soeW85yrGwexb9lGIHcuaQ9/SNovemsl4FHHB9YZJFW+AKQ0OI+RQmqzW1j8FlpmT8cdjAI300U
 BgfavatvVf+tI51ReZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX/qCphNBNk8nk
 OcC9NfZsGM/tcA5YUkP6MTtdMvd2t2ZXTUDy/A1Xzp2QPEOHUfEZBZ0gwBuBq13FlsFlolAky+0
 4VI4LSCrlZZ2lhuEb6PIbpHya61DMqc=
X-Proofpoint-GUID: sEpTmBtcpvEYETeBqVte0zv1B_pT7z7K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039

On 01-12-2026 14:47, Shawn Guo wrote:
> +			glink-edge {
> +				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
> +							      IPCC_MPROC_SIGNAL_GLINK_QMP
> +							      IRQ_TYPE_EDGE_RISING>;
> +				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
> +						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
> +				qcom,remote-pid = <66>;
> +				label = "adsp1";
> +
> +				fastrpc {
> +					compatible = "qcom,nord-fastrpc",
> +						     "qcom,kaanapali-fastrpc";
> +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> +					label = "adsp1";
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +
> +					compute-cb@11 {
compute-cb@b also keep reg as hex
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <11>;
> +						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
> +							 <&apps_smmu_0 0x0a4b 0x0040>,
> +							 <&apps_smmu_0 0x0a6b 0x0000>,
> +							 <&apps_smmu_0 0x0a8b 0x0000>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@12 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <12>;
> +						iommus = <&apps_smmu_0 0x0a0c 0x0080>,
> +							 <&apps_smmu_0 0x0a4c 0x0020>,
> +							 <&apps_smmu_0 0x0a6c 0x0020>,
> +							 <&apps_smmu_0 0x0a8c 0x0080>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@13 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <13>;
> +						iommus = <&apps_smmu_0 0x0a0d 0x0080>,
> +							 <&apps_smmu_0 0x0a4d 0x0020>,
> +							 <&apps_smmu_0 0x0a6d 0x0020>,
> +							 <&apps_smmu_0 0x0a8d 0x0080>;
> +						dma-coherent;
> +					};
> +
> +					compute-cb@14 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <14>;
> +						iommus = <&apps_smmu_0 0x0a0e 0x0080>,
> +							 <&apps_smmu_0 0x0a4e 0x0020>,
> +							 <&apps_smmu_0 0x0a6e 0x0020>,
> +							 <&apps_smmu_0 0x0a8e 0x0080>;
> +						dma-coherent;
> +					};
> +				};
> +			};
> +		};

