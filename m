Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784633;
	b=xnCJIf2tjIcyO/UTdg6Lhyc1+VRqXihol7TGRS/AyZqNQPcKR1R0WXUJERrj1bvBflFj
	 kEGkJ3p2Wi//TqNSdQfrOXhxFNbogPb1NSyOR33oJHa7VjE4iioHt//O1J7PgY7B+xvZc
	 Q9+Jg8duTc4LaVfvFMXdbnHQlfVznx1yGhJyvHwg2eET6ssv2ZOCPTe+s6REJyhPBHxLh
	 N7kXQ9C01zDXMeUOvEn0s+X9KTBNG/0iJ9J+Ogrf0sgW4cbQYi8BUcb/pzK3kHJabA9io
	 xpSjQw9vnUEvafVqxhZKPr25CDOmw7QWj6xOoLI3ELpNzGr3OxBYaD6pIF0NgNumluQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VDtR7vIBAQxDA0jP86YRIzEbrhEDHBc+g5zd3F95ODo=;
	b=nRtWJYfx9vtlLKmBvvcNspaKl+QuhS/QSXc9msB8QVJSLLWPSR/DnMi0sCgwTdb5I/X1
	 cwKCqnC3cuhmttiyJqHs/2mom799Ezk3SMflV82f5T4DcwzBJM0rmldVghRiPl410BGbj
	 ku14j+25Kl+ri4a2j2r21rLO7kth1KP7Y6KrQw6G0Fnw6l3ybmag6IMNHq2Ra2UmxvTHj
	 vHMnozHzswyY2V92QvujCO0kAotekTPzrkK85dksKh2wBq19c/no+wzytPK4SZImNcb48
	 +NK02Gmc/JizJL0wtosnhHdDlUtHwMVr2yKFbBkjdo1MmpH4w6x58bTgmg4wtvz46oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IGqCOyBb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6awcg68;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1AC606A333
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 02:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1AC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IGqCOyBb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z6awcg68
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90EaYj2291756
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 02:50:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VDtR7vIBAQxDA0jP86YRIzEbrhEDHBc+g5zd3F95ODo=; b=IGqCOyBb7RhyHePu
	NaG1k39dmBfOQxAgATmevRR8iJOsvv4YvdQbqChin21Vw5FC+YZqJj1Z9mSQjBHK
	/OAUl9lBtk5+E+AB/JxFFyggT5j/I0BCpD7ldcpPGT1n5ihQhFvobgC/92fQWNkG
	Opc1JWgG9wteMkKgxE4ctgufo89Y4ehiLgX7yriwVr323KUsP5+BzBvnLsdaeHn1
	UvaDIFBfBlvA3dswsHK3OXJMUbdfafEJ8j44Rqwr/1MHGISGUwX6+QW1fGz7mBi8
	U8Xx5GSWD352Khe55gHXcE4losj3buo6LIJeZYHVf9+GMJovQBg94dD9XQiFhMQk
	GxD91g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a8f5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 02:50:31 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f81059so735975c88.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 18:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796784630; x=1797389430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDtR7vIBAQxDA0jP86YRIzEbrhEDHBc+g5zd3F95ODo=;
        b=Z6awcg68V5TLFBdm/NbJEj+kn3y0ErzyDwOVy3wXGy5v244KDhqs2nCZzQKIfzKuBh
         j7g/4fBwBXdoR6B7UDyipXlF0dB+r41dY5z8P0RpetxCQMVJVZCDSnKouY2V7FTjyIun
         xyViZAnP3nX7dzP1GszWb8Z33gvQsYRhtdEHWHF9E8ENExAk/tqNbEPOJ6OVmz0gJ54A
         cxOOUbeSha/QVX3hNt38FmeVCNaCuo+mxqhnxT0A/Sw19rYylCKrgm/TJXEnkOT9vtmX
         8yjLLB+G7c15smBu8cr4TUtFgbCtwYyn20Z46IG9fdC4c2MJtVupfV5d3U4JxsyT/nPn
         73LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784630; x=1797389430;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDtR7vIBAQxDA0jP86YRIzEbrhEDHBc+g5zd3F95ODo=;
        b=cSk7ubQFQJCb77S/zs1pL+Q4YLXOZt8155ZIF8ITcp7jxNbW8HiqmHO32HBkeenCwy
         OzKmDcAYDAnfizhJgslAjx0yZoRQywIfd3miSizW4SEGRRoUx49JbdrbEOWVtouNsKux
         W3qyZsfCmtojJwFDG2bUHiLcrsjhJgipndHqJ+B0YJzayvAO5JXlEkSj3+ZRzuvGitzR
         yFyUPQscblmxC2KTJyKDOWkjScL8tsid8gDGABNvWBvAeRZKXas/77S51LrVKrdnm+l5
         ZHWiP7baNFSIj1OVYmcaDB+Ki3SvEFO9OXSHVHR8aj94mEEqdLxoAinWdqCpYkXnyQBp
         gBtQ==
