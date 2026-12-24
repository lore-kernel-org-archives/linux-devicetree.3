Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116569;
	b=DJ9g0NE/vNgYA0DKQtjC+kwGKcdckLHoI3itygOHT3hbQ0YLKQE0wc/M+emszPEsIWSo
	 MGhAaMn7QH/X/j3bAIFVoaeHmsQoiqPQED2wDvRTb4ZtEPFvw5vbxHlY+QvGuRZdxKnLX
	 SR59MgL0mTV9ZsXSxDYWoli+QtVyd4zFhrxnwxUm7XDaKrMCNYnrjJ9J3KGAd4ZlD3aWU
	 WiouyuTkvDgkv7SpZ132rJJXw6XNzNgSobndlMdSjybo8SQ3RVZSV28348CVJtU9Ovok+
	 mCH6Ez/px8z++Dow8Jb0e94NCW6DN90+pyBZKheXPp+gig4zV9XFHyLtO40854vZ9Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rPeVEumH75HcMDBLUcgBPqgYj19H67C3depokDh5z2U=;
	b=AbQDB4Qmo7DyiI8jWSpjx4YOa9DH/oVBWBW8uuQXJcEWRiLD/24THp0WgfBapxDUKk37
	 B9r0cSMbC9bSlHa5m9vh6MBC3zdV2M3adP8yrAcQwNmurM0aXxbFsQ6+PqvMmkI0oh5yp
	 1Snb4hohVtofzyGW5dyAvWe24wthqXq5ckV/dni6cs4NoYdVrRK5Sxu/ANki3WbYuYY2R
	 dbV6/sxEre0sgu6w6PEoChEUMy1hhuTGZp2t3QdUhr1UaSGCDfVoPSdzmWhC86tuJhOVz
	 P/VdkDpkIxe8whMOTq6II/d3FctXDYvjYlJBAJpswFpZurIvkKY1FBcigHUQIzCyAnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXu97G33;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aq91AJe7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB18606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 12:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXu97G33;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aq91AJe7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93nFL143707
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 12:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rPeVEumH75H
	cMDBLUcgBPqgYj19H67C3depokDh5z2U=; b=TXu97G338fhY6/aUNdTDT0HiuQa
	mSGzZu0yfvXPg1Pzn4sicN7/ip06wC+bHeE25Uqjbcaou0djGezwQK6bNki8ylYQ
	X1ZisM6dGqPATh3itkW/sl9cZhnduPt5JZ5bZdAAge5gOKHHRbMedkKgeTbqiacS
	Co+2+TrD+Bp33K6DbABRxuRpg1KSj18LYGOKFhkBCgaVryFmwogaeyOEG8Lw3Hv4
	XZaqU8lck6b5V2P+q3Gt3mrg9INsDq4uiB901buZqlMXn92x4vlawDaWhP56IHLV
	QkRmpgCeuD4aI9hkLBosFvuJ5/T/gYu6L0ZobVSADRsaeEJvUFY5/RmvawQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2jryg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 12:49:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb7cf46141so492635a91.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 04:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798116567; x=1798721367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPeVEumH75HcMDBLUcgBPqgYj19H67C3depokDh5z2U=;
        b=Aq91AJe7As7HRC+5Xyt39Og2sBH9Y7B5a3kTMNYD4d22c1Sm3TyR7HHwVCLuyvqwsv
         V9xKezVptrygqpGGqRVSTpfuOxMFClrd7AsDRxMeLj0zHaz1D8NaDSN1l6BR44ROt9+U
         4xThhVHqGy3bmx7dcztGUk2Yvmfa4a4b8Da4MX9f8X1aac4ikyZj7uCBdcTr1L3i74Qo
         +A54kKvQ01Uu3tjjzKoqJsKKumMb9HNj7RiDfmcVE77FK46Q3oESXIJHOd2akIR+0GxQ
         FfwnPgRdpJQfrzVB0sge4lpsc+mwaxHwrBOgDqMGklId/nK8Aw76Ft0IeJsJIRu3FI3w
         wEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116567; x=1798721367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rPeVEumH75HcMDBLUcgBPqgYj19H67C3depokDh5z2U=;
        b=Z7AbPGfBdryMVrZvaKjK34uJ71ef58fBDM3QCVqNtJrSB8VvW0c7VpmuD9wZvOM/5h
         gzTZr0cAvtw+B/7kDAzYZ3GPSIrkaBWUpPjaHk6Dd6Zza9oPqEQxFKAWmSZ4j7qHXcQc
         rvG596TzGkM1QN+X+iTXxRbmjkWXxcetnQ4QhZZN5GFh+IrZQGXByMbx31fY0nIWEKFh
         3I25n22Y9C5pAmrmoKDFi/lZlihAsevyCokRG8KfnlMvFVRTIILLhXI+Gu08lN1/chC8
         hFrs+BSWmbIUAe33edtN7chdzuBogvlkLaoD3o3YJHyQ13NFXBe5qWqLCF1qeO76qR4P
         8I2A==
