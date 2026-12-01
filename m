Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129005;
	b=2UbLU+hlrCcTK35GZ3Tu2ORkOAF92guQ8IvQk+KVpylC39ys4F9jSqJlaZ7x7SI3oQTQ
	 KURU/7K36Ucr85hjASkDU5YMbKfVq26oEE9Rmkvn0JB3y8rxN1cC2iza2ZWZGSNg+kXOL
	 GHbvt542AB6kPg8ODcfkvzJxBjgjHI7JKRZzDJqolY6LD8ulPV4L80X6Nl1y6zwZsXFAF
	 N0OpGl6WxAQvBfiyA9VUle7SwFnDyknBEbguL/vw5jfKKdXG+4vBpg+oeVNsxiPxkAq5u
	 5DGpXnT8V3UUGN2veB2f2a0wm6WFNk5jm8F1+k6jeKJWbhDALYqm70p/jj/KEEXZGfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
	b=3TVPFv6tBctWmCrwyqUsqvVzOwyKHDWgxLB8IboW9kcFfm2rFA4tRrVUDM+6gqYIA1uq
	 oLyIiRa0IJ9+6BuwHhaoqtk9cZcimSbwLCFgBbdORNeXZ+Qv6GcUJ+MNpYxCv52DmQkoZ
	 uaEzdQ4mg/4o8g5IrbCFcstrJLqLO5kO6Ew1tecqoCeLWDDW36xSKsCmL8FQjuO8pDZAz
	 cL+fUnIjwH7WCeKFdUPQLYOHaFPwk5empZId5+rzMiTnX239sLT/mOtOhfYoQnXErv62l
	 I1N9CP4lKqtot8eHKT8yABo8PpDMJh8vqbwJU9WNiYalouR7jfregQ+dwwxtP7P3rTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IB8SfMW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqfLXWiT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFDE606A332
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFDE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IB8SfMW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqfLXWiT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsOe73716684
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:43:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=; b=IB8SfMW4gIROyceP
	1V4KIQJKrp0fDLlXkfxSeTDOtx0Rv3W4Jh89/UovXXZVD9y/5Rrmtzz39aqcrJot
	QmRPfN8oGqGywX/v/KUpwDitehdbxD8t2SHHniORvbxKpRnaDld9w5eUsW8dCfh6
	bZk+bbTCIceV/lbiUnp2NY9l3wM3sPOJdoDBrp9BjlWxucNop9MASImIgnx/mIve
	WyRsao74y7yK7sEIDx0bKeVey+7E8ieKvv0fjPKIyzc4zCEhbrC2kVUJccVVXU6V
	++ybKNv9QiHSIR9W85m+cCJ5BA3cU9EyLgLSnnt9/RdcDFE47gJK0VeyZtg7HI9o
	N7lYUw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78d3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:43:23 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2cabc2086so393909137.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129003; x=1796733803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=MqfLXWiTu5SscIAcDhAozAPwsA/PZq3CGLJiYxN9wESV/ESFLYed8JJDUMof+TnS0B
         jRRbnu/J7BCYn8WZH5Fk6e/R7EGhpdsHnuic0RwkAA3mfH44pdCV5vynzzKoALNH3Csc
         mi0pivLnjiISO0E0O+RYJxdVVCeS49sLiNLoPz5DNpZPQDeRqwJE2JnyCs/8lCINDsiJ
         1otEWDmy1GUwjjMTVAIHQMQggzhz00lhllxgjQdTN9izHcjlJ+Fj8piPDBM2w7Ysz0AE
         VRhCgQOKWLcGR3AOXkQRb1Knk/JmWWbbcOmjLFZWBIl3GL2KMd2w4HlPCngBxX4zpr9O
         XZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129003; x=1796733803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=uDUeqIvH55Dy9FVfyh0X6VeJ4YV3I+zx2bjNlsc8TVt1jAPhS/noUWOKEOx7V3fJyX
         UQbHa4Y9AJse7Y86sSpFS54VwppBQyQ3XcN1V/uQHGKAJ8uoureg7Z1BbzvbTaoNPImc
         hd7f21Y5iE9LdZ8xEwVEckZPnYsQsgkLLUWALz+dLjcSOu8Cq2GFB1H2iBDDfp+JfbT7
         LfS4tiTQo9Cjr+1u+rQi/31lhAk+wyoPQ9cy0D34cNoB7zEFT+MJomQSSuu5/HDc3biI
         eXgjy9st7UOiTZhq8ZpgztQlmkJi4pH5Roj4/sSv6ygp0Ns/+/VCwQL5ZQ+LZH06HN80
         FASQ==
