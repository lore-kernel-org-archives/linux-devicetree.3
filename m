Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730737;
	b=2Ugn/tznOP10pFPmR5ClG/vaQFBsyaYOH6HLHQJs9g4Sqis8Mi5LxH2KqEF2GkmXQSdX
	 A1WkRkZhm7bnxVDtjnAR6DSd4SgLBJva8AsRa6oerhbD0Jh396QYfXV56zHZglbDkIDS/
	 DKQlEWxJNTmospxXXrKDfr5Jrk1qQInIdh+OE1hypkXQ93ZbztNgw4HN/YNb0NEXxlWC7
	 GQyT1Nd04azyc2DgjvUucUZsCiVL9eWLeBrtdVeNBtaPEFJKM/zKUUpfWlTHs+pKBdBEE
	 1YMdQ4EZ/5yqySqbwrqtCJ3+uQ1TdaWMU7DAjYtDgkMN8/h3x0PhB5cz9ZhxvZcbWSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=;
	b=liAGduUVgHVxF3AY2BU6C0GCW3nkP3hJvnTgUyP7nq+kRFe51z1oDnWOeO6Tq54+ku3P
	 jgB4SewKX/A7O/3vWwPKgbaFsJBLTcrOXbtXKfZ0rr8QpPzVOWss362cBELdB10uNkokt
	 WmbdGNXLNXMDaqvH+PlQIenJUk7kUdPbaVGE6apLv8FkdK3GAI8WVRQQx6UR53T05aMLQ
	 AXszI2L5Cmc2GbyW++/mRGlqUvvbCYKjbh78fVMVSbBSBRZ1DDljoZq5y0SVQ2VDTaa/F
	 TIJvyWpJUxRnbX2HMysXXj8hF5ECHW8T7wx5G0BEv7S01IEn7sCu1Bk61RerX7mEqnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzAn8a3j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4w+BK9g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1EF606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 11:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1EF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzAn8a3j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4w+BK9g
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQTen2202271
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 11:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=; b=LzAn8a3jEG68oTCL
	S+4IjT6BntkAue+g0pFphvFxflPzzhv6C92ajKEnbT6ejWLfsor/c2xcN4gqXylx
	q6HHOvrxBLTl5jIrt3RBPlsFVrViQjhC7LWASjRp4EZaolc0LRpxaTBnjpxbZpq/
	tBba4i11STKYcNCCNtEGhOifAsWmYthSpq1jLxACUr4ycOlIc8YBDMP86wzlvokO
	2wkZzAfYuvQ1vBKDoezzytOQhWCI0fcm1J5h1ZvqjkK2KUTmpedZErI+VJWeoOw6
	l8Tanf6f9h7aA8FHS3tPAXSHpvOkO1NcgrgrwMM2CJx3PENgcv328lfSJTSOZ2e2
	0I6vTg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3errq2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:52:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so4404077a91.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 03:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730735; x=1797335535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=;
        b=S4w+BK9gRF+19VCMi8UN2r3hiFU2YcO5iXcO7iAPfzjU3M2L/gL2kG5Z2PfQJvpRAT
         tzZj4IBKEqHjA8GfnYgyoOgfdKijbUSabdtzcTksopDiP8cWAABEF7euHCJgqeovO/IR
         Wi9i1R5+Y5VdWepMyds8AyHGq6HKSYyC4axXzXxFhD0SRNnMCPJJMsx1m18SrTwduo2Y
         M1SS9q7kaxT//LXgPzfxx3d1ddsvA87qNy7beBkJFuHbL1e3TEBDE5AXDalOMa09/K+1
         pKtsBy3444X/cFH9HLU/GnP7KLIUFOuI/t7fJaxU2L43Hy6hlWtFbLta5EP7FPoW92Kb
         eObw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730735; x=1797335535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=;
        b=gWf/qhkKCkMZX9R7+/KOmM82xW1i3QVAKQQgWMhugBdWYiclfZWJ9yFbDGevvztBjc
         vTGdzKBGip8n4ZYIQmWxlPfNbqazrg45SUgJDrNakEFZt+4qv19oPTgCgd3essty0fwz
         dBULOcGzjZoDdc/NCQ2V6ExjM3jPKU7Fq07fWA+Iqr9cfItvKRZ5RMTpqmMSbzrweicV
         Pe0x86G8/gKOtTd+VsGZc21XloyOAK/xDBoyS991sK94yVMW1LUa3VJRGWFrSbDMD2qr
         ZSBRjfceIpD2m8DuGS6Gsf+fNqUQSFBzCnYnQSbCnH8aYdJyL9fD7aEzI51I852eUboE
         MM2w==
