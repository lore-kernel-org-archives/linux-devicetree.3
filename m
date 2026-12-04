Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398677;
	b=EbHHGOqqOZeTpeNPsmf4ApvTyJsW2y9r5Lo3wcCPdZoEMdrKZocU7cOTcpY0WZ5zT86i
	 0S72CjdcnsvXeipxNGA33Dk+JprHibYN2POjIKrymi9prm9x8bvItdlSStDeIXgVl9+oe
	 pe4FFjmQRjuxpGi2etiN2Txlx8f5QigzMyex8WDCQ/J8V8TPQgjmHRk7UqFhPWfTKpxSB
	 wdXNBrZA1GXHTWdrZ9w3XqTN3TAYEQ9OvORq8F9jVVpmkF5I1MMR9B5K2VaTu1rmXX3Jh
	 2NRpXTexNrnrjeP1VqYNsiiNuaC00vtGqLnhMjwDkP8zZzWrzcIcj0dgWjH/25NdfNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=;
	b=Px6QsOovyKxU2PIm83naI/nnMnHsAoKzxQqcR02ckbVfOlOF8yB87F0T8E+sStDe3A7d
	 nJHDNM+PuMDQLTnLAFuVDv+6vVOi/AAxbWNvmZ+NVXOyW9aIxiJaAlK8JnO8lR7n3povm
	 WnQrDmjWTZSPUnmjjf+fOND1qKqAxOVuv8r3JSTpisnxGkyWbBRxNa0dpjsqISk5P2gi3
	 CtJLMr1Tdm+2IWMQtSRJCySevDYnPH2Os105HZss+DQX6xViDWeBJ/PontTYaMCp8HUNR
	 aq472Mbr9L7MaM+NVb10t14jLtyRbKGbzhNZa3zyHR+sobR23RgvPGbDGVNEYk7iwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvmgvlhD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1TammJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE85606A333
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE85606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvmgvlhD;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1TammJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQcoE3534196
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 15:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=; b=ZvmgvlhDjfLwrtGt
	0QRHhoZ2hJGWiHAWnpN1jKfJ/EeN1i9f28nWIcLSDpaDkjdAyMhZJmsI7iGC2iPd
	yaY4XGCwjWIcTOk8n8sk6F2XGj3OMkDWPoWHCnhX7tOxmT/NDLKA79cjurHZqar7
	e1TNEeQ4yeeADcRuAqPOg2mRBOnHYCre2kxpZFG7ecBm5+nctF14YLrT3qxikVTt
	vMfA7HygRmNLMkyEIY/RkyJ02WnbLQ0QGxU/em9LN1B/LQ39EmRhzTbFsMrkicBo
	z/iTUgcYUIsKmvnqpr6B0nk2k560+EwA/YAInZVUvfGWXVjMjyyPMcHJX4J1Xyna
	fcm/LQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uhur6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 15:37:56 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd652c0385bso676164a12.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796398676; x=1797003476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=;
        b=Lk1TammJ3P/SvVxsXLwZ6VmLm3QKAm0T4CUeYrYnDV9SpE2Uf6JBdZNDb1WTWKM+iQ
         APpaEzQGES+X6tJK/t0a8kFonkeOXHH7icWJ/0T6hQ01NVW6DpTCRVtjsuyTiDzavFj+
         lhC/aUaXlp1cpIk4YkChzkW+RCKyPXI9zSYTJ7Vl5KuDUsVhyPv8f9uCDVDRwIqTdhcO
         OvoRp4vvSst3dRtmjU85KjusgF/kjIkMGyWKf2lYgELAzrVLGqb+0RNIf83If3UakBL+
         43l4hFOiOJYwf3mAuLKDYyli6yEU/IMSoBHtdW8A4dOxDWT8ayE/515CgVgMZCbkgJP9
         ktbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398676; x=1797003476;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJDKf8GFX3sKh3ESOtKhrt4Xt/NvDfvFHNZtyElh1to=;
        b=YTXgc+dgfz/QaosnEjdJ41M0y4Dxbv9d5QFurDJGzWj20eKHm4ScQvYczHud8Oxra3
         9WLT7LRQs5JRtf1TngtNDs7763hlm+KiqdeqJseyy5SewyLOm5b+ZZLhwcZtPcsO9Mvf
         GLGJ7ilW3Cu2L9Ry7qLcBuJMLFEV/aqfONbTzIBfJb4+piIgE8Cz5IKsfn8pKb1WskOm
         Ryj7jOMRfXVDgFDIIjxykgqDp42B9S4aT+TeOYiA5FNx4+VEZCfyvzpOKIbdgO+CDFu5
         gRrxAKMrZDnHt6yiWLMrj4gWso7PJDKHmM/ZsjjaEt8lsqN7Ed/7JXpv54XOnp/JYxp2
         iZaQ==
X-Forwarded-Encrypted: i=1; AL+hErFhqK5/Fzd0Dt1JJ1EVBgISCRAFFOozxJCxGLuF1BcLPGL5Z+YWW4qlpIfXdl1d4PeoE0schJhYMT5l@vger.kernel.org
X-Gm-Message-State: AB4q+uHLAjxCirTxf/foivc4NkJR7/Ns1tDdoEn/F6ULPs6ABSa66SIH
	J0nKUBBNOPiRy6A0BYDzWlqA0aNq2J8m1Q3i/BkseUguXKPnjDHBtPOLuWE9f8cypdzwwrrlcV2
	J4l0A9oPFKbDxJvqVEkBIMhPtUou40kBGGjFdJhroNHqtQVP/aYWVhWsb3NF6Z2TZspdWaOjE
