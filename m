Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581374;
	b=gxioQQ4lDcV1hZS9csVnWgt59G7nhyQYbLvOkEbo5nQ+TDfbwEvdUBMcDP9Dzm4H+vOt
	 TYzySN+NOWjqlsfl8vLofWdEG3AtAUeBeEthPVkLXFXcWOnRyVTw+Zh8vmt2iNhVMdxos
	 QM/D/su48R5nf3/9loW3htIiRe7jK5gaecDTBJVk4w9kB2nTqDxoYc9TONAdT4ZFvjB0e
	 driGeXHgcCFJV1rTUaYBMKsTXBb5deM6nV0zgyC2L+zNTdr9BlnHvatAD/lbyed39R5kd
	 3f4vbLGN9P6e9VMZwMgtOJwJEzmqas2GFp7beWLPUf4rFGg10vnZCxstyM6s3ZDONPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J3EkfCgQYEfXWEn9bbN6Ms7qRkW3I4luLCUjHve9OxY=;
	b=jAwhM4czKmhA1k9thNs923SNb6hN7rY/qVINJ3w3btch6/gJHArg18mtQ3CwqgE+1VP5
	 U/fDuB7cqXyOJv0Y7KMV1f70TZbz8TeHudir4xHhx6N8YbbCkdZLVWrB7usuXWb9eLuOo
	 5OoA5c6+SgwZg1JfYK5HDcvF+hacBkMZruHJpqNM+PX3jbbeM1jDvC4oR+sllyfE5G+qd
	 OYaL8vn0WnOWIZRQAJGcy2kuHapmQmN+7wrUrMPNCrDLaM08e7ZP6j56AnM6llptsIW3D
	 b8aa7MQfIBkoPHhmKrShcYg+kBW45lrJB9loSxYS08dBThtxcixSSbCqB4nErYMyhBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b7YVr/na";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkDmU16o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7F2606A332
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7F2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b7YVr/na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkDmU16o
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5ol3189071
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:09:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J3EkfCgQYEfXWEn9bbN6Ms7q
	RkW3I4luLCUjHve9OxY=; b=b7YVr/naW19p98S+Dc624rY7Kpp13EgglCxHOtQW
	ac6ZuiO5x3z1Iclnm0S+bvGeEiSXa+SzausvfBONduN6ojyQA0sY5J1GC1QItbNR
	Xj0noH6sCmJvGTcawTNou1pUlioHXQlsvvTtK0MSdk6r3iC4yhOPoW+XAnrXdDxc
	SmTpBFrtWagK+0pHipnWfFh2b5X4fGb5RUqsoH1T/FXVYQF7307Iy7FXXp8NHb04
	640rDxwzicZOnoO5HKAlhmyf49PO2zs1aXpOXNd5Jj0w22GV+dfD9SUwGmgu/YFK
	G55ZTxuX6dg+O3nhLR+PyQdOgScLO1mdbeyfRhPBONHYHw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3136xp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:09:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so4048581eec.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797581370; x=1798186170; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J3EkfCgQYEfXWEn9bbN6Ms7qRkW3I4luLCUjHve9OxY=;
        b=PkDmU16om1UcKYGWFNqIBIBw0XSWtqjWtxxRAVVlJ4eDi8C0j8Cf3ewXjo+fJrgbI3
         uuPyzwKOi5HYzgxAp9j+S0vy3lhrYYBlT0NnWNomvZJZ7o7idP7J2Bqkh+dinJT58zDu
         NSqG0WAeGMDP3svh3VM15icf25Cv9XqVhVAWn5BZCgvSYtt8c24BuZuuE7LfM7wWh4do
         1qhCWEpI1F2sYFtBeaAIXw7BKS9y/IonGMQoD/7vzCOrABIU0/p8hCCn1uzzEnohpDGR
         xGXATPjhH2R5kFHBsyHZ5XfdlU9zB+t3DoKltjAxSD8RrctemB7B22y0BmdVDFfTzYP7
         R5hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797581370; x=1798186170;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3EkfCgQYEfXWEn9bbN6Ms7qRkW3I4luLCUjHve9OxY=;
        b=aky64O3SH2sE5Ch03DcD795xY/YBLJ21DB/0WF/5rtix3NjX3dfIASkA9zE4Pn1PIu
         QS32A7w7YCM+0NvkMW6bjwtTdW3bhGJDnl3tdtnMREMT2A/THEoVTFt/W0Kiyi9rjAic
         7JRF6nTT47qdrhWhVZHu4cYmUW5nHjhMLdIfoQO8avK7JBPAfKS/KtW8ghTL312OT2dU
         F6QdlBzHOdiJK3B0DclYe3Wpr07xb/H6sT7ZxJjVaWlicKS4A13MRu7sruebVCO95ILr
         8Zv2Lmm08VpRz40Laa+nuBDNNp0Rvr0ZjdEUDfOWWfF0TLjSX3QQn2qevgCit8lhnupT
         qEgA==
