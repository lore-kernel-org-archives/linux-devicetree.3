Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306773;
	b=iTp7TYRxAOt04OAGjYEBdzoBIV8t3KUWwIqQpXFthDqb/+ulhIC9x3bhdP6bpfxv22AX
	 FkQw7103Ew5GuTsPqJdleuS7JgSbR7bczaAQfdsLRlj99rtXHjiuAOG7zhwiHFPoUR1wf
	 4C/FzpSTAemjv9Lmk4t6jRMTzk92tdCu9JIkg9SLes5J/X8nbjm9HLGcUZjm22HePIK3X
	 WV03Wo2sP1sNW+sHWk4wdBjfLpr9nQgUCiYzKGz0b092Rm/kgQB6xAD2f0FA0irzIVXdw
	 /uAWGNAk/Xr/3Y16gy9KHNGqiAzX5nbjUjZ38YsqPUnNl75zvDdlzl5/52/FNDarBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WM5h1rU2B1L1TEiRZ/RMQOLEPJfgV27UmL8zeENb4E8=;
	b=kJQET0NX3QrTXKZS6Atx0FoCk/yVPcduARinDiGDWvxYaws0xp4M+vPqUlB72UKJ9sSK
	 5DQW2i2vQpdlsz15mF8EkQ2o5+cioY14Sp/aPoNV6KF1lHrtljPSwtFm5o0DuzYEetFsw
	 Ma9geh867IEhPJM7/vGkrIXRmKOuterH0llzvyO1gIgYxgTsha1Jg9deF1i1YXVg8ylNk
	 MNcA1F29mcRU0JPVyWjQwu0z+yFFUFNO9NbguzE9dCnzRfdg4/tubHU/fHrSYO4nEuCa9
	 OMDW4xkAms8cIu1lWqPBe4TnTjlsXGn/nfKBmcVVmeV7WN8hNmXXBTgsw/RAwcDpceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+JUwPdu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUHfudyp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEFA606A338
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEFA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+JUwPdu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUHfudyp
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmTVq3557481
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:06:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WM5h1rU2B1L1TEiRZ/RMQOLEPJfgV27UmL8zeENb4E8=; b=D+JUwPdusks7SYvn
	/QpnnScaD8R3/aakanfdk0JomjMKoQlYaio/hM1EcxEuRG8w7UfcU657u+sJNPvp
	TVmgqFSMTEU2wVb59Cr3Z8zKtHqi1tcllo5oOUBexCPjg7cTfVJGOXP5xOrSkq9y
	76XAfpX6btxISjkv9+hZbBOeeTp5QJzICeNuqgbyaYI7gW7MF3BBF6L2Er8RDqOS
	3BHwx6reQZt2i0xCPmWuAmJxLpAdpeUcm6BsbK+eWKNXaC5x/jR3EjY+bfuhEG0Q
	hD2PkUvX8PCizxoOi2vnJwEuWAbjd+4nhpO/6vKC+eoNa6do+9y5AOmw0fWau3a4
	eY6oEw==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41tjj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:06:11 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8632131b92fso2167783a34.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306770; x=1796911570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WM5h1rU2B1L1TEiRZ/RMQOLEPJfgV27UmL8zeENb4E8=;
        b=ZUHfudypuzqN662EIuBNtKVfIF7h8a3hwTTXTnLiYiyJ9aPdYn3AB5PZca11UL8e1f
         F+MpUJ+avVVl9tN/6bt92gY8RL1ixuL0ywFzbUCJjH4XDzyVGOnGaZFXe0j8IzFFvvzm
         m/qamHctxX4zcIRa6vZ5QpWVb9kK5mP1WMo6VQNC0Xe6fyafobur9clBqr9111i7XFpO
         Qr4GCqeHHUvR+TCAv/lZJ2v6q05HnSRdZdXZ2IIy2bts9J7Kbc5qxq5c3ToMpDPCrFj0
         nxQCclbTP6EqmU6tE6/YDf2F3dxQBoKZZiLS89bPn2cUXy5LZfrVo2QA9FcY9I46Xvma
         2cEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306770; x=1796911570;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WM5h1rU2B1L1TEiRZ/RMQOLEPJfgV27UmL8zeENb4E8=;
        b=cpVqIA6lny5sKYz15pMadikUgsi9noOKpsSZD55ADcK3R8jqJbCjhUzj469PMCEhr+
         rYbbk+pgMiVreNJhSSHAbxcEn7oexmlREi4Tbp2pJ1lYhRTm+kRsIJSBPNzNxehOvBI1
         iEa1wGMLwKzLlEy2BX6gW/DHPcz6PEEagmMvXIaHaZ9tIHpOSJrgeQZeHHpH37nYtUlc
         4fWvl/qrf2f9VKAozteK7Y8atm855QAUig15sdZoRIhcx6LckCswYkStbjFsP7H1/I9c
         t2t2sOVbO9J9DmznYFMVNRqLq01PPvX7p92VNJOIz+Og6c4HqhX5WHm08szM/h6Bpg11
         ST5Q==
