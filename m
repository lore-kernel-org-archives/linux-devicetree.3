Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129530;
	b=CkK/q5ktYIL+mwTKJCS7mEDFlabGk0XYY1wJ+QPhQ5sev0TKopFxden1Q2HZ8oHeEmQV
	 frcZe5K/sp7Iy4/5kbrrcS+dXQgAE+dz1tbQXw3AQDT9szZydWVzjCuMKhUIeDmCkSqwQ
	 rSzR/eiVXdEvJ/5evcnVOZkQHvjegID8cDZj4eTxys0fUKSUCZIA/JbwE2cffIc2Hbygn
	 cE3TrYnW1f4dD33uI6GLRGVHafYo2syzt1ANq3YBJBAjTzBhWk47aLzGmy/PREqFsqi4v
	 WzdSYEAzODCqEDaVS7Rz+RpNRHYNWxAaup9Nx6BNqWGsdt8ODFw+BRowQysfdnFgNRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
	b=tFRejTrRKQJ6W5kf2vBP1PhmOCNBi56JGJEv8jsKGcWXF1VpCpDBabz3a1pB9Av1UXY4
	 0yNZGW1LXDXvdUP8T1TSU9HsFahmRlLMncdbL1O14kcv64rfKO+UzSSv4jr7f34ZMFBL1
	 92a84mGJFMwrwfhXJJ5ftVrF1JYKcOsmZNpezlEoDWsnBNU93mzVXDaWO+QulpiTGCgwt
	 SfBJU/BZsEH05CvVwbsRDGp29SL2WB97+ytuTePBSSzGpxsyLYw96AXBzbHuh3EoYCORJ
	 9Yspko0yUHja9F2gJtsxcdNZSFRITQr6lWMvFSEbveaeodpla/Sde3VtqA1ws7UNjuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JR/2Vh9a";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adPrYf2u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE23606A33D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE23606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JR/2Vh9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adPrYf2u
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQVai2127932
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:52:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=; b=JR/2Vh9aDVz1Po+1
	PCx77awCUvdappWvwsW48tOM/QdGQLw236o/YiG1B4kpbO0xhXv65dU/XB7zjLdE
	bzY8aOc6dRjJyYJWZag/USxyG2dfEQkVeaQLyXfOhphoOUZdXP4Ax/9Ad2rp9HFl
	V5WkMTs0aHS/mnik19Jb0kGW9LfNipsE2NoaNkgWvDaQfFCuxsDMmXMrSFku0Mj+
	lZe8qI0fI7snNa47EkHCRIK6OwbPDcZ1F/ySpTTBVE5YCHfWmYog5yYt+/zbx1hf
	Z3juFDt3dqP4S1hVEhMuVNV4I8k3bl9QF9OvevB1J8zEAa4OKB56hgIq+2QdQCVa
	Jlp6eQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke32syj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:52:08 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2cabc2086so394602137.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129528; x=1796734328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=adPrYf2u/64vz+fZxc1HJ0tegGlURaDivIb9rleCDSETgDlGgwMQdai5ZKtqOlyxwf
         eACh/d4at4m4KhmKKK/x3urVdmLpRSUs2XeSh78qg9MptRBMsdP8/sNrBDrYwTW6EchL
         O4aff3BIyLpcL70CP8oRa0dRnvlHXJSQ8gBNOVYrYTkGCjIuE0CTnDkWloaB0hj4WZko
         nv8vmJ5OxSaJuGMNvUMElu237hU8Lwi5lEbfg1ddLONHWj4HbA75S7WqDBZ4psaGLIsk
         TnKU8RNm5RzxHxYDOUPQsfCE8XetgB/d7FB3vkR+IlGqVZDW8fLmVugvg6BumXmxHVpN
         epFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129528; x=1796734328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5aHaCRw8SemeZc/HZWZNmCo/LJHSs0wgf9uIsjlFbAc=;
        b=Yxlo7vYmky9mZevqNXOE0JqAc4vQfKPNBEjhoko3WSrNlbIWixHc2mewmO+fl6ueOQ
         bJb8wUlXOe6SFYQefjmKt87/DY9mLOi0T7zEgiAAg7oxmyMrbV7wWtEMzUpjL458jKr8
         vdiygM8z7kGyy801bq9ZCAD6dFnBperjyJw9VGvVkLkN8Ly7p/qHrDN8LsLl7NSiWF9v
         HYebnOeyBM+HjRPQ9wLo3uOT2k7xYV1c67rHDz+sortVVZtjazU5CLFfhdUrWunOzlVp
         PkpYHazeNSn8gfgrgdM4xs/J++dcwVu7gN4Avc5qxqXYwi5qsum4bKdiVF1x/2Ybf2T+
         SUSw==
X-Forwarded-Encrypted: i=1; AL+hErHr36EVndgyejYmbCHFfkYer3V9vHGzd8Cy7Xv7TxE0v7HPjn4wEbwGyCkEfPr2iMSzw1h27CmiF6d1@vger.kernel.org
X-Gm-Message-State: APuU4Z8dzLjI2tORG55tWgOH03U4oQM1XP93k5Baznfi9+3H0yn0CAx3
	gEbIcrbdy70/m27PYJtk73+341B8Vi3LH+iAWaWMIbGRJlvPPuRBk3DPe3dTxjt2Zc7RmYtCUWV
	ceEw3NMn2f+gwFbKVRibOQSTO08LvnyO3eZKJjO3YjoR7VPlmwG6gRaB1OrZqIjcC
