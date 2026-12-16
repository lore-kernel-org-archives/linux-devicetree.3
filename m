Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403281;
	b=3d09q1NZMi1sDliJPULnmUkSsFhd3mHgu/uJjgkHjiTI/B1cCfDP2oTBgE1hcyhsO36e
	 eFpSvVNlTPXLFYl8q9lZhuBQoKwtG+jBuMCZHNTcKjk3ehC/j1r0Xxji8QtaWhjEGFKV7
	 QSc9I4F7pPyfjtMOolQct1PhYy/edFlBYXPvakufP1dAXTp2gdb+Rve1O3i9X1/a3vJM/
	 MXk1EfkEMyTWcB8mAjmQ69ZLZY8IgN2f/qDl0Pc4GFqr6YG6a3pPOb6mRfc3pWd3eoQQt
	 ZOmql16CA0Y2XKjrPAlmh8PEcuhgbhBZPfkRs6B8KDjzXTL22XfF9vC+E85HPvYyzsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403281;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5VNDyWHyDcH6qHoPzqW+QuAZKQinGz0sif9KLjotkb0=;
	b=e8gdllaQ/8tb/At4+y0joWqfwTCPhPLCKpoTVXkkV9YQJHVt9rBdh6/YoNF4yQYTuFVJ
	 zWV9SOqi1KuCpPzUE74aSJBFjmpx7UOTEh812UxS8/WSbHRXN2xJKnM/dCw+9uXTwn1pa
	 XPBuFjYnkJ2g5MhQICRpTH0fFbdLoTf7d7LbrXKgol2HtFGHWQXL6DzlYDazIMUW01gk5
	 T754SCHc/J5OVcP7/34f/K4DxvfGmrErzac4K2wOc4P91D8nsKgZZi2oO37wqMtHvk+zV
	 Cs40TiGsdvqgekb/cWE2tbfXMqz0LEVto3xdn7GywyizCG8ieFqO4DK4nJCMVP5zIPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PTTbh7sd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/sF/J51";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62599606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62599606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PTTbh7sd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/sF/J51
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bAKu2025979
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:41:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5VNDyWHyDcH6qHoPzqW+QuAZKQinGz0sif9KLjotkb0=; b=PTTbh7sdBgu3AD3Q
	9MDhD++NllEQnxt7D5C+3Ym6EkdaTGZ3YdtBIVE64AWZPY+4RC3gCCJQTtiUxSUn
	M2vfJRXGS4glwEynzuYX18zY68kmL/7uRE/JSbsIi/QQj4aisUQA+308pH5mZq+2
	va6LROoAbZeCI81QnBlNdr8M2COjy6ngkWU36VeY72zkmMgsQ9/j+PUZ6waNY6jW
	g/U7u+L7g1bPkhS204N1J3+/tU4zv5K+uSW5gvKn+TdYpyikmWtK8bWwiD5jnKjL
	0BlfqK31b/uUEUiHbVvVP3I2TYm/UCZBL/t2zHHN5PXdRes6Lct26/535TVxxUvk
	Y4BRxA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4ayua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:41:20 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1323248b3a.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797403280; x=1798008080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VNDyWHyDcH6qHoPzqW+QuAZKQinGz0sif9KLjotkb0=;
        b=E/sF/J51y2kwnd8NVGu0SwNEMZtuLFCqIdS2w7ZO6pfsUdp0zzTHP+3vEf4arVxREW
         pCb5stzOV5livuPsIu/NrpxePGu8zpPKR83iSrFiwL7NV/pKfYFmWN6D1A+ytPguTvS/
         IlKb2ihpl4dTbHrtE66f84WGnU4BEmIE9XwhHrGSfgHqq1ArEiImzCah6PC3zRiog+5y
         BL0EoNSN//D9MLD4qq/jI45UcjKQDWQ3I1lvbKb5bj/LUe4slTqeM1JBH2DThFRLwmow
         qxE48n3bcknFzaFU++ZcusK1DzJ2BtMEJ3zeDXtunE1RQR3Ob8zaiqhEA2HJxZNvpD7L
         B+mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403280; x=1798008080;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5VNDyWHyDcH6qHoPzqW+QuAZKQinGz0sif9KLjotkb0=;
        b=JV2C4m+e9QDgFz83a1UdjTAAQE34eQocw8VGPp5Wp4f6yo5qaFuSt3L/RoDExLnoO1
         +3Xn+YHw5Ozhe4sm3lBJI/5QFMVaz2nV5UuLJzmK8VaXe9T3VxTDtDeGCcVm+bG9aCAF
         JOU3tAucXiod0i3pQjRqs+gfrTmGKnmx2jtbbWLvwbM1jgwo1zzwM8aIAzLKsDLVpFKB
         nZhko2x9km4VNZhDKGJ4mI1R9Kj4PlseClIL6GsOatMdMEILNS+z6PJ/KZFD5jms26mq
         kdwtTv8sdPjjjOs35UEed/0KCUg/BRi64emgxwDKFv6HDieY8jqIKG+eXglZCNR7gtvW
         7ShA==