X-Forwarded-Encrypted: i=1; AL+hErFioAmFgIMrWUO8Jwz/pYW6byxjnI21AlQ0qUc1/awcc3++ulA/TIgrFiSWUEPREH6vFAxNg2C9HnSy@vger.kernel.org
X-Gm-Message-State: APuU4Z+ukxfVec2qOw8Kt9DXZ/s9imNi8ae1EXDvT1aHm1WOu7otBh4F
	ajvtY1X+qH+TjNN3gbeTSsLSFg1kiRaTdIxr4NaqhKVs4j1Z6VB5eT9Wrc8iYtAbku36zSMDrWx
	UzX3eeX66leVBxvjRGh2eHMMiqzZDJwevcZJ6f4GbHGCD/+H/YZtMnh5IxAdYnrYv
X-Gm-Gg: AZFdTZcmMZd4mztTJFbRbufkurgKcAXxznM/UBouUy5k+cw53vAr94lcr1OAG8SuSAr
	vHMd1ycYU0ttUb27/DN4lkQaeC3SdCT6fJkTu+XwUuSPV7U13COQeSFdSCuW27Lo9hQ3B+FeKEW
	ri4Goz6D22O1XPfdIjP8MZ5ACjmBfIGzAX0DkPmFWiqtvS4Gnz/hEW9CR5ajOoZkVbZJpdgmJwa
	kkM4C/Fd+Jd9nwCrl8pwWdhii0hSVUU+WeOh21N5NdW1pgvprbl/FsMdqQsKSu+y0sxe+PZ00zW
	2i8VAW6iKkkpmVcWVv8H9uPGCNsXNH7VpaP2u8DkrI4/AIb3bKDtb0OPudnJAMKCfb/pVuLIcrn
	yUEFBOn5Yf5CJ04eqplw2nl10DO70b45xBKIKGXmTnxFUXijU0xZpvL7Hm5abxTrUxRMg1w==
X-Received: by 2002:a4a:e4c6:0:b0:6d4:d6ba:c744 with SMTP id 006d021491bc7-71be28e9710mr1765679eaf.0.1796306770195;
        Thu, 03 Dec 2026 06:06:10 -0800 (PST)
X-Received: by 2002:a4a:e4c6:0:b0:6d4:d6ba:c744 with SMTP id 006d021491bc7-71be28e9710mr1765624eaf.0.1796306769523;
        Thu, 03 Dec 2026 06:06:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afea8c66b6sm10561681fa.37.2026.12.03.06.06.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:06:08 -0800 (PST)
