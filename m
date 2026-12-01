Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132926;
	b=DcIRnhRSuwHn4jpwfIOmWT9K/my2uTPl0588ci+GoM+DfKm2GwsSaqWdmWl0XUSwXBPz
	 v0OeWJsWcaenoGRqTFoHxxnlvjhgr/F0/m7i3Z8rx2JocGD7lyTxLmVeh6evMY/JllaMl
	 XAloHHnDwSF0AO2mIGiRPPNEtDlSdhO9d5Vg4XzlDBry4iiQ1kNkai6hvQRNVpY0p2TSJ
	 TkUmMzJGQW+FZZ/dN+BZ28ormbrMivsW1h21jE7ETek9LMXq4K6Ru//neiwXSURlNDtUS
	 Lu1xeqj7PC2juTOY9fS7tGpRldAVE0j9iOJ8IT7F6K24QeeBz53bDMUM7vgbjcxiBnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=;
	b=vB1LHmmOkDu5X8muRM7sVyDpKlYLvoNMNfptMp1St7ClxvE2WCxJOIwFwMuy5XdALV2O
	 M32LMFZb3YJj7MVDPtpjmHHKaUoWAKDA9EiTRuXQ6OMx4zTSE5MjTxmSxRRrOKUevhjv1
	 rH9viyCCCEPDqdp9hWribo+31Wxa2rO4/ShUcHhS8+D5JBXyjeMSWIL7hOwhYK8tuNzc3
	 gSuSTBeJgTK8K48OmN1y2tbG8nQ6R6x+RiKPGmce0oi5xk3Bvg8C4XCokyzmXwAbKpHUO
	 XlpBdNe7Ig4m8rizvUkhbvD9afcOMlQH9HBLzqz9YqxkgWifhFZyJxMy5wHVxj13HEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEvDReKo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEBLbgbh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23F2606A33E
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 13:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23F2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEvDReKo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEBLbgbh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1LLU4001253
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 13:48:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=; b=LEvDReKoakjctlU/
	n5Uam41ghk/VX3IPJ118kSBaJlpouU/r0AUI5vGtL6ojKgg0U01UasJRXk8WIOo1
	TFPLHsfKKH6oZIXSF/eCCHFb+z988sJSvzy7stLp5ZrLgxI+CceALf74sf/8vsPc
	Ss87jFH87rFVZNEb3Dkg7CoQyRsdYTWB9KCtbQq8GfMy1potL6UYfsaiboDB3/qI
	TOYEGr4w4/93nOO9IhShIWeOtMByjvL4vBPvSRcHDe+B7/ff0nJammvqgyv0N8u+
	XJntUycXx2eHOmCFo6SZDi2gmARESWx15s2PUv73hKbIqnyR9vbAwJvw1NeegYVg
	F4h4EQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78nf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:48:44 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so472232137.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 05:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796132923; x=1796737723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=;
        b=HEBLbgbhIlIq3QPcG8d7qwYKJoutf4AXqYdIsTy1lnfz9Bltvv75MYA2aBybHjLiNv
         lb3rF6LCEs0YxBFVizgXZHvm/5VMXOmsOsMStOPz2oUo6PylTgRPR+BaKwmSMfYOSg4y
         cePWRmAa3Lw0kPVzJOIZ/yTfm2Q9PZBb5FN/EJW1mwWK0o3QIfHunkLEFCrYmTrSD/Uu
         oEL/EW9ojh9AevYUD9vtC+8CtpsrrUfLRu3e0b2xBpPdSWrgbVBGFrNb8SEQBwmo1cQI
         R5bzrKMzH8QKNIpNE6K62GnKnLh/F+kIA1Fx6hsmA5XQxI7fmI0At+PSqFaT8LA4KIpk
         uYyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132923; x=1796737723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mH9L6ZyAQ3fIJ937qTg3SBTf/SuTMYiCW5JjCX4zaKI=;
        b=SGZOlAZ5UJD5puQJZyLlmEM/KgjCKxE0KJd6Yy1D/qXCN3pRu8FsyMBRbVpdPO2+wT
         T5BeAdHh93H7vuleupmsje2x5hWXXf6EOLS+ytub/+rpARTRhuzgLm75MRQvpYi/Snjv
         XlaJdLAsyXYfp8RoGDDbkKXM/svmYsvJozf6/2KDJ/2ZAMLvd/aPcL6ypWmnS814TKz4
         oSrTsHWOCZGqAcepOq7SNoEq51Oz/E/zTPgfPtJagQGwW4xzlUeZ96SlfwhySEvYskfk
         uOt7FbZDinVvhhW9Wh5GCroTWcyeNhRnFVkeI8ArKgzdxcoOEc3ONhqUU1jZS5g6izb5
         LOSQ==
