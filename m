Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303802;
	b=eAWYjg6XqnJzkyEwyUloKyV4e/1sERmrsY7v4dENJ3/0YsPewKKbJsWrvZUgKmQ4HU99
	 aJUHu7poGRLnuX0xHZa7vDt5JX8vAHPAtoC4RyhGEr5RqdZiLMLvlzcl9ySEv68PpL7M+
	 dJ9LUS1f2BBqNgcRxwGbMDDMB7Hy3I0eP4vqzG34CKcqW3j4r935KlhbC+QkyXPjePM/m
	 0Xd5CsruQWkdMsfym83KdviY4eKiGjLs0U+KiqL91d1LQf+98ue7LQJvthZq2aB8KLF3y
	 BUefnBDh8tZ/gmOe41w29haOhCKt6NUWAvifNadESyXKpYRJtt9q7CqJu6ArCu4u8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
	b=Ki6raDIe4k+ESycs7vQz8RxoMuldRl9fTQzcvbCfTILpT8uWjOlzenMJAc2hxyqF2RNB
	 tnH1dYCGn58ykbnfXMGgWveQflX2qNKwFyj3wbTypGBytC3/ne8a/VCDWybSj43UXZd67
	 hvpS7P+FDLcbnsgX/p+Urns+zQiyy8rAZjo9TXVWSVx/1xpTw5QGLVHlUzsjh82xsJ/pg
	 Mbo1cCPjQJAS80O0P9rxxJ8WKyTOdkXmwsEv9W7a1eMQpIfIMumJ3zAu3Lz1PkdEcAlUc
	 E/gjpnsVRtcfP3WPfm0TG5CVkKS828aDgX4S20Ilma3PC2slt51qpgcgCO7Ob0dox6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D144C606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D144C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bz9anAfg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPc3V5PU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGeqT1494708
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:16:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=; b=Bz9anAfgS+acOpyQ
	dJ+33PwteaXXNEL7koH2RskLP0bZEMzD1xW6X5n32+KVctuYM2iYcWx80Qw2dwVP
	VB3PDZ3hHQyhqUZfz0k8xHdgjSjGbWGneRiW9uYd1moE1H/bNZt4LUV9qSsFWKya
	0zCWt69jJpnPolCHwCq/ubUAb0c+j1y8kXLil9YCHMfViM7Cm+ojEX+CJXL7OJNU
	gbigI99AeXJzHnsHwiN7G+PPqYzjWh9p6foJgeh/PBV33+eYIBnq4+tI8d6MDby7
	HSOcQX49C+zduaEnPuR3c4cgxgdjH5SQodCzcKPFnGBwOTyO4i+GLacLGfqtn5AD
	Z+fR5w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtns9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:16:40 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso567079137.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303783; x=1796908583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=ZPc3V5PUQxb/EMzt6WtW5JVK4EwyQfluStBfRJi9cDKP7Hu6DJyA1Zkw4uQpJX6TWO
         +Rwb5g/h1EKaEXJqLpOYuXgiNdTZ9a+UAh5tTpbxN0T1HIK9Aw02lnzUEon/p5AqXhpB
         D8+ISdXHwy2H8oJ+tT7yezS1qgZbNsGN//oBVpPhxS9wV57CexIJyQA0MO8dmkEBHqBK
         2gl9GsvJKwqEoyATRLge5J/veVJohLIhuptSnP3K7iqx/RsDOQkoEwYDV3K88wxfY3XR
         +EOBO8ebT6e4WtHSM62KEEueBI9VBktL6y1on6hEdiQUZhBlVmiUNUMelevLXCbQA9YK
         Ug+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303783; x=1796908583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKmGLSEnAdLieSrru02m1IwAmCybXWRDG8/RP5ADC2E=;
        b=z4g9slHGYat5T+nZdyh5KVkxn9OqTsEkiykiWTkEtCd/4m9B/0QS5MlW9Ct2YB+8Mk
         a280s5zbSn0wRM/lQTulS2vKO1jL6rUW8he6GlBYHZz0cbk1e8z7BHgETHhrr5QYSU75
         FWVQezQ+8M8Twz60u+P//B24hf42sqf7lSG8uwMigtlojkgp00Otw2GC7f2MLivM7bjG
         BT1xD1IJX2JUH+unEX9HwsykplCsnrtahssKBHzHrtWOT+uB40tCIRQdTC2TQuzFL6zp
         97szB5WFH/PGAxJPnZwaxL1Ceo4meOl/gMtBf/h9Qk3DIP+sMVuXQC03GOL2oXwoXsLk
         Cxjg==
