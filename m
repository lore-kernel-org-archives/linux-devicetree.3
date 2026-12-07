Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654693;
	b=wY9T3aRSjOcQCX3/JSfcOcfROggaZG81X93spB66eTWnH4oQtthDJHjoF4FqCAGsvOjc
	 edQFcH2ovQWMjit+p4noK815IW82phFlow9CX1qqUfz4uibHRZV+/ORmwcng3Kvmc8Sdo
	 xCbhfWM2dJXGBLvZy1fQONTKxf1RKTApU9I5yd5SwfoNhh2Bm3swc2j+lBKoGbYu3gvMH
	 OwCsQbE7onnFBuUnq7N+I42Z2+jdMTLuraRhF3Z5lsRfgzPJL61eQBoP7eB3aQn3b+Rl9
	 gfj25dbUhOwSOdB+d6lfXMR/KS9SGuUyC9DV+o4tP7S14rhApX6pZduemcI7oYsk/jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oovfgCRDZM0SpsVg22rqS1j2RLxFJWmUYMSNTQsroyQ=;
	b=4XjRubCWN6Ay0NK+c4+jjUsAUsBMStxTlGxgnY1iAnc4lYEikMImR0I5Sma1dlCyw56e
	 i1Du6lkqfh1y3KZ2BikmkrxLlTiOuiNbp77r9oLXHTLZwfQRr9imFLzCid5f+N0tK8bTy
	 FiliKjgROHjYJ1VLFlM6dM/tGdNw11dqJh80nhV/9Ofu704pX1gZt+Np2TiYjBrzunFHA
	 7rX3Rxg7Q7OfqJMUAHDGZHbE9sNBR5Pf97K0iNKb7jxhp7BAhVFLUy//N2GXXQXEA8SN5
	 xJWAB/oW2cGdJBl4n0scLAbk17Dikq37MsmAIbBSZyanhaMsN4jEzhLZlhY6xL7XF9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q33eW4m9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlugAa7P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E00606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q33eW4m9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlugAa7P
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APpMO069097
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 14:44:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oovfgCRDZM0SpsVg22rqS1j2RLxFJWmUYMSNTQsroyQ=; b=Q33eW4m9a5iGKf/b
	jsdy8rwVk12i6Vf7zlxeLzylbmj+QXQh/P6e5BfYpcQZcp7ZvyZVhOXQgEdO0BXH
	RRqWeFR6sPU6gtePrKlsVw8UIqqayI53wdYQTVnIztM2Pw7mKDyOw4gSnd1CLkxc
	awdFvQULFes7jJCNzHNlQBg9TpWQBIEjPGT+HfZnsRLmnRHwBaQxHgjjcdLYHDtv
	yz6TOY2PY5eWfGqN4PV7as+86T0q7zIxMpfMvMnW4B6UFcrpcfCFaDicUsStWptb
	Vq+1jHgjWwQepqGCSaoiJa6kjfX6odierY0NDQfS4hSlvDDwJBi5Cus+8ldTHyl5
	opFv1A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8h8q3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:44:52 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639e1so553370085a.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 06:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654691; x=1797259491; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oovfgCRDZM0SpsVg22rqS1j2RLxFJWmUYMSNTQsroyQ=;
        b=UlugAa7P72wCUYI9BXtCR0ZHlbOEtR/HhCxWWtrtmSpu7vbtaBbNhtkxSz1UHj3ufW
         ETjK5zBBVPv8rZE8rpZFLm98gpEZiVdr7iu7j05+ccpjaLvP0wqfHICvw3r2eFCALo50
         4YpPn0oxFKTTjZbVPArZfu4g834rC6TgcYzwCR8LBXITFY2p51LQrl7hjCF+LYG8QqyK
         8eh5z0toRWMR6tLqvXBhBVoCiteKdqvBr+ryZHKhVUWyhhOaUDxuyCarjwOYdZ2vRun/
         Rzi+bVjtRBb0/7GxxidHskUVGsSzRDpwCKOx8xkLY7Qj7CE7r7dycJ6nKd7q/shz973+
         sPDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654691; x=1797259491;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oovfgCRDZM0SpsVg22rqS1j2RLxFJWmUYMSNTQsroyQ=;
        b=Rz++OioNWbFq3SfIhjUBj1/Hkcyx32s1dTIP+3vUYILd9CSxxnWpFhJui75mgkGUXC
         7R0RH+jw3FpOznuElXiIV28w2TCXjFy1k7P/sbb4oXl5sj1gFN7DG0b9DrUwu93PbbGf
         guEy1Nd/+ob0fYJrLimG3519aL51HL1NPpudDJRnneqKZBXeJqLE81hm8aLg96N6jt8T
         XQXbIXboTdv3X6LG1KfhH7MiSoIdHd9g0kcfVzMUY5bmCYR3AdRDjnmUXCyVhh58NZrF
         bHjq62xSBr5zkK7vsrDCnGihX5z/xSi45ZnQCNSUjTmPP4hvXT0ir6jtZBi2dUaLRzTt
         2VtA==