X-Forwarded-Encrypted: i=1; AL+hErGne+m73eSpmHnKPGcWyqyO1NMjgiF+Qd4Uh8w8IR+O2DAj8UKwRPLzqwz+NkC0vxrqqY2KYsxC4coC@vger.kernel.org
X-Gm-Message-State: AB4q+uGGdOwm6rdjZ7qJH7z3NK4D/j69Qz6PMgiswkiWF3uNOTvPd61S
	m3XFXMelvQnLytKBzx+x6nGrkibjmkypqmxHCoqhtkWDQmL40x22reFf3HueJbzrt9brxtYzyBK
	sWl8D4VruJopCfa+QJ8SWMUj/7mlH7PSy2Aw0Ucc7SQJJxSnzu5v6xd/4q2qYgiuH
X-Gm-Gg: AZFdTZezoI4OMyWPnq20fSnS98cQz0v0V4yOlHHaVcc1mU3+54PcnYNVJIEp0TbZOQ2
	ScGT7frxiJRNJKG0546jnBhhX7F7huGNmwJAlQ3tD5ugKUdFcDfcc0r+6/8K+dLxjmKrg5M03zl
	QXdiALa6kXTbB0UIezLGE4XmymOpBljcmMOS43xUzaLfflE61OmQl6hoF0JSBPMLPBE5djILDpA
	J+BPqlio5xFfqwys2wKl11EY5LoTlmtzfvpGfF2bqf4VQufnpVT/wa4NhOtv+Kr4B1l6YzHFRj3
	2OnLHB70ho2NMeP+RANBGeN2SzCSun7vdxplLwGYGbit78+tHGzUQNoPHjHqYA0oHTw/mgg7S1l
	e5XDh4ISfWDe9TzwpbHP/n2YtYwO5RJJRl/H5ieAmG6xDcefXQ9aXFta74LiVaMf1WOuIP0x2y1
	kWRScHzX6GfIMh
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3bbbb7dc6b1mr12848046a91.4.1798116566815;
        Thu, 24 Dec 2026 04:49:26 -0800 (PST)
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3bbbb7dc6b1mr12848007a91.4.1798116566304;
        Thu, 24 Dec 2026 04:49:26 -0800 (PST)
Received: from sdciot-sh07-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm23309194a91.1.2026.12.24.04.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:49:25 -0800 (PST)
From: Linghui Wu <linghui.wu@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, kernel@oss.qualcomm.com,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
Subject: Re: [PATCH v3] arm64: dts: qcom: shikra-iqs: add M.2 Wi-Fi and Bluetooth overlay
Date: Thu, 24 Dec 2026 20:49:12 +0800
Message-ID: <20261224124912.3504186-1-linghui.wu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6>
References: <3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfXx3L8GvG4p+wv
 DQRr3mgLI9Dp2L9FwtlrCygNSNRp3AFrGrGkQoNJMAZVd0/iqdf4T9MNmRfG2iyBXCa39vVqFVf
 3s2Imd003JQEfyaRmw9NBz1RiXUA0qHEdn92w2dy2gXiZTw1BpfdORfoGBSiykTvQbm8GW7Ny+Q
 LLQLgCnevUFYpGW2KPiJgnvp6TA/mrPAo+2ZE8wgr4m+aZO7SLBmFEojVMg45hv8SrEoeTlWYE9
 NvxyS44S6rftuMKy9aY9irSN7ygkg1kZ7ENvOexuISK/CmEdReVBoXWk7AHP71M++fQFtqUJmow
 b+p7Lp3iiSeT6+sdm/8QOf3r9ByeTWM4OtLvCKOFGJo5oIyccL9167Lv9Jet5RoBTnAjsweu1aV
 YTLiXWA+bOj6OMAqDjZXpU9jZLqXK/+wkI/ZMFn+l0/ZjdUmTdMcSfctq/1Q7GObAYehn7g3Ssa
 LtNQVovHF+tXUrpf5NQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX+lazd2OCuygj
 C+UfoHJcLCLzxDKCCDzxEB8ZFYYyphde6xaa/O+0omhTH/NLxDVFUIVxXSADP8xvdBcPvnz4oF8
 75GsvZkYVegFp+u43WBcYPLoCpBJhpQ=