X-Forwarded-Encrypted: i=1; AL+hErFeYMeAXJopKTT1YLJsgyXnSoviTvlMjxRPllIGX8dnq1xeGDKLcrhYlMDEiZQvKUwVCveXrEcP3vXU@vger.kernel.org
X-Gm-Message-State: AB4q+uEK7IWxsD7rYb6bFVBa8DyAX5RynyXFT8lnaYlRnpA81p3bDUPL
	3u8gEcVtCVfTuTY8WgkL5U/3iVc0EmZEdWpmD+d8gyK5UTCfHvRMCFqniafz6YpkxGw2j3azCLf
	V+BsuNIPgBK3xgax5wkxbEc4MtqaOxHiRg+e+JDJ/ZF5sRfSsJOVpOfj5P1GrGrxg
X-Gm-Gg: AZFdTZejMLNHKsRn2Vjr0VQFffRlkgKGNBEMoE7yvnLZyhKgBNLsWIQ4Mn5XjWg3W87
	+GS+PqLnrAXcEWJ5Y5a4pV2ygiLuQacvTvVxs3qnoHRA2NDf0k9SoKwZJC2faB6nzOAt+Ji6Pd7
	xaVHNdO7j0WnRuIzSOlKeIe9OvI3bCZVA3wqgK1lc0Ua0bLd1fjZ8f5eibCFa3DFMt4rwpd2Kyd
	LZz0wyBtw/F0F0u2sEuvK3ZR/V8tAPnhA3LvexzQ+FiUY8WYF51/aIwObgZrJjg5gY94QogK811
	jDlhhuxo7YFdN3TO4iHnFmiUGOn0vIRmucNpxc9cv82Ih4w36MQ6qJii/T8R6JtgqIdgCBH4Quo
	koJtCaexGyJ4MeKVM3KVCN1GBTm4KX22ZTdYnGh6F5J0gsgIZ5VM2PVc6pzCxMA1l8dQGPn/yvj
	Gd
X-Received: by 2002:a17:90b:5607:b0:3b5:728d:2d20 with SMTP id 98e67ed59e1d1-3b5e064d6c6mr11574561a91.50.1796730734914;
        Tue, 08 Dec 2026 03:52:14 -0800 (PST)
X-Received: by 2002:a17:90b:5607:b0:3b5:728d:2d20 with SMTP id 98e67ed59e1d1-3b5e064d6c6mr11574534a91.50.1796730734431;
        Tue, 08 Dec 2026 03:52:14 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm3909476a91.9.2026.12.08.03.52.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:52:14 -0800 (PST)
Message-ID: <23a31075-d436-4ee3-8733-9b32ff8644f8@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 17:22:09 +0530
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: fN5JmK_d_dTo2baOzE6Sw4GR3U3fMxep
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17ef6f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=nLhauNp7qr2LbC_QPbUA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfXyn6zLKGaDqGl
 IVwIow78SFL+/en3g12l3mfD3AdTBfucLv74a1kwO7OjyFo6l4t4fAuSOhZ/IfwkWOHvBKVb5dn
 8OveBL90zylBejkTAlsLJwuqv6zODgQ=