Message-ID: <5fade12c-0ee2-4ba4-bd97-95c0e75a5311@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:06:05 +0100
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
Subject: Re: [PATCH v9 09/11] arm64: dts: qcom: ipq5210: Add I2C nodes
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-9-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-9-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b117753 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=m4Pdc9zuLdz4joCG-9QA:9 a=QEXdDO2ut3YA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX4V2F6Qsu29ZB
 rNOnA6D1LF7gpv2lUsNf2bxLkMaASLNkv1WkHqVP4kewKzWBVltYThsxWZqj3YZsJiEvhHPTh8T
 Htyg2iFhilGSQXK/ZH3KJBLs6ywKkDieaJvkMD3vJJKRCfrT08vRZTjiIEd2ABqAeXyAUH+lmb7
 5uxGVyUyAe9ogRuyFqY/6I7WPktyYOyLK8kY4s2MrOkLLV7fVClu59c+wdQd6szfyhX6WdMRB5D
 Ow4NxTZmM1IeWu6KleH7BK5sAWwWODFKUuV+qZmJG/5Gb0DfCP5vUNxQ36KXpMzTzB9rfWceLs3
 eqkfmd9DexLPkJ9vQFjkYcy8OzdAfIjE8ENMn46BJmI8FmI8aIin8jt0dmYk89K5JBoysfd0o0J
 /SIxLBqwgr33E175EDv4Gc2R4L5D30/CiEUpP3QQZAZ4H8C+0Hky3nvqi5+Frbf5Ao8wSBF2BBO
 rqN61GxiI5kU6PQvCsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX/WX9vp/yGNAi
 cDGKPsvJ2GIib2xp/U+5nnHsG9BPlVah0ndVp9hSI9QqefhsChzbU4IlMtbzyybzaitUzK8q19u
 PAhm8f7z/uviyRLISis30XR1fv8f50g=
X-Proofpoint-GUID: TVzMO835Fa9i56rjNB0rxUcTFm1DTm1i
X-Proofpoint-ORIG-GUID: TVzMO835Fa9i56rjNB0rxUcTFm1DTm1i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030056

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Add the QUPv3 I2C controller nodes for IPQ5210 and enable I2C0 with
> the required pin configuration on RDP504.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 16 ++++++++
>  arch/arm64/boot/dts/qcom/ipq5210.dtsi              | 47 ++++++++++++++++++++++
>  2 files changed, 63 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> index 87a7e625a2a4..7cbdcf58d946 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> @@ -59,6 +59,13 @@ vreg_misc_0p925: regulator-usb-0p925 {
>  	};
>  };
>  
> +&i2c0 {
> +	pinctrl-0 = <&qup_i2c0_default>;
> +	pinctrl-names = "default";

This should be assigned in the SoC DTSI, as it's the only valid
configuration


> +
> +	status = "okay";
> +};
> +
>  &pcie0 {
>  	pinctrl-0 = <&pcie0_default_state>;
>  	pinctrl-names = "default";
> @@ -202,6 +209,15 @@ clock-pins {
>  		};
>  	};
>  
> +	qup_i2c0_default: qup-i2c0-default-state {
> +		qup-i2c0-pins {

Drop the inner subnode - put the properties directly below
qup_i2c0_default

> +			pins = "gpio20", "gpio21";
> +			function = "qup_se2";
> +			drive-strength = <6>;
> +			bias-pull-up;
> +		};
> +	};

And similarly the state should be moved there

[...]

> +			i2c0: i2c@1a88000 {
> +				compatible = "qcom,geni-i2c";
> +				reg = <0x0 0x01a88000 0x0 0x4000>;
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +				clocks = <&gcc GCC_QUPV3_WRAP_SE2_CLK>;
> +				clock-names = "se";
> +				clock-frequency = <400000>;

Let's defer setting this value to each board.


> +				interrupts = <GIC_SPI 140 IRQ_TYPE_LEVEL_HIGH>;
> +				operating-points-v2 = <&i2c_opp_table_32mhz>;
> +				status = "disabled";

Let's keep a \n before 'status' for uniformity

Konrad
