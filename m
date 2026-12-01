Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132021;
	b=hSKZAf+9y8fEoiGMya1Uw7u13WzWIoX9z2qlWY6Wg/wt5MZ9RJ11wUjAVrr860wYxIQ5
	 ieF5jR0atq2w/XkPyJfNco8idQd+ZS2ApwuHS/PGmFjaJRREDTYy4BlLz1p6VWROvQnnX
	 Zby6kdnkzNsEJCNvtDl9rF1/m19H6Tjr1ABm1XmORn12X9jidBnQwqb1zxPvQUsNR+yEV
	 22Gmt6Fdb92rBOFTMrliYhdRctE6ROMoB5HvjXLKca+vEFJ/aI52Q3zAgPRLwtCMamF6B
	 8p/ZdrfLJm+60I0FStc0RhR+d+uTnZX/gmZBkTof/VJwPnH1m86sLM4m/E8oJItR9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132021;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=;
	b=r313UO6DHwN5BhDGiKn1GRhB1dEGa8iAikYesXIMdQ5q+Mifu0QUDXKxFewhbSMpUxxj
	 7wQXrhNKCJkOAxonOUIz/dV3ie8LceHNN70S5tzoLwMvahaPAxHAM807+FVe0x68dhgFq
	 t6pnzRyPOZOxNvQT0MYxfSTeXkP/8x0xZSwmYENgXlPM9SidZtShTbpruiXh661EQyoem
	 9edyikHQVsFDEb7cHKxcEleIANZNzTmK9T7Ge7PV4Y9YaMem0YQiMej0pOxmIUqh3+qYN
	 KJcA9raeeWeo/Yud14Ta4ez8h0hX2XVfUL4YXUBksWIEB24OCGEQF9MuofgcahW0noQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WWIUtoRg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iJO/71NN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAC1606A325
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDAC1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WWIUtoRg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJO/71NN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1MPZ2654697
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 13:33:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=; b=WWIUtoRgYCWwZbpY
	tB3DcONv0fQr6DkmVKVXnknb69THqm6aA3OMsSYHYUUYAWMljMMY04sYXIX/Umr8
	HbbRYwA9n4emqBZHHr8RWkXFLQmuNs/0c4U4wy5yecoEp/NSTmRY9PfdYjhWpLvB
	Dpv00vQwxZ3Vi9+pTOKaa8LiQrpROnKF18658Z5iO2ysYl7H/mY4q06zPy3Zn9m+
	86c5C2DkpnEcjmS7kRRluWQ0VsiDbfOT4uZWwZ7q5XypvGNfFjB+RYgJ3daLFKjf
	ELvU6IjmhJYsifi0EPezGg3MVoIdFmX3Pm0KIfeWjOdTNcXZFfhQDGZsYgIQUQXq
	TWC5YA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62hxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:33:40 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso430698137.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796132019; x=1796736819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=;
        b=iJO/71NN651lKydDOSOnwTdsBLpg/pX2Z+4M0ZpsF+0SfpBMmpSZTjOwe0teeInVBd
         TX/03p9VunZ85jhMFuP+n6L71bMXOnFgXoa39DO3AB5uqaXPh88oT+GTw0HamlOsIl9E
         K6uDaF8H14+B+HRzibAg00vrqnqgj0nEnxvGuQ7NYShFQ7UBXN16Nn4wTHaS+YBhntXl
         Ac5DvM7Y8IzhBDA/l73l5rq+FI0Dsdi7N/NCiRzMkjAcFUNeub3e7oC/jTHjfo9b9/Xr
         dZXLwt2cy1OUGXnBCBRhC25W/IE0xTJm2cuGI1+w2gWnf4VELuWrV0I+nUhR2y7mrfT4
         XZaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132019; x=1796736819;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0Ymq6QpbDrfB7iWlWtPncPKBJZtuwltLwsxVn/7OSM=;
        b=xknsI5ALXOcQHl1eS+LrDZ5ehZ7Pg95FDkJuJOsk/LnI6SNha4FzfC/vO7pEQehyiW
         GgH62Y4SiNj6qItJTOdCdiExqTdMBUlci7tZzsHJRA+dzcLxY9YYWaejmpZSebTGmMys
         XKwwvDcNMqZjaE9xo3bXIdZDEzSeMBLaXUz+Xfl7G4lreIENyULb0u26RDtadVvgHlQ2
         W1azOesSw/3n76VyeyOXD8MNSmeDuBBuMwgMpOcqls1YJaTjlcxTQZiA9eZ4h5HllrRk
         mgL5yniQQaqOXFXeLGjGh/ir7w9ebFExegRNcBuxeLLxxyEQNE87VplhqnuteLSpfrka
         oY+Q==
X-Forwarded-Encrypted: i=1; AL+hErHS4a+Tsyme6sLNJR4pVrzoNzwHsVTNSC4MAunO86jdVLq5d0He67I/7felrxyDx9LcgH7z0nAn6xXl@vger.kernel.org
X-Gm-Message-State: APuU4Z9RvU1OH3YalmF/P6THLTuJKAicQS8N/b+S9WvHm2J1gwsFCEom
	qoi0b4Zp5CVsyo+JO6UlNPuQTuwivJgCambCzJR8Y/XnDcYaMjGka1uDl8qB2RZng7I1owSrpAQ
	+stxa2mAwr8GIcu3VfdZsNnuait1tVYrwRx0FfINoDL+dbD5vZKhqVPAoOLpjho4v