X-Proofpoint-ORIG-GUID: fN5JmK_d_dTo2baOzE6Sw4GR3U3fMxep
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX+HsrpoYDwrrw
 yyDxz+bxubdYNpCq33EH5qY1GT1E/bUlfpcEMxUFnwZHsY5+8CBwdyhWnpmsE9BqManjMSzin4V
 8FrCovKahiE4QMq0NGjE92hK6/WuHSIN/6LZjaauRgmPDHXs4BqwCMBwBlyEgsY4+bF15CWWWId
 wScnJi/BBO0jrqK75fuEHn86K5svLr02p0YQqUUy603OAwEk3TPQA9jOjBe9swkN7LSUHNJw3u9
 137lC1hlniJJcHWwtgDLhQ386AgAfVywu0s1RbAKRJd+cuJ5ANnXeHwfOvv2WnhlAnFVWYm3IJL
 6rKR7y3HrrX3+mdFPQXIjKwEISXK7Sic/QphjzLkKFwxS/GHk4z1QlwpPr6wutZLavyucIj8W3W
 lZ9a7zmKZvLApMmfx1cqnYH+A3UvxXptOy6Yn9+rr4GkhuQqor2UirhWXEyfnzuuJn3MqpRAr8F
 nJuLMKlP8EDkSx/E3+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080040



On 08-12-2026 15:53, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 

Commit says 2 CSIDs, but DT describes CSID0-2. Should it say 3 CSIDs?

> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi | 370 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 370 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> index bccc5781a76a5983c44a174d71e17d2ab848bbff..d941c1086c47b209dd87da1c16a61f0e676c2ea6 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -668,6 +668,50 @@ smem_mem: smem@ffe00000 {
>  		};
>  	};
>  
> +	csiphy_mxc_opp_table: opp-table-mxc {
> +		compatible = "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz = /bits/ 64 <300000000>;
> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-400000000 {
> +			opp-hz = /bits/ 64 <400000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +
> +		opp-480000000 {
> +			opp-hz = /bits/ 64 <480000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +	};
> +
> +	csiphy_mxa_opp_table: opp-table-mxa {
> +		compatible = "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz = /bits/ 64 <300000000>;
> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-400000000 {
> +			opp-hz = /bits/ 64 <400000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-480000000 {
> +			opp-hz = /bits/ 64 <480000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +	};
> +
>  	qup_opp_table_100mhz: opp-table-qup100mhz {
>  		compatible = "operating-points-v2";
>  
> @@ -5823,6 +5867,332 @@ cci1_i2c1: i2c-bus@1 {
>  			};
>  		};
>  
> +		camss: isp@acb7000 {
> +			compatible = "qcom,x1e80100-camss";
> +
> +			reg = <0 0x0acb7000 0 0x2000>,
> +			      <0 0x0acb9000 0 0x2000>,
> +			      <0 0x0acbb000 0 0x2000>,
> +			      <0 0x0acc6000 0 0x1000>,
> +			      <0 0x0acca000 0 0x1000>,
> +			      <0 0x0acb6000 0 0x1000>,
> +			      <0 0x0ace4000 0 0x2000>,
> +			      <0 0x0ace6000 0 0x2000>,
> +			      <0 0x0ace8000 0 0x2000>,
> +			      <0 0x0acec000 0 0x2000>,
> +			      <0 0x0acf6000 0 0x1000>,
> +			      <0 0x0acf7000 0 0x1000>,
> +			      <0 0x0acf8000 0 0x1000>,
> +			      <0 0x0ac62000 0 0xf000>,
> +			      <0 0x0ac71000 0 0xf000>,
> +			      <0 0x0acc7000 0 0x2000>,
> +			      <0 0x0accb000 0 0x2000>;
> +			reg-names = "csid0",
> +				    "csid1",
> +				    "csid2",
> +				    "csid_lite0",
> +				    "csid_lite1",
> +				    "csid_wrapper",
> +				    "csiphy0",
> +				    "csiphy1",
> +				    "csiphy2",
> +				    "csiphy4",
> +				    "csitpg0",
> +				    "csitpg1",
> +				    "csitpg2",
> +				    "vfe0",
> +				    "vfe1",
> +				    "vfe_lite0",
> +				    "vfe_lite1";

-- 
Regards,
Nihal Kumar Gupta