X-Forwarded-Encrypted: i=1; AL+hErHIykcuWHuwv8RmLLN7pbTW65SCvtvgxm89jKpad5o56HrB4q9oXu17eUg6vQnF/FC6xy3/9WBXY1PW@vger.kernel.org
X-Gm-Message-State: AB4q+uEtQLfFOr7GXOwpUgNrxRDA/gcMEYM6ceVF7CAeWz11QYCQnPkW
	VDXQT7S0QWwK9Rn9joHgYhdfaYB6veRpEC1Jd709cIsPs+KlobEmIVCLKx15nBkf/FQPvi7LI73
	ObLFIkExN8jZhVfWYHfhgGdMZz7w5dcNke7sVW74l/0RLhmBFtB7w3FIRtABxtRru
X-Gm-Gg: AZFdTZdccpKHxdEejHs3zskgNzMq8MLvn7BXOMZhAqtffw3Dai+pOTCdCfIQb2hvq77
	diN3kWWa173bTWET4UAQ8j9aqVkHZ4OdcM5dsL9aT5S1iGy6KxagLyP8ApVDje5OOfuJzuYIBog
	u2MTYreRlWFGdl96LOAqB9pQ0Ha6oiyfMac0+0DFhNZIPwsUHRxZV74cnZWrPd2iFjiVjF/ptUU
	yeFwTnAp/5hFCM5OpjGlBpJ4pjQyOV6NZPe0/29/GhPUlG2d/SUsWuSrB4R2ye72rueSybwQm9l
	gcBLb8Yz5yKqJdc2RqlTVFKC2cSrIxtXXZQEgVZQ48/VCxgRecZk7gx8NRyzG8PJO/vWWdCcbre
	90pgxQ49j7tqE3eWNEl2R6SzoymfMSoI8M5prfgiq0sFpELirPaiO7JaWJbr/kqcYM4MpU8m/lV
	D8BlBVPpVCrtZN2hGzZE5g2hwV4g==
X-Received: by 2002:a05:7300:cb14:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a725ea862mr7098656eec.18.1797581370337;
        Fri, 18 Dec 2026 00:09:30 -0800 (PST)
X-Received: by 2002:a05:7300:cb14:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a725ea862mr7098601eec.18.1797581369630;
        Fri, 18 Dec 2026 00:09:29 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm20478038eec.18.2026.12.18.00.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:09:29 -0800 (PST)
Date: Fri, 18 Dec 2026 16:09:23 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v7 2/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <ayTqM_SnHGGYUEXX@QCOM-aGQu4IUr3Y>
References: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
 <20261211041204.948381-3-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211041204.948381-3-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMiBTYWx0ZWRfX/WcJjy/7yQzK
 SLLQpakG/63Vs/CSrWUpISenxdOkajVmdaaSiT8sN09KZQPdkYZnySCDtvsDxpFirSQgVK9bWEL
 gO/vUBilZpDKDuAa9Ro1qUgZAUMEfHQ=
