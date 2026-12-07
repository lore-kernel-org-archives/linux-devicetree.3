Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654672;
	b=EhsJJ/yhifCSV8jltXoIcO132fe76IpoZJH6sUWkrwvTYGl6HirliMGuoRBROP9nXTyI
	 Wfl8N2UtddAEJ0oSzkj04Npl2EeYglVUABVvqg44AP75VmXyBtvyGiBisdDY9ORsXR+mm
	 v5wYXQNUNX6W8e9hAk2/GAJjMxB50SM/Z74fWYTnaQ8fwySRppmCRNBWyz744UAfs5hWY
	 4xUwqgze54+k4wybJ9CJ8v1K4evk6s5a6Ktwu0mf0GXTFlS/SXz02XcuEjVWKcayIwFot
	 n4TlJ4CJc/LkzH3SjydGU6rRZz96cGVtz07jfBLL6b8LCtBP+1+Qha09Jvp1T1tknPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vuC5hOB/54rRB15JIE2xcX/zUeLYt2eccugdlt3nN7c=;
	b=WrKCJ4kmyAJET6GlJFH0ZychM2K2i33llumfu7WgmE8vEeVHXmZmB/N3H9eWl/p3DSLO
	 /TakY3B/YAPzp2DR61wzCRlX1eN3wkVEdOQs01xNapMfU7HYbponVkXx4IM3huo5rBSKo
	 lToBPqHpZSFD4IPMDp+MyJg92MmmXDrUctefFjObr+tRQfketSrDpVZuqIOYEN+yL4l9r
	 PlTkdjcI2AhSdUlrj8VSJk20rE8BDFaDCT69iqeRGSn5iWlH1X1MDzvadcrzjLeuORPY5
	 zUUi6EbmJJaijSHvf6v1+r/xBXerWLu1orzFlKCDdF2k3dzy+MCETUCACJz+Y+JUuZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzjUgSLM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3GpJCTb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C65606A333
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C65606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzjUgSLM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3GpJCTb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Arhub3839620
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 14:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vuC5hOB/54rRB15JIE2xcX/zUeLYt2eccugdlt3nN7c=; b=nzjUgSLMonFGqh/3
	1FS5uDU8D4KZJY2Lrb/DtXYptlZBg6VE+00FoTtf9v67BJetYtYDHXAZoPqgYFpP
	iFmR80Iqjt+rMBW/RGcJw7ta2j/oxhoESt5HRDcfKXBeAXQ9CyzlEuJu8fX8jH2m
	uymkDoAQ7urt4CAT+sIfcjxiRsIggqkQGM4mWGKWovFIHcml1Mrycb0wuUG5eNVF
	dQfaUdY0g8gbKMHHhTZ7lfEGUxL4ybtZFTv6iL352SYcCzloXlqVGfXOB1whFkDX
	B2yqMYbmQY2550f3B49mtkqzjCICZ1liNjksFk4mVhkneDjR3hcxOZ5OLllp9zbk
	5TlCpQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8t9r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:44:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso385018385a.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 06:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796654670; x=1797259470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vuC5hOB/54rRB15JIE2xcX/zUeLYt2eccugdlt3nN7c=;
        b=U3GpJCTbDUffn2osKwpB77uIke3EemMrpNP4yfjWx9WJAZrmIrfkF737mur+aajRKd
         4uNUVWfMAGM9C2KktfwFw5SvmBOCDCi9QvN7OAc89kDAEo8JkzKL2XgAjZLUlhkKhwR8
         DzALLxT5XJOE5OVqzHZM55U2R5VUVzD4dFKaBgRd29fxRWQ+gPfXqRbECbV9fIRivD00
         PH8HpLKEPO1QHYjVXpGaUPCzNGskzOpLoRB8CHtFF7EPMFFNRM9JP4B/7t6EiukMYs/H
         XXpeXvV69Hg5lPfSg03ihjl79vU3M5eJl2KV6K5/fiG6eKhSTfr3ZIByieIAGkMDnXqP
         eNMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654670; x=1797259470;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vuC5hOB/54rRB15JIE2xcX/zUeLYt2eccugdlt3nN7c=;
        b=RyrfetRYlOofDMr67aVRm4IMP2KOm4zmng5M22pdk+aioFpdkNPM2Z49Ss+Fc0TdA8
         cxxcLGtl7iUU3a6+VfRWOSZmSHyh3A2aSvU+As2yz2WCQOu0ZbAenA1PZa4BenHTQoQW
         5otpj+6f6mrNg2gCiAViBfSPc8sK3gh9C9WwBR7L7J5lwIehzJ52ZT9LsSSIbKprFA+e
         puA7lEh2O5VB6OuGUwhS74gyhh/k/z9jLPCMkubW+Y8mOe46aORaIovQ+4ljWyuJL3oU
         vmLAv9mrxUmBab8/N/C/syh0HS3TjU928mhFGJ0CJgQ4QXV+82XCmgilY7uDNiN9ly+u
         pGcA==
X-Forwarded-Encrypted: i=1; AL+hErEdHAS71tm7MYPAQT9NOl1XGX0is/0gnx9Xd8M84wGxbX4i7eV0adcEVr2ZxG028PegzlN9xg/7IlvH@vger.kernel.org
X-Gm-Message-State: APuU4Z+1q5uWfyn4tnf7fdjXIFYBoclQ1pNSS0CMxXOi2vFnGuSHO+Fj
	i11ialEyZ2BbEbvlpHxb6j1GTc1c9JLUTMn0TlEgt1ZCBwlNlYt5HU33iBHwYdFZNS9hEViWoyV
	QGgs6xstZC+/GFnWsHtKPQX4SFjOmhzPB7KrhSFyEPxCFwR0zei784iPHUaWy2SsW