X-Forwarded-Encrypted: i=1; AL+hErH3640Ow+CmUJBGf4OMb95uDdEkSBYinZNEyhJX9o8etJIFJ1qMd5zb4MUENH0Q7GSiZlYNXmvxwjzx@vger.kernel.org
X-Gm-Message-State: APuU4Z/H3YzGIj8m8pl9Ka+vRjJn+iOOzEq6KAlpL7f4vXtZjqeZ2AAC
	jQuDB8pD8jxaXCYttgNy7B8CfqvCmdwVEi6hnwn+aGoOEBsvXc7QT2832RuOg5tssVrN+luoMrF
	hozcm5+gUTfGoCczk0sU8rYcaLHbxz2FsslVdgel1ONxIUGfxbZxqKCLDbB0cH4Yq
X-Gm-Gg: AZFdTZcEdrkDphlplnyZ47eJ7iSHubFcaGa91ufKsLlMWmWrvuChRqbbtsW00DDl1M/
	3HZpDarQtgaPN5VXWdsDncMi5BSK1yp7Y/vY5k34HPyyawjEJMDAunbQq6xVDzXuV3yO+gunmfA
	Pjae4mkWGc8tiLrJEcNvgC8w2PFL9fof+90XHRAujqLr8CsTyxbIFMdIwMf8EaqipaRvC4AMvxV
	VtBlFOF44XiH7UWRA0XIz42sC+uaoL9DOmdqmgCienAY3IN+Nzd1yrKASoPb9lFPIw94Xmf2Jfl
	D03k+XdqSuox/KP9e7pDNccgfdc0aguU/HTeyMQfc8KOqCnuxocambgNeCfr5SGsnNuj58cBHDv
	+jFdS+BPVuvEsTyDbKRBFfUKQBVko3asoy5se4luOhjvRU9k3RNKwVr5OgaTNHu6Csh1BPQ==
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26822516e0c.5.1796132922826;
        Tue, 01 Dec 2026 05:48:42 -0800 (PST)
X-Received: by 2002:a05:6123:59c:10b0:5ca:7731:d376 with SMTP id 71dfb90a1353d-5ee8b009d61mr26822488e0c.5.1796132922296;
        Tue, 01 Dec 2026 05:48:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1252990266b.53.2026.12.01.05.48.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:48:41 -0800 (PST)
Message-ID: <bce1819f-c3f4-40e7-9a37-1697300a86db@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:48:39 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable
 external cap for MICBIAS1
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
 <20261129001334.988276-2-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129001334.988276-2-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX/Yhq07QuILLy
 CviyxNBYfeR17e4YT5BR5cpgS7tc5+EqaVR6JvXEnRU8m1WoZ+kqJzPeeXKPwX+qR8zEpibK0nI
 vDMN+L7pQ72sdCJMbsPoyY9G7dWj+dCOFuz9xCj2hLB0tNH9HntZHjnlsBM9qjRAt6bCCfcAKwZ
 ljYZYtdXkeu98VVnJxr8oI0HQ0g8cwNgo3ymoQeuQ7pPJZKY2wjf84J3OXmg04qMijYtoiwuUTG
 t27nsfNGYYNd99bFb4XLhpNPiE/dhrJ/GcU9P+mLczcnaWz+E5b56nPn/dfEl/5zQEBtKlOF5Ih
 4zPjnhYJY8ZJnMBgW7zmm/qF6KTGYIRRJge0+YOuLs7InUmaMnGURQX1K4tDQJPqm/KRFLXwtJT
 NEgl6feU79RmHgWjzVHOL6j3rGE1lB+fNmsWvQY33w7dVJo1I0PPB7V9EaH6vehkqK2yi63O8k7
 yqNEg99q7YOwJfahzyQ==
X-Proofpoint-ORIG-GUID: 4dWIXr2zIcZmd_LK7bxZIFugXY3atdnQ
X-Proofpoint-GUID: 4dWIXr2zIcZmd_LK7bxZIFugXY3atdnQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX01RrKYsTKHj7
 xg0UBoory1e4HGJnimBHORBdbpF7qvGmFFUqENhsvH+Q3CyslT51Izq/oJY5It7LCPwG+GygXFw
 acahMpSgMJ/ZNF0fYHSZ7xElBpGb7e0=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ed03c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=U4I-awG7RyVy9Lx_oC0A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010054

On 11/29/26 1:13 AM, Vladimir Bely wrote:
> The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
> MICBIAS1 (matching the downstream vendor devicetree). Without
> qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
> (noise floor ~1850 vs ~55 with the property enabled, tested on
> SM-A300F).
> 
> Enable qcom,micbias1-ext-cap on &pm8916_codec.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