X-Forwarded-Encrypted: i=1; AL+hErF4XwLuwodq7TvttUICyonDp2O5KM8yM7zsdf9sxToprCt00oXyU4pH0/8Vo3FvqCWtD8b7hPyzfhyy@vger.kernel.org
X-Gm-Message-State: APuU4Z9VSR2C4WHArGpZVjO2mY8Q2y98e23z7+PHeF1sMU64jdQ+Glm3
	hqbGSvEt3mtTBsWvO6soNp81CJbgv1n9azpAe4glDXN06H68quaK6qSTUA8/8OQghxrq1LjJ4XG
	URe/ta5PcpFle+4r9DezJBqGq1c1OP9ICYcDw0QEyCnIG/v7m9oomg65YVb+YJDBw
X-Gm-Gg: AZFdTZdbFUUgbBr2q0EBz40z3bTho3BNZ9CQDD2gJR6K4W2fsJPwnFI+zhQMSqQnBqX
	r5kuVGwbddHBuObazqiT5CoPseLpaMhhhXQwO8ac4RDdwMN8DZ2FwLHFaIiaS2ba8S0sMurJXFX
	i4KxN9G3FSIcDjYQCqARLGTbX882fDBpmIO7uT7WWxytDQXSFVBUVDPocxf5fejRhe/kDio9+yo
	RGIR8woIbJ8HxpLW14zAMG8JKydRoDCC7+KP0rIeJxgI1V2onsPF+Grvwui5u9HIHci0fLuYLQi
	MG54m8XotIrr3RDpch9acI3Ol3Tg36VYoWPgU6jKIFi1CXc5FzAlNWW5CdnwQ0HjT0kpoHakyq6
	Vs2XO+0Ys2S5bBptWev+g1Mfj+iDh+lgxYQBn0KQczXyRA0qarT8QyrK/9MJ+AWWQgxA=
X-Received: by 2002:a05:620a:29cb:b0:947:920d:662d with SMTP id af79cd13be357-94a82dc8179mr1470077185a.35.1796654691299;
        Mon, 07 Dec 2026 06:44:51 -0800 (PST)
X-Received: by 2002:a05:620a:29cb:b0:947:920d:662d with SMTP id af79cd13be357-94a82dc8179mr1470074285a.35.1796654690843;
        Mon, 07 Dec 2026 06:44:50 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff8f96sm3141056a12.27.2026.12.07.06.44.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:44:50 -0800 (PST)
Message-ID: <7e500c64-23ec-4a96-af3f-3e17f023c1a0@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:44:48 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe PCIe M.2 1620 LGA connector
To: manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX2f0qFyNcI/pj
 AAQWfrHMOklu/DrEne609KwqMALlD4wL0K4dXxMEt+QYmScrDT5DJf+Qw6/4OdRz/AUMGVamQCf
 OySjPuUV4hmm/gpJ/nHzdMKQNFiLErs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX9PcddYT0JONy
 Do6VNHfMyGxBAd/i2EA4P+1ogxeVkTEhh12DYRU1X4BSW0siNUg0clwt5i62Y0ldU62jFVfPjbg
 utRk1iLo770Bg3kxCGrhDz+ktgZMP5p118g7nYw+byTrLiVXHqRPPEJjKpHbib6cZ1F3yRTiUkE
 LITZhn4LUMOm7iFDHLZUymnuYmBT9FM0XQueEi1WYF81VB/rhTzODFjpL17TRvGU60yP/NOsJw0
 iyh5tuv20iSGFUHxbkEDjrY+ZGJsDMn1C3YZWffFgLWLZAKV9ZjdumG+eT/g8Xkj8bi59iRdn7v
 Zr+4t/SE6XsZZMvAQKZfMPynh/I7od5UuJNSMpHSTZs8ujQ10O+rgLzOtOz2l/vQubwdRB/CYr5
 EITR5UQzQyC8BP3QTclybCeo/8rN0DbNE+PFomeQytxP6ax6n4aokICWhJrvgPkC5UElt65KLMT
 3tlAjpJv9t1WCYNGOZQ==