X-Forwarded-Encrypted: i=1; AL+hErF0EedvDELAHqXcbXTAfF43G8tjP6ylR/p/vGoxIzZUFS2umW+WmuO4K5O8AS4gDVDN6wo3Z+U26GaM@vger.kernel.org
X-Gm-Message-State: APuU4Z86fmmxvVnpx73/dEl4oqoOzhN6HlekuFTVAZqCGI5r5OzhYgIS
	54kVGA51+oxU9z37FRM4CUwvwyi5sEw/P/rlwa0Q0kkz9lLETSrlc087Z2t+/CuwyiDYkJnOSSV
	03XO0RgI0T/7yRdbtA27olgTFwsoZTevbsxcVyj9D5+GSiArqLjXUwGkXnDKe35D/
X-Gm-Gg: AZFdTZfU4xDFaI17ftrovm2d3lylztGCE2f3oU4Re+XYIau7OuhwgJAUjpe+UQ/5zCD
	HUAuU84oVnQ6x/xxzBHKkYvKnnXm5neFC8UUT3nM3fDpdBGZc73SHNttVXVb9yau4iBq1A6hJic
	WwNYsVIhp0lTQemObu56RXuEdYlIm4qNEBKN4pvxTq2QV6eM3Js3Q/pz/Jp0/pgu1bgiqwwqzcM
	AJ5t0SBHQZ/4nu2QGu4llTDG2f6BsaGqugHLwi1FiIICy1X8zmNlSItGqC0BOPwcAaQDZ815rjG
	1oeEP7MOkQmIE1+jB6DlseZ/QJk67ej/A0S7QoOcnDaKsSCv1pfncVob+55CBxdo+Nm2JvgQbKw
	Z9rxsyP9gmD64ljebn91ZeBbGTym5D6fF1tvOyieCkdxzT1em2yKX7JOooJ0vw1hsKc+SSPEoxZ
	k=
X-Received: by 2002:a05:701b:4188:20b0:185:fd0c:4585 with SMTP id a92af1059eb24-1b5fe883318mr962673c88.33.1796784630184;
        Tue, 08 Dec 2026 18:50:30 -0800 (PST)
X-Received: by 2002:a05:701b:4188:20b0:185:fd0c:4585 with SMTP id a92af1059eb24-1b5fe883318mr962649c88.33.1796784629617;
        Tue, 08 Dec 2026 18:50:29 -0800 (PST)
Received: from [192.168.1.57] ([76.86.21.108])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe4b3f9csm3096035c88.0.2026.12.08.18.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 18:50:29 -0800 (PST)
Message-ID: <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:50:27 -0800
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: robertijtsma@gmail.com, Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18c1f7 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=0jxUCcn++d1AQalQnBt6jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=3gc-YcnScGgI72BVak4A:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: w74KZQOQ9i4yBTxm-KEQ_tpa6Ptfv55t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNyBTYWx0ZWRfXx9e97tzjtNrw
 csD0DrYWlqFi+NUtQ1aGoVzD6H9ZVp6fUTO+gspiQyTrXpB1wqGB0yxLrx5vjKycgd6P2Q9pnVm
 GBhgCWl9ZW6Pz07ypTizcxsSwRo3L5/rJJqg7BQqc7vDpYN4Ov/rq2+2vjQMWV5M6oU18d/7z/E
 1Nu2K+8HKYB9/9ykXQxeviq84oTWKAPT/qyiUxSDOdjMVXIjYtrMWaqLl0R2oyFtxaHQj9oqlx4
 +/C0SGRoMaZtMGB2czhxuExRGeoxUbTBtBQ/GqpM4jntdQtEjy9sfDX1Huwcm5zSQq6nvP8T2xX
 1UnkRCRk2jIgxRUpq/+bt+ZfjP9eQfPk02LtoQZjKyt/tY0vlGknSZ4HZWnLFq5/s2VDqaVW1Mj
 oq8K4eMjx3k+vhYq4xYU5j4mm52FWPnlqL3Nm2fBF0N+d6bVuGSgnDBPWuFvo+zsy91DQFLp+R9
 0GtV2jE1x+59D983ucg==
X-Proofpoint-GUID: w74KZQOQ9i4yBTxm-KEQ_tpa6Ptfv55t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNyBTYWx0ZWRfXwNYuj96pFluD
 OI6pYWBDVoQVSIzUYRxqVxVZDCJ6FnxgCZVMTjPgRHzDQcQdMIi1eLhQIi+0puFHmrLLWputXnq
 7xZKnH0jvS9fRfxqbMw0E9dFzrHhWf0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090007