X-Forwarded-Encrypted: i=1; AL+hErGQV1GzbJoMjIWg1yRmSKzELE5kvEVg+4T7YTJaEAPucve737C4yDYg5vUy8fyI1OP6ZBwcVBEOV3pC@vger.kernel.org
X-Gm-Message-State: APuU4Z+tOwlSxRkg5M8s9nMvfu+MvM30U+GHywO5j5wVlbu/nwOyNMJn
	SvLep9Igr8u808+smhN3olKk95nFcDoRFKObBWk20tmw8kJrSOYlhhIEkZMcAqxAFi46Fo/hY9D
	gni5ti0xFRcWElJ1vIytKN0fuZGLFREFBY7dfuaP/0P4cE8WmzfXI/Uas5PGIBqPw
X-Gm-Gg: AZFdTZc3WU6AsT585W4w1i9jYAldaVuIWr58iiamVMUdUZuzeWIN+ZxmZVF9ocV1u6f
	iZw5uruMYqZxoQw2E5KzG184DebtAOB10uY+glr5bkOAoxX+fqsR9ZIt7oTDL9r2Iu67Q4tEM9X
	RlCNuleGRYyab/onMgyh/xOsZVMHM9UgFZ55wLBFYKwyr+pBN6h6wmdV9ZOsS0ic8FE99tqOYRa
	ddb6qHZeDg6dHaGsCJhRPJeqcjV2PLTQFNIKIJYYO7rR6r1QOasdyWKgYEAUxFU9xQs1hppH270
	jL+vJnPTkhjWo6t54Ey6E4VSHgh7wXAyovg6kK2Yi5wksmpxuAQ9LcKUF9cfZD+ga+q/b6+QnDr
	/r8IjA0oNkYIBTNEh5fJQ7Wt8J31xDueaLF4Wq9z6CHWDfzRG3N9nnURuoGj4/PW5pUQQAw==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100440e0c.5.1796129003205;
        Tue, 01 Dec 2026 04:43:23 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100410e0c.5.1796129002797;
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9395sm602135866b.17.2026.12.01.04.43.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Message-ID: <1e46938e-a3f6-4708-a74e-3865e53f2276@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:43:19 +0100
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
Subject: Re: [PATCH 2/7] arm64: dts: qcom: eliza-evk: Add DLC0697 DSI0 overlay
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4fUEgT9OToB+
 7KzzPRE922IDDQ9Dvs+sY9Hltmfmmpp0CRRcUOBIFvyLN6ZUApiS7fpw3TjxJekfVFh+Z7vtn8j
 TE/dyTxoRErywqEqCA0IPlbs0RvVv0k7TKNUmxmVLKG9JMPzxZnHllmU758SVH/Sk83+Yilk8Ag
 EWc0v73r/ZxrLDR2Z8+uDic94XDhJkivHf3lslNFjXwUZ2wYB89OQnbcQzwLiIpKkCjD0++vTry
 R+gA0zyFsjmolA49BgmFVvYQ24zGmSsTzgBpfVJ6Y7dfLHOWSuxW5D7DYT8d/r79QBhs1QuszDH
 r79XwFCpt+DL4Z71xMR+IfQoKuIsevgBZzDxvsKHJkajF1r1cSYylyAvCuZxfv0881q+uua67TU
 EgUCWVQ76Pg7B7mqSPysRw1SAA5786p7WyI8DNUob56BCuycZ+SsortSPOn5xDZ4LVV/oFcC6tc
 kTwKmx+FOD+L2+dQLcA==
X-Proofpoint-ORIG-GUID: bO7tYQpvXqQCsJRgDv9r_JkdbgqdQiFM
X-Proofpoint-GUID: bO7tYQpvXqQCsJRgDv9r_JkdbgqdQiFM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/cnrtvmmCuas
 QTpXbyjZJZrYJugozprt87NBxT/6AfER8Gz9vg28JzP6z0syVraHr+o8bMTi046aHq9c2nZ2p/E
 yoaeNmpZkVw5oxLdQitdXJGRxjnTTpo=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ec0eb cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=LTjeLOiVVxEq4A0mtWYA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the DLC0697 panel on
> the DSI0 B2B connector.
> 
> The overlay disables the default HDMI bridge path and connects DSI0 to the
> DLC panel. It also describes the panel reset, TE and backlight GPIOs and
> uses the display bias and VDDIO supplies provided by the base board.
> 
> The DLC0697 DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Valid sashiko comments

https://sashiko.dev/#/patchset/20261127-eliza_disp_all-v1-0-a18be7f65fd4%40oss.qualcomm.com

Konrad