X-Gm-Message-State: AB4q+uHuqt+uk3VoNLvWXd4SN/6xumP7Tfz8WOZYv4X5qbHoIArIZ5I1
	Hz56yg2nvbhhaggKszBBPUClVVCvV7CxCpeYH6pcUJmwgsOc4eZU9hkXicGgbQFb4UQS9ndjEcs
	j7XsKTRuchGkD1YRDStkUjdt+CGBo1RzGRblp6RljAQyTaP+r/yFhmCjlvnX8CSkL
X-Gm-Gg: AZFdTZePjuG9IcYw2/ATqR40sccQrhPKrWcefm4Qkd6It1++LlHn2intQgyzqjamYOg
	SR5mK6Ujl+1SAPlc5KSAVat183aMHbs2Wb+osH60aODsliyc4asTz6gtEftiRvEiUQSWHa2p+Hb
	VlE2I3mhTbgQY0e8iLFkYwslXxaWVmhGFXIRjHJvBkzEdi5u3QLayCX7UEUQzS6jvUHBrLYebND
	dF+Y/rPuaIhOYXIyxfKAvI7ETsMeEjn5RGHMzlAy1G7BB6xyJ2ppYcCNdFBEwbCXHcFtEjfdwsu
	lwSCc4HS1XVyn6tBRtTWZJOKbf4RbQsDZGTkByMZoZMGTDGBQbB62VKWbqevM+o6m0V1SlGOSY+
	itcwB6vtzETLUY3Ho4VZ6tb+4IbxtjuzedpGJH2PR6HLXRrcSx+q1dNk/Xt4dFhTq+0qL/3zg0T
	uzllyPCQT50f7kXYJUjAizQReSXsKXRSc3D3iSNRq4JG5hnk6uaheUYkNHHDo09eSqz/ua2/ufX
	UnBcJ4WeRy7VCM=
X-Received: by 2002:a05:6a00:2e2a:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8f08c734d8amr1256749b3a.33.1797403279878;
        Tue, 15 Dec 2026 22:41:19 -0800 (PST)
X-Received: by 2002:a05:6a00:2e2a:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8f08c734d8amr1256728b3a.33.1797403279317;
        Tue, 15 Dec 2026 22:41:19 -0800 (PST)
Received: from [10.149.108.218] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2ff0sm4093438b3a.30.2026.12.15.22.41.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:41:19 -0800 (PST)
Message-ID: <53e4c7e1-1633-441f-8140-6bc8fd5c261f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:11:15 +0530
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: glymur: Add EUD node and route USB
 connector through it
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
 <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
 <sashiko-outbox-270665@kernel.org>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-270665@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX9CJvjxYAxAkx
 uXvpFcvnSWMUBMfpGUY4eOZVRJAw6Q7RZ+70fkuV+AaLvKDUrobQioHA4qxiid3gUDFwaoqGuuV
 ucatd//cYnlbXIc4mGISz64zwcn/OEE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX0sBETjQvZAHM
 ypmz+5ziyVWAlDcJ/k8o5jNNB9mTZpiZqd4MGRNuOwkDWCb+T7vvQZFUUdemtxiYNXc1ZWnjLOD
 cKFDLIVrAc94ajp7ogFyPAHJxuWvDHJJXP9h2WUYzmgfvp8B2Ftc4EZJETrHrEK6IM+Ok7y8Zyw
 fzsLVGi62iO7kHkPzsDYR4FBsFWmxkZGPSSz3n1KDx+E+x4BMB65RGOiVG0VQPBXSwWxG3Er68O
 lNOAgjc9v88s9OjIRgdf0BUIovWvqOsXkuCkHyFeCsB8XfoEM5/yPoakAjLquxyQZYGFY2fBiV/
 a/E20q8v/wEiOQ6D5oLIF9MnOAz+PVZHPSNtmmAgdkozwtcaBNQl5kS2zo7j2hkPvwuBlnDQs63
 ZNHRsrwFtXP/rmSDySLlkgdhk4mdYObfeUO8wpmjRbNC5apTkswew+0XGwl9342Iqvo9OQREEOE
 Doouk8C2RY0ZF/M1Lpw==