X-Proofpoint-GUID: B0GkYLcvFh5XQhIHEdeOe8-cOG9_Yxrt
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24ea3b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ddVm0dDPKpXkE993MjIA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMiBTYWx0ZWRfX0mn9uRTMZKxL
 LlEyM/e/tvg8X5HK5coxV9maYUSmRh6qI/+7BfXZ+rDOSlAC+UDxvI2BXWcKcSfWtUMpOJ4bELh
 z1cCGgGpmIupj/4Rr0uWhpcZw7uM9H1v68FEXtAUd2HbQfw5wy+2Iynte/cpCaKjoJGYKpr/86T
 LxTsru5OsF//OoVPxrosqV7/LExVIkHMINJKZuOFhWyBDF7wmO4sV+aA1/CHq14gPZA5xEcrY54
 rsRVMqyxkjJAbJnQqFgY6rdeT37kgUeXNnGqhZBLqqBbfQye4ZXE4LpMPywm7eGt+gM38+rlzzm
 gJoyPq26DYhwrMgCaGsXfY5+uTfvt0ikm8WRc5sczDlV1WiStgrURHeLbi6orWVAZgl0g0uOEjr
 ZYxFMC2s/1X5oNEWOVNK8yt2CD1XBnTKspspvJ6nmI4WLGB2CfO+H68OL8iOGpvPM7b/p/6Ys8m
 xzZAIvpOJS60klxkBCQ==
X-Proofpoint-ORIG-GUID: B0GkYLcvFh5XQhIHEdeOe8-cOG9_Yxrt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180032

On Fri, Dec 11, 2026 at 12:12:02PM +0800, Shawn Guo wrote:
> From: Jie Gan <jie.gan@oss.qualcomm.com>
> 
> Add the CoreSight trace topology for the Qualcomm Nord SoC: CTCU, STM,
> TPDM/TPDA sources and aggregators, funnels, replicators, TMC ETR/ETF
> sinks, TNoC/ITNoC nodes and per-subsystem CTIs. This wires up trace
> sources for SOCCP, BCV/IMH/DPM, GCC, QM, DL_NOC, the CDSP NSP0-3
> clusters, DLMM, EVA, MDSS0/1, LPASS and the AOSS SWAO priority TPDMs,
> plus the DDR0-3 channel and LLCC TPDMs, all funneled through the
> tn_ag aggregator into the main CoreSight funnel and out to the AOSS
> sink.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 3077 ++++++++++++++++++++++++++++
>  1 file changed, 3077 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index ed6ef7bdc496..8ea5196d35ad 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[...]

> +	tpdm-nsp2-cdsp-llm {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp2_cdsp_llm";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp2_tpdm0_out: endpoint {
> +					remote-endpoint = <&nsp2_tpda_in0>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-nsp2-cdsp-llm2 {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp2_cdsp_llm2";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp2_tpdm1_out: endpoint {
> +					remote-endpoint = <&nsp2_tpda_in1>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-nsp3-cdsp-llm {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp3_cdsp_llm";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp3_tpdm0_out: endpoint {
> +					remote-endpoint = <&nsp3_tpda_in0>;
> +				};
> +			};
> +		};
> +	};
> +
> +	tpdm-nsp3-cdsp-llm2 {
> +		compatible = "qcom,coresight-static-tpdm";
> +		label = "tpdm_nsp3_cdsp_llm2";
> +
> +		qcom,cmb-element-bits = <32>;
> +
> +		out-ports {
> +			port {
> +				nsp3_tpdm1_out: endpoint {
> +					remote-endpoint = <&nsp3_tpda_in1>;
> +				};
> +			};
> +		};
> +	};

I would like to add labels for these nsp2/2 tpdm nodes, so that they can
be disabled for SKU-AD with label referencing. Will send v8 for that.

Shawn