On 12/7/2026 5:18 AM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the first two Camera Control Interface (CCI0 and CCI1) I2C
> controllers and their TLMM pin states to sc8180x.dtsi, left disabled by
> default for boards to enable. CCI2 and CCI3 are omitted until their
> register and interrupt assignments can be verified on hardware.
> 
> Verified on a Microsoft Surface Pro X SQ2 (SC8180X), where CCI0 bus 0
> and bus 1 connect the rear OV13858, front IR OV7251, and front RGB
> OV5693 camera sensors.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>   arch/arm64/boot/dts/qcom/sc8180x.dtsi | 140 ++++++++++++++++++++++++++++++++++
>   1 file changed, 140 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> index a85e3211958d..56011c3429d6 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
> @@ -2417,6 +2417,70 @@ tlmm: pinctrl@3100000 {
>   			#interrupt-cells = <2>;
>   			gpio-ranges = <&tlmm 0 0 191>;
>   			wakeup-parent = <&pdc>;
> +
> +			cci0_0_default: cci0-0-default-state {
> +				/* SDA, SCL */
> +				pins = "gpio17", "gpio18";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cci0_0_sleep: cci0-0-sleep-state {
> +				/* SDA, SCL */
> +				pins = "gpio17", "gpio18";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-down;
> +			};
> +
> +			cci0_1_default: cci0-1-default-state {
> +				/* SDA, SCL */
> +				pins = "gpio19", "gpio20";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cci0_1_sleep: cci0-1-sleep-state {
> +				/* SDA, SCL */
> +				pins = "gpio19", "gpio20";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-down;
> +			};
> +
> +			cci1_0_default: cci1-0-default-state {
> +				/* SDA, SCL */
> +				pins = "gpio31", "gpio32";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cci1_0_sleep: cci1-0-sleep-state {
> +				/* SDA, SCL */
> +				pins = "gpio31", "gpio32";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-down;
> +			};
> +
> +			cci1_1_default: cci1-1-default-state {
> +				/* SDA, SCL */
> +				pins = "gpio33", "gpio34";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-disable;
> +			};
> +
> +			cci1_1_sleep: cci1-1-sleep-state {
> +				/* SDA, SCL */
> +				pins = "gpio33", "gpio34";
> +				function = "cci_i2c";
> +				drive-strength = <2>;
> +				bias-pull-down;
> +			};
>   		};
>   
>   		remoteproc_mpss: remoteproc@4080000 {
> @@ -2957,6 +3021,82 @@ videocc: clock-controller@ab00000 {
>   			#power-domain-cells = <1>;
>   		};
>   
> +		cci0: cci@ac4a000 {
> +			compatible = "qcom,sc8180x-cci", "qcom,msm8996-cci";
> +			reg = <0 0x0ac4a000 0 0x1000>;
> +
> +			interrupts = <GIC_SPI 460 IRQ_TYPE_EDGE_RISING>;
> +			power-domains = <&camcc TITAN_TOP_GDSC>;
> +
> +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
Does CCI require CAMNOC AXI clock on this target for any specific reason?
> +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
> +				 <&camcc CAM_CC_CCI_0_CLK>;
> +			clock-names = "camnoc_axi",
> +				      "cpas_ahb",
> +				      "cci";
> +
> +			pinctrl-0 = <&cci0_0_default &cci0_1_default>;
> +			pinctrl-1 = <&cci0_0_sleep &cci0_1_sleep>;
> +			pinctrl-names = "default", "sleep";
> +
> +			#address-cells = <1>;
> +			#size-cells = <0>;
> +
> +			status = "disabled";
> +
> +			cci0_i2c0: i2c-bus@0 {
> +				reg = <0>;
> +				clock-frequency = <1000000>;
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +			};
> +
> +			cci0_i2c1: i2c-bus@1 {
> +				reg = <1>;
> +				clock-frequency = <1000000>;
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +			};
> +		};
> +
> +		cci1: cci@ac4b000 {
> +			compatible = "qcom,sc8180x-cci", "qcom,msm8996-cci";
> +			reg = <0 0x0ac4b000 0 0x1000>;
> +
> +			interrupts = <GIC_SPI 271 IRQ_TYPE_EDGE_RISING>;
> +			power-domains = <&camcc TITAN_TOP_GDSC>;
> +
> +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
> +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
> +				 <&camcc CAM_CC_CCI_1_CLK>;
> +			clock-names = "camnoc_axi",
> +				      "cpas_ahb",
> +				      "cci";
> +
> +			pinctrl-0 = <&cci1_0_default &cci1_1_default>;
> +			pinctrl-1 = <&cci1_0_sleep &cci1_1_sleep>;
> +			pinctrl-names = "default", "sleep";
> +
> +			#address-cells = <1>;
> +			#size-cells = <0>;
> +
> +			status = "disabled";
> +
> +			cci1_i2c0: i2c-bus@0 {
> +				reg = <0>;
> +				clock-frequency = <1000000>;
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +			};
> +
> +			cci1_i2c1: i2c-bus@1 {
> +				reg = <1>;
> +				clock-frequency = <1000000>;
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +			};
> +		};
> +
>   		camcc: clock-controller@ad00000 {
>   			compatible = "qcom,sc8180x-camcc";
>   			reg = <0 0x0ad00000 0 0x20000>;
> 
Thanks,
Vijay.