X-Gm-Gg: AZFdTZem2rFCSMz0QDF7CVIIxbBXMzSQ2SrRtPBwqAiopAqjcKE6XyPNgzBF9/B6tGr
	2PelYGUdSNM1YRG3hT8przfiGlXoGDL773cJvj3xpvhvqwNTbmmqUrHhmXNLOazo7u5Ue8cZp6Q
	iCb/EUDmAoXl3k3yic3TtHUbAKbDEHhTTZs48sBT9C75/sKZcr3uFBaDmpp0iMm5pwxN2xv8HGz
	34QF7MNBj6gRqKfvYwCghmDmqbv0YNaE7YdD084NSXVDgb/zOzJH2wo1v3vRzHxZUGPRQe9Qtfm
	zmHG1FxsasdWOxIQgJ80KNFsKyH7rYproCLTnPX7/ZhBEjG/CPIUrP+BYg4MRrp6bsVEogLgTEO
	3WAPRWUkaCyU1bY5A2m3Ow8goHQ/C3sPV47VdSik7x3A03URdeTX+MDCXGC0v4zVo0Ck=
X-Received: by 2002:a05:620a:84c7:b0:93e:c12c:f121 with SMTP id af79cd13be357-94a82f2f375mr1494004585a.77.1796654669717;
        Mon, 07 Dec 2026 06:44:29 -0800 (PST)
X-Received: by 2002:a05:620a:84c7:b0:93e:c12c:f121 with SMTP id af79cd13be357-94a82f2f375mr1493998785a.77.1796654669100;
        Mon, 07 Dec 2026 06:44:29 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b4013a8sm431419266b.56.2026.12.07.06.44.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:44:28 -0800 (PST)
Message-ID: <86807d80-fcaa-4a16-a9fb-51b3becdab83@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:44:26 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX7FZfy++rv7rZ
 l2iNubmG26Uztt+VId1ZTrOgctRslsWIJ8x0memXvoCsUPgN58NA/u9UF7yLslvyVXbZrUFR7Uj
 cVG8klBIm310XJK6vLrIna2b7oWcjBbQWKQEvgjwHNSEpmb4TaJNWW+2kQH3yeN9QLLw5naD5vv
 oducgMrFZYcR7A6Z03FSpcliToPwELgFNQQYa18XjOCeXzm0h1Mz1WtEeSkzQVrKmm2czD6LHwn
 /aU7fYhBJQ2TXdMY0e26BaKaVUzfE0+X66HG39e+tkRjTxVyC4RroJPbkIgzNnRcAWskcvnu/Gz
 +DBW8Nd8VSCHHJNCYIo6Z6of3EqqeXJ+ub45eEeGhP7N5Ygkf6QyzwDUJZRKXeeS55H0ObqVovZ
 dq87r5k0rP10IUQDOc4jOmfG1rB6kKFZw6gNZhSnhdTOcvi7LpqvPcskdFoOSnrfRZiMP5NWbuk
 0F6yx4BnXgWFtvThrnw==
X-Proofpoint-ORIG-GUID: cpnrzb4rbMbi9pmGv3KwULiLQC1gmHtQ
X-Proofpoint-GUID: cpnrzb4rbMbi9pmGv3KwULiLQC1gmHtQ
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16c64e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=IrzyfR4IBER3I4Q8Kc0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OCBTYWx0ZWRfX3xEfwoVrvcpF
 IRvxgGVYuQBHqNSy7/5AqgJTsJFmuu7Om7/JJ3zB/O0gtB4tFcOaaiCCqlUBlg7/gIdaRRNcTcr
 LQ5DHGS/ApT2BhXmrHjtLcg1iaYDGSk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070048

Hi,

On 7-Dec-26 15:38, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> This platform has the PCIe M.2 Mechanical Key M connector to connect the
> SSDs over the PCIe interface. Hence, describe the connector node and link
> it with the PCIe 6 Root Port node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Thanks, patch looks good to me:

Tested-by: Hans de Goede <johannes.goede@oss.qualcomm.com> # Lenovo ThinkPad T14s gen6
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
>  .../dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 32 ++++++++++++++++++++--
>  1 file changed, 30 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 9964b377f7e3..00b69124f35b 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> @@ -503,6 +503,28 @@ platform {
>  		};
>  	};
>  
> +	nvme-connector {
> +		compatible = "pcie-m2-m-connector";
> +		vpcie3v3-supply = <&vreg_nvme>;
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
> +				m2_pcie_ep: endpoint@0 {
> +					reg = <0>;
> +					remote-endpoint = <&pcie6a_port0_ep>;
> +				};
> +			};
> +		};
> +	};
> +
>  	thermal-zones {
>  		/* Sensor in the charger area. */
>  		charger-thermal {
> @@ -1283,8 +1305,6 @@ &pcie5_port0 {
>  };
>  
>  &pcie6a {
> -	vddpe-3v3-supply = <&vreg_nvme>;
> -
>  	pinctrl-0 = <&pcie6a_default>;
>  	pinctrl-names = "default";
>  
> @@ -1299,8 +1319,16 @@ &pcie6a_phy {
>  };
>  
>  &pcie6a_port0 {
> +	compatible = "pciclass,0604";
> +
>  	reset-gpios = <&tlmm 152 GPIO_ACTIVE_LOW>;
>  	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
> +
> +	port {
> +		pcie6a_port0_ep: endpoint {
> +			remote-endpoint = <&m2_pcie_ep>;
> +		};
> +	};
>  };
>  
>  &pm8550_gpios {
> 