X-Forwarded-Encrypted: i=1; AL+hErFm/huQCmPJByqBUfLkDAaQlZ286Pc8WLi1vaAYtHpwiOhopw4SjlxXxaq71wXwHX6FCHOL7ktXk/Ym@vger.kernel.org
X-Gm-Message-State: APuU4Z++wF/H/vw6q1wCV2oNMsf8d5IntBF09omqTjS80TsbUgmZFEUi
	UMoV3mK9sCUgao86CC17vhK5kUzd7o+BYBb4o7Vcr0FSEfxM+hanaYGo1bWS30/3QSt3zjBVqfN
	Y9C0FKvsJQz/gAvSgNWb3ZUoTUBUbiehnIhiaBQ9StQKqkLM59z9oI1txIE/MqkS4
X-Gm-Gg: AZFdTZfNF1pJ1YANHawU7koO8Se2EgL9Pb2Wx3hz7W2/pUqOqJbgRd1sdbKezRD+EW7
	yMlTqlYHJHSTrJM1FsuotMv/i50AVVuzms33Hed6W0h7oykIzbOIcsXzfO4EVK60Md2wvl1Js+4
	LMkr5Lk+Ky+SzdlwdLvd/zoFX2LNuKt8v0vL9qNwElEceEV/jCohmJjiG3Uw8VdECYdC1fHR8ws
	qxSi/g/N9CvMsBaQSeW/LSHmUZyumQObmBipqzW+aZjOA6VJYZ34xg0bbd0vgs6LYGpqUsKp6P8
	bxZDB7sXB/ngXbCTj+mOeYV/k7ONkhyFYY6QsRK/Yr9f7EyxwLiIo9ghgtyK64pRB2pbJKRBTrQ
	hBxDAbutv5AX9a8AOG028NRk9xzCjxKlyBhfmlw7yh7584xB6A1V0vxhvTbJ8z66k/L6XEg==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252209e0c.4.1796303783219;
        Thu, 03 Dec 2026 05:16:23 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1252149e0c.4.1796303782750;
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdee82sm1313477566b.66.2026.12.03.05.16.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:16:22 -0800 (PST)
Message-ID: <96f0a4eb-8f58-4f85-a526-2057dacda8d1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:16:18 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sdm845-google: Require modem
 socinfo
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz>
 <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-modemsmem-v3-3-24ebc7ed6eb9@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uYqVObx18uzlarE0Pl9_Vwf7f-DXleDp
X-Proofpoint-GUID: uYqVObx18uzlarE0Pl9_Vwf7f-DXleDp
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b116bb8 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=5gv8d9sLQrmAMvluubcA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX+ECag8TpwyGY
 RbdEdJzBXpC0Yt9QLzuZC/ueeG+PIwdyNlscrSa8gGDbP82vnv6KwFOX3gnJG6JVtU4xqMvClda
 F+cDm33DQlqKA/jhe4x9yp2bgPOt2Z0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX6E/fmGSS1V7L
 JSz51PGtK32DuqdS2Iop6bSEtHQgdclpPtQAIxe+7EjIQko+dneCxpFL4Jyg7v3oeuwVhhsKIfr
 fvBtlf+2wDI5dd3PELUTjJWsJOMbm+CYg7UPcqdsN10z92XbUCb6giThcujE+vBzi3JvT/XUvp5
 zSK+rwh16kV2pXbtKb+ZF8Gc2yVNW5XPG9sM0fwhRIcdpGadCv4CWXKf1+2kXlNBLDY6ldLo7nt
 H1kmFw+NjgL8/maYFLxRvoUVITh+V0c5gzlUatVa6mQmmrWImXL+wNPeova3CN+C2W5fiWKgYfq
 jx7904xMQaUUSar9CsHyJovoPPdshECsJwss2kJ5H86AhTmQawQ36oodQDKRpvwtcgquBOHslem
 uk0ZLgP22qSlPx1fk5ADfyl0AANrVr6CV0l5ybQqx+KN3g10ROY4hgVd8cXq5Hcrned1ISmWliP
 wy1ne1TaO3w/zovpO7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030052

On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on the Google Pixel 3 and Pixel 3 XL reads the SoC
> platform information from the first vendor-reserved SMEM item before
> booting. Add the google,require-socinfo property to the MSS remoteproc
> node so the MSS driver publishes it.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