X-Gm-Gg: AZFdTZcVhtkd7b9anLiXZHwDxJP0FE+Llc5z8Z6tWN0VutITFC7JH/HZbLlIIUVSuQt
	PFLoem2D9HniccCtCGYnFfTjl+SJohYZX1lSN86V+L41c2HArDY9G64qfkKItHvf9c0cXXOYUkX
	YgAy0Kl/mqvO6JeimuYFP9W+WoMzd9khPVACAgOkGcX1+ZiQFEmBIkeWPWMTMCkpyGcAcBlFpi6
	Lsj9F+EjTApCEwBwG+ScaLflPht5LD16kHX1abeKEvyl9qdUW0EkJuw5posCOp/0rh9aHBIR+/R
	icCS3yZY+quGi3yEfK31MF3AhK1H3r7yUF21G8fNLcuiWcxGrkNcD5dDHLJbX3RIBjfmbsXDzXX
	KKXI4B++Bm/tdwxlal9DH3RYJSj601u/iko3Bw5AgXAruUtQlCwR5KPHNyGVIrz6IhFKwMw==
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26755131e0c.5.1796132019150;
        Tue, 01 Dec 2026 05:33:39 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26755072e0c.5.1796132018619;
        Tue, 01 Dec 2026 05:33:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1285517766b.75.2026.12.01.05.33.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:33:37 -0800 (PST)
Message-ID: <de6d5c02-7bfe-4e87-8ab6-5354272e4148@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:33:35 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: eliza-evk: Add DSI2HDMI bridge and HDMI
 output
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
References: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201081953.140894-2-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX2Bp9ShXhaJBA
 xh+XGF8hqRc/tr/dyZrLGJb7gDG892mXZwkvKOg2LC+O59XZ9ggJsbdYNpQK7rCbZH8xDpJGklD
 D3x8FRxSn1bi1r6gf/gkKIN71fpmJ/0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXza4xBgizS5q5
 o/0AesYzCnNeNEojDtMbNUEzcFJzUBivDgMKt+vAunajqnNpFJdyp6bZHspLinQkCMvOj39utiU
 LXSUuSdWs5pE5W8h/bxzOIdBryrPt05ErAnKTFKCMOOWHqKNfSrtlAgfbuQKRSC0wONEK9vyOA0
 mJOObkfie14gbdatLLaWBLSfpngcfK1rx5yon7rYwtO0Mi2dOWQF7MQH3lXcFpwu5TPBnFhQiur
 DYH8tOxdD23YFsmujLOqWblJ1ATu/hIXGT51CPUGxAD3KYFHftcjJI+QMI3RUJvuom1W8oFHzVZ
 ydUf5Y6mNtLBqK1ndl7/eEtXlAkQRrmwPOAPKe/eiHHKy/3tIFyt+vXJ9Ovb4mkJtCKimq1hq45
 yts8OirlMmhKkdAC+4hhI4HvLn71K7OkyKwvUlzcTEQCgCAkqXRXYeTTzdtiNqytZYKpy5wHQ85
 w5WfyGskBT69dKPNDCw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0eccb4 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=SeqAWCqKOSoz4xF_05oA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: RAp-JCOEHzghAWQs97B1hrocPnlXerJT
X-Proofpoint-GUID: RAp-JCOEHzghAWQs97B1hrocPnlXerJT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 9:19 AM, Krzysztof Kozlowski wrote:
> Add the DSI2HDMI bridge and HDMI output for Eliza EVK board. Note that
> DSI2HDMI is an hat, which could be missing in some setups, and it also
> requires matching TZ firmware (meta) configuring the GENIQUP8 to I2C
> mode.

Should this be a mezzanine dtbo?

> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> ---

[...]


> +	hdmi-0-connector {

Is there more than one?

[...]

> +&mdss_dsi0_phy {
> +	vdds-supply = <&vreg_l2b>;
> +
> +	status = "okay";
> +};
> +
> +
>  &lpass_vamacro {

Stray \n


>  	pinctrl-0 = <&dmic01_default>, <&dmic23_default>,
>  		    <&dmic45_default>, <&dmic67_default>;
> @@ -323,6 +409,21 @@ right_spkr: speaker@0,1 {
>  };
>  
>  &tlmm {
> +	lt9611_default: lt9611-state {
> +		irq-pins {
> +			pins = "gpio13";
> +			function = "gpio";
> +			bias-disable;
> +		};
> +
> +		rst-pins {
> +			pins = "gpio16";
> +			function = "gpio";
> +
> +			output-high;

Stray \n above, but I'd rather you drop output-high since it's probably
unnecessary anyway


> +		};
> +	};
> +
>  	sd_cd: sd-cd-state {
>  		pins = "gpio58";
>  		function = "gpio";
> @@ -342,6 +443,32 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
>  		drive-strength = <16>;
>  		bias-disable;
>  	};
> +
> +	usb_dp_sw_active: usb-dp-sw-active-state {
> +		pins = "gpio177", "gpio178";
> +		function = "gpio";
> +		drive-strength = <8>;
> +		bias-disable;
> +		output-high;

And likewise this this and the below hardcoded outputs

Konrad

> +	};
> +
> +	usb_dp_sw_sleep: usb-dp-sw-sleep-state {
> +		usb-dp-sw-en-pins {
> +			pins = "gpio177";
> +			function = "gpio";
> +			drive-strength = <8>;
> +			bias-disable;
> +			output-high;
> +		};
> +
> +		usb-dp-sw-sel-pins {
> +			pins = "gpio178";
> +			function = "gpio";
> +			drive-strength = <8>;
> +			bias-disable;
> +			output-low;
> +		};
> +	};
>  };
>  
>  &pcie1 {