X-Gm-Gg: AZFdTZcHFmSzfePVQSdJJdEEv+pzchgMwspviYT7yVkFs0h+ipIk3qizJtRnvphq4dA
	wsEGB8YGyFjvp73G/KwVJwScCoZQy6p5Np2mnBI+J/RePvkaRWUKv6WNCPGqb3hl3R5LGswce7+
	33FG3AuDzQ+zsL9knLh0gMf96s2oz7vN0fQKglezUal5eNu+R37qkweMcRSV8EJ1cozWdFiys79
	reJ4eTylV2Am4sCXRcdSHuZuSvhHFnSj2OSKCYFEOT5TTABLGZBd5OnAKrsXTtfseB9dI+RxueA
	1IWk3d2hYdCqaepKD4hxKPfDOCZjs7ztSe7cuywtGSOtxD30dueLlqS11+xHhG9GrKD3Ri7ZYcY
	0faIwpeq/zXw5lVX3M7NeidCSlWyBLCYljyFR6zc9UzSDWKgDV9zYLvJmvB7+gIFtnIkUWNoWXe
	tH3g==
X-Received: by 2002:a17:903:2305:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f1ba139e0amr23034835ad.15.1796398675655;
        Fri, 04 Dec 2026 07:37:55 -0800 (PST)
X-Received: by 2002:a17:903:2305:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f1ba139e0amr23034625ad.15.1796398675142;
        Fri, 04 Dec 2026 07:37:55 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79405d5sm14549005ad.47.2026.12.04.07.37.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:37:54 -0800 (PST)
Message-ID: <717ef00c-e572-4d35-8139-d3688c69d323@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 21:07:50 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: shikra: Raise CPU critical trips
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261025-shikra_crit_trip-v2-1-79e429cb9350@oss.qualcomm.com>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <20261025-shikra_crit_trip-v2-1-79e429cb9350@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uTDpHlVFn_vE8p-dpGvyrW1ZMn5Oj1LA
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12de54 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kiRkFaquz2CRADrz978A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX4zwJ1H4+O9mS
 KpL4YCYHmPfEAnxpazjXIsP/F481yguEkw4F3L+koADjWQ9BT9zdvs8trGnPPj4UkMGmRUv3eGK
 XHKt5XC5EQYiQQE0aqaUC2pJikHwPLE8K2AajpyokXw+Q6riH85yLxxDtHbfIRbdAei2m3y6le4
 q4Va/25kXN4Ywg6Ld9TLFA7J1Chb+8wmb6pu/RyL6fa56VgBJ9tpRCk6rAh5iZWK/6+5xosCfku
 0m6mMTcujthrt7jES5dseTp8EHzNpswGpoOB187iEzR6CPAU7qCZF9u252IrH/Cxg1BrEuWJVfo
 2JbCgnfmC6Lwku5nkQ8trzNJmxiRJwLrr6k9N2XQ3XytjR0HBpWD8j5HKN45y1eRl/7QoKwwsN/
 mUFCbBZ4gFsori39ZY3Y9bIJ/he9WEqM+03Yz1ipb03PVzaVIVMd+A+XsmT3muJCe0RA6cl36Bn
 7jpgtksVPqcdkAJH9Kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX9gABQqDc4drs
 +LK6KDvCYKVJ111hsSiT63qfUf22IaQzKw4DikfsFg5iajlx8QBENyygTaTbktM1AN8/KbbJIdX
 DPYB55/3lVbSI9ZVxfBkv5RqW23KuG8=
X-Proofpoint-GUID: uTDpHlVFn_vE8p-dpGvyrW1ZMn5Oj1LA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040062


On 10/25/2026 1:33 PM, Gaurav Kohli wrote:
> Shikra firmware starts CPU thermal mitigation at 115 C and also
> handles the 117 C threshold, while hardware shutdown is at 120 C. A
> Linux critical trip at 115 C overlaps the beginning of firmware
> mitigation and can shut the system down before firmware has had a
> chance to complete its thermal sequence.
> 
> Raise the CPU and CPUSS critical trips to 118 C instead. This keeps a
> Linux graceful shutdown path before the hardware cutoff while allowing
> the firmware mitigation range to run first. Leave the hot trips,
> non-CPU critical trips and GPUSS passive cooling map unchanged.
> 
> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> ---
> Changes in v2:
> - Move critical support at 118. (Abel)
> - Link to v1: https://lore.kernel.org/r/20260924-shikra_crit_trip-v1-1-730c48fa998e@oss.qualcomm.com
> ---
>   arch/arm64/boot/dts/qcom/shikra.dtsi | 14 +++++++-------
>   1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
> index c1f06f692f66..c4e1b78e2673 100644
> --- a/arch/arm64/boot/dts/qcom/shikra.dtsi
> +++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
> @@ -3756,7 +3756,7 @@ trip-point0 {
>   				};
>   
>   				cpu00-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3774,7 +3774,7 @@ trip-point0 {
>   				};
>   
>   				cpu01-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3792,7 +3792,7 @@ trip-point0 {
>   				};
>   
>   				cpu10-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3810,7 +3810,7 @@ trip-point0 {
>   				};
>   
>   				cpu11-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3828,7 +3828,7 @@ trip-point0 {
>   				};
>   
>   				cpuss0-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3968,7 +3968,7 @@ trip-point0 {
>   				};
>   
>   				cpu02-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> @@ -3986,7 +3986,7 @@ trip-point0 {
>   				};
>   
>   				cpuss1-critical {
> -					temperature = <115000>;
> +					temperature = <118000>;
>   					hysteresis = <0>;
>   					type = "critical";
>   				};
> 
> ---
> base-commit: 3d7783543c2646af69ad65825e810060494bea21
> change-id: 20260924-shikra_crit_trip-7a11bbb66b71
> 

Gentle reminder for this change.

> Best regards,