X-Proofpoint-GUID: 8WRHQm4vbFRnWRwMbDXCjDxFhQEi5w0F
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2d14d7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=lEJJOZsyHmvDH_i9SH0A:9
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 8WRHQm4vbFRnWRwMbDXCjDxFhQEi5w0F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240050

Hi Dmitry,

Sorry, I answered these on the GitHub PR but not on the list.

On 10/22/2026 7:20 AM, Dmitry Baryshkov wrote:
> On Tue, Oct 20, 2026 at 10:09:25AM +0800, Linghui Wu wrote:
>> The M.2 variant uses the external module connected through the Key-E
>> connector instead of the onboard WCN3988 devices. Disable the onboard
>> Wi-Fi and Bluetooth nodes when the overlay is selected so the device tree
>> matches the hardware variant and does not probe the unavailable onboard
>> connectivity path.
>
> You already got a question on GitHub and ignored it there. Why are you
> disaling onboard WiFi/BT? What makes it unavailable?

The onboard WCN3988 and the M.2 Key-E module are mutually exclusive
hardware configurations of the Shikra IQS EVK. Enabling the M.2 slot
requires a board rework that removes the onboard WCN3988 module,
reroutes the BT UART to the M.2 connector and reroutes PCIe0 from the
QPS615 switch to the M.2 slot. After the rework the WCN3988 is no
longer on the board, so the overlay disables the nodes describing it.

>> The Wi-Fi PCIe path was tested on a Shikra IQS EVK with a QCC2072
>> module. The overlay was applied, the link trained at Gen2 x1 and the
>> endpoint enumerated. Bluetooth UART and HCI runtime validation is
>> pending.
>
> Please don't send unvalidated patches.

Understood. Bluetooth UART and HCI have since been validated with the
QCC2072 module, and the commit message was updated from v4.

>> +dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk-m2-wifi-bt.dtbo
>
> How does the Makefile handle eother dtbos?

Since v4 the overlay is built as a composite DTB together with
shikra-iqs-evk.dtb, following the existing pattern, so the build
checks that it applies to the base DT.

>> +&{/wcn3988-pmu} {
>
> Add a label to the PMU and update it by label rather than by the path.

Done in v4.

>> +&uart8 {
>> +	bluetooth {
>> +		status = "disabled";
>> +	};
>
> How does the UART switch from the onboard WiFi/BT card to the M.2 slot?
> Is ther an automatic switch?

No, there is no automatic switch. The BT UART is routed through 0-ohm
resistor options, and the M.2 rework changes them so the UART goes to
the M.2 connector instead of the onboard module.

Regarding the TC9563 reg override that was also asked about on GitHub
(present in v1, v2 and v4): the inherited TC9563 node kept its PCI reg
and its "pci1179,0623" compatible. status = "disabled" prevents the
pwrctrl device from probing, but the PCI core still associated that
stale OF node with the QCC2072 endpoint enumerated at the same address,
so ath12k failed to bind with -ENODEV. Moving the disabled node to an
unused address avoided this. From v5 the series is based on linux-next,
which has no TC9563 node, so the override has been dropped.

Thanks,
Linghui