X-Proofpoint-GUID: iCrXOtGR5Pl_5xvhgjKIFMFUupOjYeus
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16c664 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=wAg4xlqCj8g2IuOs_9kA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: iCrXOtGR5Pl_5xvhgjKIFMFUupOjYeus
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070048

Hi,

On 7-Dec-26 15:38, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Lenovo Thinkpad T14s is found to have a soldered down version of M.2 1620
> LGA connector. Though, there is no 1620 LGA form factor defined in the M.2
> spec, it looks very similar to the M.2 Key M connector by supporting both
> WiFi and BT interfaces.
> 
> Hence, add the M.2 1620 LGA connector node with fallback to Key E.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Thanks, patch looks good to me:

Tested-by: Hans de Goede <johannes.goede@oss.qualcomm.com> # Lenovo ThinkPad T14s gen6
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  .../dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 91 ++++++++++++++++++++++
>  1 file changed, 91 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 00b69124f35b..4ef8f2534c47 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -20,6 +20,10 @@ / {
>  	compatible = "lenovo,thinkpad-t14s", "qcom,x1e78100", "qcom,x1e80100";
>  	chassis-type = "laptop";
>  
> +	aliases {
> +		serial0 = &uart14;
> +	};
> +
>  	wcd938x: audio-codec {
>  		compatible = "qcom,wcd9385-codec";
>  
> @@ -360,6 +364,22 @@ vph_pwr: regulator-vph-pwr {
>  		regulator-boot-on;
>  	};
>  
> +	vreg_wcn_3p3: regulator-wcn-3p3 {
> +		compatible = "regulator-fixed";
> +
> +		regulator-name = "VREG_WCN_3P3";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +
> +		gpio = <&tlmm 214 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +
> +		pinctrl-0 = <&wcn_sw_en>;
> +		pinctrl-names = "default";
> +
> +		regulator-boot-on;
> +	};
> +
>  	vreg_wwan: regulator-wwan {
>  		compatible = "regulator-fixed";
>  
> @@ -525,6 +545,45 @@ m2_pcie_ep: endpoint@0 {
>  		};
>  	};
>  
> +	wlan-connector {
> +		compatible = "qcom,pcie-m2-1620-lga-connector", "pcie-m2-e-connector";
> +		vpcie3v3-supply = <&vreg_wcn_3p3>;
> +		vpcie1v8-supply = <&vreg_l15b_1p8>;
> +		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
> +		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
> +		pinctrl-0 = <&wcn_wlan_bt_en>;
> +		pinctrl-names = "default";
> +
> +		ports {
> +			#address-cells = <1>;
> +			#size-cells = <0>;
> +
> +			port@0 {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +
> +				reg = <0>;
> +
> +				m2_e_pcie_ep: endpoint@0 {
> +					reg = <0>;
> +					remote-endpoint = <&pcie4_port0_ep>;
> +				};
> +			};
> +
> +			port@3 {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +
> +				reg = <3>;
> +
> +				m2_e_uart_ep: endpoint@0 {
> +					reg = <0>;
> +					remote-endpoint = <&uart14_ep>;
> +				};
> +			};
> +		};
> +	};
> +
>  	thermal-zones {
>  		/* Sensor in the charger area. */
>  		charger-thermal {
> @@ -1279,8 +1338,16 @@ &pcie4_phy {
>  };
>  
>  &pcie4_port0 {
> +	compatible = "pciclass,0604";
> +
>  	reset-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
>  	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
> +
> +	port {
> +		pcie4_port0_ep: endpoint {
> +			remote-endpoint = <&m2_e_pcie_ep>;
> +		};
> +	};
>  };
>  
>  &pcie5 {
> @@ -1746,6 +1813,20 @@ wcd_default: wcd-reset-n-active-state {
>  		output-low;
>  	};
>  
> +	wcn_sw_en: wcn-sw-en-state {
> +		pins = "gpio214";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
> +	wcn_wlan_bt_en: wcn-wlan-en-state {
> +		pins = "gpio117", "gpio116";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
>  	wwan_sw_en: wwan-sw-en-state {
>  		pins = "gpio221";
>  		function = "gpio";
> @@ -1754,6 +1835,16 @@ wwan_sw_en: wwan-sw-en-state {
>  	};
>  };
>  
> +&uart14 {
> +	status = "okay";
> +
> +	port {
> +		uart14_ep: endpoint {
> +			remote-endpoint = <&m2_e_uart_ep>;
> +		};
> +	};
> +};
> +
>  &usb_1_ss0_hsphy {
>  	vdd-supply = <&vreg_l3j_0p8>;
>  	vdda12-supply = <&vreg_l2j_1p2>;
> 