X-Proofpoint-ORIG-GUID: UNUrdx33sFZ-PjDUhb-Zc5eH57BGRbNq
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b223290 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=E7hjoiygw2cdOyZIwpYA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: UNUrdx33sFZ-PjDUhb-Zc5eH57BGRbNq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160026

On 12/15/2026 6:57 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] arm64: dts: qcom: routing connector@0 via EUD breaks UCSI
>    without qcom_eud
> - [Medium] arm64: dts: qcom: eud@fd0000 lacks status disabled, failing
>    probe on QCBs
> --
> 
> commit 247ad1cb2eb3e5e80300950097ed3d9287a96839
> Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> 
> arm64: dts: qcom: glymur: Add EUD node and route USB connector through it
> 
> This commit adds the Embedded USB Debugger (EUD) node to glymur.dtsi and
> re-routes the primary USB-C connector high-speed endpoint through it on
> Glymur and Mahua boards.
> 
> [ ... ]
> 
>> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> index 2e347c7e8f432..23a4372e56fd5 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
>> @@ -2550,6 +2550,41 @@ mdss_dp3_phy: phy@faac00 {
>>   			status = "disabled";
>>   		};
>>   
>> +		eud: eud@fd0000 {
>> +			compatible = "qcom,glymur-eud", "qcom,eud";
>> +			reg = <0x0 0x00fd0000 0x0 0x2000>,
>> +			      <0x0 0x00fd2000 0x0 0x1000>;
>> +			interrupts-extended = <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
> 
> [Severity: Medium]
> Should eud@fd0000 default to status = "disabled" in glymur.dtsi and be
> enabled per board alongside usb_0?
> 
> Boards such as glymur-qcb and mahua-qcb inherit glymur.dtsi without
> enabling usb_0 or connecting eud_con.  When eud_probe() runs there,
> eud_init_path() calls of_graph_get_remote_node() on port@0, which returns
> NULL because usb_0 is disabled, failing probe with -ENODEV.
> 
> [ ... ]
> 
>> +			eud0: eud-path@0 {
>> +				reg = <0>;
>> +				usb-role-switch;
>> +
>> +				ports {
>> +					#address-cells = <1>;
>> +					#size-cells = <0>;
>> +
>> +					port@0 {
>> +						reg = <0>;
>> +
>> +						eud_usb: endpoint {
>> +							remote-endpoint = <&usb_0_dwc3_hs>;
>> +						};
>> +					};
>> +
>> +					port@1 {
>> +						reg = <1>;
>> +
>> +						eud_con: endpoint {
>> +						};
>> +					};
>> +				};
>> +			};
>> +		};
> 
> [Severity: High]
> Does routing connector@0 through eud_con break all USB Type-C ports on
> systems where CONFIG_USB_QCOM_EUD is disabled or not loaded in time?
> 
> All modified board DTS files move pmic_glink_hs_in from usb_0_dwc3_hs to
> eud_con, and eud-path@0 declares usb-role-switch.  During UCSI bringup,
> ucsi_register_port() calls fwnode_usb_role_switch_get(), which matches
> usb-role-switch on eud0 and returns -EPROBE_DEFER until qcom_eud binds.
> 
> If qcom_eud is disabled, or built as a module (as in arm64 defconfig) and
> not loaded within 10 seconds, ucsi_init_work() stops retrying and aborts
> UCSI initialization for the entire board, leaving connector@1 and
> connector@2 uninitialized as well.
> 
> CONFIG_USB_QCOM_EUD is an optional debugger driver not selected or implied
> by UCSI_PMIC_GLINK or USB_DWC3_QCOM.  This adds an undisclosed runtime
> dependency and breaks DTB backwards compatibility with kernels lacking
> per-path role switch support in qcom_eud.
> 

Thanks. The dependency on qcom_eud is intentional and the same as for
Kodiak: the connector gets its role switch from the EUD path, and
CONFIG_USB_QCOM_EUD is built as a module in the arm64 defconfig, so it
is loaded by udev well within the UCSI retry window. I have added a note
about it to the commit message.

The EUD node is now disabled by default and only enabled on boards that
route their connector through it, so the QCBs are not affected.

Thanks,
Gopikrishna