X-Gm-Gg: AZFdTZcjLAJNGOMCJ/Lhke/UYgXQENRJRzhdewtYDYT5dAmELwCvFGNWQGvmvB6alJe
	uTwpILvFJ0XfA7sNwT4UnXmcS/P4dXVFqoQ9VGSaK7wNXNBWM7+ZjdLMDR09TSux/vjGMtwuepJ
	n5C85MaMw9ol336S+ccua+D072wn1MLIhQOe+ajyzyHLwG1XdQOaZlOn4DP+kiM73PjJhUaKxRe
	T+natBTj1G7hRa9tcgPqx0o9YpfJTPqmbz1LWCZBWkFrctHo1YGxxqQ4/kcuoFwMrIwtAqkwzVB
	sL7m1tvyBZo4q00mU8MsU4NvFrOPKHwjsc3202muJJEw7MMBlKeFLqqToqXMmp5WuhtNj3tfPuh
	7jr2xgD+Xgo40kgYf7XZFFaWl6hIY3xviyWtSGZFcE/l1/HerSe/cSsaAt8e0jnrLPn9suw==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25521700e0c.1.1796129528217;
        Tue, 01 Dec 2026 04:52:08 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25521672e0c.1.1796129527739;
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1232693566b.43.2026.12.01.04.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:07 -0800 (PST)
Message-ID: <bda97e0c-2fe8-449e-9c73-1951c03fcc13@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:52:05 +0100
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
Subject: Re: [PATCH 2/7] arm64: dts: qcom: glymur-crd: enable WCD9378 headset
 codec
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        andersson@kernel.org, abel.vesa@linaro.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126183806.172485-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126183806.172485-3-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: V3_w4JbQSh84VnXPdNlZuYCLRVKUHzQp
X-Proofpoint-GUID: V3_w4JbQSh84VnXPdNlZuYCLRVKUHzQp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX8gbuIZp5YUjx
 lOosQS0FxZGfj8toJ6PI+aT+fWsf4m5MpUKsHUiuoXDjbrkDpzAOW3yW6JGOqnQ6cxma3aFrRJm
 rC2cXlhi98eXKX10OGnbcSeqQxp1HUuaxwukFVDMGkkXqLJFYyk9YkVEDp1QUn41W2QqDp2iATe
 AqeFfGfh7PdC8vNix+9OxrAFe73JZob9A45N1cebavXJ1mIPQZe+8kn8w3LjKPuJR77h9nCnTL0
 DHhKcCtfM7muBH9DvWgEsqoL3MzBC5F8XJTvgmsuDemr+bAtuyYMBT3mPzW+DQhEvffvKBtWpB8
 ABlQ03wHO543X/oak7cZBvpqTRyyc0V+XKI+Y3YneR/wglUMgcVM1nmw8BngGWSzHdjZxaSPSLG
 JlTn0/SEyHH0f1niczu7EiNuZ6NH+cax309+Q+h7nL36AeC+voEdT0vuh/j84triBlZCqhJy59R
 U6nFoVHQ6JMyNB3pcIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXzyERIsGe0KHV
 EnGdXNnyBMKsrWr5R3DFq/Tx4PC7wFuR20763ZWolDHlTEB6cL35IwLjlvLjxBN5ywyTFs+Losa
 pqc6vq4lIvAeifWhSabz9OmhXcnKVss=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ec2f8 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=DS-4lZ_gFZ0KjRYaRKEA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

On 11/26/26 7:38 PM, Srinivas Kandagatla wrote:
> Enable the WCD9378 SDCA-compliant headset codec on SoundWire.  swr2
> is the SDCA primary and swr1 is a DATA-only multi-master dependent
> (lanes 2/3); the WCD Playback and WCD Capture DAI links run through
> the LPASS RX/TX macros.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---

[...]

> +		wcd-playback-dai-link {
> +			link-name = "WCD Playback";
> +
> +			cpu {
> +				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
> +			};
> +
> +			codec {
> +				sound-dai = <&wcd9378c 0>, <&swr2 0>, <&lpass_rxmacro 0>;
> +			};
> +
> +			platform {
> +				sound-dai = <&q6apm>;
> +			};
> +		};
> +
> +		wcd-capture-dai-link {
> +			link-name = "WCD Capture";

'c'apture < 'p'layback

[...]

> +&swr2 {
> +	qcom,multi-master-mode = "primary";
> +	qcom,multi-master-peer = <&swr1 5>;
> +	num-lanes = <2>;
> +
> +	status = "okay";
> +
> +	wcd9378c: codec@3,0 {
> +		compatible = "sdw20217011000";
> +		reg = <0 3>;

The unit address suggests <3 0>, but I assume 'reg' carries the
actually-correct value

> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&wcd_default>;
> +
> +		qcom,sdca-compliant;
> +
> +		qcom,port-mapping = <2 2 3 4 5 6 7 8>;
> +
> +		reset-gpios = <&tlmm 191 GPIO_ACTIVE_LOW>;
> +
> +		vdd-buck-supply = <&vreg_l15b0>;
> +		vdd-rxtx-supply = <&vreg_l15b0>;
> +		vdd-io-supply = <&vreg_l18b0>;
> +		vdd-mic-bias-supply = <&vreg_bob1_e0>;
> +
> +		#sound-dai-cells = <1>;
> +	};
> +};
> +
>  &remoteproc_soccp {
>  	firmware-name = "qcom/glymur/soccp.mbn",
>  			"qcom/glymur/soccp_dtb.mbn";
> @@ -961,6 +1034,14 @@ wcn_wlan_bt_en: wcn-wlan-bt-en-state {
>  		bias-disable;
>  	};
>  
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop output-low, the driver will do this for you

Konrad
